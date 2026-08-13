function suite = generate_all_proposals(widths, output_root)
%GENERATE_ALL_PROPOSALS Generate every viable proposal in the study.

    if nargin < 1 || isempty(widths), widths = [64 96 128 160 192 224 256]; end
    if nargin < 2 || isempty(output_root)
        matlab_dir = fileparts(fileparts(mfilename('fullpath')));
        output_root = fullfile(matlab_dir,'generated','proposals');
    end
    modes = {'baseline','ranked_linear','shear','chi3','chi', ...
             'nl_antidiag','nlmap','filter','nlctr'};
    suite = struct();
    for mode_index = 1:numel(modes)
        mode = modes{mode_index};
        suite.(mode) = generate_proposal(mode,widths,output_root);
    end
end
