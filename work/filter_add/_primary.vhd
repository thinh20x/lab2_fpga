library verilog;
use verilog.vl_types.all;
entity filter_add is
    generic(
        WD              : vl_logic_vector(31 downto 0)
    );
    port(
        A               : in     vl_logic_vector;
        B               : in     vl_logic_vector;
        S               : out    vl_logic_vector
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of WD : constant is 6;
end filter_add;
