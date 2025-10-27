module p2s_buffer_codec
  (
    input  logic        clk_i, //12Mhz
    input  logic        rst_ni,
    input  logic        en_i,
    
    input  logic        load_i,
    input  logic [23:0] paralel_data_i,
    
    output logic  seria_data_o,
    output logic  codec_bclk_o,
    output logic  codec_lrck_o
  );
  
  parameter READY    = 2'd0;
  parameter SENDING  = 2'd1;
  parameter WAITING  = 2'd2;
  
/////////////////////////////////////////////////////////////* FSM */ BEGIN 
  
  logic  [7:0] clk_count;
  logic  [4:0] bit_count;

  logic  [1:0] now_state, nxt_state; // now - next state
  logic  pre_lrck, bclk , lrck;
  
  logic  sending     , left_2_right, right_2_left;
  logic  send_out_24b, count_up_125, count_up_250;
//  logic  fsm_rstn;
  
  assign send_out_24b = ~|(bit_count ^ {5'd23 }); // set when count bit to 24  (23'th)
  assign count_up_125 = ~|(clk_count ^ {8'd125}); // set when count clk to 125
  assign count_up_250 = ~|(clk_count ^ {8'd250}); // set when count clk to 250
//  assign fsm_rstn = rst_ni && ~count_up_250;
  
  
  always_ff@(posedge clk_i, negedge rst_ni) begin: LRCK_SOS
    if      (~rst_ni)  begin
                            left_2_right <= 1'b0;
                            right_2_left <= 1'b0;
                       end
    else               begin
                            left_2_right <= count_up_125;
                            right_2_left <= count_up_250;
                       end
  end
  
  always_ff@(posedge clk_i, negedge rst_ni) begin: STATE_TRANS
    if      ( ~rst_ni )  begin
                            now_state <= READY;
                            clk_count <= 8'b0;
                            bit_count <= 5'b0;
                            pre_lrck  <= 1'b0;
                         end
    else if (  en_i )    begin
                            now_state <= nxt_state;
                            clk_count <= ( count_up_250 ) ? 8'b1 : ( load_i  ) ? ( clk_count + 1 ) : clk_count;
                            bit_count <= ( sending ) ? ( bit_count + 1 ) : 5'b0;
                            pre_lrck  <= lrck;
                         end
  end
  
  
  always_comb begin: CASE_OF_STATES
   case ( now_state )
    READY     : begin
                 if      ( load_i  )     begin
                                                    nxt_state = SENDING;
                                                    lrck      = 1'b1;
                                                    sending   = 1'b1;
                                         end
                 else                      begin
                                                    nxt_state = READY;
                                                    lrck      = 1'b0;
                                                    sending   = 1'b0;
                                           end
                end
    SENDING  : begin
                 if      ( send_out_24b )  begin
                                                    nxt_state = WAITING;
                                                    lrck      = pre_lrck;
                                                    sending   = 1'b0;
                                           end
                 else if ( left_2_right )  begin
                                                    nxt_state = SENDING;
                                                    lrck      = 1'b0;
                                                    sending   = 1'b1;
                                           end
                 else if ( right_2_left )  begin
                                                    nxt_state = SENDING;
                                                    lrck      = 1'b1;
                                                    sending   = 1'b1;
                                           end
                 else                      begin
                                                    nxt_state = SENDING;
                                                    lrck      = pre_lrck;
                                                    sending   = 1'b1;
                                           end
                end
    WAITING   : begin
                 if      ( count_up_125 )  begin
                                                    nxt_state = SENDING;
                                                    lrck      = pre_lrck;
                                                    sending   = 1'b0;
                                           end
                 else if ( count_up_250 )  begin
                                                    nxt_state = SENDING;
                                                    lrck      = pre_lrck;
                                                    sending   = 1'b0;
                                           end
                 else                      begin
                                                    nxt_state = WAITING;
                                                    lrck      = pre_lrck;
                                                    sending   = 1'b0;
                                           end
                end
    default   : begin
                                                    nxt_state = READY;
                                                    lrck      = 1'b0;
                                                    sending   = 1'b0;
                end
  endcase
  end
/////////////////////////////////////////////////////////////* FSM */ END
  
  
  
/////////////////////////////////////////////////////////////*  SAMPING P-DATA IN */ BEGIN
  
  logic  [23:0] now_pdata;
  logic  sample_clk;
  assign sample_clk = ~lrck;
  
/////////////////////////////////////////////////////////////*  SAMPING P-DATA IN */ END
  
  
  
/////////////////////////////////////////////////////////////* PISO */ BEGIN
  logic  sdata;
  logic  shift;

  assign bclk  = ( sending ) ? ( ~clk_i ) : 1'b1;
  
//  assign shift = en_i ? ( sending || lrck ) : 1'b0;
  
  piso_shift_reg #(.WD(24)) PISO_REG (
                                           .clk_i   ( clk_i     ),
                                           .rst_ni  ( rst_ni    ),
                                           .en_i    ( en_i      ),
                                           .wren_i  ( sending   ),
                                           .pdata_i ( now_pdata ),
                                           .sdata_o ( sdata     ));

/////////////////////////////////////////////////////////////* PISO */ END
  
  
  
  
  
/////////////////////////////////////////////////////////////* OUTPUT */ BEGIN

  assign codec_bclk_o = bclk;
  assign codec_lrck_o = lrck;
  assign seria_data_o = sdata;

/////////////////////////////////////////////////////////////* OUTPUT */ END

endmodule
