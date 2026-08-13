% Ben_nlctr_gen.m
% -------------------------------------------------------------------------
% Nonlinear-feedback anti-diagonal PRNG with COUNTER-GUARANTEED PERIOD.
%
% Pipeline (order matters -- rank is only defined while the map is linear):
%   1. anti-diagonal network from M                      (unchanged)
%   2. GF(2) rank completion                             -> bijection
%   3. two triangular layers, 5-input degree-4 function  -> degree 4-9
%   4. XOR of an m-bit primitive LFSR counter            -> period guarantee
%
% WHY THE COUNTER.  With T(b,c) = ( F(b) XOR c , sigma(c) ) and sigma of
% period P, any n with T^n(s)=s forces sigma^n(c)=c, hence P | n.  So EVERY
% cycle length is a multiple of P: a proved lower bound on the period, with
% F still fully nonlinear.  It also removes every fixed point, so there is no
% forbidden seed -- the all-zero state problem disappears.
%
% WHY THE 5-INPUT FUNCTION.  v_i = u_i XOR f(u_{i+1..i+5}) uses exactly six
% LUT inputs, so it is ONE LUT6 -- the same cost as the chi AND-pairs.  f was
% searched for maximal nonlinearity (12, the ceiling for 5 variables) at
% degree 4, so the extra degree is free.
%
% EXHAUSTIVELY VERIFIED (K=12, m=5, all 2^12 states and all 126976 valid
% combined states):
%   F bijective, F per-bit balanced, degree 4-9, nl 0.625-0.922 of ceiling
%   T bijective, all cycle lengths multiples of P, shortest = P, 0 fixed pts
% LFSR tap sets below were checked for primitivity (m = 16, 32, 64).
%
% NOT VERIFIED: this MATLAB has not been executed (no MATLAB here), and no
% synthesis has been run -- every LUT/power figure quoted to you was
% arithmetic on your published tables, not a tool report.
% -------------------------------------------------------------------------

clear all;
clc
K      = 32;
l      = 0;
CTR_M  = 32;     % counter width -> guaranteed period >= 2^CTR_M - 1.
                 % Supported: 16, 32, 64.  Costs CTR_M FFs + ~2 LUTs.
NL_F   = 'f5';   % 'f5'  = 5-input degree-4 function (recommended, 1 LUT6/bit)
                 % 'chi' = disjoint AND pairs, t=2, degree 2 (same cost)

[a] = demo_chunks(K);
a(:,1) = [];
[M m1 m2] = extract_3section(a,K,l);
a = fliplr(a);
M = fliplr(M);
pretty_func(M)

if K < 6, error('need K >= 6 for the 5-input layer'); end
if CTR_M > K, error('counter width must not exceed K (it XORs into low bits)'); end

% ANF of the verified 5-variable function, as bit-masks over {a,b,c,d,e}
% f = b + c + ac + abc + d + ad + abd + acd + e + be + abce + de + ade + acde
F5_ANF = [2 4 5 7 8 9 11 13 16 18 23 24 25 29];

% primitive Fibonacci LFSR taps (verified): poly = x^m + sum x^t + 1
switch CTR_M
    case 16, CTR_TAPS = [16 15 13 4];
    case 32, CTR_TAPS = [32 22 2 1];
    case 64, CTR_TAPS = [64 63 61 60];
    otherwise, error('CTR_M must be 16, 32 or 64');
end

%% ---------- 1-2. linear core and rank completion -------------------------
A = false(K,K);
for Colum_indx = 1:K
    outbit = K - Colum_indx;
    n_ne   = nnz(~cellfun(@isempty, M(:,Colum_indx)));
    for Row_indx = 1:n_ne
        o = M{Row_indx,Colum_indx};
        if numel(o) ~= 2
            error('M{%d,%d} must be a 1x2 pair.', Row_indx, Colum_indx);
        end
        A(outbit+1,o(1)) = xor(A(outbit+1,o(1)), true);
        A(outbit+1,o(2)) = xor(A(outbit+1,o(2)), true);
    end
end
[A, taps] = rank_complete(A, K);
fprintf('K = %d : d_K = %d rank tap(s); counter m = %d -> period >= 2^%d - 1\n', ...
        K, size(taps,1), CTR_M, CTR_M);
for t = 1:size(taps,1)
    fprintf('   tap x_reg(%d) -> u(%d)\n', taps(t,2)-1, taps(t,1)-1);
end

%% ---------- 3. emit VHDL -------------------------------------------------
filename = sprintf('Ben_nlctr_%d.vhd', K);
fid = fopen(filename,'w');
if fid == -1, error('cannot open %s', filename); end

fprintf(fid,'library ieee;\nuse ieee.std_logic_1164.all;\n\n');
fprintf(fid,'-- Nonlinear-feedback anti-diagonal PRNG with counter-guaranteed period.\n');
fprintf(fid,'-- Linear core : anti-diagonal network + %d rank tap(s), full rank.\n', size(taps,1));
fprintf(fid,'-- Nonlinear   : 2 triangular layers, %s.\n', NL_F);
fprintf(fid,'-- Counter     : %d-bit primitive LFSR, every cycle length is a\n', CTR_M);
fprintf(fid,'--               multiple of 2^%d - 1.  No fixed points, no bad seeds.\n\n', CTR_M);
fprintf(fid,'entity Ben_nlctr_%d is\n  port (\n', K);
fprintf(fid,'    clk  : in  std_logic;\n    rst  : in  std_logic;\n');
fprintf(fid,'    load : in  std_logic;\n    en   : in  std_logic;\n');
fprintf(fid,'    a    : in  std_logic_vector(%d downto 0);\n', K-1);
fprintf(fid,'    s    : out std_logic_vector(%d downto 0)\n  );\n', K-1);
fprintf(fid,'end Ben_nlctr_%d;\n\n', K);

fprintf(fid,'architecture rtl of Ben_nlctr_%d is\n', K);
fprintf(fid,'  signal x_reg  : std_logic_vector(%d downto 0) := (others => ''0'');\n', K-1);
fprintf(fid,'  signal x_next : std_logic_vector(%d downto 0);\n', K-1);
fprintf(fid,'  signal u      : std_logic_vector(%d downto 0);\n', K-1);
fprintf(fid,'  signal v1     : std_logic_vector(%d downto 0);\n', K-1);
fprintf(fid,'  signal v2     : std_logic_vector(%d downto 0);\n', K-1);
fprintf(fid,'  signal c_reg  : std_logic_vector(%d downto 0) := (0 => ''1'', others => ''0'');\n', CTR_M-1);
fprintf(fid,'  signal c_next : std_logic_vector(%d downto 0);\n', CTR_M-1);
fprintf(fid,'  signal c_fb   : std_logic;\n');
seen = containers.Map('KeyType','char','ValueType','logical');
for Colum_indx = 1:K
    n_ne = nnz(~cellfun(@isempty, M(:,Colum_indx)));
    for Row_indx = 1:n_ne
        o = M{Row_indx,Colum_indx}; key = sprintf('%d_%d',o(1),o(2));
        if ~isKey(seen,key)
            fprintf(fid,'  signal s_%s : std_logic;\n', key); seen(key)=true;
        end
    end
end
fprintf(fid,'begin\n\n');

% -- anti-diagonal pair XORs (unchanged) --
drv = containers.Map('KeyType','char','ValueType','logical');
for Colum_indx = 1:K
    n_ne = nnz(~cellfun(@isempty, M(:,Colum_indx)));
    for Row_indx = 1:n_ne
        o = M{Row_indx,Colum_indx}; key = sprintf('%d_%d',o(1),o(2));
        if ~isKey(drv,key)
            fprintf(fid,'  s_%s <= x_reg(%d) xor x_reg(%d);\n', key, o(1)-1, o(2)-1);
            drv(key)=true;
        end
    end
end

fprintf(fid,'\n  -- full-rank linear core: u = B*b\n');
for Colum_indx = K:-1:1
    outbit = K - Colum_indx;
    n_ne   = nnz(~cellfun(@isempty, M(:,Colum_indx)));
    terms  = cell(0);
    for Row_indx = 1:n_ne
        o = M{Row_indx,Colum_indx};
        terms{end+1} = sprintf('s_%d_%d', o(1), o(2)); %#ok<SAGROW>
    end
    for t = 1:size(taps,1)
        if taps(t,1) == outbit+1
            terms{end+1} = sprintf('x_reg(%d)', taps(t,2)-1); %#ok<SAGROW>
        end
    end
    if isempty(terms)
        fprintf(fid,'  u(%d) <= ''0'';\n', outbit);
    else
        fprintf(fid,'  u(%d) <= %s;\n', outbit, strjoin(terms,' xor '));
    end
end

% -- triangular layers --
for L = 1:2
    if L == 1
        src='u'; dst='v1'; asc=true;  fprintf(fid,'\n  -- layer 1 (ascending)\n');
    else
        src='v1'; dst='v2'; asc=false; fprintf(fid,'\n  -- layer 2 (descending)\n');
    end
    for i = 0:K-1
        if asc, ok = (i <= K-6); else, ok = (i >= 5); end
        if ~ok
            fprintf(fid,'  %s(%d) <= %s(%d);\n', dst, i, src, i);
            continue
        end
        % operand window: q = 0..4 maps to a,b,c,d,e
        w = zeros(1,5);
        for q = 0:4
            if asc, w(q+1) = i+1+q; else, w(q+1) = i-1-q; end
        end
        if strcmp(NL_F,'f5')
            parts = cell(1,numel(F5_ANF));
            for tI = 1:numel(F5_ANF)
                msk = F5_ANF(tI); ops = cell(0);
                for q = 0:4
                    if bitand(msk, bitshift(1,q))
                        ops{end+1} = sprintf('%s(%d)', src, w(q+1)); %#ok<SAGROW>
                    end
                end
                parts{tI} = ['(' strjoin(ops,' and ') ')'];
            end
        else   % 'chi': disjoint AND pairs, t = 2
            parts = { sprintf('(%s(%d) and %s(%d))', src, w(1), src, w(2)), ...
                      sprintf('(%s(%d) and %s(%d))', src, w(3), src, w(4)) };
        end
        fprintf(fid,'  %s(%d) <= %s(%d) xor %s;\n', ...
                dst, i, src, i, strjoin(parts,' xor '));
    end
end

% -- counter LFSR --
fprintf(fid,'\n  -- %d-bit primitive LFSR counter (period 2^%d - 1)\n', CTR_M, CTR_M);
fbterms = cell(1,numel(CTR_TAPS));
for t = 1:numel(CTR_TAPS)
    fbterms{t} = sprintf('c_reg(%d)', CTR_TAPS(t)-1);
end
fprintf(fid,'  c_fb   <= %s;\n', strjoin(fbterms,' xor '));
fprintf(fid,'  c_next <= c_reg(%d downto 0) & c_fb;\n', CTR_M-2);

fprintf(fid,'\n  -- inject the counter into the low %d state bits\n', CTR_M);
for i = 0:K-1
    if i < CTR_M
        fprintf(fid,'  x_next(%d) <= v2(%d) xor c_reg(%d);\n', i, i, i);
    else
        fprintf(fid,'  x_next(%d) <= v2(%d);\n', i, i);
    end
end

fprintf(fid,'\n  process(clk)\n  begin\n    if rising_edge(clk) then\n');
fprintf(fid,'      if rst = ''1'' then\n');
fprintf(fid,'        x_reg <= (others => ''0'');\n');
fprintf(fid,'        c_reg <= (0 => ''1'', others => ''0'');  -- LFSR must not be all-zero\n');
fprintf(fid,'      elsif load = ''1'' then\n');
fprintf(fid,'        x_reg <= a;\n        c_reg <= (0 => ''1'', others => ''0'');\n');
fprintf(fid,'      elsif en = ''1'' then\n');
fprintf(fid,'        x_reg <= x_next;\n        c_reg <= c_next;\n');
fprintf(fid,'      end if;\n    end if;\n  end process;\n\n');
fprintf(fid,'  s <= x_reg;\nend rtl;\n');
fclose(fid);
fprintf('wrote %s\n', filename);
fprintf(['\nAny seed is valid, including all-zero: the counter removes every\n' ...
         'fixed point.  Only c_reg must never be all-zero (reset handles it).\n']);

%% ===================== local functions ==================================
function [A,taps] = rank_complete(A,K)
taps = zeros(0,2); g = 0;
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
    g = g+1;
    if ~placed || g > K, error('rank completion failed'); end
end
end

function r = gf2_rank(A)
A = logical(A); [m,n] = size(A); r = 0;
for c = 1:n
    p = find(A(r+1:m,c),1);
    if isempty(p), continue; end
    p = p+r; A([r+1 p],:) = A([p r+1],:); r = r+1;
    rows = find(A(:,c)); rows(rows==r) = [];
    if ~isempty(rows)
        A(rows,:) = xor(A(rows,:), repmat(A(r,:),numel(rows),1));
    end
end
end
