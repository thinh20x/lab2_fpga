library verilog;
use verilog.vl_types.all;
entity cascade_sos_iir_filter is
    generic(
        WD              : vl_logic_vector(31 downto 0);
        SOS_NUM         : vl_logic_vector(31 downto 0);
        IIR_WD          : vl_logic_vector(31 downto 0)
    );
    port(
        clk_i           : in     vl_logic;
        en_i            : in     vl_logic;
        rst_ni          : in     vl_logic;
        \IN\            : in     vl_logic_vector;
        \OUT\           : out    vl_logic_vector
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of WD : constant is 6;
    attribute mti_svvh_generic_type of SOS_NUM : constant is 6;
    attribute mti_svvh_generic_type of IIR_WD : constant is 6;
end cascade_sos_iir_filter;
