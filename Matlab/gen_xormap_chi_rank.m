%% =====================================================================
%  XORmap VHDL generator  --  rank-verified injection + chi
%
%  Layer 1 : p = A'b,  where A is the anti-diagonal parity matrix and
%            A' = A + e_j e_1^T injects one raw state bit into row j.
%            j is CHOSEN so that rank_GF2(A') = K, which is checked
%            exactly here rather than assumed.
%  Layer 2 : chi, blockwise, y_i = p_i XOR ((NOT p_{i+1}) AND p_{i+2}).
%            Bijective on odd blocks, degree 2, 1 LUT per output.
%
%  Composition of two bijections => the state map is a bijection, so the
%  generator has no transient and no state collapse. This is why the
%  injection goes BEFORE chi: bijectivity reduces to a rank computation
%  instead of an argument about chi's differential behaviour.
%
%  Requires (unchanged, your own functions): demo_chunks, extract_3section
% =====================================================================

clear all;                                                          %#ok<CLALL>
clc;

%% ---------------- parameters ----------------
K = 32;
l = 0;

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
    error('Window [%d..%d] outside M (1..%d), cmax=%d.', ...
           cols(1), cols(end), C, cmax);
end

%% ---------------- build A over GF(2) ----------------
% Row kk = parity of window column cols(kk).  Column r = state bit b_r,
% which is x_reg(r-1).  Rows are ordered MSB-first: row kk drives p_{K-kk}.
A = zeros(K, K);
colTerms = cell(1, K);

for kk = 1:numel(cols)
    i = cols(kk);
    terms = {};
    for j = 1:R
        v = M{j,i};
        if isempty(v), break; end
        if numel(v) ~= 2
            error('M{%d,%d} must be a 1x2 pair.', j, i);
        end
        A(kk, v(1)) = mod(A(kk, v(1)) + 1, 2);
        A(kk, v(2)) = mod(A(kk, v(2)) + 1, 2);
        terms{end+1} = sprintf('s_%d_%d', v(1), v(2));                           %#ok<SAGROW>
    end
    if isempty(terms)
        error('Column %d is empty - window is off the array.', i);
    end
    colTerms{kk} = terms;
end

rA = gf2rank(A);
fprintf('rank(A)  = %d of %d   (expect K-1: kernel is the all-ones vector)\n', rA, K);
fprintf('A*1 = 0 ? %d          (every row has even weight)\n', all(mod(sum(A,2),2)==0));

%% ---------------- choose the injection row j ----------------
% A' = A + e_j e_1^T  flips A(j,1), i.e. XORs raw b_1 into parity row j.
jInj = 0;
for j = 1:K
    Ap = A; Ap(j,1) = mod(Ap(j,1)+1, 2);
    if gf2rank(Ap) == K
        jInj = j; break;
    end
end
if jInj == 0
    error(['No single-bit injection into column 1 reaches full rank. ' ...
           'Try injecting a different state bit (change the 1 in e_1).']);
end
Ap = A; Ap(jInj,1) = mod(Ap(jInj,1)+1, 2);
fprintf('injection row j = %d  ->  rank(A'') = %d of %d  (bijective)\n', ...
        jInj, gf2rank(Ap), K);

%% ---------------- block split for chi (odd lengths) ----------------
if mod(K,2) == 1
    blocks = K;
elseif mod(K/2,2) == 1
    blocks = [K/2, K/2];
else
    blocks = [K/2-1, K/2+1];
end
if any(mod(blocks,2) == 0)
    error('Even block length - chi would not be invertible.');
end
fprintf('chi blocks: %s\n', mat2str(blocks));

%% ---------------- assemble VHDL text ----------------
pairDecls = {};  pairBody = {};
pDecls    = {};  pBody    = {};

for kk = 1:K
    for t = 1:numel(colTerms{kk})
        nm = colTerms{kk}{t};
        tok = sscanf(nm, 's_%d_%d');
        pairDecls{end+1} = sprintf('  signal %s : std_logic;', nm);              %#ok<SAGROW>
        pairBody{end+1}  = sprintf('  %s <= x_reg(%d) xor x_reg(%d);', ...
                                    nm, tok(1)-1, tok(2)-1);                     %#ok<SAGROW>
    end

    pidx = K - kk;                                  % global index, MSB first
    pDecls{end+1} = sprintf('  signal p_%d : std_logic;', pidx);                 %#ok<SAGROW>
    expr = strjoin(colTerms{kk}, ' xor ');
    if kk == jInj
        pBody{end+1} = sprintf('  p_%d <= %s xor x_reg(0);   -- injection', ...
                                pidx, expr);                                     %#ok<SAGROW>
    else
        pBody{end+1} = sprintf('  p_%d <= %s;', pidx, expr);                     %#ok<SAGROW>
    end
end

pairDecls = unique(pairDecls, 'stable');
pairBody  = unique(pairBody,  'stable');

% chi taps
outBody = {};
gstart  = K-1;
chiTaps = zeros(K,3);
for bidx = 1:numel(blocks)
    n   = blocks(bidx);
    idx = gstart : -1 : gstart-n+1;
    for t = 1:n
        i0 = idx(t);
        i1 = idx(mod(t,   n) + 1);
        i2 = idx(mod(t+1, n) + 1);
        outBody{end+1} = sprintf('  x_next(%d) <= p_%d xor ((not p_%d) and p_%d);', ...
                                  i0, i0, i1, i2);                               %#ok<SAGROW>
        chiTaps(K-i0, :) = [i0, i1, i2];
    end
    gstart = gstart - n;
end

%% ---------------- write the VHDL ----------------
entname  = sprintf('Ben_xormap_chi_%d', K);
filename = sprintf('%s.vhd', entname);

fileID = fopen(filename, 'w');
if fileID == -1, error('Failed to open %s.', filename); end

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
fprintf(fileID, '\nbegin\n\n');

fprintf(fileID, '  -- Layer 1a: anti-diagonal pair terms\n');
for n = 1:numel(pairBody), fprintf(fileID, '%s\n', pairBody{n}); end
fprintf(fileID, '\n  -- Layer 1b: parities, with rank-verified injection at p_%d\n', K-jInj);
for n = 1:numel(pBody), fprintf(fileID, '%s\n', pBody{n}); end
fprintf(fileID, '\n  -- Layer 2: chi (degree 2, 1 LUT per bit)\n');
for n = 1:numel(outBody), fprintf(fileID, '%s\n', outBody{n}); end

fprintf(fileID, '\n  process(clk)\n  begin\n');
fprintf(fileID, '    if rising_edge(clk) then\n');
fprintf(fileID, '      if rst = ''1'' then\n        x_reg <= (others => ''0'');\n');
fprintf(fileID, '      elsif load = ''1'' then\n        x_reg <= a;\n');
fprintf(fileID, '      elsif en = ''1'' then\n        x_reg <= x_next;\n');
fprintf(fileID, '      end if;\n    end if;\n  end process;\n\n');
fprintf(fileID, '  s <= x_reg;\n');
fprintf(fileID, 'end rtl;\n');
fclose(fileID);

fprintf('wrote %s  (%d pair signals, %d parities, %d chi LUTs)\n', ...
        filename, numel(pairDecls), numel(pDecls), K);

%% ---------------- reference model ----------------
b      = double(rand(1,K) > 0.5);
N      = 4096;
stream = zeros(N, K);
for n = 1:N
    b = step_map(b, Ap, chiTaps, K);
    stream(n,:) = b;
end
bits = reshape(stream.', 1, []);                                    %#ok<NASGU>

% Next checks, in order of what they rule out:
%   1. Berlekamp-Massey on `bits` -- linear complexity must stop scaling
%      as O(K^2). This is the test the m=1 design fails.
%   2. K=16: enumerate all 2^16 states, confirm the map is a permutation
%      (image size exactly 2^K, no transient). Validates the rank logic.
%   3. Cycle-length distribution from random seeds.
%   4. TestU01 BigCrush, not NIST 800-22 alone.

function y = step_map(b, Ap, chiTaps, K)
    p = mod(Ap * b(:), 2).';          % Layer 1, p(kk) drives global K-kk
    y = zeros(1, K);
    for t = 1:K
        g = chiTaps(t,:);
        y(t) = xor( p(K-g(1)), and( 1-p(K-g(2)), p(K-g(3)) ) );
    end
end

function r = gf2rank(A)
    A = mod(A,2); [nr,nc] = size(A); r = 0; row = 1;
    for col = 1:nc
        piv = find(A(row:nr,col), 1);
        if isempty(piv), continue; end
        piv = piv + row - 1;
        A([row piv],:) = A([piv row],:);
        idx = find(A(:,col)); idx(idx==row) = [];
        A(idx,:) = mod(A(idx,:) + A(row,:), 2);
        r = r + 1; row = row + 1;
        if row > nr, break; end
    end
end
