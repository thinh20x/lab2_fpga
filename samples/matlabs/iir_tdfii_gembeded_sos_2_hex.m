SOS_LOW_TAP  = SOS_q ;
G_LOW_TAP    = G_q   ;
scale_factor = 2^20;

[num_rows, num_cols] = size(SOS_LOW_TAP);

sos_coeff = SOS_q;
for q = 1:num_rows
        sos_coeff(q ,1:3) = SOS_LOW_TAP(q,1:3) * G_LOW_TAP(q); % scale just the b coefficients(1:3) by g.
end 

sos_coeff_int24  = round(  sos_coeff * scale_factor);   % float --> int 24-bit

sos_coeff_int24(sos_coeff >  2^23 - 1) =  2^23 - 1;  % SOS MAX
sos_coeff_int24(sos_coeff < -2^23    ) = -2^23;      % SOS min

output_folder = 'iir_tdfii_coeff_11tap_2k_vers9';  % Create folder
if ~exist(output_folder, 'dir')
    mkdir(output_folder);
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

for i = 1:num_cols
    hex_coeff = dec2hex(sos_coeff_int24(:, i), 8);
    sos_filename  = sprintf('iir_tdfii_coeff_11tap_2k_vers9/iir_sos_nxL_n_%d.hex', i); % file-name base on Tap - Columns
    sos_fileID    =   fopen(sos_filename, 'w');        

    for j = 1:num_rows
        fprintf(sos_fileID, '%s\n', hex_coeff(j, :));                            % 8-char
    end                             
    fclose(sos_fileID);  % Đóng file
end

disp('Export files done!');
