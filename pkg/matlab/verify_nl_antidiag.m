function verify_nl_antidiag(K, layers)
% VERIFY_NL_ANTIDIAG  Exhaustive check of the generated map for small K.
%   verify_nl_antidiag(16)     % 2^16 states, seconds
%
% Checks, in order of importance:
%   1. bijection      - no state collisions (guaranteed by construction)
%   2. per-bit balance- each output bit has weight exactly 2^(K-1)
%   3. cycle structure- longest cycle as a fraction of the state space
%   4. bit correlation- pairwise agreement, should sit near 0.5

if nargin < 2, layers = 2; end
if K > 20, error('exhaustive check only for K <= 20'); end

N = 2^K;
img = zeros(N,1,'uint32');
for b = 0:N-1
    img(b+1) = step_map(uint32(b), K, layers);
end

% 1. bijection
nuniq = numel(unique(img));
fprintf('bijective      : %s  (%d/%d distinct images)\n', ...
        mat2str(nuniq == N), nuniq, N);

% 2. balance
w = zeros(1,K);
for i = 1:K
    w(i) = sum(bitget(img, i));
end
fprintf('balanced       : %s  (min=%d max=%d target=%d)\n', ...
        mat2str(all(w == N/2)), min(w), max(w), N/2);

% 3. cycles
state = zeros(N,1,'uint8'); best = 0; ncyc = 0;
for s = 0:N-1
    if state(s+1), continue; end
    path = []; x = s;
    while state(x+1) == 0
        state(x+1) = 1; path(end+1) = x; %#ok<AGROW>
        x = double(img(x+1));
    end
    idx = find(path == x, 1);
    if ~isempty(idx)
        best = max(best, numel(path) - idx + 1); ncyc = ncyc + 1;
    end
    state(path+1) = 2;
end
fprintf('longest cycle  : %d  (%.2f%% of state space), %d cycles\n', ...
        best, 100*best/N, ncyc);

% 4. pairwise correlation
worst = 0; wi = 0; wj = 0;
for i = 1:K
    bi = bitget(img, i);
    for j = i+1:K
        agree = mean(bi == bitget(img, j));
        if abs(agree - 0.5) > abs(worst - 0.5), worst = agree; wi=i; wj=j; end
    end
end
fprintf('worst bit-pair : agreement %.4f on bits (%d,%d)\n', worst, wi, wj);
end

function y = step_map(b, K, layers)
persistent CA CT lastK
if isempty(lastK) || lastK ~= K
    [CA, CT] = build_core(K); lastK = K;
end
% linear core
u = uint32(0);
for i = 1:K
    par = mod(sum(bitget(b, CA{i})), 2);
    u = bitset(u, i, par);
end
% triangular layers
for L = 1:layers
    v = u;
    if mod(L,2) == 1
        for i = 1:K-2
            v = bitset(v, i, bitxor(bitget(u,i), bitand(bitget(u,i+1), bitget(u,i+2))));
        end
    else
        for i = 3:K
            v = bitset(v, i, bitxor(bitget(u,i), bitand(bitget(u,i-1), bitget(u,i-2))));
        end
    end
    u = v;
end
y = u;
end

function [CA, CT] = build_core(K)
if mod(K,2)==0, L = K/2+1; R = K/2-2; else, L=(K-1)/2; R=L; end
ells = (K-L):(K+R);
A = false(K,K);
for i = 1:numel(ells)
    s = ells(i)+2;
    for r = 1:K
        c = s-r;
        if r<c && c<=K
            A(i,r) = xor(A(i,r), true);
            A(i,c) = xor(A(i,c), true);
        end
    end
end
% rank completion (same routine as the generator)
while gf2r(A) < K
    cur = gf2r(A); placed = false;
    for i = 1:K
        for j = 1:K
            if A(i,j), continue; end
            T = A; T(i,j) = true;
            if gf2r(T) > cur, A = T; placed = true; break; end
        end
        if placed, break; end
    end
    if ~placed, error('rank completion failed'); end
end
CA = cell(1,K);
for i = 1:K, CA{i} = find(A(i,:)); end
CT = A;
end

function r = gf2r(A)
A = logical(A); [m,n] = size(A); r = 0;
for c = 1:n
    p = find(A(r+1:m,c),1);
    if isempty(p), continue; end
    p = p+r; A([r+1 p],:) = A([p r+1],:); r = r+1;
    rows = find(A(:,c)); rows(rows==r) = [];
    A(rows,:) = xor(A(rows,:), repmat(A(r,:), numel(rows), 1));
end
end
