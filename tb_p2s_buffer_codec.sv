module tb_p2s_buffer_codec;

  parameter int WD = 24;

  logic clk;
  logic rst_n;
  logic en, load;
  logic [WD-1:0] pdata;
  logic sdata;
  logic bclk, lrck;

  p2s_buffer_rjm_codec DUT (
                               .clk_i         ( clk   ),
                               .rst_ni        ( rst_n ),
                               .en_i          ( en    ),
                               .paralel_data_i( pdata ),
                               .load_i        ( load ),
                               .seria_data_o  ( sdata ),
                               .codec_bclk_o  ( bclk  ),
                               .codec_lrck_o  ( lrck  ));

  task show_p2s_data () ;
        $display("-----Paralell data in: %b", pdata);
    for (int i=WD-1; i>=0; i--) begin
    #10 $display("       serial data out [%2d] - %1b", i, sdata);
    end
  endtask

  always #5 clk = ~clk;
  
  always_ff@ (posedge lrck) begin
    pdata <= pdata >> 2;
  end
  
  initial begin
    clk   = 0;
    rst_n = 0;
    en    = 0;
    load  = 0;
    pdata = 24'hCA_FE_DA;

    #15 rst_n = 1;
    
    #20 en = 1;
    #30 load = 1;
    //show_p2s_data();

    #30000 $stop;
  end

endmodule
