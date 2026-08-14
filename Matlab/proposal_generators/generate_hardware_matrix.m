function manifest = generate_hardware_matrix(widths, counter_widths, output_root)
%GENERATE_HARDWARE_MATRIX Emit every RTL configuration in the unified study.
%
% This includes the eight non-counter architectures at every K and NLCTR at
% each requested 16/32/64-bit counter width.  Each NLCTR counter variant is
% written to a separate directory because the public VHDL entity name is
% intentionally identical across counter widths.

    if nargin < 1 || isempty(widths)
        widths = [64 96 128 160 192 224 256];
    end
    if nargin < 2 || isempty(counter_widths)
        counter_widths = [16 32 64];
    end
    if nargin < 3 || isempty(output_root)
        matlab_dir = fileparts(fileparts(mfilename('fullpath')));
        output_root = fullfile(matlab_dir, 'generated', 'hardware_matrix');
    end

    matlab_dir = fileparts(fileparts(mfilename('fullpath')));
    generator = fullfile(matlab_dir, 'Genvhd_xormap.m');
    modes = {'baseline','ranked_linear','shear','chi3','chi', ...
             'nl_antidiag','nlmap','filter'};
    entries = struct('id', {}, 'mode', {}, 'K', {}, 'counter_width', {}, ...
                     'top', {}, 'hdl', {});

    for mode_index = 1:numel(modes)
        mode = modes{mode_index};
        output_dir = fullfile(output_root, mode);                    %#ok<NASGU>
        for width_index = 1:numel(widths)
            K = widths(width_index);                                %#ok<NASGU>
            xormap_mode = mode;                                     %#ok<NASGU>
            paper_window = true;                                    %#ok<NASGU>
            l = [];                                                  %#ok<NASGU>
            run(generator);
            entry.id = sprintf('%s__k%d__all__msb__burn0', mode, K);
            entry.mode = mode;
            entry.K = K;
            entry.counter_width = 0;
            entry.top = sprintf('Ben_xormap_%d_%s', K, mode);
            entry.hdl = fullfile(output_dir, [entry.top '.vhd']);
            entries(end+1) = entry;                                 %#ok<AGROW>
        end
    end

    for width_index = 1:numel(widths)
        K = widths(width_index);                                    %#ok<NASGU>
        for counter_index = 1:numel(counter_widths)
            counter_width = counter_widths(counter_index);           %#ok<NASGU>
            if counter_width > K
                continue;
            end
            xormap_mode = 'nlctr';                                  %#ok<NASGU>
            paper_window = true;                                    %#ok<NASGU>
            l = [];                                                  %#ok<NASGU>
            output_dir = fullfile(output_root, ...
                sprintf('nlctr_ctr%d', counter_width));              %#ok<NASGU>
            run(generator);
            entry.id = sprintf('nlctr__k%d__ctr%d__all__msb__burn0', ...
                K, counter_width);
            entry.mode = 'nlctr';
            entry.K = K;
            entry.counter_width = counter_width;
            entry.top = sprintf('Ben_xormap_%d_nlctr', K);
            entry.hdl = fullfile(output_dir, [entry.top '.vhd']);
            entries(end+1) = entry;                                 %#ok<AGROW>
        end
    end

    manifest.schema = 'xormap-hardware-matrix-v1';
    manifest.widths = widths;
    manifest.counter_widths = counter_widths;
    manifest.configuration_count = numel(entries);
    manifest.configurations = entries;
    if ~exist(output_root, 'dir'), mkdir(output_root); end
    manifest_path = fullfile(output_root, 'hardware_matrix_manifest.json');
    file_id = fopen(manifest_path, 'w');
    if file_id < 0
        error('Cannot write %s.', manifest_path);
    end
    cleaner = onCleanup(@() fclose(file_id));                        %#ok<NASGU>
    fprintf(file_id, '%s\n', jsonencode(manifest, 'PrettyPrint', true));
    fprintf('Generated %d hardware configurations in %s\n', ...
        numel(entries), output_root);
end
