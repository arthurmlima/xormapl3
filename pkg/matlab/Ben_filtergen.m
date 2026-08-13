% Ben_filtergen.m
% -------------------------------------------------------------------------
% Filter-generator PRNG built on the anti-diagonal front-end.
%
%   STATE  : b(n+1) = B_k b(n)   -- purely LINEAR, carry-free, anti-diagonal
%                                   network unchanged.  B_k is completed so
%                                   that its characteristic polynomial is
%                                   PRIMITIVE, giving period exactly 2^k - 1
%                                   for every nonzero seed.  Proved, not
%                                   measured -- no enumeration at any width.
%
%   OUTPUT : z(n) = F(b(n))      -- nonlinear triangular filter, FEED-FORWARD
%                                   ONLY.  It never touches the state, so the
%                                   period is untouched and the filter is off
%                                   the feedback critical path (f_max is set
%                                   by the anti-diagonal network alone).
%
% Guarantees, all provable rather than sampled:
%   * period                = 2^k - 1  (primitive characteristic polynomial)
%   * k-bit equidistribution: every nonzero k-bit word occurs exactly once
%                             per period (F is a bijection, chi(0)=0)
%   * per-bit balance       : each output bit is 1 exactly 2^(k-1)-ish times
%   * linear complexity     : ~ C(k,1)+C(k,2) for a degree-2 filter
%                             (verified 16 -> 136 at k=16)
%
% NOT suitable for cryptographic use: emitting k filtered bits per clock from
% a k-bit linear state is exposed to algebraic attack.  PRNG use only.
%
% Requires primitivity_data.m in the same folder.
% -------------------------------------------------------------------------

clear all;
clc
K       = 32;
l       = 0;
FILTER_T = 2;      % disjoint AND pairs per output bit. t=2 uses 5 LUT inputs
                   % -> still ONE LUT6 per bit, so t=2 is free versus t=1.
REG_OUT  = true;   % register the filter output (recommended: keeps the
                   % filter entirely off the timing path, costs k FFs)

[a] = demo_chunks(K);
a(:,1) = [];
[M m1 m2] = extract_3section(a,K,l);
a = fliplr(a);
M = fliplr(M);
pretty_func(M)

%% ---------- 1. linear core A from M --------------------------------------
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

%% ---------- 2. rank completion (your Theorem 2) --------------------------
[A, taps] = rank_complete(A, K);
fprintf('rank completion : d_K = %d tap(s)\n', size(taps,1));

%% ---------- 3. PRIMITIVITY completion (the new step) ---------------------
% Full rank only guarantees a bijection.  Primitivity of the characteristic
% polynomial guarantees a single cycle of length 2^k - 1.  Density of
% primitive polynomials is phi(2^k-1)/(k*2^k), typically 1.5-3%, so a random
% search over extra taps converges in tens of trials.
E = primitivity_data(K);
rng(1);                                  % reproducible tap search
extra = zeros(0,2); found = false;
for trial = 1:20000
    Atry = A; add = zeros(0,2);
    nadd = 1 + (mod(trial,3)==0) + (mod(trial,7)==0);   % try 1..3 extra taps
    for q = 1:nadd
        i = randi(K); j = randi(K);
        Atry(i,j) = ~Atry(i,j); add(end+1,:) = [i j]; %#ok<SAGROW>
    end
    f = charpoly_gf2(Atry, K);
    if isempty(f) || (numel(f)-1) ~= K, continue; end
    if is_primitive_gf2(f, E)
        A = Atry; extra = add; found = true;
        fprintf('primitivity     : found after %d trial(s), %d extra tap(s)\n', ...
                trial, size(add,1));
        break
    end
end
if ~found
    error(['no primitive completion found; raise the trial budget or ' ...
           'check that primitivity_data has the factorisation for k=%d'], K);
end
taps = [taps; extra];
fprintf('total raw taps  : %d   -> period = 2^%d - 1\n', size(taps,1), K);
for t = 1:size(taps,1)
    fprintf('   tap x_reg(%d) -> x_next(%d)\n', taps(t,2)-1, taps(t,1)-1);
end

%% ---------- 4. emit VHDL -------------------------------------------------
filename = sprintf('Ben_filtergen_%d.vhd', K);
fid = fopen(filename,'w');
if fid == -1, error('cannot open %s', filename); end

fprintf(fid,'library ieee;\nuse ieee.std_logic_1164.all;\n\n');
fprintf(fid,'-- Filter generator on the anti-diagonal front-end.\n');
fprintf(fid,'-- Linear state, primitive char. poly, period 2^%d - 1.\n', K);
fprintf(fid,'-- Nonlinear feed-forward output filter (off the feedback path).\n\n');
fprintf(fid,'entity Ben_filtergen_%d is\n  port (\n', K);
fprintf(fid,'    clk  : in  std_logic;\n    rst  : in  std_logic;\n');
fprintf(fid,'    load : in  std_logic;\n    en   : in  std_logic;\n');
fprintf(fid,'    a    : in  std_logic_vector(%d downto 0);\n', K-1);
fprintf(fid,'    s    : out std_logic_vector(%d downto 0)\n  );\n', K-1);
fprintf(fid,'end Ben_filtergen_%d;\n\n', K);

fprintf(fid,'architecture rtl of Ben_filtergen_%d is\n', K);
fprintf(fid,'  signal x_reg  : std_logic_vector(%d downto 0) := (0 => ''1'', others => ''0'');\n', K-1);
fprintf(fid,'  signal x_next : std_logic_vector(%d downto 0);\n', K-1);
fprintf(fid,'  signal z      : std_logic_vector(%d downto 0);\n', K-1);
if REG_OUT
    fprintf(fid,'  signal z_reg  : std_logic_vector(%d downto 0) := (others => ''0'');\n', K-1);
end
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
fprintf(fid,'\n  -- linear state update: primitive, period 2^%d - 1\n', K);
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
        fprintf(fid,'  x_next(%d) <= ''0'';\n', outbit);
    else
        fprintf(fid,'  x_next(%d) <= %s;\n', outbit, strjoin(terms,' xor '));
    end
end

fprintf(fid,'\n  -- nonlinear output filter (feed-forward, t = %d)\n', FILTER_T);
need = 2*FILTER_T;
for i = 0:K-1
    if i <= K-1-need
        parts = cell(1,FILTER_T);
        for q = 0:FILTER_T-1
            parts{q+1} = sprintf('(x_reg(%d) and x_reg(%d))', i+1+2*q, i+2+2*q);
        end
        fprintf(fid,'  z(%d) <= x_reg(%d) xor %s;\n', i, i, strjoin(parts,' xor '));
    else
        fprintf(fid,'  z(%d) <= x_reg(%d);\n', i, i);   % top bits pass through
    end
end

fprintf(fid,'\n  process(clk)\n  begin\n    if rising_edge(clk) then\n');
fprintf(fid,'      if rst = ''1'' then\n');
fprintf(fid,'        x_reg <= (0 => ''1'', others => ''0'');   -- never all-zero\n');
if REG_OUT, fprintf(fid,'        z_reg <= (others => ''0'');\n'); end
fprintf(fid,'      elsif load = ''1'' then\n        x_reg <= a;\n');
if REG_OUT, fprintf(fid,'        z_reg <= z;\n'); end
fprintf(fid,'      elsif en = ''1'' then\n        x_reg <= x_next;\n');
if REG_OUT, fprintf(fid,'        z_reg <= z;\n'); end
fprintf(fid,'      end if;\n    end if;\n  end process;\n\n');
if REG_OUT
    fprintf(fid,'  s <= z_reg;\n');
else
    fprintf(fid,'  s <= z;\n');
end
fprintf(fid,'end rtl;\n');
fclose(fid);
fprintf('wrote %s\n', filename);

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

function f = charpoly_gf2(A,K)
% minimal polynomial of a generic vector (equals char. poly when deg = K)
f = [];
for attempt = 1:15
    v = rand(1,K) > 0.5; if ~any(v), v(1) = true; end
    Kv = false(K+1,K); Kv(1,:) = v;
    for i = 2:K+1
        Kv(i,:) = mod(double(Kv(i-1,:)) * double(A'), 2) > 0;
    end
    % find least dependency among Krylov vectors
    basis = false(0,K); combo = false(0,K+1); dep = [];
    for idx = 1:K+1
        cur = Kv(idx,:); c = false(1,K+1); c(idx) = true;
        for r = 1:size(basis,1)
            p = find(basis(r,:),1);
            if ~isempty(p) && cur(p)
                cur = xor(cur, basis(r,:)); c = xor(c, combo(r,:));
            end
        end
        if ~any(cur), dep = c; break; end
        basis(end+1,:) = cur; combo(end+1,:) = c; %#ok<AGROW>
        [~,ord] = sort(arrayfun(@(r) find(basis(r,:),1), 1:size(basis,1)));
        basis = basis(ord,:); combo = combo(ord,:);
    end
    if ~isempty(dep)
        d = find(dep,1,'last');
        if d == K+1, f = double(dep(1:K+1)); return; end
    end
end
end

function tf = is_primitive_gf2(f, E)
if ~is_irreducible_gf2(f), tf = false; return; end
x = [0 1];
for e = 1:numel(E)
    if isequal(ppow_gf2(x, E{e}, f), 1), tf = false; return; end
end
tf = true;
end

function tf = is_irreducible_gf2(f)
k = numel(f)-1; x = [0 1]; t = x;
for i = 1:k-1
    t = pmod_gf2(pmul_gf2(t,t), f);
    g = pgcd_gf2(padd_gf2(t,x), f);
    if numel(g)-1 > 0, tf = false; return; end
end
t = pmod_gf2(pmul_gf2(t,t), f);
tf = isequal(ptrim(t), ptrim(x));
end

function c = pmul_gf2(a,b), c = ptrim(mod(conv(a,b),2)); end
function c = padd_gf2(a,b)
n = max(numel(a),numel(b)); a(end+1:n)=0; b(end+1:n)=0; c = ptrim(mod(a+b,2));
end
function p = ptrim(p)
i = find(p,1,'last'); if isempty(i), p = 0; else, p = p(1:i); end
end
function r = pmod_gf2(a,m)
a = ptrim(a); m = ptrim(m); dm = numel(m)-1;
while numel(a)-1 >= dm && any(a)
    sh = numel(a)-1-dm;
    t = [zeros(1,sh) m]; t(end+1:numel(a)) = 0;
    a = ptrim(mod(a + t(1:numel(a)),2));
end
r = a;
end
function g = pgcd_gf2(a,b)
a = ptrim(a); b = ptrim(b);
while any(a)
    t = pmod_gf2(b,a); b = a; a = ptrim(t);
end
g = b;
end
function r = ppow_gf2(base, ebits, m)
r = 1;
for i = 1:numel(ebits)
    r = pmod_gf2(pmul_gf2(r,r), m);
    if ebits(i) == '1', r = pmod_gf2(pmul_gf2(r,base), m); end
end
r = ptrim(r);
end
