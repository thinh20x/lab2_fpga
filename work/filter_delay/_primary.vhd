library verilog;
use verilog.vl_types.all;
entity filter_delay is
    generic(
        WD              : vl_logic_vector(31 downto 0)
    );
    port(
        clk_i           : in     vl_logic;
        en_i            : in     vl_logic;
        rst_ni          : in     vl_logic;
        \in\            : in     vl_logic_vector;
        \out\           : out    vl_logic_vector
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of WD : constant is 6;
end filter_delay;
