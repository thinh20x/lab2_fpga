SOS_LOW_TAP = SOS_q ;
G_LOW_TAP   = G_q   ;

scale_factor = 2^20;
gains_int24  = round(  G_LOW_TAP * scale_factor);   % float --> int 24-bit
coeff_int24  = round(SOS_LOW_TAP * scale_factor);   % float --> int 24-bit

coeff_int24(coeff_int24 >  2^23 - 1) =  2^23 - 1;  % SOS MAX
coeff_int24(coeff_int24 < -2^23    ) = -2^23;      % SOS min

gains_int24(gains_int24 >  2^23 - 1) =  2^23 - 1;  % GAINS MAX
gains_int24(gains_int24 < -2^23    ) = -2^23;      % GAINS min

output_folder = 'iir_tdfii_coeff_11tap_2k_vers8';  % Create folder
if ~exist(output_folder, 'dir')
    mkdir(output_folder);
end

[num_rows, num_cols] = size(SOS_LOW_TAP);
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

for i = 1:num_cols
    hex_coeff = dec2hex(coeff_int24(:, i), 8);
    sos_filename  = sprintf('iir_tdfii_coeff_11tap_2k_vers8/iir_sos_nxL_n_%d.hex', i); % file-name base on Tap - Columns
    sos_fileID    =   fopen(sos_filename, 'w');        

    for j = 1:num_rows
        fprintf(sos_fileID, '%s\n', hex_coeff(j, :));                            % 8-char
    end                             
    fclose(sos_fileID);  % Đóng file
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
g_num = size(G_LOW_TAP);
hex_gains = dec2hex(gains_int24, 8);
g_filename  = sprintf('iir_tdfii_coeff_11tap_2k_vers8/iir_gain.hex'); % file-name base on Tap - Columns
g_fileID    =   fopen(g_filename, 'w');  
for g = 1:g_num
    fprintf(g_fileID, '%s\n', hex_gains(g, :));                                % 6-char
end                             
fclose(g_fileID);  % Đóng file

disp('Export files done!');
