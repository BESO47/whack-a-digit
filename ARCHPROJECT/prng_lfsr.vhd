library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity prng_lfsr is
    port (
        clk_50m   : in  std_logic;
        rst_n     : in  std_logic;
        rand_pos  : out integer range 0 to 3;
        rand_wait : out integer range 500 to 1500
    );
end entity prng_lfsr;

architecture rtl of prng_lfsr is
    -- 16-bit maximal-length LFSR (taps: 16, 14, 13, 11 -> indices 15, 13, 12, 10)
    signal lfsr : std_logic_vector(15 downto 0) := x"ACE1";
begin
    process(clk_50m)
        variable feedback : std_logic;
    begin
        if rising_edge(clk_50m) then
            if rst_n = '0' then
                lfsr <= x"ACE1";
            else
                feedback := lfsr(15) xor lfsr(13) xor lfsr(12) xor lfsr(10);
                lfsr     <= lfsr(14 downto 0) & feedback;
            end if;
        end if;
    end process;

    -- Random target position 0..3
    rand_pos <= to_integer(unsigned(lfsr(1 downto 0)));

    -- Random wait duration 500..1500 ms (0.5 s to 1.5 s)
    process(lfsr)
        variable offset_raw : integer range 0 to 1023;
        variable offset_clamped : integer range 0 to 1000;
    begin
        offset_raw := to_integer(unsigned(lfsr(11 downto 2)));
        if offset_raw > 1000 then
            offset_clamped := offset_raw - 24;
        else
            offset_clamped := offset_raw;
        end if;
        rand_wait <= 500 + offset_clamped;
    end process;
end architecture rtl;
