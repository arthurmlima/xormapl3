function generated = generate_xormap_suite(widths, modes, output_dir)
%GENERATE_XORMAP_SUITE Generate comparable paper-prefix XORmap variants.
%
% generated = generate_xormap_suite([64 96 256], ...
%     {'baseline','chi3'}, fullfile(pwd,'generated'));
%
% Each width is regenerated with Equation (5)'s window. The script computes
% the required number of post-prefix rank taps, so K=96 and K=192 correctly
% receive two taps while the other paper widths currently receive one.

    if nargin < 1 || isempty(widths), widths = 64; end
    if nargin < 2 || isempty(modes)
        % The paper design is the rank-completed chi3 construction.  Other
        % modes remain available only when explicitly requested as controls.
        modes = {'chi3'};
    end
    if nargin < 3 || isempty(output_dir)
        output_dir = fullfile(fileparts(mfilename('fullpath')), 'generated');
    end
    if ischar(modes) || isstring(modes), modes = cellstr(modes); end

    generator = fullfile(fileparts(mfilename('fullpath')), 'Genvhd_xormap.m');
    generated = cell(numel(widths), numel(modes));
    for width_index = 1:numel(widths)
        for mode_index = 1:numel(modes)
            K = widths(width_index);                              %#ok<NASGU>
            xormap_mode = modes{mode_index};                      %#ok<NASGU>
            paper_window = true;                                 %#ok<NASGU>
            if strcmpi(xormap_mode, 'nlctr')
                counter_width = min(64, K);                       %#ok<NASGU>
            end
            l = []; % Recompute Equation (5)'s even/odd offset every run.
            run(generator);
            generated{width_index,mode_index} = xormap_info;
        end
    end
end
