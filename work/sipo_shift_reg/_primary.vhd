library verilog;
use verilog.vl_types.all;
entity sipo_shift_reg is
    generic(
        WD              : vl_notype
    );
    port(
        clk_i           : in     vl_logic;
        rst_ni          : in     vl_logic;
        en_i            : in     vl_logic;
        wren_i          : in     vl_logic;
        sdata_i         : in     vl_logic;
        pdata_o         : out    vl_logic_vector
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of WD : constant is 5;
end sipo_shift_reg;
