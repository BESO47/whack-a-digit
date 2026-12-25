library ieee;
use ieee.std_logic_1164.all;
use work.game_pkg.all;

entity game_fsm is
    port (
        clk_50m      : in  std_logic;
        rst_n        : in  std_logic;
        tick_1ms     : in  std_logic;
        btn_pressed  : in  std_logic_vector(3 downto 0); -- (3)=S1, (2)=S2, (1)=S3, (0)=S4
        btn_pulse    : in  std_logic_vector(3 downto 0); -- 1-clk pulse on press
        rand_pos     : in  integer range 0 to 3;
        rand_wait    : in  integer range 500 to 1500;
        game_state   : out state_t;
        diff_level   : out integer range 1 to 4;
        target_pos   : out integer range 0 to 3;
        hits         : out integer range 0 to 99;
        high_score   : out integer range 0 to 99;
        react_ms     : out integer range 0 to 9999;
        best_ms      : out integer range 0 to 9999;
        view_mode    : out integer range 0 to 2;
        round_ok     : out std_logic;
        click_event  : out std_logic;
        start_event  : out std_logic;
        early_event  : out std_logic;
        hit_event    : out std_logic;
        error_event  : out std_logic;
        finish_event : out std_logic
    );
end entity game_fsm;

architecture rtl of game_fsm is
    constant TOTAL_ROUNDS : integer := 8;
    constant SHOW_TIME_MS : integer := 650;

    signal state_reg      : state_t := ST_IDLE;
    signal diff_reg       : integer range 1 to 4 := 2; -- Default Medium (2 LEDs)
    signal target_reg     : integer range 0 to 3 := 0;
    signal round_idx      : integer range 0 to TOTAL_ROUNDS - 1 := 0;
    signal hits_reg       : integer range 0 to 99 := 0;
    signal high_score_reg : integer range 0 to 99 := 0;
    signal react_reg      : integer range 0 to 9999 := 0;
    signal best_reg       : integer range 0 to 9999 := 9999;
    signal view_mode_reg  : integer range 0 to 2 := 0;
    signal round_ok_reg   : std_logic := '0';
    signal wait_cnt       : integer range 0 to 1500 := 500;
    signal show_cnt       : integer range 0 to SHOW_TIME_MS := 0;

    signal click_reg      : std_logic := '0';
    signal start_reg      : std_logic := '0';
    signal early_reg      : std_logic := '0';
    signal hit_reg        : std_logic := '0';
    signal error_reg      : std_logic := '0';
    signal finish_reg     : std_logic := '0';
begin
    game_state   <= state_reg;
    diff_level   <= diff_reg;
    target_pos   <= target_reg;
    hits         <= hits_reg;
    high_score   <= high_score_reg;
    react_ms     <= react_reg;
    best_ms      <= best_reg;
    view_mode    <= view_mode_reg;
    round_ok     <= round_ok_reg;

    click_event  <= click_reg;
    start_event  <= start_reg;
    early_event  <= early_reg;
    hit_event    <= hit_reg;
    error_event  <= error_reg;
    finish_event <= finish_reg;

    process(clk_50m)
        variable timeout_ms    : integer range 400 to 1500;
        variable expected_mask : std_logic_vector(3 downto 0);
    begin
        if rising_edge(clk_50m) then
            if rst_n = '0' then
                state_reg      <= ST_IDLE;
                diff_reg       <= 2;
                target_reg     <= 0;
                round_idx      <= 0;
                hits_reg       <= 0;
                high_score_reg <= 0;
                react_reg      <= 0;
                best_reg       <= 9999;
                view_mode_reg  <= 0;
                round_ok_reg   <= '0';
                wait_cnt       <= 500;
                show_cnt       <= 0;
                click_reg      <= '0';
                start_reg      <= '0';
                early_reg      <= '0';
                hit_reg        <= '0';
                error_reg      <= '0';
                finish_reg     <= '0';
            else
                -- Default: event pulses last 1 clock cycle
                click_reg  <= '0';
                start_reg  <= '0';
                early_reg  <= '0';
                hit_reg    <= '0';
                error_reg  <= '0';
                finish_reg <= '0';

                -- Select timeout based on current difficulty level
                case diff_reg is
                    when 1      => timeout_ms := 1500; -- Easy: 1.5 s
                    when 2      => timeout_ms := 900;  -- Medium: 0.9 s
                    when 3      => timeout_ms := 600;  -- Hard: 0.6 s
                    when others => timeout_ms := 400;  -- Extreme: 0.4 s
                end case;

                case state_reg is
                    ------------------------------------------------------------
                    -- 1. Title & Difficulty Screen (PLAY)
                    ------------------------------------------------------------
                    when ST_IDLE =>
                        if btn_pulse(3) = '1' then
                            -- S1: cycle difficulty 1 -> 2 -> 3 -> 4 -> 1
                            if diff_reg = 4 then
                                diff_reg <= 1;
                            else
                                diff_reg <= diff_reg + 1;
                            end if;
                            click_reg <= '1';
                        elsif btn_pulse(2) = '1' or btn_pulse(1) = '1' or btn_pulse(0) = '1' then
                            -- S2, S3, or S4: start game
                            round_idx     <= 0;
                            hits_reg      <= 0;
                            react_reg     <= 0;
                            best_reg      <= 9999;
                            view_mode_reg <= 0;
                            round_ok_reg  <= '0';
                            wait_cnt      <= rand_wait;
                            start_reg     <= '1';
                            state_reg     <= ST_WAIT;
                        end if;

                    ------------------------------------------------------------
                    -- 2. Anti-Cheat Random Wait (0.5 s to 1.5 s)
                    ------------------------------------------------------------
                    when ST_WAIT =>
                        if btn_pulse /= "0000" then
                            -- Early press / spam: warning buzz + reset random timer
                            early_reg <= '1';
                            wait_cnt  <= rand_wait;
                        elsif tick_1ms = '1' then
                            if wait_cnt > 1 then
                                wait_cnt <= wait_cnt - 1;
                            else
                                target_reg <= rand_pos;
                                react_reg  <= 0;
                                state_reg  <= ST_ACTIVE;
                            end if;
                        end if;

                    ------------------------------------------------------------
                    -- 3. Active Target Round (Wait for matching button or timeout)
                    ------------------------------------------------------------
                    when ST_ACTIVE =>
                        expected_mask             := "0000";
                        expected_mask(target_reg) := '1';

                        if btn_pulse /= "0000" then
                            if (btn_pressed = expected_mask) and (btn_pulse(target_reg) = '1') then
                                -- Correct single button pressed in time
                                round_ok_reg <= '1';
                                hits_reg     <= hits_reg + 1;
                                if react_reg < best_reg then
                                    best_reg <= react_reg;
                                end if;
                                hit_reg   <= '1';
                                show_cnt  <= SHOW_TIME_MS;
                                state_reg <= ST_SHOW;
                            else
                                -- Wrong button or multiple buttons mashed
                                round_ok_reg <= '0';
                                error_reg    <= '1';
                                show_cnt     <= SHOW_TIME_MS;
                                state_reg    <= ST_SHOW;
                            end if;
                        elsif tick_1ms = '1' then
                            if react_reg >= timeout_ms then
                                -- Too slow (timeout)
                                round_ok_reg <= '0';
                                error_reg    <= '1';
                                show_cnt     <= SHOW_TIME_MS;
                                state_reg    <= ST_SHOW;
                            else
                                react_reg <= react_reg + 1;
                            end if;
                        end if;

                    ------------------------------------------------------------
                    -- 4. Show Round Feedback (0.65 s)
                    ------------------------------------------------------------
                    when ST_SHOW =>
                        if tick_1ms = '1' then
                            if show_cnt > 1 then
                                show_cnt <= show_cnt - 1;
                            else
                                if round_idx = TOTAL_ROUNDS - 1 then
                                    -- Finished all 8 rounds; update overall best score
                                    if hits_reg > high_score_reg then
                                        high_score_reg <= hits_reg;
                                    end if;
                                    view_mode_reg <= 0;
                                    finish_reg    <= '1';
                                    state_reg     <= ST_DONE;
                                else
                                    round_idx <= round_idx + 1;
                                    wait_cnt  <= rand_wait;
                                    state_reg <= ST_WAIT;
                                end if;
                            end if;
                        end if;

                    ------------------------------------------------------------
                    -- 5. Game Over & Results Screen
                    ------------------------------------------------------------
                    when ST_DONE =>
                        if btn_pulse(3) = '1' then
                            -- S1: cycle Current Score (H-XX) -> Fastest Hit (XXXX/----) -> Best Overall Score (b-XX)
                            if view_mode_reg = 2 then
                                view_mode_reg <= 0;
                            else
                                view_mode_reg <= view_mode_reg + 1;
                            end if;
                            click_reg <= '1';
                        elsif btn_pulse(2) = '1' then
                            -- S2: cycle difficulty 1 -> 2 -> 3 -> 4 -> 1
                            if diff_reg = 4 then
                                diff_reg <= 1;
                            else
                                diff_reg <= diff_reg + 1;
                            end if;
                            click_reg <= '1';
                        elsif btn_pulse(1) = '1' or btn_pulse(0) = '1' then
                            -- S3 or S4: start new game immediately (keeps high_score_reg)
                            round_idx     <= 0;
                            hits_reg      <= 0;
                            react_reg     <= 0;
                            best_reg      <= 9999;
                            view_mode_reg <= 0;
                            round_ok_reg  <= '0';
                            wait_cnt      <= rand_wait;
                            start_reg     <= '1';
                            state_reg     <= ST_WAIT;
                        end if;

                    when others =>
                        state_reg <= ST_IDLE;
                end case;
            end if;
        end if;
    end process;
end architecture rtl;