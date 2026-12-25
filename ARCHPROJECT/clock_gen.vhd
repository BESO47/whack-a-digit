library ieee;
use ieee.std_logic_1164.all;

entity clock_gen is
    generic (
        CLK_FREQ_HZ : positive := 50000000
    );
    port (
        clk_50m  : in  std_logic;
        rst_n    : in  std_logic;
        tick_1ms : out std_logic
    );
end entity clock_gen;

architecture rtl of clock_gen is
    constant MAX_CNT : natural := (CLK_FREQ_HZ / 1000) - 1; -- 49999 for 50 MHz
    signal cnt       : integer range 0 to MAX_CNT := 0;
    signal tick_reg  : std_logic := '0';
begin
    tick_1ms <= tick_reg;

    process(clk_50m)
    begin
        if rising_edge(clk_50m) then
            if rst_n = '0' then
                cnt      <= 0;
                tick_reg <= '0';
            else
                if cnt = MAX_CNT then
                    cnt      <= 0;
                    tick_reg <= '1';
                else
                    cnt      <= cnt + 1;
                    tick_reg <= '0';
                end if;
            end if;
        end if;
    end process;
end architecture rtl;
