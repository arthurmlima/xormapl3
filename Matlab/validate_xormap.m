function validation = validate_xormap(max_k, report_dir)
%VALIDATE_XORMAP Structural and finite-state checks for the nonlinear map.
%
%   validation = validate_xormap(256, '../results')
%
% This independently reconstructs Equation (4) and Equation (5) from the
% paper for every width 4..max_k.  It verifies minimum rank completion,
% the local nonlinear permutation, and exhaustive 16-bit state mappings.

    if nargin < 1 || isempty(max_k), max_k = 256; end
    if nargin < 2 || isempty(report_dir)
        report_dir = fullfile(fileparts(fileparts(mfilename('fullpath'))), ...
                              'results');
    end
    if max_k < 4 || max_k > 256 || max_k ~= fix(max_k)
        error('max_k must be an integer in [4, 256].');
    end
    if ~exist(report_dir, 'dir'), mkdir(report_dir); end

    widths = (4:max_k).';
    prefix_rank = zeros(size(widths));
    repair_taps = zeros(size(widths));

    for n = 1:numel(widths)
        K = widths(n);
        A = paper_matrix(K);
        prefix_rank(n) = gf2rank(A);
        [B, taps] = complete_rank(A);
        repair_taps(n) = size(taps,1);
        assert(gf2rank(B) == K, 'Rank completion failed at K=%d.', K);
        assert(repair_taps(n) == K-prefix_rank(n), ...
               'Rank completion is non-minimal at K=%d.', K);
    end

    rank_table = table(widths, prefix_rank, widths-prefix_rank, repair_taps, ...
        'VariableNames', {'K','PrefixRank','RankDeficiency','RepairTaps'});
    writetable(rank_table, fullfile(report_dir, 'rank_sweep_k4_to_k256.csv'));

    % Exhaustive truth-table check: chi_3 is a permutation and nonlinear.
    chi_image = zeros(8,1);
    for value = 0:7
        x = logical(bitget(uint8(value), 1:3));
        y = x;
        for pos = 1:3
            y(pos) = xor(x(pos), and(not(x(mod(pos,3)+1)), ...
                                      x(mod(pos+1,3)+1)));
        end
        chi_image(value+1) = sum(double(y).*2.^(0:2));
    end
    assert(numel(unique(chi_image)) == 8, 'chi_3 is not a permutation.');
    chi_nonlin_witness = bitxor(chi_image(2), ...
                                bitxor(chi_image(3), chi_image(4)));
    assert(chi_nonlin_witness ~= 0, 'chi_3 unexpectedly passed additivity.');

    % Exhaustive 16-bit cycle decomposition for the comparison variants.
    K = 16;
    A = paper_matrix(K);
    [B, ~] = complete_rank(A);
    states = uint32((0:(2^K-1)).');
    X = false(numel(states), K);
    for bit = 1:K, X(:,bit) = logical(bitget(states,bit)); end
    P = logical(mod(double(X)*double(A.'), 2));
    U = logical(mod(double(X)*double(B.'), 2));
    nonlinear_bits = central_bits(K);
    primitive = B;
    primitive(6,12) = ~primitive(6,12); % audited K=16 primitive completion
    F = logical(mod(double(X)*double(primitive.'), 2));
    modes = {'baseline','ranked_linear','shear','chi3','chi', ...
             'nl_antidiag','nlmap','filter_state'};
    cycle_rows = cell(numel(modes), 7);

    for m = 1:numel(modes)
        mode = modes{m};
        if strcmp(mode, 'baseline'), Y = P; else, Y = U; end
        if strcmp(mode, 'shear')
            target = nonlinear_bits(2)+1;
            Y(:,target) = xor(U(:,target), ...
                and(U(:,nonlinear_bits(1)+1), U(:,nonlinear_bits(3)+1)));
        elseif strcmp(mode, 'chi3')
            for pos = 1:3
                i0 = nonlinear_bits(pos)+1;
                i1 = nonlinear_bits(mod(pos,3)+1)+1;
                i2 = nonlinear_bits(mod(pos+1,3)+1)+1;
                Y(:,i0) = xor(U(:,i0), and(not(U(:,i1)), U(:,i2)));
            end
        elseif strcmp(mode, 'chi')
            blocks = odd_blocks(K);
            block_start = K;
            for block = blocks
                idx = block_start:-1:(block_start-block+1);
                for pos = 1:block
                    i0 = idx(pos);
                    i1 = idx(mod(pos,block)+1);
                    i2 = idx(mod(pos+1,block)+1);
                    Y(:,i0) = xor(U(:,i0), and(not(U(:,i1)), U(:,i2)));
                end
                block_start = block_start-block;
            end
        elseif strcmp(mode, 'nl_antidiag')
            Y = andpair_layer(U,true,1);
            Y = andpair_layer(Y,false,1);
        elseif strcmp(mode, 'nlmap')
            Y = andpair_layer(U,true,2);
            Y = andpair_layer(Y,false,2);
        elseif strcmp(mode, 'filter_state')
            % Cycle statistics describe the primitive state engine.  The
            % registered nonlinear output filter does not alter this orbit.
            Y = F;
        end

        next = zeros(size(states), 'uint32');
        for bit = 1:K
            next = bitor(next, bitshift(uint32(Y(:,bit)), bit-1));
        end
        image_size = numel(unique(next));
        [cycle_count, longest_cycle, fixed_points] = cycle_stats(next);
        cycle_rows(m,:) = {mode, image_size, 2^K-image_size, cycle_count, ...
                           longest_cycle, longest_cycle/(2^K), fixed_points};
    end

    cycle_table = cell2table(cycle_rows, 'VariableNames', ...
        {'Mode','ImageSize','CollapsedStates','CycleCount','LongestCycle', ...
         'LongestFraction','FixedPoints'});
    writetable(cycle_table, fullfile(report_dir, 'cycles_k16.csv'));

    validation = struct();
    validation.rank_table = rank_table;
    validation.cycle_table = cycle_table;
    validation.chi3_image = chi_image;
    validation.chi3_nonlin_witness = chi_nonlin_witness;

    fprintf('Validated paper matrices for every K=4..%d.\n', max_k);
    fprintf('Maximum rank deficiency: %d; maximum repair taps: %d.\n', ...
            max(widths-prefix_rank), max(repair_taps));
    disp(rank_table(ismember(widths, [32 64 96 128 160 192 224 256]),:));
    disp(cycle_table);
end

function Y = andpair_layer(X, ascending, pair_count)
    [~,K] = size(X);
    Y = X;
    reach = 2*pair_count;
    for bit = 0:K-1
        if ascending
            if bit > K-1-reach, continue; end
            controls = bit+(1:reach);
        else
            if bit < reach, continue; end
            controls = bit-(1:reach);
        end
        value = X(:,bit+1);
        for pair = 0:pair_count-1
            value = xor(value,and(X(:,controls(2*pair+1)+1), ...
                                  X(:,controls(2*pair+2)+1)));
        end
        Y(:,bit+1) = value;
    end
end

function A = paper_matrix(K)
    if mod(K,2) == 0
        L = K/2+1; R = K/2-2;
    else
        L = (K-1)/2; R = L;
    end
    ells = (K-L):(K+R);
    assert(numel(ells) == K);
    A = false(K,K);
    % First D_ell is the MSB, hence matrix row K. Last D_ell is row 1.
    for pos = 1:K
        ell = ells(pos);
        output = K-pos+1;
        for r = 1:K
            c = ell+2-r;
            if r < c && c <= K
                A(output,r) = xor(A(output,r), true);
                A(output,c) = xor(A(output,c), true);
            end
        end
    end
end

function bits = central_bits(K)
    if mod(K,2) == 0, L = K/2+1; else, L = (K-1)/2; end
    longest_bit = K-L;
    low = max(0, min(K-3, longest_bit-1));
    bits = [low+2, low+1, low];
end

function blocks = odd_blocks(K)
    if mod(K,2) == 1
        blocks = K;
    elseif mod(K/2,2) == 1
        blocks = [K/2,K/2];
    else
        blocks = [K/2-1,K/2+1];
    end
end

function [count, longest, fixed_points] = cycle_stats(next)
    N = numel(next);
    done = false(N,1);
    visit_id = zeros(N,1,'uint32');
    visit_pos = zeros(N,1,'uint32');
    count = 0; longest = 0;
    fixed_points = nnz(double(next) == (0:N-1).');
    for start = 0:N-1
        if done(start+1), continue; end
        id = uint32(start+1);
        current = start;
        path = zeros(1,0,'uint32');
        while ~done(current+1) && visit_id(current+1) ~= id
            visit_id(current+1) = id;
            visit_pos(current+1) = uint32(numel(path)+1);
            path(end+1) = uint32(current);                         %#ok<AGROW>
            current = double(next(current+1));
        end
        if ~done(current+1) && visit_id(current+1) == id
            cycle_length = numel(path)-double(visit_pos(current+1))+1;
            count = count+1;
            longest = max(longest, cycle_length);
        end
        done(double(path)+1) = true;
    end
end

function [B, taps] = complete_rank(A)
    B = logical(A); taps = zeros(0,2); K = size(B,1);
    while gf2rank(B) < K
        [~, row_pivots] = rref2(B);
        [~, col_pivots] = rref2(B.');
        raw = find(~ismember(1:K,row_pivots),1);
        output = find(~ismember(1:K,col_pivots),1);
        old_rank = numel(row_pivots);
        B(output,raw) = ~B(output,raw);
        assert(gf2rank(B) == old_rank+1);
        taps(end+1,:) = [output-1,raw-1];                         %#ok<AGROW>
    end
end

function r = gf2rank(A)
    [~, p] = rref2(A); r = numel(p);
end

function [A,pivots] = rref2(A)
    A = logical(A); [nr,nc] = size(A); row = 1; pivots = [];
    for col = 1:nc
        offset = find(A(row:nr,col),1);
        if isempty(offset), continue; end
        pivot = row+offset-1;
        A([row pivot],:) = A([pivot row],:);
        others = find(A(:,col)); others(others==row) = [];
        if ~isempty(others), A(others,:) = xor(A(others,:),A(row,:)); end
        pivots(end+1) = col;                                      %#ok<AGROW>
        row = row+1; if row > nr, break; end
    end
end
