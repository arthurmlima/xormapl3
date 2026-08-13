function y = xormap_reference_step(x, info)
%XORMAP_REFERENCE_STEP Bit-exact software model of generated XORmap RTL.
%
% x and y use the natural RTL indexing convention: element g+1 is
% x_reg(g), so element 1 is the least-significant state bit.

    K = info.K;
    if ~isvector(x) || numel(x) ~= K
        error('x must contain exactly K=%d bits.', K);
    end
    x = logical(x(:));

    p = logical(mod(double(info.paper_prefix_matrix)*double(x), 2));
    if strcmp(info.mode, 'baseline')
        u = p;
    else
        u = logical(mod(double(info.ranked_matrix)*double(x), 2));
    end
    y = u;

    switch info.mode
        case {'baseline', 'ranked_linear'}
            return;

        case 'shear'
            bits = info.chi3_bits + 1;
            target = bits(2);
            y(target) = xor(u(target), and(u(bits(1)), u(bits(3))));

        case 'chi3'
            bits = info.chi3_bits + 1;
            for pos = 1:3
                i0 = bits(pos);
                i1 = bits(mod(pos,3)+1);
                i2 = bits(mod(pos+1,3)+1);
                y(i0) = xor(u(i0), and(not(u(i1)), u(i2)));
            end

        case 'chi'
            block_start = K;
            for block = info.chi_blocks
                indices = block_start:-1:(block_start-block+1);
                for pos = 1:block
                    i0 = indices(pos);
                    i1 = indices(mod(pos,block)+1);
                    i2 = indices(mod(pos+1,block)+1);
                    y(i0) = xor(u(i0), and(not(u(i1)), u(i2)));
                end
                block_start = block_start-block;
            end

        case 'nl_antidiag'
            y = andpair_layer_local(u, true, 1);
            y = andpair_layer_local(y, false, 1);

        case 'nlmap'
            y = andpair_layer_local(u, true, 2);
            y = andpair_layer_local(y, false, 2);

        case 'filter'
            % The externally visible word is the registered feed-forward
            % filter of the loaded state, not the next linear state.
            y = andpair_layer_local(x, true, 2);

        case 'nlctr'
            y = f5_layer_local(u, true, info.f5_anf_masks);
            y = f5_layer_local(y, false, info.f5_anf_masks);
            % The one-step vector harness reloads every input.  Loading the
            % RTL also resets the private LFSR counter to ...0001, so its
            % first injection toggles state bit zero.
            y(1) = ~y(1);

        otherwise
            error('Unsupported mode "%s".', info.mode);
    end
end

function output = andpair_layer_local(input, ascending, pair_count)
    K = numel(input);
    output = input;
    reach = 2*pair_count;
    for bit = 0:K-1
        if ascending
            if bit > K-1-reach, continue; end
            controls = bit+(1:reach);
        else
            if bit < reach, continue; end
            controls = bit-(1:reach);
        end
        value = input(bit+1);
        for pair = 0:pair_count-1
            product = and(input(controls(2*pair+1)+1), ...
                          input(controls(2*pair+2)+1));
            value = xor(value,product);
        end
        output(bit+1) = value;
    end
end

function output = f5_layer_local(input, ascending, masks)
    K = numel(input);
    output = input;
    for bit = 0:K-1
        if ascending
            if bit > K-6, continue; end
            controls = bit+(1:5);
        else
            if bit < 5, continue; end
            controls = bit-(1:5);
        end
        value = input(bit+1);
        for mask = masks
            product = true;
            for q = 0:4
                if bitand(mask, bitshift(1,q))
                    product = and(product, input(controls(q+1)+1));
                end
            end
            value = xor(value, product);
        end
        output(bit+1) = value;
    end
end
