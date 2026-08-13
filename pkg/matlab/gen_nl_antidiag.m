function gen_nl_antidiag(K, layers)
% GEN_NL_ANTIDIAG  Balanced, bijective, degree-2 anti-diagonal PRNG -> VHDL.
%
%   gen_nl_antidiag(K)          % K-bit word, 2 triangular layers
%   gen_nl_antidiag(K, 1)       % single layer
%
% State bits are b_1..b_K  (register x_reg(0..K-1), b_j -> x_reg(j-1)).
% b_0 is the integer position of 0.b1b2...bK, is identically zero, and is
% NEVER referenced.
%
% Pipeline (order matters):
%   1. anti-diagonal columns D_ell, pairs (r,c) with r+c = ell+2, kept linear
%   2. GF(2) rank completion  -> full-rank u = B_K b   (guarantees bijection)
%   3. strictly triangular chi-style nonlinear layer(s) -> degree 2, balanced
%
% Balance is automatic: in v_i = u_i XOR g_i(u_{>i}) the variable u_i does not
% occur in g_i, so pairing states on u_i gives complementary outputs and each
% output bit has weight exactly 2^(K-1).  Invertibility is automatic: the layer
% is strictly triangular, so it is solved back from the top bit down.

if nargin < 2, layers = 2; end

%% ---- 1. anti-diagonal columns -----------------------------------------
[cols, ells] = antidiag_cols(K);
fprintf('K=%d : %d output columns, ell=%d..%d\n', K, numel(cols), ells(1), ells(end));

% report free-bit slack (diagnostic; see note on even K below)
tight = {};
for i = 1:numel(cols)
    used = unique(cols{i}(:));
    free = setdiff(1:K, used);
    if isempty(free), tight{end+1} = ells(i); end %#ok<AGROW>
end
if ~isempty(tight)
    fprintf(['  note: anti-diagonal(s) ' mat2str(cell2mat(tight)) ...
             ' use all K bits (no free variable).\n']);
    fprintf('        K even => the central D_{K-1} is always saturated.\n');
    fprintf('        Balance is supplied by the triangular layer instead.\n');
end

%% ---- 2. linear core + rank completion ----------------------------------
A = false(K, K);
for i = 1:numel(cols)
    P = cols{i};
    for t = 1:size(P,1)
        A(i, P(t,1)) = xor(A(i, P(t,1)), true);
        A(i, P(t,2)) = xor(A(i, P(t,2)), true);
    end
end
[A, taps] = rank_complete(A, K);
fprintf('  rank completion: d_K = %d raw-state tap(s)\n', size(taps,1));
assert(gf2_rank(A) == K, 'rank completion failed');

%% ---- 3. emit VHDL ------------------------------------------------------
fn = sprintf('nl_antidiag_%d.vhd', K);
fid = fopen(fn, 'w');
if fid == -1, error('cannot open %s', fn); end

fprintf(fid, 'library ieee;\nuse ieee.std_logic_1164.all;\n\n');
fprintf(fid, 'entity nl_antidiag_%d is\n  port (\n', K);
fprintf(fid, '    clk  : in  std_logic;\n    rst  : in  std_logic;\n');
fprintf(fid, '    load : in  std_logic;\n    en   : in  std_logic;\n');
fprintf(fid, '    a    : in  std_logic_vector(%d downto 0);\n', K-1);
fprintf(fid, '    s    : out std_logic_vector(%d downto 0)\n  );\n', K-1);
fprintf(fid, 'end nl_antidiag_%d;\n\n', K);

fprintf(fid, 'architecture rtl of nl_antidiag_%d is\n', K);
fprintf(fid, '  signal x_reg  : std_logic_vector(%d downto 0) := (others => ''0'');\n', K-1);
fprintf(fid, '  signal x_next : std_logic_vector(%d downto 0);\n', K-1);
fprintf(fid, '  signal u      : std_logic_vector(%d downto 0);\n', K-1);
for L = 1:layers
    fprintf(fid, '  signal v%d     : std_logic_vector(%d downto 0);\n', L, K-1);
end
% pair signals
for i = 1:numel(cols)
    P = cols{i};
    for t = 1:size(P,1)
        fprintf(fid, '  signal p_%d_%d : std_logic;\n', P(t,1), P(t,2));
    end
end
fprintf(fid, 'begin\n\n');

% -- pair XORs (deduplicated) --
emitted = containers.Map('KeyType','char','ValueType','logical');
for i = 1:numel(cols)
    P = cols{i};
    for t = 1:size(P,1)
        key = sprintf('%d_%d', P(t,1), P(t,2));
        if ~isKey(emitted, key)
            fprintf(fid, '  p_%s <= x_reg(%d) xor x_reg(%d);\n', ...
                    key, P(t,1)-1, P(t,2)-1);
            emitted(key) = true;
        end
    end
end
fprintf(fid, '\n');

% -- linear core u = B*b --
for i = 1:numel(cols)
    P = cols{i};
    terms = cell(0);
    for t = 1:size(P,1)
        terms{end+1} = sprintf('p_%d_%d', P(t,1), P(t,2)); %#ok<AGROW>
    end
    for t = 1:size(taps,1)
        if taps(t,1) == i
            terms{end+1} = sprintf('x_reg(%d)', taps(t,2)-1); %#ok<AGROW>
        end
    end
    fprintf(fid, '  u(%d) <= %s;\n', i-1, strjoin(terms, ' xor '));
end
fprintf(fid, '\n');

% -- triangular nonlinear layers --
src = 'u';
for L = 1:layers
    dst = sprintf('v%d', L);
    if mod(L,2) == 1        % ascending: v_i = u_i xor (u_{i+1} and u_{i+2})
        for i = 0:K-1
            if i <= K-3
                fprintf(fid, '  %s(%d) <= %s(%d) xor (%s(%d) and %s(%d));\n', ...
                        dst, i, src, i, src, i+1, src, i+2);
            else
                fprintf(fid, '  %s(%d) <= %s(%d);\n', dst, i, src, i);
            end
        end
    else                    % descending: v_i = u_i xor (u_{i-1} and u_{i-2})
        for i = 0:K-1
            if i >= 2
                fprintf(fid, '  %s(%d) <= %s(%d) xor (%s(%d) and %s(%d));\n', ...
                        dst, i, src, i, src, i-1, src, i-2);
            else
                fprintf(fid, '  %s(%d) <= %s(%d);\n', dst, i, src, i);
            end
        end
    end
    fprintf(fid, '\n');
    src = dst;
end
fprintf(fid, '  x_next <= %s;\n\n', src);

fprintf(fid, '  process(clk)\n  begin\n    if rising_edge(clk) then\n');
fprintf(fid, '      if rst = ''1'' then\n        x_reg <= (others => ''0'');\n');
fprintf(fid, '      elsif load = ''1'' then\n        x_reg <= a;\n');
fprintf(fid, '      elsif en = ''1'' then\n        x_reg <= x_next;\n');
fprintf(fid, '      end if;\n    end if;\n  end process;\n\n');
fprintf(fid, '  s <= x_reg;\nend rtl;\n');
fclose(fid);
fprintf('  wrote %s\n', fn);
end

%% ======================= helpers =======================================
function [cols, ells] = antidiag_cols(K)
% paper window centred on the longest anti-diagonal ell = K-1
if mod(K,2) == 0
    L = K/2 + 1;  R = K/2 - 2;
else
    L = (K-1)/2;  R = L;
end
ells = (K-L):(K+R);
cols = cell(1, numel(ells));
for i = 1:numel(ells)
    s = ells(i) + 2;
    P = [];
    for r = 1:K
        c = s - r;
        if r < c && c <= K, P(end+1,:) = [r c]; end %#ok<AGROW>
    end
    cols{i} = P;
end
end

function [A, taps] = rank_complete(A, K)
taps = zeros(0,2);
while gf2_rank(A) < K
    cur = gf2_rank(A); placed = false;
    for i = 1:K
        for j = 1:K
            if A(i,j), continue; end
            T = A; T(i,j) = true;
            if gf2_rank(T) > cur
                A = T; taps(end+1,:) = [i j]; placed = true; break; %#ok<AGROW>
            end
        end
        if placed, break; end
    end
    if ~placed, error('no rank-increasing tap found'); end
end
end

function r = gf2_rank(A)
A = logical(A); [m,n] = size(A); r = 0;
for c = 1:n
    p = find(A(r+1:m, c), 1);
    if isempty(p), continue; end
    p = p + r;
    A([r+1 p],:) = A([p r+1],:);
    r = r + 1;
    rows = find(A(:,c)); rows(rows == r) = [];
    A(rows,:) = xor(A(rows,:), repmat(A(r,:), numel(rows), 1));
end
end
