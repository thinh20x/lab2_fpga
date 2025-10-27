package iir_pkg;  // HI  :33  I'M BACK
  
  parameter int      WD      = 24;
  parameter int  IIR_WD      = 32; // Intermediate width-data
  parameter int  IIR_N_TAP   = 11;
  parameter int  IIR_SOS_NUM = 6;  // The number of SOS's row

  typedef logic [IIR_WD-1:0] TYDE_SOS_COEFF_ROM [6:1]; // the sos's coeff (for 1 section only)
/*
  typedef struct {
       logic [IIR_WD-1:0] EACH_SOS_ROM [6:1]; // the sos's coeff (for 1 section only)
  } TYDE_SOS_COEFF_ROM;
  */
  
  typedef struct {
       logic [IIR_WD-1:0] sos_coeff_a [2:1];
       logic [IIR_WD-1:0] sos_coeff_b [2:0];
  } TYDE_SOS_COEFF_DATA;
  
endpackage
