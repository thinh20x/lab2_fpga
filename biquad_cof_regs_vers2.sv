module biquad_cof_regs_vers2
import iir_pkg::*;
 #( parameter int WD, SOS_NUM )
  (
    output  TYDE_SOS_COEFF_DATA  sos_o  [SOS_NUM  :1]
  );
  
  TYDE_SOS_COEFF_ROM          HEX_ROM_DATA   [SOS_NUM:1];
  
  logic [WD-1+8:0]  h_column_1 [SOS_NUM -1:0];
  logic [WD-1+8:0]  h_column_2 [SOS_NUM -1:0];
  logic [WD-1+8:0]  h_column_3 [SOS_NUM -1:0];
  logic [WD-1+8:0]  h_column_4 [SOS_NUM -1:0];
  logic [WD-1+8:0]  h_column_5 [SOS_NUM -1:0];
  logic [WD-1+8:0]  h_column_6 [SOS_NUM -1:0];
  
  initial begin
        $readmemh("samples/matlabs/iir_tdfii_coeff_11tap_2k_vers9/iir_sos_nxL_n_1.hex",  h_column_1);  // COLUMN 1 of SOS matrix
        $readmemh("samples/matlabs/iir_tdfii_coeff_11tap_2k_vers9/iir_sos_nxL_n_2.hex",  h_column_2);  // COLUMN 2 of SOS matrix
        $readmemh("samples/matlabs/iir_tdfii_coeff_11tap_2k_vers9/iir_sos_nxL_n_3.hex",  h_column_3);  // COLUMN 3 of SOS matrix
        $readmemh("samples/matlabs/iir_tdfii_coeff_11tap_2k_vers9/iir_sos_nxL_n_4.hex",  h_column_4);  // COLUMN 4 of SOS matrix
        $readmemh("samples/matlabs/iir_tdfii_coeff_11tap_2k_vers9/iir_sos_nxL_n_5.hex",  h_column_5);  // COLUMN 5 of SOS matrix
        $readmemh("samples/matlabs/iir_tdfii_coeff_11tap_2k_vers9/iir_sos_nxL_n_6.hex",  h_column_6);  // COLUMN 6 of SOS matrix
       
        for (int i=1; i<SOS_NUM+1; i++) begin           // For each STAGE ( ROW    ) of SOS
           /*     hex_o[i].EACH_SOS_ROM[1] = h_column_1[i-1];    // For each COEFF ( COLUMN ) in STAGE ( ROW    )
                hex_o[i].EACH_SOS_ROM[2] = h_column_2[i-1];
                hex_o[i].EACH_SOS_ROM[3] = h_column_3[i-1];
                hex_o[i].EACH_SOS_ROM[4] = h_column_4[i-1];
                hex_o[i].EACH_SOS_ROM[5] = h_column_5[i-1];
                hex_o[i].EACH_SOS_ROM[6] = h_column_6[i-1];*/
                HEX_ROM_DATA[i][1] = h_column_1[i-1];    // For each COEFF ( COLUMN ) in STAGE ( ROW    )
                HEX_ROM_DATA[i][2] = h_column_2[i-1];
                HEX_ROM_DATA[i][3] = h_column_3[i-1];
                HEX_ROM_DATA[i][4] = h_column_4[i-1];
                HEX_ROM_DATA[i][5] = h_column_5[i-1];
                HEX_ROM_DATA[i][6] = h_column_6[i-1];
        end
  end
  
  genvar k;
  generate
    for (k=1; k<SOS_NUM+1; k++) begin: SOS_OUT
        assign sos_o[k].sos_coeff_a = HEX_ROM_DATA[k][6:5];
        assign sos_o[k].sos_coeff_b = HEX_ROM_DATA[k][3:1];
    end
  endgenerate
  
endmodule
