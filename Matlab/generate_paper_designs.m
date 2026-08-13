%% GENERATE_PAPER_DESIGNS Generate the complete rank-completed chi3 sweep.
%
% Produces the seven VHDL entities evaluated in the manuscript.  The
% anti-diagonal network and output window are generated exactly as stated in
% Equation (5); the minimum rank completion and chi3 layer are emitted only
% after that network.

paper_widths = [64 96 128 160 192 224 256];
paper_output_dir = fullfile(fileparts(mfilename('fullpath')), 'generated');

paper_designs = generate_xormap_suite( ...
    paper_widths, {'chi3'}, paper_output_dir);

fprintf('Generated %d rank-completed chi3 paper designs in %s\n', ...
    numel(paper_widths), paper_output_dir);
