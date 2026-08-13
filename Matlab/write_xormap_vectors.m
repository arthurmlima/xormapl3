function info = write_xormap_vectors(K, mode, vector_file, vector_count)
%WRITE_XORMAP_VECTORS Create exact one-step vectors for RTL simulation.

    if nargin < 4 || isempty(vector_count), vector_count = 256; end
    if nargin < 3 || isempty(vector_file)
        vector_file = fullfile(tempdir, sprintf('xormap_%d_%s.vec',K,mode));
    end

    script_dir = fileparts(mfilename('fullpath'));
    xormap_mode = mode;                                                %#ok<NASGU>
    paper_window = true;                                               %#ok<NASGU>
    l = [];                                                            %#ok<NASGU>
    output_dir = fullfile(script_dir, 'generated');                    %#ok<NASGU>
    run(fullfile(script_dir, 'Genvhd_xormap.m'));
    info = xormap_info;

    X = false(vector_count, K);
    next_row = 1;
    special = {false(K,1), true(K,1)};
    for bit = 1:min(K,32)
        e = false(K,1); e(bit) = true;
        special{end+1} = e;                                           %#ok<AGROW>
    end
    for n = 1:min(numel(special),vector_count)
        X(n,:) = special{n};
        next_row = n+1;
    end
    rng(5489,'twister');
    if next_row <= vector_count
        X(next_row:end,:) = rand(vector_count-next_row+1,K) >= 0.5;
    end

    fileID = fopen(vector_file,'w');
    if fileID == -1, error('Failed to open %s.',vector_file); end
    cleanup_file = onCleanup(@() fclose(fileID));
    for n = 1:vector_count
        x = X(n,:).';
        y = xormap_reference_step(x,info);
        if strcmp(info.mode,'filter')
            state_next = logical(mod(double(info.primitive_matrix)*double(x),2));
            y_next = xormap_reference_step(state_next,info);
            fprintf(fileID,'%s %s %s\n',bits_to_hex(x),bits_to_hex(y), ...
                    bits_to_hex(y_next));
        else
            fprintf(fileID,'%s %s\n',bits_to_hex(x),bits_to_hex(y));
        end
    end
    clear cleanup_file;
    fprintf('Wrote %d vectors to %s\n',vector_count,vector_file);
end

function h = bits_to_hex(bits)
    bits = logical(bits(:));
    nibbles = ceil(numel(bits)/4);
    h = repmat('0',1,nibbles);
    alphabet = '0123456789ABCDEF';
    for nibble = 0:nibbles-1
        value = 0;
        for offset = 0:3
            bit = 4*nibble+offset+1;
            if bit <= numel(bits) && bits(bit)
                value = value+2^offset;
            end
        end
        h(nibbles-nibble) = alphabet(value+1);
    end
end
