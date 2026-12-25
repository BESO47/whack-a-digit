library ieee;
use ieee.std_logic_1164.all;

package game_pkg is
    subtype char_t  is integer range 0 to 19;
    type bcd_t      is array (3 downto 0) of integer range 0 to 9;
    subtype state_t is integer range 0 to 4;

    constant ST_IDLE   : state_t := 0;
    constant ST_WAIT   : state_t := 1;
    constant ST_ACTIVE : state_t := 2;
    constant ST_SHOW   : state_t := 3;
    constant ST_DONE   : state_t := 4;

    constant CH_P     : char_t := 10;
    constant CH_L     : char_t := 11;
    constant CH_A     : char_t := 12;
    constant CH_Y     : char_t := 13;
    constant CH_H     : char_t := 14;
    constant CH_E     : char_t := 15;
    constant CH_R     : char_t := 16;
    constant CH_DASH  : char_t := 17;
    constant CH_BLANK : char_t := 18;
    constant CH_B     : char_t := 19;
end package game_pkg;

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.game_pkg.all;

entity visual is
    port (
        clk_50m      : in  std_logic;
        rst_n        : in  std_logic;
        tick_1ms     : in  std_logic;
        game_state   : in  state_t;
        diff_level   : in  integer range 1 to 4;
        target_pos   : in  integer range 0 to 3;
        hits         : in  integer range 0 to 99;
        high_score   : in  integer range 0 to 99;
        react_ms     : in  integer range 0 to 9999;
        best_ms      : in  integer range 0 to 9999;
        view_mode    : in  integer range 0 to 2;
        round_ok     : in  std_logic;
        click_event  : in  std_logic;
        start_event  : in  std_logic;
        early_event  : in  std_logic;
        hit_event    : in  std_logic;
        error_event  : in  std_logic;
        finish_event : in  std_logic;
        led_n        : out std_logic_vector(3 downto 0);
        dig_n        : out std_logic_vector(3 downto 0);
        seg_n        : out std_logic_vector(7 downto 0);
        buzzer_n     : out std_logic
    );
end entity visual;

architecture rtl of visual is
    type char_array_t is array (3 downto 0) of char_t;
    type sound_mode_t is (
        SND_OFF, SND_TONE, SND_CHIRP_1, SND_CHIRP_2,
        SND_CHIME_1, SND_CHIME_2, SND_CHIME_3
    );

    constant TONE_LOW   : positive := 100000;
    constant TONE_CLICK : positive := 25000;
    constant TONE_C6    : positive := 23889;
    constant TONE_E6    : positive := 18954;
    constant TONE_G6    : positive := 15944;
    constant TONE_C7    : positive := 11945;

    function to_bcd(val : integer range 0 to 9999) return bcd_t is
        variable bin : unsigned(13 downto 0) := to_unsigned(val, 14);
        variable bcd : unsigned(15 downto 0) := (others => '0');
        variable res : bcd_t;
    begin
        for i in 0 to 13 loop
            if bcd(3 downto 0) > 4 then
                bcd(3 downto 0) := bcd(3 downto 0) + 3;
            end if;
            if bcd(7 downto 4) > 4 then
                bcd(7 downto 4) := bcd(7 downto 4) + 3;
            end if;
            if bcd(11 downto 8) > 4 then
                bcd(11 downto 8) := bcd(11 downto 8) + 3;
            end if;
            if bcd(15 downto 12) > 4 then
                bcd(15 downto 12) := bcd(15 downto 12) + 3;
            end if;
            bcd := bcd(14 downto 0) & bin(13);
            bin := bin(12 downto 0) & '0';
        end loop;
        res(3) := to_integer(bcd(15 downto 12));
        res(2) := to_integer(bcd(11 downto 8));
        res(1) := to_integer(bcd(7 downto 4));
        res(0) := to_integer(bcd(3 downto 0));
        return res;
    end function to_bcd;

    function char_to_seg(ch : char_t) return std_logic_vector is
    begin
        case ch is
            when 0       => return "11000000";
            when 1       => return "11111001";
            when 2       => return "10100100";
            when 3       => return "10110000";
            when 4       => return "10011001";
            when 5       => return "10010010";
            when 6       => return "10000010";
            when 7       => return "11111000";
            when 8       => return "10000000";
            when 9       => return "10010000";
            when CH_P    => return "10001100";
            when CH_L    => return "11000111";
            when CH_A    => return "10001000";
            when CH_Y    => return "10010001";
            when CH_H    => return "10001001";
            when CH_E    => return "10000110";
            when CH_R    => return "10101111";
            when CH_DASH => return "10111111";
            when CH_B    => return "10000011";
            when others  => return "11111111";
        end case;
    end function char_to_seg;

    signal num_to_bcd  : integer range 0 to 9999 := 0;
    signal digits_bcd  : bcd_t := (others => 0);
    signal disp_chars  : char_array_t := (others => CH_BLANK);
    signal led_on      : std_logic_vector(3 downto 0) := "0000";
    signal scan_idx    : integer range 0 to 3 := 0;
    signal dig_n_reg   : std_logic_vector(3 downto 0) := "1111";
    signal seg_n_reg   : std_logic_vector(7 downto 0) := "11111111";
    signal snd_mode    : sound_mode_t := SND_OFF;
    signal snd_ms      : integer range 0 to 250 := 0;
    signal half_period : integer range 1 to TONE_LOW := TONE_CLICK;
    signal tone_cnt    : integer range 0 to TONE_LOW - 1 := 0;
    signal tone_wave   : std_logic := '0';
begin
    num_to_bcd <= react_ms   when game_state = ST_SHOW else
                  best_ms    when (game_state = ST_DONE and view_mode = 1) else
                  high_score when (game_state = ST_DONE and view_mode = 2) else
                  hits;
    digits_bcd <= to_bcd(num_to_bcd);
    led_n      <= not led_on;
    dig_n      <= dig_n_reg;
    seg_n      <= seg_n_reg;
    buzzer_n   <= tone_wave when snd_mode /= SND_OFF else '1';

    format_proc : process(game_state, diff_level, target_pos, hits, best_ms, view_mode, round_ok, digits_bcd)
    begin
        disp_chars <= (others => CH_BLANK);
        led_on     <= "0000";
        case game_state is
            when ST_IDLE =>
                disp_chars(3) <= CH_P;
                disp_chars(2) <= CH_L;
                disp_chars(1) <= CH_A;
                disp_chars(0) <= CH_Y;
                case diff_level is
                    when 1      => led_on <= "1000";
                    when 2      => led_on <= "1100";
                    when 3      => led_on <= "1110";
                    when others => led_on <= "1111";
                end case;

            when ST_WAIT =>
                disp_chars <= (others => CH_BLANK);
                led_on     <= "0000";

            when ST_ACTIVE =>
                disp_chars(target_pos) <= CH_H;
                led_on(target_pos)     <= '1';

            when ST_SHOW =>
                if round_ok = '1' then
                    disp_chars(3) <= digits_bcd(3);
                    disp_chars(2) <= digits_bcd(2);
                    disp_chars(1) <= digits_bcd(1);
                    disp_chars(0) <= digits_bcd(0);
                    led_on        <= "1111";
                else
                    disp_chars(3) <= CH_E;
                    disp_chars(2) <= CH_R;
                    disp_chars(1) <= CH_R;
                    disp_chars(0) <= CH_BLANK;
                    led_on        <= "0000";
                end if;

            when ST_DONE =>
                case diff_level is
                    when 1      => led_on <= "1000";
                    when 2      => led_on <= "1100";
                    when 3      => led_on <= "1110";
                    when others => led_on <= "1111";
                end case;
                if view_mode = 0 then
                    disp_chars(3) <= CH_H;
                    disp_chars(2) <= CH_DASH;
                    disp_chars(1) <= digits_bcd(1);
                    disp_chars(0) <= digits_bcd(0);
                elsif view_mode = 1 then
                    if hits = 0 or best_ms = 9999 then
                        disp_chars <= (others => CH_DASH);
                    else
                        disp_chars(3) <= digits_bcd(3);
                        disp_chars(2) <= digits_bcd(2);
                        disp_chars(1) <= digits_bcd(1);
                        disp_chars(0) <= digits_bcd(0);
                    end if;
                else
                    disp_chars(3) <= CH_B;
                    disp_chars(2) <= CH_DASH;
                    disp_chars(1) <= digits_bcd(1);
                    disp_chars(0) <= digits_bcd(0);
                end if;

            when others =>
                disp_chars <= (others => CH_BLANK);
                led_on     <= "0000";
        end case;
    end process format_proc;

    scan_proc : process(clk_50m)
        variable next_scan : integer range 0 to 3;
    begin
        if rising_edge(clk_50m) then
            if rst_n = '0' then
                scan_idx  <= 0;
                dig_n_reg <= "1111";
                seg_n_reg <= "11111111";
            else
                next_scan := scan_idx;
                if tick_1ms = '1' then
                    if scan_idx = 3 then
                        next_scan := 0;
                    else
                        next_scan := scan_idx + 1;
                    end if;
                end if;
                scan_idx  <= next_scan;
                dig_n_reg <= "1111";
                if disp_chars(next_scan) /= CH_BLANK then
                    dig_n_reg(next_scan) <= '0';
                end if;
                seg_n_reg <= char_to_seg(disp_chars(next_scan));
            end if;
        end if;
    end process scan_proc;

    buzzer_proc : process(clk_50m)
    begin
        if rising_edge(clk_50m) then
            if rst_n = '0' then
                snd_mode    <= SND_OFF;
                snd_ms      <= 0;
                half_period <= TONE_CLICK;
                tone_cnt    <= 0;
                tone_wave   <= '0';
            else
                if finish_event = '1' then
                    snd_mode    <= SND_CHIME_1;
                    snd_ms      <= 120;
                    half_period <= TONE_C6;
                    tone_cnt    <= 0;
                    tone_wave   <= '0';
                elsif hit_event = '1' then
                    snd_mode    <= SND_CHIRP_1;
                    snd_ms      <= 60;
                    half_period <= TONE_G6;
                    tone_cnt    <= 0;
                    tone_wave   <= '0';
                elsif error_event = '1' then
                    snd_mode    <= SND_TONE;
                    snd_ms      <= 220;
                    half_period <= TONE_LOW;
                    tone_cnt    <= 0;
                    tone_wave   <= '0';
                elsif early_event = '1' then
                    snd_mode    <= SND_TONE;
                    snd_ms      <= 150;
                    half_period <= TONE_LOW;
                    tone_cnt    <= 0;
                    tone_wave   <= '0';
                elsif start_event = '1' then
                    snd_mode    <= SND_TONE;
                    snd_ms      <= 120;
                    half_period <= TONE_E6;
                    tone_cnt    <= 0;
                    tone_wave   <= '0';
                elsif click_event = '1' then
                    snd_mode    <= SND_TONE;
                    snd_ms      <= 45;
                    half_period <= TONE_CLICK;
                    tone_cnt    <= 0;
                    tone_wave   <= '0';
                elsif snd_mode /= SND_OFF then
                    if tone_cnt >= half_period - 1 then
                        tone_cnt  <= 0;
                        tone_wave <= not tone_wave;
                    else
                        tone_cnt <= tone_cnt + 1;
                    end if;
                    if tick_1ms = '1' then
                        if snd_ms > 1 then
                            snd_ms <= snd_ms - 1;
                        else
                            case snd_mode is
                                when SND_CHIRP_1 =>
                                    snd_mode    <= SND_CHIRP_2;
                                    snd_ms      <= 80;
                                    half_period <= TONE_C7;
                                    tone_cnt    <= 0;
                                when SND_CHIME_1 =>
                                    snd_mode    <= SND_CHIME_2;
                                    snd_ms      <= 120;
                                    half_period <= TONE_E6;
                                    tone_cnt    <= 0;
                                when SND_CHIME_2 =>
                                    snd_mode    <= SND_CHIME_3;
                                    snd_ms      <= 180;
                                    half_period <= TONE_G6;
                                    tone_cnt    <= 0;
                                when others =>
                                    snd_mode <= SND_OFF;
                                    snd_ms   <= 0;
                            end case;
                        end if;
                    end if;
                end if;
            end if;
        end if;
    end process buzzer_proc;
end architecture rtl;