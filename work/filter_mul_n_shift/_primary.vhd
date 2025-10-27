library verilog;
use verilog.vl_types.all;
entity filter_mul_n_shift is
    generic(
        WD              : vl_logic_vector(31 downto 0);
        SHIFT_NUM       : vl_logic_vector(31 downto 0)
    );
    port(
        A               : in     vl_logic_vector;
        B               : in     vl_logic_vector;
        P               : out    vl_logic_vector
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of WD : constant is 6;
    attribute mti_svvh_generic_type of SHIFT_NUM : constant is 6;
end filter_mul_n_shift;
