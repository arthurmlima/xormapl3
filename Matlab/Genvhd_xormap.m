%% GENvhd_XORMAP  Paper-faithful XORmap VHDL generator.
%
% This remains a script so configurations can be supplied before RUN:
%
%   K = 64;
%   xormap_mode = 'chi3';
%   output_dir = fullfile(pwd, 'generated');
%   run('Genvhd_xormap.m');
%
% Supported modes
%   baseline      Exact paper map: anti-diagonal parity only (GF(2)-linear).
%   ranked_linear Exact paper map followed by the minimum sparse rank repair.
%   shear         Rank repair followed by one quadratic reversible shear.
%   chi3          Rank repair followed by chi on three central parity bits.
%   chi           Rank repair followed by chi on all bits in odd blocks.
%   nl_antidiag   Early pkg proposal: two triangular one-AND layers (t=1).
%   nlmap         Pkg proposal: two triangular two-AND layers (t=2).
%   filter        Primitive linear state plus registered nonlinear output.
%   nlctr         Rank repair followed by two triangular degree-4 layers and
%                 a primitive-LFSR counter injection.  This is the recommended
%                 nonlinear/period construction from pkg/matlab.
%
% The cross-complement pairs, anti-diagonal grouping, modulo-2 reduction,
% and paper window are identical in every mode.  Rank repair and nonlinearity
% are emitted only after the marked immutable paper prefix.

if ~exist('K', 'var') || isempty(K)
    K = 32;
end
if ~exist('xormap_mode', 'var') || isempty(xormap_mode)
    xormap_mode = 'chi3';
end
if ~exist('paper_window', 'var') || isempty(paper_window)
    paper_window = true;
end
if ~exist('l', 'var') || isempty(l)
    % Equation (5): even K uses L=K/2+1, R=K/2-2.  Relative to the
    % original extract_3section convention this is l=1.  Odd K uses l=0.
    if paper_window
        l = double(mod(K, 2) == 0);
    else
        l = 0;
    end
end
if ~exist('output_dir', 'var') || isempty(output_dir)
    output_dir = fullfile(fileparts(mfilename('fullpath')), 'generated');
end

mode = lower(char(xormap_mode));
valid_modes = {'baseline', 'ranked_linear', 'shear', 'chi3', 'chi', ...
               'nl_antidiag', 'nlmap', 'filter', 'nlctr'};

if ~isscalar(K) || K ~= fix(K) || K < 4 || K > 256
    error('K must be an integer in [4, 256]. The paper window is undefined below K=4.');
end
if ~ismember(mode, valid_modes)
    error('Unknown xormap_mode "%s". Choose: %s.', ...
          mode, strjoin(valid_modes, ', '));
end
if strcmp(mode, 'nlctr')
    if ~exist('counter_width', 'var') || isempty(counter_width)
        counter_width = min(64, K);
    end
    if ~isscalar(counter_width) || counter_width ~= fix(counter_width) || ...
            counter_width > K || ~ismember(counter_width, [16 32 64])
        error('nlctr counter_width must be 16, 32, or 64 and no larger than K.');
    end
    switch counter_width
        case 16, counter_taps = [16 15 13 4];
        case 32, counter_taps = [32 22 2 1];
        case 64, counter_taps = [64 63 61 60];
    end
    % ANF masks for the five-input, degree-4, maximum-nonlinearity function
    % proposed in pkg/matlab/Ben_nlctr_gen.m.  Bit q of a mask selects the
    % q-th member of the five-bit triangular control window.
    f5_anf_masks = [2 4 5 7 8 9 11 13 16 18 23 24 25 29];
    % INIT for y = I0 xor f5(I1,I2,I3,I4,I5), generated from the ANF above.
    % Instantiating LUT6 explicitly prevents a synthesis tool from preserving
    % the long ANF expression as several LUT levels.
    f5_lut_init = 'A695665596A9A95A';
else
    counter_width = 0;
    counter_taps = [];
    f5_anf_masks = [];
    f5_lut_init = '';
end
tri_t1_lut_init = '6A';
tri_t2_lut_init = '956A6A6A';
if ~exist(output_dir, 'dir')
    mkdir(output_dir);
end

%% Build the exact cross-complement anti-diagonal window from the paper.
a = demo_chunks(K);
a(:,1) = [];
[M, ~, ~] = extract_3section(a, K, l);
M = fliplr(M);
[R, C] = size(M);

if C ~= K
    error('Expected exactly K=%d selected anti-diagonals; got %d.', K, C);
end

% Each column of M is one D_ell.  Confirm the selected ell values rather
% than silently relying on the generator's historical indexing convention.
actual_ells = zeros(1, K);
for col = 1:K
    first = find(~cellfun(@isempty, M(:,col)), 1);
    if isempty(first)
        error('Selected anti-diagonal column %d is empty.', col);
    end
    v = M{first,col};
    actual_ells(col) = double(v(1) + v(2) - 2);
end

if paper_window
    if mod(K,2) == 0
        L = K/2 + 1;
        RR = K/2 - 2;
    else
        L = (K-1)/2;
        RR = L;
    end
    expected_ells = (K-L):(K+RR);
    if ~isequal(actual_ells, expected_ells)
        error('Paper window mismatch: actual %s, expected %s.', ...
              mat2str(actual_ells), mat2str(expected_ells));
    end
end

%% Build the GF(2) matrix represented by the immutable parity prefix.
% A row index is VHDL output bit+1; A column index is x_reg input bit+1.
A = false(K, K);
col_terms = cell(1, K);
pair_keys = {};
pair_values = {};

for col = 1:K
    output_bit = K - col;
    terms = {};
    for row = 1:R
        v = M{row,col};
        if isempty(v), break; end
        if ~isnumeric(v) || ~isvector(v) || numel(v) ~= 2
            error('M{%d,%d} must contain one [r c] pair.', row, col);
        end
        v = double(v(:).');
        key = sprintf('%d_%d', v(1), v(2));
        name = sprintf('pair_%s', key);
        terms{end+1} = name;                                           %#ok<SAGROW>
        A(output_bit+1, v(1)) = xor(A(output_bit+1, v(1)), true);
        A(output_bit+1, v(2)) = xor(A(output_bit+1, v(2)), true);
        if ~ismember(key, pair_keys)
            pair_keys{end+1} = key;                                   %#ok<SAGROW>
            pair_values{end+1} = v;                                   %#ok<SAGROW>
        end
    end
    if isempty(terms)
        error('Selected anti-diagonal column %d contains no terms.', col);
    end
    col_terms{col} = terms;
end

prefix_rank = gf2rank_local(A);
[A_ranked, repair_output_bits, repair_raw_bits] = gf2_complete_local(A);
repair_count = numel(repair_output_bits);
primitive_matrix = A_ranked;
primitive_output_bits = [];
primitive_raw_bits = [];
primitive_trials = 0;
primitive_polynomial_hex = '';

if gf2rank_local(A_ranked) ~= K
    error('Internal error: rank completion did not produce full rank.');
end
if repair_count ~= K-prefix_rank
    error('Internal error: rank completion used a non-minimal tap count.');
end
if strcmp(mode, 'filter')
    proposal_generator_dir = fullfile(fileparts(mfilename('fullpath')), ...
                                      'proposal_generators');
    addpath(proposal_generator_dir);
    primitive_data = primitive_completion_data(K);
    primitive_output_bits = primitive_data.extra_taps(:,1).'-1;
    primitive_raw_bits = primitive_data.extra_taps(:,2).'-1;
    primitive_trials = primitive_data.trial;
    primitive_polynomial_hex = primitive_data.polynomial_hex;
    for tap_index = 1:numel(primitive_output_bits)
        primitive_matrix(primitive_output_bits(tap_index)+1, ...
                         primitive_raw_bits(tap_index)+1) = ...
            ~primitive_matrix(primitive_output_bits(tap_index)+1, ...
                              primitive_raw_bits(tap_index)+1);
    end
end

%% Select nonlinear bits near D_(K-1), the paper's longest anti-diagonal.
longest_col = find(actual_ells == K-1, 1);
if isempty(longest_col)
    error('The paper window does not contain D_(K-1).');
end
longest_bit = K - longest_col;
chi_low = max(0, min(K-3, longest_bit-1));
chi3_bits = [chi_low+2, chi_low+1, chi_low];

if strcmp(mode, 'chi')
    if mod(K,2) == 1
        chi_blocks = K;
    elseif mod(K/2,2) == 1
        chi_blocks = [K/2, K/2];
    else
        chi_blocks = [K/2-1, K/2+1];
    end
    if any(mod(chi_blocks,2) == 0) || sum(chi_blocks) ~= K
        error('Internal error: full-chi partition must contain odd blocks.');
    end
else
    chi_blocks = [];
end

%% Entity and output file.
if strcmp(mode, 'baseline')
    entity_name = sprintf('Ben_xormap_%d_baseline', K);
else
    entity_name = sprintf('Ben_xormap_%d_%s', K, mode);
end
filename = fullfile(output_dir, [entity_name '.vhd']);
fileID = fopen(filename, 'w');
if fileID == -1
    error('Failed to open %s for writing.', filename);
end
cleanup_file = onCleanup(@() fclose(fileID));

fprintf(fileID, '-- Auto-generated by Matlab/Genvhd_xormap.m\n');
fprintf(fileID, '-- K=%d, mode=%s, window D_%d..D_%d\n', ...
        K, mode, actual_ells(1), actual_ells(end));
fprintf(fileID, '-- Paper-prefix GF(2) rank: %d/%d; post-prefix repair taps: %d\n', ...
        prefix_rank, K, repair_count);
if strcmp(mode,'filter')
    fprintf(fileID, '-- Primitive characteristic polynomial: 0x%s\n', ...
            primitive_polynomial_hex);
    fprintf(fileID, '-- Extra primitive taps (output_bit <- raw_bit): %s\n', ...
            mat2str([primitive_output_bits(:),primitive_raw_bits(:)]));
end
fprintf(fileID, 'library ieee;\n');
fprintf(fileID, 'use ieee.std_logic_1164.all;\n\n');
if ismember(mode, {'nl_antidiag','nlmap','filter','nlctr'})
    fprintf(fileID, 'library unisim;\n');
    fprintf(fileID, 'use unisim.vcomponents.all;\n\n');
end

fprintf(fileID, 'entity %s is\n', entity_name);
fprintf(fileID, '  port (\n');
fprintf(fileID, '    clk  : in  std_logic;\n');
fprintf(fileID, '    rst  : in  std_logic;\n');
fprintf(fileID, '    load : in  std_logic;\n');
fprintf(fileID, '    en   : in  std_logic;\n');
fprintf(fileID, '    a    : in  std_logic_vector(%d downto 0);\n', K-1);
fprintf(fileID, '    s    : out std_logic_vector(%d downto 0)\n', K-1);
fprintf(fileID, '  );\n');
fprintf(fileID, 'end %s;\n\n', entity_name);

fprintf(fileID, 'architecture rtl of %s is\n', entity_name);
fprintf(fileID, '  signal x_reg    : std_logic_vector(%d downto 0) := (others => ''0'');\n', K-1);
fprintf(fileID, '  signal x_next   : std_logic_vector(%d downto 0);\n', K-1);
fprintf(fileID, '  signal x_ranked : std_logic_vector(%d downto 0);\n', K-1);
fprintf(fileID, '  signal x_post   : std_logic_vector(%d downto 0);\n', K-1);
if ismember(mode, {'nl_antidiag','nlmap','nlctr'})
    fprintf(fileID, '  signal x_nl1    : std_logic_vector(%d downto 0);\n', K-1);
    fprintf(fileID, '  signal x_nl2    : std_logic_vector(%d downto 0);\n', K-1);
end
if strcmp(mode, 'nlctr')
    fprintf(fileID, ['  signal counter_reg  : std_logic_vector(%d downto 0) := ' ...
        '(0 => ''1'', others => ''0'');\n'], counter_width-1);
    fprintf(fileID, '  signal counter_next : std_logic_vector(%d downto 0);\n', counter_width-1);
    fprintf(fileID, '  signal counter_fb   : std_logic;\n');
end
if strcmp(mode, 'filter')
    fprintf(fileID, '  signal filter_value : std_logic_vector(%d downto 0);\n', K-1);
    fprintf(fileID, '  signal filter_reg   : std_logic_vector(%d downto 0) := (others => ''0'');\n', K-1);
end
for n = 1:numel(pair_keys)
    fprintf(fileID, '  signal pair_%s : std_logic;\n', pair_keys{n});
end
fprintf(fileID, 'begin\n\n');

fprintf(fileID, '  -- BEGIN IMMUTABLE PAPER ANTI-DIAGONAL PREFIX\n');
fprintf(fileID, '  -- Mirrored cross-complement pairs b_r xor b_c.\n');
for n = 1:numel(pair_values)
    v = pair_values{n};
    fprintf(fileID, '  pair_%s <= x_reg(%d) xor x_reg(%d);\n', ...
            pair_keys{n}, v(1)-1, v(2)-1);
end
fprintf(fileID, '\n  -- Equation (4): p_l = q_l mod 2 for every selected D_l.\n');
for col = 1:K
    output_bit = K-col;
    fprintf(fileID, '  x_next(%d) <= %s; -- D_%d\n', ...
            output_bit, strjoin(col_terms{col}, ' xor '), actual_ells(col));
end
fprintf(fileID, '  -- END IMMUTABLE PAPER ANTI-DIAGONAL PREFIX\n\n');

%% Sparse, minimum rank completion after the paper-defined boundary.
for bit = 0:K-1
    taps = repair_raw_bits(repair_output_bits == bit);
    if strcmp(mode, 'baseline') || isempty(taps)
        fprintf(fileID, '  x_ranked(%d) <= x_next(%d);\n', bit, bit);
    else
        expr = sprintf('x_next(%d)', bit);
        for tap = taps
            expr = sprintf('%s xor x_reg(%d)', expr, tap);              %#ok<AGROW>
        end
        fprintf(fileID, '  x_ranked(%d) <= %s; -- rank repair\n', ...
                bit, expr);
    end
end
fprintf(fileID, '\n');

%% Nonlinear layer.  Each option is a bijection of x_ranked.
switch mode
    case {'baseline', 'ranked_linear'}
        for bit = 0:K-1
            fprintf(fileID, '  x_post(%d) <= x_ranked(%d);\n', bit, bit);
        end

    case 'shear'
        target = chi3_bits(2);
        control1 = chi3_bits(1);
        control2 = chi3_bits(3);
        for bit = 0:K-1
            if bit == target
                fprintf(fileID, ['  x_post(%d) <= x_ranked(%d) xor ' ...
                    '(x_ranked(%d) and x_ranked(%d)); -- quadratic shear\n'], ...
                    bit, bit, control1, control2);
            else
                fprintf(fileID, '  x_post(%d) <= x_ranked(%d);\n', bit, bit);
            end
        end

    case 'chi3'
        for bit = 0:K-1
            pos = find(chi3_bits == bit, 1);
            if isempty(pos)
                fprintf(fileID, '  x_post(%d) <= x_ranked(%d);\n', bit, bit);
            else
                b0 = chi3_bits(pos);
                b1 = chi3_bits(mod(pos,3)+1);
                b2 = chi3_bits(mod(pos+1,3)+1);
                fprintf(fileID, ['  x_post(%d) <= x_ranked(%d) xor ' ...
                    '((not x_ranked(%d)) and x_ranked(%d)); -- chi3\n'], ...
                    b0, b0, b1, b2);
            end
        end

    case 'chi'
        block_start = K-1;
        chi_map = zeros(K, 3);
        for block = chi_blocks
            indices = block_start:-1:(block_start-block+1);
            for pos = 1:block
                chi_map(indices(pos)+1,:) = [indices(pos), ...
                    indices(mod(pos,block)+1), indices(mod(pos+1,block)+1)];
            end
            block_start = block_start-block;
        end
        for bit = 0:K-1
            b = chi_map(bit+1,:);
            fprintf(fileID, ['  x_post(%d) <= x_ranked(%d) xor ' ...
                '((not x_ranked(%d)) and x_ranked(%d)); -- blockwise chi\n'], ...
                b(1), b(1), b(2), b(3));
        end

    case 'nl_antidiag'
        fprintf(fileID, ['  -- Early pkg proposal: two triangular t=1 ' ...
            'quadratic permutation layers.\n']);
        emit_triangular_luts_local(fileID, K, 1, tri_t1_lut_init);
        fprintf(fileID, '\n  x_post <= x_nl2;\n');

    case 'nlmap'
        fprintf(fileID, ['  -- Ben_nlmap proposal: two triangular t=2 ' ...
            'quadratic permutation layers.\n']);
        emit_triangular_luts_local(fileID, K, 2, tri_t2_lut_init);
        fprintf(fileID, '\n  x_post <= x_nl2;\n');

    case 'filter'
        fprintf(fileID, ['  -- Primitive linear state transition; extra taps ' ...
            'are beyond minimum rank completion.\n']);
        for bit = 0:K-1
            taps = primitive_raw_bits(primitive_output_bits == bit);
            expr = sprintf('x_ranked(%d)', bit);
            for tap = taps
                expr = sprintf('%s xor x_reg(%d)', expr, tap);          %#ok<AGROW>
            end
            fprintf(fileID, '  x_post(%d) <= %s;\n', bit, expr);
        end
        fprintf(fileID, ['\n  -- Registered feed-forward t=2 nonlinear ' ...
            'filter; it does not affect the state recursion.\n']);
        for bit = 0:K-1
            if bit <= K-5
                controls = bit+(1:4);
                fprintf(fileID, '  filter_lut_%d : LUT5\n', bit);
                fprintf(fileID, '    generic map (INIT => X"%s")\n', tri_t2_lut_init);
                fprintf(fileID, ['    port map (O => filter_value(%d), I0 => x_reg(%d), ' ...
                    'I1 => x_reg(%d), I2 => x_reg(%d), I3 => x_reg(%d), ' ...
                    'I4 => x_reg(%d));\n'], bit, bit, controls);
            else
                fprintf(fileID, '  filter_value(%d) <= x_reg(%d);\n', bit, bit);
            end
        end

    case 'nlctr'
        fprintf(fileID, ['  -- Two strict triangular permutations using the ' ...
            'five-input degree-4 function.\n']);
        fprintf(fileID, ['  -- Each assignment depends on at most six inputs ' ...
            'and maps to one LUT6.\n']);
        for bit = 0:K-1
            if bit <= K-6
                controls = bit+(1:5);
                fprintf(fileID, '  nl1_lut_%d : LUT6\n', bit);
                fprintf(fileID, '    generic map (INIT => X"%s")\n', f5_lut_init);
                fprintf(fileID, ['    port map (O => x_nl1(%d), I0 => x_ranked(%d), ' ...
                    'I1 => x_ranked(%d), I2 => x_ranked(%d), I3 => x_ranked(%d), ' ...
                    'I4 => x_ranked(%d), I5 => x_ranked(%d));\n'], ...
                    bit, bit, controls);
            else
                fprintf(fileID, '  x_nl1(%d) <= x_ranked(%d);\n', bit, bit);
            end
        end
        fprintf(fileID, '\n');
        for bit = 0:K-1
            if bit >= 5
                controls = bit-(1:5);
                fprintf(fileID, '  nl2_lut_%d : LUT6\n', bit);
                fprintf(fileID, '    generic map (INIT => X"%s")\n', f5_lut_init);
                fprintf(fileID, ['    port map (O => x_nl2(%d), I0 => x_nl1(%d), ' ...
                    'I1 => x_nl1(%d), I2 => x_nl1(%d), I3 => x_nl1(%d), ' ...
                    'I4 => x_nl1(%d), I5 => x_nl1(%d));\n'], ...
                    bit, bit, controls);
            else
                fprintf(fileID, '  x_nl2(%d) <= x_nl1(%d);\n', bit, bit);
            end
        end
        fprintf(fileID, '\n  -- Primitive-LFSR period anchor and state injection.\n');
        feedback_terms = cell(1, numel(counter_taps));
        for tap_index = 1:numel(counter_taps)
            feedback_terms{tap_index} = sprintf('counter_reg(%d)', ...
                                                counter_taps(tap_index)-1);
        end
        fprintf(fileID, '  counter_fb <= %s;\n', strjoin(feedback_terms, ' xor '));
        fprintf(fileID, '  counter_next <= counter_reg(%d downto 0) & counter_fb;\n', ...
                counter_width-2);
        for bit = 0:K-1
            if bit < counter_width
                fprintf(fileID, '  x_post(%d) <= x_nl2(%d) xor counter_reg(%d);\n', ...
                        bit, bit, bit);
            else
                fprintf(fileID, '  x_post(%d) <= x_nl2(%d);\n', bit, bit);
            end
        end
end

fprintf(fileID, '\n  process(clk)\n');
fprintf(fileID, '  begin\n');
fprintf(fileID, '    if rising_edge(clk) then\n');
fprintf(fileID, '      if rst = ''1'' then\n');
if ismember(mode, {'nl_antidiag','nlmap','filter'})
    fprintf(fileID, '        x_reg <= (0 => ''1'', others => ''0'');\n');
else
    fprintf(fileID, '        x_reg <= (others => ''0'');\n');
end
if strcmp(mode, 'nlctr')
    fprintf(fileID, '        counter_reg <= (0 => ''1'', others => ''0'');\n');
end
if strcmp(mode, 'filter')
    fprintf(fileID, '        filter_reg <= (others => ''0'');\n');
end
fprintf(fileID, '      elsif load = ''1'' then\n');
fprintf(fileID, '        x_reg <= a;\n');
if strcmp(mode, 'nlctr')
    fprintf(fileID, '        counter_reg <= (0 => ''1'', others => ''0'');\n');
end
if strcmp(mode, 'filter')
    fprintf(fileID, '        filter_reg <= filter_value;\n');
end
fprintf(fileID, '      elsif en = ''1'' then\n');
fprintf(fileID, '        x_reg <= x_post;\n');
if strcmp(mode, 'nlctr')
    fprintf(fileID, '        counter_reg <= counter_next;\n');
end
if strcmp(mode, 'filter')
    fprintf(fileID, '        filter_reg <= filter_value;\n');
end
fprintf(fileID, '      end if;\n');
fprintf(fileID, '    end if;\n');
fprintf(fileID, '  end process;\n\n');
if strcmp(mode, 'filter')
    fprintf(fileID, '  s <= filter_reg;\n');
else
    fprintf(fileID, '  s <= x_reg;\n');
end
fprintf(fileID, 'end rtl;\n');

clear cleanup_file;

% Export generation metadata to the calling workspace.
xormap_info = struct();
xormap_info.K = K;
xormap_info.mode = mode;
xormap_info.entity = entity_name;
xormap_info.filename = filename;
xormap_info.window_ells = actual_ells;
xormap_info.paper_prefix_rank = prefix_rank;
xormap_info.paper_prefix_matrix = A;
xormap_info.ranked_matrix = A_ranked;
xormap_info.repair_output_bits = repair_output_bits;
xormap_info.repair_raw_bits = repair_raw_bits;
xormap_info.chi3_bits = chi3_bits;
xormap_info.chi_blocks = chi_blocks;
xormap_info.counter_width = counter_width;
xormap_info.counter_taps = counter_taps;
xormap_info.f5_anf_masks = f5_anf_masks;
xormap_info.f5_lut_init = f5_lut_init;
xormap_info.primitive_matrix = primitive_matrix;
xormap_info.primitive_output_bits = primitive_output_bits;
xormap_info.primitive_raw_bits = primitive_raw_bits;
xormap_info.primitive_trials = primitive_trials;
xormap_info.primitive_polynomial_hex = primitive_polynomial_hex;

fprintf(['Generated %s\n  paper window: D_%d..D_%d\n' ...
         '  prefix rank: %d/%d; minimum repair taps: %d\n'], ...
        filename, actual_ells(1), actual_ells(end), ...
        prefix_rank, K, repair_count);
if repair_count > 0
    fprintf('  repairs (output_bit <- raw_bit): %s\n', ...
            mat2str([repair_output_bits(:), repair_raw_bits(:)]));
end
if strcmp(mode, 'chi3') || strcmp(mode, 'shear')
    fprintf('  central nonlinear bits: %s\n', mat2str(chi3_bits));
elseif strcmp(mode, 'chi')
    fprintf('  full-chi odd blocks: %s\n', mat2str(chi_blocks));
elseif strcmp(mode, 'nlctr')
    fprintf('  nonlinear counter: two degree-4 layers, m=%d, period >= 2^%d-1\n', ...
            counter_width, counter_width);
elseif strcmp(mode, 'nl_antidiag')
    fprintf('  nonlinear feedback: two triangular t=1 layers\n');
elseif strcmp(mode, 'nlmap')
    fprintf('  nonlinear feedback: two triangular t=2 layers\n');
elseif strcmp(mode, 'filter')
    fprintf('  primitive completion: %d additional tap(s), found in %d trial(s)\n', ...
            numel(primitive_output_bits), primitive_trials);
end

%% Local GF(2) helpers.
function r = gf2rank_local(B)
    [~, pivots] = gf2rref_local(B);
    r = numel(pivots);
end

function [B, pivots] = gf2rref_local(B)
    B = logical(B);
    [nr, nc] = size(B);
    pivots = [];
    row = 1;
    for col = 1:nc
        pivot_offset = find(B(row:nr,col), 1);
        if isempty(pivot_offset), continue; end
        pivot = pivot_offset + row - 1;
        if pivot ~= row
            B([row pivot],:) = B([pivot row],:);
        end
        other_rows = find(B(:,col));
        other_rows(other_rows == row) = [];
        if ~isempty(other_rows)
            B(other_rows,:) = xor(B(other_rows,:), B(row,:));
        end
        pivots(end+1) = col;                                      %#ok<AGROW>
        row = row+1;
        if row > nr, break; end
    end
end

function [B, output_bits, raw_bits] = gf2_complete_local(A)
    % Add the minimum K-rank(A) individual raw-bit taps.  For B+e_i e_j^T,
    % rank increases by one when e_i is outside col(B) and e_j is outside
    % row(B).  Nonpivot columns of RREF(B') and RREF(B) provide such i,j.
    B = logical(A);
    Klocal = size(B,1);
    output_bits = [];
    raw_bits = [];
    while gf2rank_local(B) < Klocal
        [~, rowspace_pivots] = gf2rref_local(B);
        [~, colspace_pivots] = gf2rref_local(B.');
        raw = find(~ismember(1:Klocal, rowspace_pivots), 1);
        output = find(~ismember(1:Klocal, colspace_pivots), 1);
        previous_rank = numel(rowspace_pivots);
        B(output,raw) = ~B(output,raw);
        if gf2rank_local(B) ~= previous_rank+1
            error('Internal error: GF(2) rank-one completion failed.');
        end
        output_bits(end+1) = output-1;                             %#ok<AGROW>
        raw_bits(end+1) = raw-1;                                  %#ok<AGROW>
    end
end

function emit_triangular_luts_local(fileID, K, pair_count, lut_init)
    % Emit ascending then descending strict triangular layers.  I0 is the
    % carried bit; subsequent LUT inputs are disjoint AND-pair controls.
    input_count = 1 + 2*pair_count;
    primitive = sprintf('LUT%d', input_count);
    for layer = 1:2
        if layer == 1
            source = 'x_ranked'; destination = 'x_nl1';
        else
            source = 'x_nl1'; destination = 'x_nl2';
        end
        fprintf(fileID, '\n  -- triangular layer %d\n', layer);
        for bit = 0:K-1
            if layer == 1
                active = bit <= K-1-2*pair_count;
                controls = bit+(1:2*pair_count);
            else
                active = bit >= 2*pair_count;
                controls = bit-(1:2*pair_count);
            end
            if ~active
                fprintf(fileID, '  %s(%d) <= %s(%d);\n', ...
                        destination, bit, source, bit);
                continue
            end
            fprintf(fileID, '  tri_l%d_b%d : %s\n', layer, bit, primitive);
            fprintf(fileID, '    generic map (INIT => X"%s")\n', lut_init);
            fprintf(fileID, '    port map (O => %s(%d), I0 => %s(%d)', ...
                    destination, bit, source, bit);
            for input_index = 1:2*pair_count
                fprintf(fileID, ', I%d => %s(%d)', input_index, source, ...
                        controls(input_index));
            end
            fprintf(fileID, ');\n');
        end
    end
end

function [B, output_bits, raw_bits, found_trial] = ...
        gf2_primitive_complete_local(A, K)
    % Reproducible sparse search from pkg/matlab/Ben_filtergen.m.  The
    % factor exponents are supplied by pkg/matlab/primitivity_data.m.
    exponent_strings = primitivity_data(K);
    rng(1, 'twister');
    B = logical(A);
    output_bits = [];
    raw_bits = [];
    found_trial = 0;
    for trial = 1:20000
        candidate = B;
        additions = zeros(0,2);
        addition_count = 1 + (mod(trial,3)==0) + (mod(trial,7)==0);
        for addition = 1:addition_count
            output = randi(K);
            raw = randi(K);
            candidate(output,raw) = ~candidate(output,raw);
            additions(end+1,:) = [output raw];                     %#ok<AGROW>
        end
        polynomial = charpoly_gf2_local(candidate, K);
        if isempty(polynomial) || numel(polynomial)-1 ~= K
            continue
        end
        if is_primitive_gf2_local(polynomial, exponent_strings)
            B = candidate;
            output_bits = additions(:,1).'-1;
            raw_bits = additions(:,2).'-1;
            found_trial = trial;
            return
        end
    end
    error('No primitive completion found for K=%d in 20000 trials.', K);
end

function polynomial = charpoly_gf2_local(A, K)
    polynomial = [];
    for attempt = 1:15
        vector = rand(1,K) > 0.5;
        if ~any(vector), vector(1) = true; end
        krylov = false(K+1,K);
        krylov(1,:) = vector;
        for index = 2:K+1
            krylov(index,:) = mod(double(krylov(index-1,:))*double(A.'),2) > 0;
        end
        basis = false(0,K);
        combinations = false(0,K+1);
        dependency = [];
        for index = 1:K+1
            current = krylov(index,:);
            combination = false(1,K+1);
            combination(index) = true;
            for row = 1:size(basis,1)
                pivot = find(basis(row,:),1);
                if ~isempty(pivot) && current(pivot)
                    current = xor(current,basis(row,:));
                    combination = xor(combination,combinations(row,:));
                end
            end
            if ~any(current)
                dependency = combination;
                break
            end
            basis(end+1,:) = current;                               %#ok<AGROW>
            combinations(end+1,:) = combination;                    %#ok<AGROW>
            pivots = zeros(1,size(basis,1));
            for row = 1:size(basis,1), pivots(row) = find(basis(row,:),1); end
            [~, order] = sort(pivots);
            basis = basis(order,:);
            combinations = combinations(order,:);
        end
        if ~isempty(dependency)
            degree = find(dependency,1,'last');
            if degree == K+1
                polynomial = double(dependency(1:K+1));
                return
            end
        end
    end
end

function tf = is_primitive_gf2_local(polynomial, exponent_strings)
    if ~is_irreducible_gf2_local(polynomial)
        tf = false;
        return
    end
    x = [0 1];
    for exponent = 1:numel(exponent_strings)
        if isequal(ppow_gf2_local(x, exponent_strings{exponent}, polynomial), 1)
            tf = false;
            return
        end
    end
    tf = true;
end

function tf = is_irreducible_gf2_local(polynomial)
    K = numel(polynomial)-1;
    x = [0 1];
    value = x;
    for index = 1:K-1
        value = pmod_gf2_local(pmul_gf2_local(value,value), polynomial);
        divisor = pgcd_gf2_local(padd_gf2_local(value,x), polynomial);
        if numel(divisor)-1 > 0
            tf = false;
            return
        end
    end
    value = pmod_gf2_local(pmul_gf2_local(value,value), polynomial);
    tf = isequal(ptrim_gf2_local(value), ptrim_gf2_local(x));
end

function result = pmul_gf2_local(a,b)
    result = ptrim_gf2_local(mod(conv(a,b),2));
end

function result = padd_gf2_local(a,b)
    count = max(numel(a),numel(b));
    a(end+1:count) = 0;
    b(end+1:count) = 0;
    result = ptrim_gf2_local(mod(a+b,2));
end

function polynomial = ptrim_gf2_local(polynomial)
    last = find(polynomial,1,'last');
    if isempty(last), polynomial = 0; else, polynomial = polynomial(1:last); end
end

function remainder = pmod_gf2_local(dividend, modulus)
    dividend = ptrim_gf2_local(dividend);
    modulus = ptrim_gf2_local(modulus);
    modulus_degree = numel(modulus)-1;
    while numel(dividend)-1 >= modulus_degree && any(dividend)
        shift = numel(dividend)-1-modulus_degree;
        term = [zeros(1,shift) modulus];
        term(end+1:numel(dividend)) = 0;
        dividend = ptrim_gf2_local(mod(dividend+term(1:numel(dividend)),2));
    end
    remainder = dividend;
end

function divisor = pgcd_gf2_local(a,b)
    a = ptrim_gf2_local(a);
    b = ptrim_gf2_local(b);
    while any(a)
        next = pmod_gf2_local(b,a);
        b = a;
        a = ptrim_gf2_local(next);
    end
    divisor = b;
end

function result = ppow_gf2_local(base, exponent_bits, modulus)
    result = 1;
    for index = 1:numel(exponent_bits)
        result = pmod_gf2_local(pmul_gf2_local(result,result),modulus);
        if exponent_bits(index) == '1'
            result = pmod_gf2_local(pmul_gf2_local(result,base),modulus);
        end
    end
    result = ptrim_gf2_local(result);
end
