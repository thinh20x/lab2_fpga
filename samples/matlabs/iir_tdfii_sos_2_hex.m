SOS_LOW_TAP = SOS_q ;
G_LOW_TAP   = G_q   ;
[b_tdfii, a_tdfii] = sos2tf(SOS_LOW_TAP,G_LOW_TAP);
%b_tdfii = Num;
%a_tdfii = Den;

coeff = tf2sos(b_tdfii, a_tdfii);                  % coeff-sos exported with embedded overall-gain

%scale_factor = 2^23;                            
%coeff_int24 = round(coeff * scale_factor);         % float --> int 24-bit

%coeff_int24(coeff_int24 >  2^23 - 1) =  2^23 - 1;  % MAX
%coeff_int24(coeff_int24 < -2^23    ) = -2^23;      % min5
scale_factor = 2^21;
coeff_int24 = round(coeff * scale_factor);         % float --> int 24-bit

%coeff_int24(coeff_int24 >  2^23 - 1) =  2^23 - 1;  % MAX
%coeff_int24(coeff_int24 < -2^23    ) = -2^23;      % min

output_folder = 'iir_tdfii_coeff_11tap_2k_vers5';        % Create folder
if ~exist(output_folder, 'dir')
    mkdir(output_folder);
end

[num_rows, num_cols] = size(coeff_int24);

for i = 1:num_cols
    hex_coeff = dec2hex(coeff_int24(:, i), 8);
    filename  = sprintf('iir_tdfii_coeff_11tap_2k_vers5/iir_sos_nxL_n_%d.hex', i); % file-name base on Tap - Columns
    fileID = fopen(filename, 'w');        

    for j = 1:num_rows
        fprintf(fileID, '%s\n', hex_coeff(j, 3:8));                                % 6-char
    end                             
    fclose(fileID);  % Đóng file
end

disp('Export files done!');
