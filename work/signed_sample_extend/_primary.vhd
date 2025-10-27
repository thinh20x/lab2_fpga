library verilog;
use verilog.vl_types.all;
entity signed_sample_extend is
    generic(
        S_WD            : vl_logic_vector(31 downto 0);
        L_WD            : vl_logic_vector(31 downto 0)
    );
    port(
        data_i          : in     vl_logic_vector;
        signed_i        : in     vl_logic;
        data_o          : out    vl_logic_vector
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of S_WD : constant is 6;
    attribute mti_svvh_generic_type of L_WD : constant is 6;
end signed_sample_extend;
