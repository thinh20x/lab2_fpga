library verilog;
use verilog.vl_types.all;
entity tb_p2s_buffer_codec is
    generic(
        WD              : integer := 24
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of WD : constant is 2;
end tb_p2s_buffer_codec;
