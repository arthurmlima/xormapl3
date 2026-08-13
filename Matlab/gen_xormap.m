%% =====================================================================
%  XORmap VHDL generator  --  s_l = q_l mod 2^m
%
%  m = 1  reproduces the original design (pure parity, GF(2)-linear).
%  m = 2  switches on e_2  -> algebraic degree 2.
%  m = 3  switches on e_4  -> algebraic degree 4.
%
%  Requires (unchanged, your own functions):  demo_chunks, extract_3section
% =====================================================================

clear all;                                                          %#ok<CLALL>
clc;

%% ---------------- parameters ----------------
K = 32;          % bit width
l = 0;           % passed through to extract_3section
m = 2;           % bits kept per anti-diagonal

%% ---------------- build the anti-diagonal array ----------------
[a] = demo_chunks(K);
a(:,1) = [];

[M, m1, m2] = extract_3section(a, K, l);                            %#ok<ASGLU>

a = fliplr(a);                                                      %#ok<NASGU>
M = fliplr(M);

[R, C] = size(M);

%% ---------------- window selection ----------------
% ceil(K/m) anti-diagonals give K output bits (m bits each).
% Centred on the LONGEST anti-diagonal, i.e. the column with most terms.
nColsNeeded = ceil(K/m);

counts    = sum(~cellfun(@isempty, M), 1);
[~, cmax] = max(counts);
Lw        = floor((nColsNeeded-1)/2);
cols      = cmax-Lw : cmax-Lw+nColsNeeded-1;

if cols(1) < 1 || cols(end) > C
    error(['Window [%d..%d] falls outside M (1..%d). ' ...
           'K too small, or cmax=%d is not where you expect.'], ...
           cols(1), cols(end), C, cmax);
end

fprintf('K=%d  m=%d  ->  %d anti-diagonals, cols %d..%d (centre %d)\n', ...
        K, m, nColsNeeded, cols(1), cols(end), cmax);

%% ---------------- build declarations and body ----------------
pairDecls = {};  pairBody = {};
treeDecls = {};  treeBody = {};
qname     = cell(1, numel(cols));
tmpid     = 0;

for kk = 1:numel(cols)
    i = cols(kk);

    % --- this column's pair terms  (b_x xor b_y) ---
    terms = {};
    for j = 1:R
        v = M{j,i};
        if isempty(v), break; end            % column ends at first blank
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

    if m == 1
        % ---- plain XOR reduction, one signal, no arithmetic ----
        tmpid = tmpid + 1;
        nm = sprintf('w%d', tmpid);
        treeDecls{end+1} = sprintf('  signal %s : std_logic;', nm);              %#ok<SAGROW>
        expr = strjoin(terms, ' xor ');
        treeBody{end+1}  = sprintf('  %s <= %s;', nm, expr);                     %#ok<SAGROW>
        qname{kk} = nm;
    else
        % ---- level 0: widen each 1-bit term to m bits ----
        lvl = cell(1, numel(terms));
        for t = 1:numel(terms)
            tmpid = tmpid + 1;
            nm = sprintf('w%d', tmpid);
            treeDecls{end+1} = sprintf('  signal %s : unsigned(%d downto 0);', nm, m-1); %#ok<SAGROW>
            treeBody{end+1}  = sprintf('  %s <= "%s" & %s;', ...
                                        nm, repmat('0',1,m-1), terms{t});        %#ok<SAGROW>
            lvl{t} = nm;
        end

        % ---- balanced binary tree of m-bit adds ----
        % numeric_std: unsigned(m-1..0) + unsigned(m-1..0) -> m bits, WRAPS.
        % The wrap is the mod 2^m; no carry-out signal ever exists, so
        % nothing propagates between anti-diagonals.
        while numel(lvl) > 1
            nxt = {};
            for t = 1:2:numel(lvl)
                if t == numel(lvl)
                    nxt{end+1} = lvl{t};                                         %#ok<SAGROW>
                else
                    tmpid = tmpid + 1;
                    nm = sprintf('w%d', tmpid);
                    treeDecls{end+1} = sprintf('  signal %s : unsigned(%d downto 0);', nm, m-1); %#ok<SAGROW>
                    treeBody{end+1}  = sprintf('  %s <= %s + %s;', nm, lvl{t}, lvl{t+1});        %#ok<SAGROW>
                    nxt{end+1} = nm;                                             %#ok<SAGROW>
                end
            end
            lvl = nxt;
        end
        qname{kk} = lvl{1};              % = q_l mod 2^m
    end
end

%% ---------------- assemble x_next ----------------
% First column of the window drives the MSB end, matching the original
% x_next(K-Colum_indx) convention with Colum_indx running K..1.
outBody = {};
bit = K-1;
for kk = 1:numel(qname)
    if m == 1
        outBody{end+1} = sprintf('  x_next(%d) <= %s;', bit, qname{kk});         %#ok<SAGROW>
        bit = bit - 1;
    else
        for b = m-1:-1:0
            if bit < 0, break; end
            outBody{end+1} = sprintf('  x_next(%d) <= %s(%d);', bit, qname{kk}, b); %#ok<SAGROW>
            bit = bit - 1;
        end
    end
    if bit < 0, break; end
end
if bit >= 0
    error('Only %d of %d output bits driven - widen the window.', K-1-bit, K);
end

% a pair can appear in more than one column; declare and drive it once
pairDecls = unique(pairDecls, 'stable');
pairBody  = unique(pairBody,  'stable');

%% ---------------- write the VHDL ----------------
entname  = sprintf('Ben_xormap_%d_m%d', K, m);
filename = sprintf('%s.vhd', entname);

fileID = fopen(filename, 'w');
if fileID == -1
    error('Failed to open %s for writing.', filename);
end

fprintf(fileID, 'library ieee;\n');
fprintf(fileID, 'use ieee.std_logic_1164.all;\n');
if m > 1
    fprintf(fileID, 'use ieee.numeric_std.all;\n');
end
fprintf(fileID, '\n');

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
for n = 1:numel(treeDecls), fprintf(fileID, '%s\n', treeDecls{n}); end
fprintf(fileID, '\n');

fprintf(fileID, 'begin\n\n');

fprintf(fileID, '  -- anti-diagonal pair terms\n');
for n = 1:numel(pairBody), fprintf(fileID, '%s\n', pairBody{n}); end
fprintf(fileID, '\n');

if m == 1
    fprintf(fileID, '  -- parity of each anti-diagonal\n');
else
    fprintf(fileID, '  -- q_l mod 2^%d per anti-diagonal (wrap = mod, no carry out)\n', m);
end
for n = 1:numel(treeBody), fprintf(fileID, '%s\n', treeBody{n}); end
fprintf(fileID, '\n');

fprintf(fileID, '  -- output word\n');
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

fprintf('wrote %s  (%d pair signals, %d tree signals)\n', ...
        filename, numel(pairDecls), numel(treeDecls));

%% ---------------- reference model ----------------
% Bit-exact software twin of the generated RTL. Use it to check m=1
% against your current design, then to measure what m=2,3 buy you.

b = double(rand(1,K) > 0.5);          % random seed
N = 4096;                             % words to generate
stream = zeros(N, K);
for n = 1:N
    b = xormap_step(b, M, cols, m, K);
    stream(n,:) = b;
end
bits = reshape(stream.', 1, []);      %#ok<NASGU>  % concatenated bitstream

function y = xormap_step(b, M, cols, m, K)
    y   = zeros(1, K);
    bit = K;                          % MATLAB index; y(1) is the MSB
    for kk = 1:numel(cols)
        i = cols(kk);
        q = 0;
        for j = 1:size(M,1)
            v = M{j,i};
            if isempty(v), break; end
            q = q + xor(b(v(1)), b(v(2)));
        end
        q = mod(q, 2^m);
        for bb = m-1:-1:0
            if bit < 1, break; end
            y(bit) = bitget(q, bb+1);
            bit = bit - 1;
        end
        if bit < 1, break; end
    end
end
