`timescale 1ns/1ps
  
module tb_IIR ();
import iir_pkg::*;

  localparam FILE_PATH = "samples/mems/sine.hex";
  localparam OUT_PATH  = "samples/mems/sine_out.hex";
  localparam FREQ = 100_000_000;
  
  localparam PERIOD      = 1_000_000_000/FREQ;
  localparam HALF_PERIOD = PERIOD/2          ;

  // Testbench signals
  reg               clk, reset_n, en_i;
  reg  [WD-1:0] data_in ;
  wire [WD-1:0] data_out;
  
  integer file, status, outfile;

  real analog_in, analog_out;
  assign analog_in  = $itor($signed(data_in));
  assign analog_out = $itor($signed(data_out));

  // Instantiate the FIR filter module
  cascade_sos_iir_filter  #(.WD(24), .IIR_WD(32), .SOS_NUM( 6 ))  dut (
                                              .clk_i  ( clk      ),
                                              .en_i   ( en_i     ),
                                              .rst_ni ( reset_n  ),
                                              .IN     ( data_in  ),
                                              .OUT    ( data_out ));

  // Clock generation
  always #HALF_PERIOD clk = ~clk;

  // Test procedure
  initial begin
    // Initialize inputs
    clk     = 0;
    reset_n = 0;
    data_in = 0;
    en_i    = 0;
    // Apply reset
    #PERIOD reset_n = 1;  // Deassert reset after a period
    #2000   en_i    = 1;
    // Read hex file
    file    = $fopen(FILE_PATH,"r");
    outfile = $fopen(OUT_PATH, "w");
    if (file == 0)    $error("Hex file not opened");
    if (outfile == 0) $error("Output file not opened");
    do begin
      status = $fscanf(file, "%h", data_in);
      @(posedge clk);
      $fdisplay(outfile, "%h", data_out);
    end while ( !$feof(file) && (status == 1)) ; 

    // Wait for a while to observe output
    #20000 $stop; 
    $finish;  // Stop simulation after 100 time units
    $fclose(file);
    $fclose(outfile);
  end


endmodule