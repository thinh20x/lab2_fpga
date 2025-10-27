module tb_piso_shift_reg;

  parameter int WD = 24;

  logic clk;
  logic rst_n;
  logic en;
  logic wren;
  logic [WD-1:0] pdata;
  logic sdata;

  en_modified_piso_shift_reg #(WD) uut (
    .clk_i   (clk),
    .rst_ni  (rst_n),
    .en_i    (en),
//    .wren_i  (wren),
    .pdata_i (pdata),
    .sdata_o (sdata)
  );

  task show_p2s_data (/*input logic [WD-1:0] pdat, input logic sdat*/) ;
        $display("-----Paralell data in: %b", pdata);
    for (int i=WD-1; i>=0; i--) begin
    #10 $display("       serial data out [%2d] - %1b", i, sdata);
    end
  endtask

  always #5 clk = ~clk;
  
  initial begin
    clk   = 0;
    rst_n = 0;
    en    = 0;
    pdata = 24'hCA_FE_DA;

    #15 rst_n = 1;
    
    #10 en = 1;
    //#10 wren = 0; // LOAD DATA
    //#10 wren = 1; // Shift
    show_p2s_data();
    #10 en = 0;

    pdata = 24'hAB_CD_FA;
    #10 en = 1;
//    #10 wren = 0; // LOAD DATA
//    #10 wren = 1; // Shift
    show_p2s_data();

    #20 $finish;
  end

endmodule
