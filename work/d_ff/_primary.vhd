library verilog;
use verilog.vl_types.all;
entity d_ff is
    port(
        clk_i           : in     vl_logic;
        rst_ni          : in     vl_logic;
        prst_i          : in     vl_logic;
        en_i            : in     vl_logic;
        d_i             : in     vl_logic;
        q_o             : out    vl_logic
    );
end d_ff;
