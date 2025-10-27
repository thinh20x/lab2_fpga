library verilog;
use verilog.vl_types.all;
entity piso_shift_reg is
    generic(
        WD              : vl_notype
    );
    port(
        clk_i           : in     vl_logic;
        rst_ni          : in     vl_logic;
        en_i            : in     vl_logic;
        wren_i          : in     vl_logic;
        pdata_i         : in     vl_logic_vector;
        sdata_o         : out    vl_logic
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of WD : constant is 5;
end piso_shift_reg;
