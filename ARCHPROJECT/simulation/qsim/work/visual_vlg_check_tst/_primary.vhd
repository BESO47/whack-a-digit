library verilog;
use verilog.vl_types.all;
entity visual_vlg_check_tst is
    port(
        buzzer_n        : in     vl_logic;
        dig_n           : in     vl_logic_vector(3 downto 0);
        led_n           : in     vl_logic_vector(3 downto 0);
        seg_n           : in     vl_logic_vector(7 downto 0);
        sampler_rx      : in     vl_logic
    );
end visual_vlg_check_tst;
