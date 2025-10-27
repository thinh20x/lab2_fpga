library verilog;
use verilog.vl_types.all;
entity audio_io_buffer_rjm_codec is
    generic(
        READY           : vl_logic_vector(0 to 1) := (Hi0, Hi0);
        WAITING         : vl_logic_vector(0 to 1) := (Hi0, Hi1);
        SENDING         : vl_logic_vector(0 to 1) := (Hi1, Hi0)
    );
    port(
        clk_i           : in     vl_logic;
        rst_ni          : in     vl_logic;
        en_i            : in     vl_logic;
        load_i          : in     vl_logic;
        adc_serial_data_i: in     vl_logic;
        dac_parallel_data_i: in     vl_logic_vector(23 downto 0);
        dac_serial_data_o: out    vl_logic;
        adc_parallel_data_o: out    vl_logic_vector(23 downto 0);
        codec_bclk_o    : out    vl_logic;
        codec_lrck_o    : out    vl_logic;
        sample_clk_o    : out    vl_logic
    );
    attribute mti_svvh_generic_type : integer;
    attribute mti_svvh_generic_type of READY : constant is 1;
    attribute mti_svvh_generic_type of WAITING : constant is 1;
    attribute mti_svvh_generic_type of SENDING : constant is 1;
end audio_io_buffer_rjm_codec;
