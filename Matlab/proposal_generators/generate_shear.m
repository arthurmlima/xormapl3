function generated = generate_shear(widths, output_root)
    if nargin < 1, widths = []; end
    if nargin < 2, output_root = []; end
    generated = generate_proposal('shear',widths,output_root);
end
