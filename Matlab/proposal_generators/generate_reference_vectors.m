function files = generate_reference_vectors(K, vector_count, output_root)
%GENERATE_REFERENCE_VECTORS Bit-exact vectors for every proposal interface.

    if nargin < 1 || isempty(K), K = 64; end
    if nargin < 2 || isempty(vector_count), vector_count = 128; end
    if nargin < 3 || isempty(output_root)
        repo_root = fileparts(fileparts(fileparts(mfilename('fullpath'))));
        output_root = fullfile(repo_root,'results','proposals','vectors');
    end
    if ~exist(output_root,'dir'), mkdir(output_root); end

    matlab_dir = fileparts(fileparts(mfilename('fullpath')));
    addpath(matlab_dir);
    modes = {'baseline','ranked_linear','shear','chi3','chi', ...
             'nl_antidiag','nlmap','filter','nlctr'};
    files = cell(numel(modes),1);
    for mode_index = 1:numel(modes)
        mode = modes{mode_index};
        files{mode_index} = fullfile(output_root, ...
            sprintf('k%d_%s.vec',K,mode));
        write_xormap_vectors(K,mode,files{mode_index},vector_count);
    end
end
