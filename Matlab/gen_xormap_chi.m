%% =====================================================================
%  XORmap VHDL generator  --  SPARSE NONLINEAR VARIANT
%
%  Layer 1 : anti-diagonal parities p_l = q_l mod 2   (unchanged; this is
%            the cheap prefix-XOR network that gives you ~1.8 LUT/output)
%  Layer 2 : chi, applied blockwise
%                y_i = p_i XOR ( (NOT p_{i+1}) AND p_{i+2} )
%            one LUT and one gate level per output bit.
%
%  Why chi and not an ad-hoc AND tap pattern: chi is a bijection on
%  ODD-length blocks (Daemen; the Keccak S-box), algebraic degree 2,
%  and its inverse and propagation properties are documented. An
%  arbitrary y_i = p_i XOR (p_a AND p_b) is generally NOT invertible,
%  which costs you period. K is even here, so the state is split into
%  two odd blocks and chi is applied to each independently.
%
%  Requires (unchanged, your own functions): demo_chunks, extract_3section
% =====================================================================

clear all;                                                          %#ok<CLALL>
clc;

%% ---------------- parameters ----------------
K = 32;                 % bit width
l = 0;                  % passed through to extract_3section
break_symmetry = true;  % see note at Layer 2b below

%% ---------------- build the anti-diagonal array ----------------
[a] = demo_chunks(K);
a(:,1) = [];

[M, m1, m2] = extract_3section(a, K, l);                            %#ok<ASGLU>

a = fliplr(a);                                                      %#ok<NASGU>
M = fliplr(M);

[R, C] = size(M);

%% ---------------- window: K anti-diagonals, centred on the longest ----
counts    = sum(~cellfun(@isempty, M), 1);
[~, cmax] = max(counts);
Lw        = floor((K-1)/2);
cols      = cmax-Lw : cmax-Lw+K-1;

if cols(1) < 1 || cols(end) > C
    error(['Window [%d..%d] outside M (1..%d). ' ...
           'Check that cmax=%d is the longest anti-diagonal.'], ...
           cols(1), cols(end), C, cmax);
end

%% ---------------- block split for chi (odd lengths) ----------------
if mod(K,2) == 1
    blocks = K;
elseif mod(K/2,2) == 1
    blocks = [K/2, K/2];              % both halves already odd
else
    blocks = [K/2-1, K/2+1];          % nudge to odd
end
if any(mod(blocks,2) == 0)
    error('Block split produced an even length - chi would not be invertible.');
end

fprintf('K=%d  cols %d..%d (centre %d)  chi blocks: %s\n', ...
        K, cols(1), cols(end), cmax, mat2str(blocks));

%% ---------------- Layer 1: pair terms and anti-diagonal parities ----
pairDecls = {};  pairBody = {};
pDecls    = {};  pBody    = {};

for kk = 1:numel(cols)
    i = cols(kk);

    terms = {};
    for j = 1:R
        v = M{j,i};
        if isempty(v), break; end
        if numel(v) ~= 2
            error('M{%d,%d} must be a 1x2 pair.', j, i);
        end
        nm = sprintf('s_%d_%d', v(1), v(2));
        pairDecls{end+1} = sprintf('  signal %s : std_logic;', nm);              %#ok<SAGROW>
        pairBody{end+1}  = sprintf('  %s <= x_reg(%d) xor x_reg(%d);', ...
                                    nm, v(1)-1, v(2)-1);                         %#ok<SAGROW>
        terms{end+1} = nm;                                                       %#ok<SAGROW>
    end
    if isempty(terms)
        error('Column %d is empty - window is off the array.', i);
    end

    % p index: first window column -> MSB, matching x_next(K-Colum_indx)
    pidx = K - kk;
    pDecls{end+1} = sprintf('  signal p_%d : std_logic;', pidx);                 %#ok<SAGROW>
    pBody{end+1}  = sprintf('  p_%d <= %s;', pidx, strjoin(terms, ' xor '));     %#ok<SAGROW>
end

pairDecls = unique(pairDecls, 'stable');
pairBody  = unique(pairBody,  'stable');

%% ---------------- Layer 2: chi, blockwise ----------------
% Global bit indices, MSB first: block 1 takes K-1 .. K-blocks(1), etc.
outBody = {};
gstart  = K-1;
chiTaps = zeros(K,3);      % [i, i+1, i+2] in global indices, for the model

for bidx = 1:numel(blocks)
    n   = blocks(bidx);
    idx = gstart : -1 : gstart-n+1;     % this block's global indices

    for t = 1:n
        i0 = idx(t);
        i1 = idx(mod(t,   n) + 1);      % +1 within block, wrapping
        i2 = idx(mod(t+1, n) + 1);      % +2 within block, wrapping
        outBody{end+1} = sprintf('  x_next(%d) <= p_%d xor ((not p_%d) and p_%d);', ...
                                  i0, i0, i1, i2);                               %#ok<SAGROW>
        chiTaps(K-i0, :) = [i0, i1, i2];
    end
    gstart = gstart - n;
end

%% ---------------- Layer 2b: optional symmetry break ----------------
% Every p_l is a XOR of pairs (b_r xor b_c), so p(b) = p(bar b) exactly.
% The state map is therefore 2-to-1 no matter how good Layer 2 is. That
% fold is inherited from the symmetry of x(1-x) about 1/2, so it is not a
% defect of the reduction -- but it halves the reachable space and it is
% removable for one LUT by injecting one raw, unpaired state bit.
if break_symmetry
    outBody{1} = sprintf('%s\n  -- symmetry break: raw b_1 injected', ...
                          strrep(outBody{1}, ';', ' xor x_reg(0);'));
end

%% ---------------- write the VHDL ----------------
if break_symmetry
    entname = sprintf('Ben_xormap_chi_%d_sym', K);
else
    entname = sprintf('Ben_xormap_chi_%d', K);
end
filename = sprintf('%s.vhd', entname);

fileID = fopen(filename, 'w');
if fileID == -1
    error('Failed to open %s for writing.', filename);
end

fprintf(fileID, 'library ieee;\n');
fprintf(fileID, 'use ieee.std_logic_1164.all;\n\n');

fprintf(fileID, 'entity %s is\n', entname);
fprintf(fileID, '  port (\n');
fprintf(fileID, '    clk  : in  std_logic;\n');
fprintf(fileID, '    rst  : in  std_logic;\n');
fprintf(fileID, '    load : in  std_logic;\n');
fprintf(fileID, '    en   : in  std_logic;\n');
fprintf(fileID, '    a    : in  std_logic_vector(%d downto 0);\n', K-1);
fprintf(fileID, '    s    : out std_logic_vector(%d downto 0)\n',  K-1);
fprintf(fileID, '  );\n');
fprintf(fileID, 'end %s;\n\n', entname);

fprintf(fileID, 'architecture rtl of %s is\n', entname);
fprintf(fileID, '  signal x_reg  : std_logic_vector(%d downto 0) := (others => ''0'');\n', K-1);
fprintf(fileID, '  signal x_next : std_logic_vector(%d downto 0);\n\n', K-1);

for n = 1:numel(pairDecls), fprintf(fileID, '%s\n', pairDecls{n}); end
fprintf(fileID, '\n');
for n = 1:numel(pDecls),    fprintf(fileID, '%s\n', pDecls{n});    end
fprintf(fileID, '\n');

fprintf(fileID, 'begin\n\n');

fprintf(fileID, '  -- Layer 1a: anti-diagonal pair terms\n');
for n = 1:numel(pairBody), fprintf(fileID, '%s\n', pairBody{n}); end
fprintf(fileID, '\n');

fprintf(fileID, '  -- Layer 1b: anti-diagonal parities (prefix-XOR network)\n');
for n = 1:numel(pBody), fprintf(fileID, '%s\n', pBody{n}); end
fprintf(fileID, '\n');

fprintf(fileID, '  -- Layer 2: chi, blockwise, degree 2, 1 LUT per bit\n');
for n = 1:numel(outBody), fprintf(fileID, '%s\n', outBody{n}); end
fprintf(fileID, '\n');

fprintf(fileID, '  process(clk)\n');
fprintf(fileID, '  begin\n');
fprintf(fileID, '    if rising_edge(clk) then\n');
fprintf(fileID, '      if rst = ''1'' then\n');
fprintf(fileID, '        x_reg <= (others => ''0'');\n');
fprintf(fileID, '      elsif load = ''1'' then\n');
fprintf(fileID, '        x_reg <= a;\n');
fprintf(fileID, '      elsif en = ''1'' then\n');
fprintf(fileID, '        x_reg <= x_next;\n');
fprintf(fileID, '      end if;\n');
fprintf(fileID, '    end if;\n');
fprintf(fileID, '  end process;\n\n');
fprintf(fileID, '  s <= x_reg;\n');
fprintf(fileID, 'end rtl;\n');

fclose(fileID);

fprintf('wrote %s  (%d pair signals, %d parity signals)\n', ...
        filename, numel(pairDecls), numel(pDecls));

%% ---------------- reference model + checks ----------------
% Bit-exact twin. y(1) is the MSB, i.e. x_next(K-1).

b      = double(rand(1,K) > 0.5);
N      = 4096;
stream = zeros(N, K);
for n = 1:N
    b = chimap_step(b, M, cols, chiTaps, K, break_symmetry);
    stream(n,:) = b;
end
bits = reshape(stream.', 1, []);                                    %#ok<NASGU>

% Checks worth running before Vivado:
%   1. Berlekamp-Massey on `bits`. Linear complexity must stop scaling
%      as O(K^2). This is THE test -- it is what m=1 fails.
%   2. Exhaustive image size at K=16 or 20: with break_symmetry=false
%      expect 2^(K-1) (the b/bar-b fold); with true, expect near 2^K.
%   3. Cycle and transient length from random seeds.
%   4. TestU01 BigCrush on `bits`, not just NIST 800-22.

function y = chimap_step(b, M, cols, chiTaps, K, break_symmetry)
    % Layer 1: parities, p(1) = p_{K-1} = MSB
    p = zeros(1, K);
    for kk = 1:numel(cols)
        i = cols(kk); q = 0;
        for j = 1:size(M,1)
            v = M{j,i};
            if isempty(v), break; end
            q = q + xor(b(v(1)), b(v(2)));
        end
        p(kk) = mod(q, 2);
    end

    % Layer 2: chi. chiTaps row t holds global indices [i0 i1 i2];
    % global index g maps to array position K-g.
    y = zeros(1, K);
    for t = 1:K
        g  = chiTaps(t,:);
        y(t) = xor( p(K-g(1)), and( 1-p(K-g(2)), p(K-g(3)) ) );
    end

    if break_symmetry
        y(1) = xor(y(1), b(K));      % b(K) is x_reg(0)
    end
end
