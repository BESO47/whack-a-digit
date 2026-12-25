library ieee;
use ieee.std_logic_1164.all;
use work.game_pkg.all;

entity whack_a_digit_top is
    port (
        clk_50m  : in  std_logic;
        rst_n    : in  std_logic;
        btn_n    : in  std_logic_vector(3 downto 0); -- (3)=S1, (2)=S2, (1)=S3, (0)=S4 (active-low)
        led_n    : out std_logic_vector(3 downto 0); -- (3)=LED1 (left) .. (0)=LED4 (right) (active-low)
        dig_n    : out std_logic_vector(3 downto 0); -- (3)=DIG1 (left) .. (0)=DIG4 (right) (active-low)
        seg_n    : out std_logic_vector(7 downto 0); -- (7)=DP, (6)=G, (5)=F, (4)=E, (3)=D, (2)=C, (1)=B, (0)=A
        buzzer_n : out std_logic                     -- Active-low buzzer
    );
end entity whack_a_digit_top;

architecture structural of whack_a_digit_top is
    signal rst_sync_0   : std_logic := '0';
    signal rst_sync_n   : std_logic := '0';

    signal tick_1ms     : std_logic;
    signal btn_pressed  : std_logic_vector(3 downto 0);
    signal btn_pulse    : std_logic_vector(3 downto 0);
    signal rand_pos     : integer range 0 to 3;
    signal rand_wait    : integer range 500 to 1500;

    signal game_state   : state_t;
    signal diff_level   : integer range 1 to 4;
    signal target_pos   : integer range 0 to 3;
    signal hits         : integer range 0 to 99;
    signal high_score   : integer range 0 to 99;
    signal react_ms     : integer range 0 to 9999;
    signal best_ms      : integer range 0 to 9999;
    signal view_mode    : integer range 0 to 2;
    signal round_ok     : std_logic;

    signal click_event  : std_logic;
    signal start_event  : std_logic;
    signal early_event  : std_logic;
    signal hit_event    : std_logic;
    signal error_event  : std_logic;
    signal finish_event : std_logic;
begin
    -- Synchronize external active-low reset button (async assert, sync deassert)
    reset_sync_proc : process(clk_50m, rst_n)
    begin
        if rst_n = '0' then
            rst_sync_0 <= '0';
            rst_sync_n <= '0';
        elsif rising_edge(clk_50m) then
            rst_sync_0 <= '1';
            rst_sync_n <= rst_sync_0;
        end if;
    end process reset_sync_proc;

    -- 1. 1 ms Tick Generator (50 MHz -> 1 kHz pulse)
    u_clock_gen : entity work.clock_gen
        generic map (
            CLK_FREQ_HZ => 50000000
        )
        port map (
            clk_50m  => clk_50m,
            rst_n    => rst_sync_n,
            tick_1ms => tick_1ms
        );

    -- 2. Button Synchronizer, Debouncer & Press Edge Detector (S1..S4)
    u_btn_debounce : entity work.btn_debounce
        generic map (
            DEBOUNCE_MS => 20
        )
        port map (
            clk_50m     => clk_50m,
            rst_n       => rst_sync_n,
            tick_1ms    => tick_1ms,
            btn_n       => btn_n,
            btn_pressed => btn_pressed,
            btn_pulse   => btn_pulse
        );

    -- 3. Pseudo-Random Number Generator (Target Position & Wait Time)
    u_prng_lfsr : entity work.prng_lfsr
        port map (
            clk_50m   => clk_50m,
            rst_n     => rst_sync_n,
            rand_pos  => rand_pos,
            rand_wait => rand_wait
        );

    -- 4. Main Game Controller FSM (Whack-a-Digit)
    u_game_fsm : entity work.game_fsm
        port map (
            clk_50m      => clk_50m,
            rst_n        => rst_sync_n,
            tick_1ms     => tick_1ms,
            btn_pressed  => btn_pressed,
            btn_pulse    => btn_pulse,
            rand_pos     => rand_pos,
            rand_wait    => rand_wait,
            game_state   => game_state,
            diff_level   => diff_level,
            target_pos   => target_pos,
            hits         => hits,
            high_score   => high_score,
            react_ms     => react_ms,
            best_ms      => best_ms,
            view_mode    => view_mode,
            round_ok     => round_ok,
            click_event  => click_event,
            start_event  => start_event,
            early_event  => early_event,
            hit_event    => hit_event,
            error_event  => error_event,
            finish_event => finish_event
        );

    -- 5. Visual & Audio Driver (7-Segment Display, LEDs, Buzzer)
    u_visual : entity work.visual
        port map (
            clk_50m      => clk_50m,
            rst_n        => rst_sync_n,
            tick_1ms     => tick_1ms,
            game_state   => game_state,
            diff_level   => diff_level,
            target_pos   => target_pos,
            hits         => hits,
            high_score   => high_score,
            react_ms     => react_ms,
            best_ms      => best_ms,
            view_mode    => view_mode,
            round_ok     => round_ok,
            click_event  => click_event,
            start_event  => start_event,
            early_event  => early_event,
            hit_event    => hit_event,
            error_event  => error_event,
            finish_event => finish_event,
            led_n        => led_n,
            dig_n        => dig_n,
            seg_n        => seg_n,
            buzzer_n     => buzzer_n
        );
end architecture structural;