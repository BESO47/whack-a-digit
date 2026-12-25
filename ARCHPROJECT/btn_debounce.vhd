library ieee;
use ieee.std_logic_1164.all;

entity btn_debounce is
    generic (
        DEBOUNCE_MS : positive := 20
    );
    port (
        clk_50m     : in  std_logic;
        rst_n       : in  std_logic;
        tick_1ms    : in  std_logic;
        btn_n       : in  std_logic_vector(3 downto 0); -- Active-low physical buttons
        btn_pressed : out std_logic_vector(3 downto 0); -- Active-high debounced level
        btn_pulse   : out std_logic_vector(3 downto 0)  -- Active-high 1-clk pulse on press
    );
end entity btn_debounce;

architecture rtl of btn_debounce is
    type cnt_array_t is array (3 downto 0) of integer range 0 to DEBOUNCE_MS;

    signal sync_0      : std_logic_vector(3 downto 0) := (others => '0');
    signal sync_1      : std_logic_vector(3 downto 0) := (others => '0');
    signal stable      : std_logic_vector(3 downto 0) := (others => '0');
    signal stable_prev : std_logic_vector(3 downto 0) := (others => '0');
    signal pulse_reg   : std_logic_vector(3 downto 0) := (others => '0');
    signal db_cnt      : cnt_array_t := (others => 0);
begin
    btn_pressed <= stable;
    btn_pulse   <= pulse_reg;

    process(clk_50m)
    begin
        if rising_edge(clk_50m) then
            if rst_n = '0' then
                sync_0      <= (others => '0');
                sync_1      <= (others => '0');
                stable      <= (others => '0');
                stable_prev <= (others => '0');
                pulse_reg   <= (others => '0');
                db_cnt      <= (others => 0);
            else
                -- Convert active-low buttons to active-high and synchronize (2-FF)
                sync_0 <= not btn_n;
                sync_1 <= sync_0;

                for i in 0 to 3 loop
                    if sync_1(i) = stable(i) then
                        db_cnt(i) <= 0;
                    elsif tick_1ms = '1' then
                        if db_cnt(i) >= DEBOUNCE_MS - 1 then
                            stable(i) <= sync_1(i);
                            db_cnt(i) <= 0;
                        else
                            db_cnt(i) <= db_cnt(i) + 1;
                        end if;
                    end if;
                end loop;

                -- Rising-edge detector (0 -> 1 on debounced active-high state)
                pulse_reg   <= stable and (not stable_prev);
                stable_prev <= stable;
            end if;
        end if;
    end process;
end architecture rtl;
