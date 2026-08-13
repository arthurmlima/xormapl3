%% GENERATE_NLCTR_DESIGNS Generate the recommended nonlinear-counter sweep.
%
% Preserves the paper's anti-diagonal prefix exactly, applies the minimum
% rank completion, then adds two triangular degree-4 layers and a 64-bit
% primitive-LFSR period anchor.  All paper widths are at least 64 bits.

nlctr_widths = [64 96 128 160 192 224 256];
nlctr_output_dir = fullfile(fileparts(mfilename('fullpath')), 'generated');
counter_width = 64; %#ok<NASGU>

nlctr_designs = generate_xormap_suite( ...
    nlctr_widths, {'nlctr'}, nlctr_output_dir);

fprintf('Generated %d nonlinear-counter designs in %s\n', ...
    numel(nlctr_widths), nlctr_output_dir);
