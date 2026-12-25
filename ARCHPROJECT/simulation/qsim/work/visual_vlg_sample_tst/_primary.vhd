library verilog;
use verilog.vl_types.all;
entity visual_vlg_sample_tst is
    port(
        best_ms         : in     vl_logic_vector(13 downto 0);
        click_event     : in     vl_logic;
        clk_50m         : in     vl_logic;
        diff_level      : in     vl_logic_vector(2 downto 0);
        early_event     : in     vl_logic;
        error_event     : in     vl_logic;
        finish_event    : in     vl_logic;
        game_state      : in     vl_logic_vector(2 downto 0);
        hit_event       : in     vl_logic;
        hits            : in     vl_logic_vector(6 downto 0);
        react_ms        : in     vl_logic_vector(13 downto 0);
        round_ok        : in     vl_logic;
        rst_n           : in     vl_logic;
        start_event     : in     vl_logic;
        target_pos      : in     vl_logic_vector(1 downto 0);
        tick_1ms        : in     vl_logic;
        view_best       : in     vl_logic;
        sampler_tx      : out    vl_logic
    );
end visual_vlg_sample_tst;
