library verilog;
use verilog.vl_types.all;
library work;
entity direct_ii_sos_iir_stage is
    generic(
        IIR_WD          : vl_logic_vector(31 downto 0)
    );
    port(
        clk_i           : in     vl_logic;
        en_i            : in     vl_logic;
        rst_ni          : in     vl_logic;
        sample_i        : in     vl_logic_vector;
        sos_coeff_i     : in     work.iir_pkg.\TYDE_SOS_COEFF_DATA\;
        respond_o       : out    vl_logic_vector
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of IIR_WD : constant is 6;
end direct_ii_sos_iir_stage;
