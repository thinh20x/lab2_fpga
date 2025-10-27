library verilog;
use verilog.vl_types.all;
entity sos_coeff_gen_from_files is
    generic(
        WD              : vl_logic_vector(31 downto 0);
        SOS_NUM         : vl_logic_vector(31 downto 0)
    );
    port(
        sos_o           : out    vl_logic
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of WD : constant is 6;
    attribute mti_svvh_generic_type of SOS_NUM : constant is 6;
end sos_coeff_gen_from_files;
