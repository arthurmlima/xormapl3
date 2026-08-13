function generated = generate_nl_antidiag(widths, output_root)
    if nargin < 1, widths = []; end
    if nargin < 2, output_root = []; end
    generated = generate_proposal('nl_antidiag',widths,output_root);
end
