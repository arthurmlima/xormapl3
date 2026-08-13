function generated = generate_proposal(mode, widths, output_root)
%GENERATE_PROPOSAL Generate one proposal across comparable paper widths.

    if nargin < 2 || isempty(widths), widths = [64 96 128 160 192 224 256]; end
    generator_dir = fileparts(mfilename('fullpath'));
    matlab_dir = fileparts(generator_dir);
    if nargin < 3 || isempty(output_root)
        output_root = fullfile(matlab_dir, 'generated', 'proposals');
    end
    mode = lower(char(mode));
    output_dir = fullfile(output_root, mode);
    if ~exist(output_dir, 'dir'), mkdir(output_dir); end

    generated = cell(numel(widths),1);
    for width_index = 1:numel(widths)
        K = widths(width_index);                                      %#ok<NASGU>
        xormap_mode = mode;                                          %#ok<NASGU>
        paper_window = true;                                         %#ok<NASGU>
        l = [];                                                      %#ok<NASGU>
        if strcmp(mode,'nlctr')
            counter_width = min(64,K);                               %#ok<NASGU>
        end
        run(fullfile(matlab_dir,'Genvhd_xormap.m'));
        generated{width_index} = xormap_info;
    end
end
