function data = primitive_completion_data(K)
%PRIMITIVE_COMPLETION_DATA Audited sparse taps for the filter proposal.
%
% Rows are [output_bit+1 raw_bit+1].  The hexadecimal characteristic
% polynomials were verified primitive by find_primitive_taps.py using the
% complete prime factorization of 2^K-1 from pkg/python-verification/facs.json.

    switch K
        case 16
            data.extra_taps = [6 12];
            data.polynomial_hex = '1BAFD';
            data.seed = 1; data.trial = 16;
        case 32
            data.extra_taps = [22 22];
            data.polynomial_hex = '1FEE1DCCF';
            data.seed = 3; data.trial = 55;
        case 64
            data.extra_taps = [3 48; 23 58; 36 29];
            data.polynomial_hex = '14A76CD7697CC5525';
            data.seed = 8; data.trial = 399;
        case 96
            data.extra_taps = [35 48; 82 3];
            data.polynomial_hex = '17DCC4BDD56E394A62F81E725';
            data.seed = 4; data.trial = 114;
        case 128
            data.extra_taps = [60 76];
            data.polynomial_hex = '1E31D37019A22E8DF1CA6E077A5C5A58D';
            data.seed = 3; data.trial = 17;
        case 160
            data.extra_taps = [41 57; 59 121];
            data.polynomial_hex = '178CEF9081C9B14D297E073512DC662D039105E21';
            data.seed = 3; data.trial = 120;
        case 192
            data.extra_taps = [128 185; 89 120; 21 42];
            data.polynomial_hex = '1068462C645D502041BBFFAAFDFAA18F43C641FABD519B581';
            data.seed = 2; data.trial = 231;
        case 224
            data.extra_taps = [48 106; 3 61; 56 42; 159 184; 112 140];
            data.polynomial_hex = '1EC58D38B9AA40A080E05325A74C67279928979AE3287228CA95A19E9';
            data.seed = 2; data.trial = 33;
        case 256
            data.extra_taps = [198 104; 188 236; 156 245; 241 159];
            data.polynomial_hex = '171D37E5AF60082A2823BB68B254E47A56905801F4B13A06EE0BF0B1A00C306FD';
            data.seed = 7; data.trial = 38;
        otherwise
            error('No audited primitive completion is stored for K=%d.',K);
    end
end
