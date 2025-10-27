import iir_pkg::*;

module cascade_sos_iir_filter
 #( parameter int WD, SOS_NUM, IIR_WD )
  (
    input  logic          clk_i,
    input  logic          en_i,
    input  logic          rst_ni,
  
    input  logic [WD-1:0] IN,
  
    output logic [WD-1:0] OUT
  );
  
  TYDE_SOS_COEFF_DATA       COEFF_SOS_DATA   [SOS_NUM:1];

  logic   [IIR_WD-1:0]  IO_SOS_DATA  [SOS_NUM:0];
  
  sos_coeff_gen_from_files  #(.WD(WD), .SOS_NUM( SOS_NUM )) COFF (.sos_o ( COEFF_SOS_DATA ));
  
  genvar i;
  generate
      for (i = 1; i < SOS_NUM+1 ; i = i + 1) begin : DIRECT_2_TRANS
          direct_ii_sos_iir_stage  #(.IIR_WD(IIR_WD)) SOS (
                                     .clk_i          ( clk_i               ),
                                     .en_i           (  en_i               ),
                                     .rst_ni         ( rst_ni              ),
                                     .sample_i       (    IO_SOS_DATA[i-1] ),
                                     .sos_coeff_i    ( COEFF_SOS_DATA[i]   ),
                                     .respond_o      (    IO_SOS_DATA[i]   ));
      end
  endgenerate

  signed_sample_extend #(.S_WD( WD ), .L_WD( IIR_WD ))  IN_EXTEND  (
                                     .data_i  ( IN              ),
                                     .signed_i(           1'b1  ),
                                     .data_o  ( IO_SOS_DATA[0]  ));
  
  assign  OUT  = IO_SOS_DATA[SOS_NUM][WD-1:0];
  
endmodule
  
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  
module direct_ii_sos_iir_stage
  #( parameter int IIR_WD )
   (
    input  logic  clk_i,
    input  logic  en_i,
    input  logic  rst_ni,
  
    input  logic  [IIR_WD-1:0]  sample_i,
  
    input  TYDE_SOS_COEFF_DATA  sos_coeff_i,
  
    output logic  [IIR_WD-1:0]  respond_o
   );

  logic [IIR_WD-1:0]    sum_w_0 ;
  logic [IIR_WD-1:0]   gain_w_0 ;
  logic [IIR_WD-1:0]    sum_y_0 ;
  
  logic [IIR_WD-1:0]  delay_w_1   ;
  logic [IIR_WD-1:0]   gain_w_1_a ;
  logic [IIR_WD-1:0]   gain_w_1_b ;
  
  logic [IIR_WD-1:0]  delay_w_2   ;
  logic [IIR_WD-1:0]   gain_w_2_a ;
  logic [IIR_WD-1:0]   gain_w_2_b ;
  
  logic [IIR_WD-1:0]    sum_w_21_a ;
  logic [IIR_WD-1:0]    sum_w_21_b ;
  
  logic [IIR_WD-1:0]  a_coeff_to_mul [2:1] ;
  logic [IIR_WD-1:0]  b_coeff_to_mul [2:0] ;
  
  assign a_coeff_to_mul [2] = ~ sos_coeff_i.sos_coeff_a[2] + 'b1;
  assign a_coeff_to_mul [1] = ~ sos_coeff_i.sos_coeff_a[1] + 'b1;
  
  assign b_coeff_to_mul [2] =   sos_coeff_i.sos_coeff_b[2];
  assign b_coeff_to_mul [1] =   sos_coeff_i.sos_coeff_b[1];
  assign b_coeff_to_mul [0] =   sos_coeff_i.sos_coeff_b[0];
  
  filter_mul_n_shift  #(.WD(IIR_WD), .SHIFT_NUM(20))  MUL_W0   ( .A(   sum_w_0   ), .B( b_coeff_to_mul[0] ), .P( gain_w_0   ));
  filter_mul_n_shift  #(.WD(IIR_WD), .SHIFT_NUM(20))  MUL_W1A  ( .A( delay_w_1   ), .B( a_coeff_to_mul[1] ), .P( gain_w_1_a ));
  filter_mul_n_shift  #(.WD(IIR_WD), .SHIFT_NUM(20))  MUL_W1B  ( .A( delay_w_1   ), .B( b_coeff_to_mul[1] ), .P( gain_w_1_b ));
  filter_mul_n_shift  #(.WD(IIR_WD), .SHIFT_NUM(20))  MUL_W2A  ( .A( delay_w_2   ), .B( a_coeff_to_mul[2] ), .P( gain_w_2_a ));
  filter_mul_n_shift  #(.WD(IIR_WD), .SHIFT_NUM(20))  MUL_W2B  ( .A( delay_w_2   ), .B( b_coeff_to_mul[2] ), .P( gain_w_2_b ));
  
  filter_add          #(.WD(IIR_WD))                  ADD_W0   ( .A(  sample_i   ), .B(   sum_w_21_a      ), .S( sum_w_0      ));
  filter_add          #(.WD(IIR_WD))                  ADD_Y0   ( .A(  gain_w_0   ), .B(   sum_w_21_b      ), .S( sum_y_0      ));
  filter_add          #(.WD(IIR_WD))                  ADD_W21A ( .A(  gain_w_1_a ), .B(  gain_w_2_a       ), .S( sum_w_21_a   ));
  filter_add          #(.WD(IIR_WD))                  ADD_W21B ( .A(  gain_w_1_b ), .B(  gain_w_2_b       ), .S( sum_w_21_b   ));
  
  filter_delay  #(.WD(IIR_WD))   DELAY_01 ( .clk_i( clk_i  ), .en_i( en_i ), .rst_ni( rst_ni ), .in(   sum_w_0 ), .out( delay_w_1 ));
  filter_delay  #(.WD(IIR_WD))   DELAY_12 ( .clk_i( clk_i  ), .en_i( en_i ), .rst_ni( rst_ni ), .in( delay_w_1 ), .out( delay_w_2 ));
  
  assign respond_o = sum_y_0;
  
endmodule: direct_ii_sos_iir_stage
  
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  

module sos_coeff_gen_from_files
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
  
endmodule: sos_coeff_gen_from_files
  
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  
module filter_delay
 #( parameter int WD )
  (
    input  logic clk_i,
    input  logic en_i,
    input  logic rst_ni,
  
    input  logic [WD-1:0] in,
  
    output logic [WD-1:0] out
);
  
  always_ff @ ( posedge clk_i, negedge rst_ni ) begin
    if      ( ~rst_ni )  out <= 'b0;
    else if (   en_i  )  out <= in;
    else                 out <= out;
  end
  
endmodule: filter_delay
  
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  
module filter_mul_n_shift
 # ( parameter int WD, SHIFT_NUM )
   (
    input  signed [WD-1:0] A,
    input  signed [WD-1:0] B,
    output signed [WD-1:0] P
   );
  
  logic [2*WD-1:0] MUL;
  
  assign MUL = A * B ;
  assign P   = MUL[WD-1+SHIFT_NUM:SHIFT_NUM]; //  assign P   = MUL >>> SHIFT_NUM;
  
endmodule: filter_mul_n_shift
  
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  
module filter_add
 # ( parameter int WD )
   (
    input  logic [WD-1:0] A,
    input  logic [WD-1:0] B,
    output logic [WD-1:0] S
   );
  
  assign S = A + B ;
  
endmodule: filter_add
  
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  
module signed_sample_extend
#  ( parameter int S_WD, L_WD ) // small or large data-width
   (
    input  logic [S_WD-1:0]  data_i,
    input  logic             signed_i,
    output logic [L_WD-1:0]  data_o
   );

  logic [L_WD-1:S_WD]   s_data_ex;  //   signed extend
  logic [L_WD-1:S_WD]  us_data_ex;  // unsigned extend
  logic [L_WD-1:S_WD]     data_ex;  //          extend selected by signed_i

  always_comb begin
    for (int i=S_WD; i<L_WD ; i++ ) begin
       us_data_ex[i] =         1'b0;
        s_data_ex[i] = data_i[S_WD-1];
    end
  end
  
  assign data_ex = ( signed_i ) ? s_data_ex : us_data_ex ;
  assign data_o  = {data_ex, data_i};
  
endmodule
  