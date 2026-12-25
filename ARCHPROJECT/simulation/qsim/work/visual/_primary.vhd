library verilog;
use verilog.vl_types.all;
entity visual is
    port(
        clk_50m         : in     vl_logic;
        rst_n           : in     vl_logic;
        tick_1ms        : in     vl_logic;
        game_state      : in     vl_logic_vector(2 downto 0);
        diff_level      : in     vl_logic_vector(2 downto 0);
        target_pos      : in     vl_logic_vector(1 downto 0);
        hits            : in     vl_logic_vector(6 downto 0);
        react_ms        : in     vl_logic_vector(13 downto 0);
        best_ms         : in     vl_logic_vector(13 downto 0);
        view_best       : in     vl_logic;
        round_ok        : in     vl_logic;
        click_event     : in     vl_logic;
        start_event     : in     vl_logic;
        early_event     : in     vl_logic;
        hit_event       : in     vl_logic;
        error_event     : in     vl_logic;
        finish_event    : in     vl_logic;
        led_n           : out    vl_logic_vector(3 downto 0);
        dig_n           : out    vl_logic_vector(3 downto 0);
        seg_n           : out    vl_logic_vector(7 downto 0);
        buzzer_n        : out    vl_logic
    );
end visual;
