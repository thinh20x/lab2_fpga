coeff = coeff_64tap_lp_fc2k;                       % coeff exported

scale_factor = 2^22;                            
coeff_int24 = round(coeff * scale_factor);         % float --> int 24-bit

coeff_int24(coeff_int24 >  2^23 - 1) =  2^23 - 1;  % MAX
coeff_int24(coeff_int24 < -2^23    ) = -2^23;      % min

hex_coeff = dec2hex((coeff_int24));                % dec 32-bit --> hex 8-char

fileID = fopen('coeff_fir_64tap_sine.hex', 'w');   % hex file
for i = 1:length(hex_coeff)
    fprintf(fileID, '%s\n', hex_coeff(i, 3:8));    % 6-char
end
fclose(fileID);
