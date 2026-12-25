-- Copyright (C) 1991-2013 Altera Corporation
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, Altera MegaCore Function License 
-- Agreement, or other applicable license agreement, including, 
-- without limitation, that your use is for the sole purpose of 
-- programming logic devices manufactured by Altera and sold by 
-- Altera or its authorized distributors.  Please refer to the 
-- applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus II 64-Bit"
-- VERSION "Version 13.1.0 Build 162 10/23/2013 SJ Web Edition"

-- DATE "12/06/2026 23:08:17"

-- 
-- Device: Altera EP4CGX22CF19C6 Package FBGA324
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY CYCLONEIV;
LIBRARY IEEE;
LIBRARY STD;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE CYCLONEIV.CYCLONEIV_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_ARITH.ALL;
USE STD.STANDARD.ALL;

ENTITY 	visual IS
    PORT (
	clk_50m : IN std_logic;
	rst_n : IN std_logic;
	tick_1ms : IN std_logic;
	\game_state.ST_IDLE\ : IN std_logic;
	\game_state.ST_WAIT\ : IN std_logic;
	\game_state.ST_ACTIVE\ : IN std_logic;
	\game_state.ST_SHOW\ : IN std_logic;
	\game_state.ST_DONE\ : IN std_logic;
	diff_level : IN STD.STANDARD.integer range 1 TO 4;
	target_pos : IN STD.STANDARD.integer range 0 TO 3;
	hits : IN STD.STANDARD.integer range 0 TO 99;
	react_ms : IN STD.STANDARD.integer range 0 TO 9999;
	best_ms : IN STD.STANDARD.integer range 0 TO 9999;
	view_best : IN std_logic;
	round_ok : IN std_logic;
	click_event : IN std_logic;
	start_event : IN std_logic;
	early_event : IN std_logic;
	hit_event : IN std_logic;
	error_event : IN std_logic;
	finish_event : IN std_logic;
	led_n : OUT std_logic_vector(3 DOWNTO 0);
	dig_n : OUT std_logic_vector(3 DOWNTO 0);
	seg_n : OUT std_logic_vector(7 DOWNTO 0);
	buzzer_n : OUT std_logic
	);
END visual;

-- Design Ports Information
-- led_n[0]	=>  Location: PIN_C10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- led_n[1]	=>  Location: PIN_L15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- led_n[2]	=>  Location: PIN_F17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- led_n[3]	=>  Location: PIN_C11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dig_n[0]	=>  Location: PIN_C12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dig_n[1]	=>  Location: PIN_D14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dig_n[2]	=>  Location: PIN_B16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- dig_n[3]	=>  Location: PIN_C13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seg_n[0]	=>  Location: PIN_D11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seg_n[1]	=>  Location: PIN_E10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seg_n[2]	=>  Location: PIN_A13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seg_n[3]	=>  Location: PIN_D10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seg_n[4]	=>  Location: PIN_A15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seg_n[5]	=>  Location: PIN_C15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seg_n[6]	=>  Location: PIN_A14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- seg_n[7]	=>  Location: PIN_T8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- buzzer_n	=>  Location: PIN_V14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- game_state.ST_DONE	=>  Location: PIN_C14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hits[0]	=>  Location: PIN_J16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hits[1]	=>  Location: PIN_A10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hits[2]	=>  Location: PIN_D17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hits[3]	=>  Location: PIN_C17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hits[4]	=>  Location: PIN_R16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hits[5]	=>  Location: PIN_B15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hits[6]	=>  Location: PIN_K16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- game_state.ST_SHOW	=>  Location: PIN_F16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- round_ok	=>  Location: PIN_A18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- game_state.ST_ACTIVE	=>  Location: PIN_D13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- target_pos[1]	=>  Location: PIN_A16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- target_pos[0]	=>  Location: PIN_C18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- game_state.ST_WAIT	=>  Location: PIN_G18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- diff_level[2]	=>  Location: PIN_F15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- diff_level[0]	=>  Location: PIN_N16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- diff_level[1]	=>  Location: PIN_P16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- game_state.ST_IDLE	=>  Location: PIN_E12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- tick_1ms	=>  Location: PIN_B13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rst_n	=>  Location: PIN_D12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- view_best	=>  Location: PIN_D16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- best_ms[3]	=>  Location: PIN_N15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- best_ms[2]	=>  Location: PIN_E16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- best_ms[0]	=>  Location: PIN_D18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- best_ms[1]	=>  Location: PIN_A11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- best_ms[7]	=>  Location: PIN_A12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- best_ms[6]	=>  Location: PIN_B12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- best_ms[5]	=>  Location: PIN_C16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- best_ms[4]	=>  Location: PIN_B18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- best_ms[13]	=>  Location: PIN_P18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- best_ms[10]	=>  Location: PIN_N17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- best_ms[9]	=>  Location: PIN_R18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- best_ms[8]	=>  Location: PIN_G15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- best_ms[11]	=>  Location: PIN_R17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- best_ms[12]	=>  Location: PIN_E15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- react_ms[10]	=>  Location: PIN_G16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- react_ms[13]	=>  Location: PIN_M16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- react_ms[11]	=>  Location: PIN_F18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- react_ms[12]	=>  Location: PIN_N18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- react_ms[9]	=>  Location: PIN_T18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- react_ms[8]	=>  Location: PIN_L16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- react_ms[7]	=>  Location: PIN_G17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- react_ms[6]	=>  Location: PIN_M17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- react_ms[5]	=>  Location: PIN_E18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- react_ms[4]	=>  Location: PIN_K15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- react_ms[3]	=>  Location: PIN_H16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- react_ms[2]	=>  Location: PIN_D15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- react_ms[1]	=>  Location: PIN_A17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- react_ms[0]	=>  Location: PIN_J17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk_50m	=>  Location: PIN_M10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- early_event	=>  Location: PIN_T11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- error_event	=>  Location: PIN_R11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- click_event	=>  Location: PIN_T12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- start_event	=>  Location: PIN_L18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- hit_event	=>  Location: PIN_V15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- finish_event	=>  Location: PIN_M18,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF visual IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_clk_50m : std_logic;
SIGNAL ww_rst_n : std_logic;
SIGNAL ww_tick_1ms : std_logic;
SIGNAL \ww_game_state.ST_IDLE\ : std_logic;
SIGNAL \ww_game_state.ST_WAIT\ : std_logic;
SIGNAL \ww_game_state.ST_ACTIVE\ : std_logic;
SIGNAL \ww_game_state.ST_SHOW\ : std_logic;
SIGNAL \ww_game_state.ST_DONE\ : std_logic;
SIGNAL ww_diff_level : std_logic_vector(2 DOWNTO 0);
SIGNAL ww_target_pos : std_logic_vector(1 DOWNTO 0);
SIGNAL ww_hits : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_react_ms : std_logic_vector(13 DOWNTO 0);
SIGNAL ww_best_ms : std_logic_vector(13 DOWNTO 0);
SIGNAL ww_view_best : std_logic;
SIGNAL ww_round_ok : std_logic;
SIGNAL ww_click_event : std_logic;
SIGNAL ww_start_event : std_logic;
SIGNAL ww_early_event : std_logic;
SIGNAL ww_hit_event : std_logic;
SIGNAL ww_error_event : std_logic;
SIGNAL ww_finish_event : std_logic;
SIGNAL ww_led_n : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_dig_n : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_seg_n : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_buzzer_n : std_logic;
SIGNAL \clk_50m~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \led_n[0]~output_o\ : std_logic;
SIGNAL \led_n[1]~output_o\ : std_logic;
SIGNAL \led_n[2]~output_o\ : std_logic;
SIGNAL \led_n[3]~output_o\ : std_logic;
SIGNAL \dig_n[0]~output_o\ : std_logic;
SIGNAL \dig_n[1]~output_o\ : std_logic;
SIGNAL \dig_n[2]~output_o\ : std_logic;
SIGNAL \dig_n[3]~output_o\ : std_logic;
SIGNAL \seg_n[0]~output_o\ : std_logic;
SIGNAL \seg_n[1]~output_o\ : std_logic;
SIGNAL \seg_n[2]~output_o\ : std_logic;
SIGNAL \seg_n[3]~output_o\ : std_logic;
SIGNAL \seg_n[4]~output_o\ : std_logic;
SIGNAL \seg_n[5]~output_o\ : std_logic;
SIGNAL \seg_n[6]~output_o\ : std_logic;
SIGNAL \seg_n[7]~output_o\ : std_logic;
SIGNAL \buzzer_n~output_o\ : std_logic;
SIGNAL \game_state.ST_SHOW~input_o\ : std_logic;
SIGNAL \round_ok~input_o\ : std_logic;
SIGNAL \game_state.ST_ACTIVE~input_o\ : std_logic;
SIGNAL \target_pos[1]~input_o\ : std_logic;
SIGNAL \target_pos[0]~input_o\ : std_logic;
SIGNAL \Selector16~0_combout\ : std_logic;
SIGNAL \diff_level[0]~input_o\ : std_logic;
SIGNAL \diff_level[2]~input_o\ : std_logic;
SIGNAL \diff_level[1]~input_o\ : std_logic;
SIGNAL \game_state.ST_WAIT~input_o\ : std_logic;
SIGNAL \Selector23~4_combout\ : std_logic;
SIGNAL \Selector23~5_combout\ : std_logic;
SIGNAL \Selector23~6_combout\ : std_logic;
SIGNAL \game_state.ST_DONE~input_o\ : std_logic;
SIGNAL \hits[5]~input_o\ : std_logic;
SIGNAL \hits[4]~input_o\ : std_logic;
SIGNAL \hits[6]~input_o\ : std_logic;
SIGNAL \hits[1]~input_o\ : std_logic;
SIGNAL \hits[2]~input_o\ : std_logic;
SIGNAL \hits[0]~input_o\ : std_logic;
SIGNAL \hits[3]~input_o\ : std_logic;
SIGNAL \LessThan26~0_combout\ : std_logic;
SIGNAL \LessThan26~1_combout\ : std_logic;
SIGNAL \Selector23~7_combout\ : std_logic;
SIGNAL \Selector11~0_combout\ : std_logic;
SIGNAL \Selector22~0_combout\ : std_logic;
SIGNAL \Selector22~1_combout\ : std_logic;
SIGNAL \Selector21~1_combout\ : std_logic;
SIGNAL \Selector22~2_combout\ : std_logic;
SIGNAL \Selector21~2_combout\ : std_logic;
SIGNAL \Selector21~0_combout\ : std_logic;
SIGNAL \game_state.ST_IDLE~input_o\ : std_logic;
SIGNAL \Selector21~3_combout\ : std_logic;
SIGNAL \Selector21~4_combout\ : std_logic;
SIGNAL \Selector20~0_combout\ : std_logic;
SIGNAL \Selector20~1_combout\ : std_logic;
SIGNAL \clk_50m~input_o\ : std_logic;
SIGNAL \clk_50m~inputclkctrl_outclk\ : std_logic;
SIGNAL \tick_1ms~input_o\ : std_logic;
SIGNAL \rst_n~input_o\ : std_logic;
SIGNAL \scan_idx~1_combout\ : std_logic;
SIGNAL \scan_idx~0_combout\ : std_logic;
SIGNAL \next_scan~0_combout\ : std_logic;
SIGNAL \best_ms[5]~input_o\ : std_logic;
SIGNAL \best_ms[7]~input_o\ : std_logic;
SIGNAL \best_ms[6]~input_o\ : std_logic;
SIGNAL \best_ms[4]~input_o\ : std_logic;
SIGNAL \Equal1~1_combout\ : std_logic;
SIGNAL \best_ms[9]~input_o\ : std_logic;
SIGNAL \best_ms[10]~input_o\ : std_logic;
SIGNAL \best_ms[8]~input_o\ : std_logic;
SIGNAL \best_ms[11]~input_o\ : std_logic;
SIGNAL \Equal1~2_combout\ : std_logic;
SIGNAL \best_ms[12]~input_o\ : std_logic;
SIGNAL \best_ms[13]~input_o\ : std_logic;
SIGNAL \Equal1~3_combout\ : std_logic;
SIGNAL \best_ms[0]~input_o\ : std_logic;
SIGNAL \best_ms[2]~input_o\ : std_logic;
SIGNAL \best_ms[3]~input_o\ : std_logic;
SIGNAL \best_ms[1]~input_o\ : std_logic;
SIGNAL \Equal1~0_combout\ : std_logic;
SIGNAL \format_proc~0_combout\ : std_logic;
SIGNAL \view_best~input_o\ : std_logic;
SIGNAL \Selector8~2_combout\ : std_logic;
SIGNAL \Selector1~0_combout\ : std_logic;
SIGNAL \Selector5~0_combout\ : std_logic;
SIGNAL \Selector5~1_combout\ : std_logic;
SIGNAL \Selector0~0_combout\ : std_logic;
SIGNAL \Selector0~1_combout\ : std_logic;
SIGNAL \Mux3~0_combout\ : std_logic;
SIGNAL \next_scan~1_combout\ : std_logic;
SIGNAL \Mux3~1_combout\ : std_logic;
SIGNAL \Mux3~2_combout\ : std_logic;
SIGNAL \Mux3~3_combout\ : std_logic;
SIGNAL \react_ms[4]~input_o\ : std_logic;
SIGNAL \num_to_bcd[4]~12_combout\ : std_logic;
SIGNAL \num_to_bcd[4]~13_combout\ : std_logic;
SIGNAL \num_to_bcd~0_combout\ : std_logic;
SIGNAL \react_ms[8]~input_o\ : std_logic;
SIGNAL \num_to_bcd[8]~6_combout\ : std_logic;
SIGNAL \react_ms[9]~input_o\ : std_logic;
SIGNAL \num_to_bcd[9]~5_combout\ : std_logic;
SIGNAL \react_ms[12]~input_o\ : std_logic;
SIGNAL \num_to_bcd[12]~4_combout\ : std_logic;
SIGNAL \react_ms[11]~input_o\ : std_logic;
SIGNAL \num_to_bcd[11]~3_combout\ : std_logic;
SIGNAL \react_ms[13]~input_o\ : std_logic;
SIGNAL \num_to_bcd[13]~2_combout\ : std_logic;
SIGNAL \react_ms[10]~input_o\ : std_logic;
SIGNAL \num_to_bcd[10]~1_combout\ : std_logic;
SIGNAL \bcd~1_combout\ : std_logic;
SIGNAL \bcd~2_combout\ : std_logic;
SIGNAL \bcd~0_combout\ : std_logic;
SIGNAL \bcd~4_combout\ : std_logic;
SIGNAL \bcd~5_combout\ : std_logic;
SIGNAL \bcd~3_combout\ : std_logic;
SIGNAL \bcd~8_combout\ : std_logic;
SIGNAL \bcd~7_combout\ : std_logic;
SIGNAL \react_ms[7]~input_o\ : std_logic;
SIGNAL \num_to_bcd[7]~7_combout\ : std_logic;
SIGNAL \bcd~6_combout\ : std_logic;
SIGNAL \bcd~10_combout\ : std_logic;
SIGNAL \bcd~9_combout\ : std_logic;
SIGNAL \bcd~11_combout\ : std_logic;
SIGNAL \react_ms[6]~input_o\ : std_logic;
SIGNAL \num_to_bcd[6]~8_combout\ : std_logic;
SIGNAL \num_to_bcd[6]~9_combout\ : std_logic;
SIGNAL \bcd~13_combout\ : std_logic;
SIGNAL \bcd~14_combout\ : std_logic;
SIGNAL \num_to_bcd[5]~10_combout\ : std_logic;
SIGNAL \react_ms[5]~input_o\ : std_logic;
SIGNAL \num_to_bcd[5]~11_combout\ : std_logic;
SIGNAL \bcd~12_combout\ : std_logic;
SIGNAL \bcd~16_combout\ : std_logic;
SIGNAL \bcd~17_combout\ : std_logic;
SIGNAL \bcd~15_combout\ : std_logic;
SIGNAL \bcd~20_combout\ : std_logic;
SIGNAL \bcd~19_combout\ : std_logic;
SIGNAL \bcd~18_combout\ : std_logic;
SIGNAL \react_ms[3]~input_o\ : std_logic;
SIGNAL \num_to_bcd[3]~14_combout\ : std_logic;
SIGNAL \num_to_bcd[3]~15_combout\ : std_logic;
SIGNAL \bcd~23_combout\ : std_logic;
SIGNAL \react_ms[2]~input_o\ : std_logic;
SIGNAL \num_to_bcd[2]~16_combout\ : std_logic;
SIGNAL \num_to_bcd[2]~17_combout\ : std_logic;
SIGNAL \bcd~22_combout\ : std_logic;
SIGNAL \bcd~21_combout\ : std_logic;
SIGNAL \bcd~68_combout\ : std_logic;
SIGNAL \num_to_bcd[1]~18_combout\ : std_logic;
SIGNAL \react_ms[1]~input_o\ : std_logic;
SIGNAL \num_to_bcd[1]~19_combout\ : std_logic;
SIGNAL \bcd~66_combout\ : std_logic;
SIGNAL \bcd~67_combout\ : std_logic;
SIGNAL \digits_bcd[0][2]~3_combout\ : std_logic;
SIGNAL \Selector13~0_combout\ : std_logic;
SIGNAL \Mux5~4_combout\ : std_logic;
SIGNAL \bcd~24_combout\ : std_logic;
SIGNAL \LessThan4~0_combout\ : std_logic;
SIGNAL \bcd~28_combout\ : std_logic;
SIGNAL \bcd~26_combout\ : std_logic;
SIGNAL \bcd~27_combout\ : std_logic;
SIGNAL \bcd~30_combout\ : std_logic;
SIGNAL \bcd~29_combout\ : std_logic;
SIGNAL \bcd~25_combout\ : std_logic;
SIGNAL \bcd~31_combout\ : std_logic;
SIGNAL \bcd~35_combout\ : std_logic;
SIGNAL \bcd~34_combout\ : std_logic;
SIGNAL \bcd~33_combout\ : std_logic;
SIGNAL \bcd~32_combout\ : std_logic;
SIGNAL \bcd~39_combout\ : std_logic;
SIGNAL \bcd~37_combout\ : std_logic;
SIGNAL \bcd~36_combout\ : std_logic;
SIGNAL \bcd~38_combout\ : std_logic;
SIGNAL \bcd~40_combout\ : std_logic;
SIGNAL \bcd~43_combout\ : std_logic;
SIGNAL \bcd~41_combout\ : std_logic;
SIGNAL \bcd~42_combout\ : std_logic;
SIGNAL \bcd~44_combout\ : std_logic;
SIGNAL \bcd~46_combout\ : std_logic;
SIGNAL \bcd~45_combout\ : std_logic;
SIGNAL \bcd~47_combout\ : std_logic;
SIGNAL \bcd~49_combout\ : std_logic;
SIGNAL \bcd~50_combout\ : std_logic;
SIGNAL \bcd~48_combout\ : std_logic;
SIGNAL \LessThan23~0_combout\ : std_logic;
SIGNAL \Selector12~0_combout\ : std_logic;
SIGNAL \Mux5~5_combout\ : std_logic;
SIGNAL \Mux5~7_combout\ : std_logic;
SIGNAL \Selector1~1_combout\ : std_logic;
SIGNAL \bcd~55_combout\ : std_logic;
SIGNAL \bcd~54_combout\ : std_logic;
SIGNAL \bcd~53_combout\ : std_logic;
SIGNAL \LessThan11~0_combout\ : std_logic;
SIGNAL \bcd~58_combout\ : std_logic;
SIGNAL \bcd~57_combout\ : std_logic;
SIGNAL \bcd~52_combout\ : std_logic;
SIGNAL \bcd~56_combout\ : std_logic;
SIGNAL \bcd~70_combout\ : std_logic;
SIGNAL \Add11~0_combout\ : std_logic;
SIGNAL \bcd~69_combout\ : std_logic;
SIGNAL \bcd~71_combout\ : std_logic;
SIGNAL \bcd~61_combout\ : std_logic;
SIGNAL \bcd~62_combout\ : std_logic;
SIGNAL \bcd~60_combout\ : std_logic;
SIGNAL \bcd~59_combout\ : std_logic;
SIGNAL \bcd~74_combout\ : std_logic;
SIGNAL \bcd~72_combout\ : std_logic;
SIGNAL \bcd~73_combout\ : std_logic;
SIGNAL \Selector2~1_combout\ : std_logic;
SIGNAL \Selector2~0_combout\ : std_logic;
SIGNAL \Mux5~2_combout\ : std_logic;
SIGNAL \bcd~51_combout\ : std_logic;
SIGNAL \bcd~64_combout\ : std_logic;
SIGNAL \Selector7~5_combout\ : std_logic;
SIGNAL \bcd~65_combout\ : std_logic;
SIGNAL \bcd~63_combout\ : std_logic;
SIGNAL \LessThan24~0_combout\ : std_logic;
SIGNAL \Selector7~4_combout\ : std_logic;
SIGNAL \Mux5~3_combout\ : std_logic;
SIGNAL \Mux5~6_combout\ : std_logic;
SIGNAL \digits_bcd[3][3]~2_combout\ : std_logic;
SIGNAL \Selector1~2_combout\ : std_logic;
SIGNAL \Add23~0_combout\ : std_logic;
SIGNAL \Selector11~1_combout\ : std_logic;
SIGNAL \Selector11~2_combout\ : std_logic;
SIGNAL \digits_bcd[2][3]~1_combout\ : std_logic;
SIGNAL \Selector6~0_combout\ : std_logic;
SIGNAL \Add22~0_combout\ : std_logic;
SIGNAL \Selector16~1_combout\ : std_logic;
SIGNAL \Selector16~2_combout\ : std_logic;
SIGNAL \Mux4~0_combout\ : std_logic;
SIGNAL \Mux4~1_combout\ : std_logic;
SIGNAL \LessThan24~1_combout\ : std_logic;
SIGNAL \Selector4~0_combout\ : std_logic;
SIGNAL \Selector4~1_combout\ : std_logic;
SIGNAL \Selector9~0_combout\ : std_logic;
SIGNAL \Selector9~1_combout\ : std_logic;
SIGNAL \Selector9~2_combout\ : std_logic;
SIGNAL \react_ms[0]~input_o\ : std_logic;
SIGNAL \Selector19~0_combout\ : std_logic;
SIGNAL \Selector19~1_combout\ : std_logic;
SIGNAL \Selector19~2_combout\ : std_logic;
SIGNAL \Selector19~3_combout\ : std_logic;
SIGNAL \Selector14~0_combout\ : std_logic;
SIGNAL \Selector14~1_combout\ : std_logic;
SIGNAL \Mux7~0_combout\ : std_logic;
SIGNAL \Mux7~1_combout\ : std_logic;
SIGNAL \dig_n_reg[1]~16_combout\ : std_logic;
SIGNAL \digits_bcd[3][1]~0_combout\ : std_logic;
SIGNAL \Selector3~0_combout\ : std_logic;
SIGNAL \Selector13~1_combout\ : std_logic;
SIGNAL \LessThan22~0_combout\ : std_logic;
SIGNAL \Selector18~0_combout\ : std_logic;
SIGNAL \Selector18~1_combout\ : std_logic;
SIGNAL \Selector18~2_combout\ : std_logic;
SIGNAL \Selector8~3_combout\ : std_logic;
SIGNAL \Selector8~4_combout\ : std_logic;
SIGNAL \Mux6~0_combout\ : std_logic;
SIGNAL \Mux6~1_combout\ : std_logic;
SIGNAL \dig_n_reg[1]~17_combout\ : std_logic;
SIGNAL \dig_n_reg~18_combout\ : std_logic;
SIGNAL \dig_n_reg~19_combout\ : std_logic;
SIGNAL \dig_n_reg~20_combout\ : std_logic;
SIGNAL \dig_n_reg~21_combout\ : std_logic;
SIGNAL \Mux14~0_combout\ : std_logic;
SIGNAL \Mux14~1_combout\ : std_logic;
SIGNAL \Mux13~0_combout\ : std_logic;
SIGNAL \Mux13~1_combout\ : std_logic;
SIGNAL \Mux12~0_combout\ : std_logic;
SIGNAL \Mux12~1_combout\ : std_logic;
SIGNAL \Mux11~0_combout\ : std_logic;
SIGNAL \Mux11~1_combout\ : std_logic;
SIGNAL \Mux10~0_combout\ : std_logic;
SIGNAL \Mux10~1_combout\ : std_logic;
SIGNAL \Mux10~2_combout\ : std_logic;
SIGNAL \Mux9~0_combout\ : std_logic;
SIGNAL \Mux9~1_combout\ : std_logic;
SIGNAL \Mux8~0_combout\ : std_logic;
SIGNAL \Mux8~1_combout\ : std_logic;
SIGNAL \error_event~input_o\ : std_logic;
SIGNAL \early_event~input_o\ : std_logic;
SIGNAL \snd_ms~0_combout\ : std_logic;
SIGNAL \click_event~input_o\ : std_logic;
SIGNAL \hit_event~input_o\ : std_logic;
SIGNAL \start_event~input_o\ : std_logic;
SIGNAL \tone_cnt[3]~19_combout\ : std_logic;
SIGNAL \finish_event~input_o\ : std_logic;
SIGNAL \snd_ms~18_combout\ : std_logic;
SIGNAL \snd_ms~19_combout\ : std_logic;
SIGNAL \tone_cnt[3]~54_combout\ : std_logic;
SIGNAL \half_period~22_combout\ : std_logic;
SIGNAL \snd_mode~16_combout\ : std_logic;
SIGNAL \snd_mode~17_combout\ : std_logic;
SIGNAL \snd_mode.SND_CHIME_1~q\ : std_logic;
SIGNAL \snd_ms~16_combout\ : std_logic;
SIGNAL \tone_cnt[3]~56_combout\ : std_logic;
SIGNAL \snd_mode~15_combout\ : std_logic;
SIGNAL \snd_mode~18_combout\ : std_logic;
SIGNAL \snd_mode.SND_CHIRP_1~q\ : std_logic;
SIGNAL \snd_ms~3_combout\ : std_logic;
SIGNAL \snd_mode~19_combout\ : std_logic;
SIGNAL \snd_mode.SND_CHIME_2~q\ : std_logic;
SIGNAL \WideNor0~combout\ : std_logic;
SIGNAL \snd_ms~5_combout\ : std_logic;
SIGNAL \half_period~20_combout\ : std_logic;
SIGNAL \snd_ms~9_combout\ : std_logic;
SIGNAL \snd_ms~4_combout\ : std_logic;
SIGNAL \snd_ms~2_combout\ : std_logic;
SIGNAL \Add29~0_combout\ : std_logic;
SIGNAL \snd_ms~24_combout\ : std_logic;
SIGNAL \snd_ms[6]~7_combout\ : std_logic;
SIGNAL \Add29~1\ : std_logic;
SIGNAL \Add29~2_combout\ : std_logic;
SIGNAL \snd_ms~6_combout\ : std_logic;
SIGNAL \Add29~3\ : std_logic;
SIGNAL \Add29~4_combout\ : std_logic;
SIGNAL \snd_ms~8_combout\ : std_logic;
SIGNAL \snd_ms~10_combout\ : std_logic;
SIGNAL \Add29~5\ : std_logic;
SIGNAL \Add29~6_combout\ : std_logic;
SIGNAL \snd_ms~11_combout\ : std_logic;
SIGNAL \snd_ms~12_combout\ : std_logic;
SIGNAL \Add29~7\ : std_logic;
SIGNAL \Add29~8_combout\ : std_logic;
SIGNAL \snd_ms~13_combout\ : std_logic;
SIGNAL \snd_ms~1_combout\ : std_logic;
SIGNAL \snd_ms~14_combout\ : std_logic;
SIGNAL \Add29~9\ : std_logic;
SIGNAL \Add29~10_combout\ : std_logic;
SIGNAL \snd_ms~15_combout\ : std_logic;
SIGNAL \snd_ms~17_combout\ : std_logic;
SIGNAL \Add29~11\ : std_logic;
SIGNAL \Add29~12_combout\ : std_logic;
SIGNAL \snd_ms~20_combout\ : std_logic;
SIGNAL \snd_ms~21_combout\ : std_logic;
SIGNAL \LessThan28~0_combout\ : std_logic;
SIGNAL \Add29~13\ : std_logic;
SIGNAL \Add29~14_combout\ : std_logic;
SIGNAL \snd_ms~22_combout\ : std_logic;
SIGNAL \snd_ms~23_combout\ : std_logic;
SIGNAL \LessThan28~1_combout\ : std_logic;
SIGNAL \snd_mode~13_combout\ : std_logic;
SIGNAL \snd_mode~14_combout\ : std_logic;
SIGNAL \snd_mode.SND_OFF~q\ : std_logic;
SIGNAL \half_period~7_combout\ : std_logic;
SIGNAL \~GND~combout\ : std_logic;
SIGNAL \half_period[3]~29_combout\ : std_logic;
SIGNAL \half_period~8_combout\ : std_logic;
SIGNAL \half_period~9_combout\ : std_logic;
SIGNAL \half_period~11_combout\ : std_logic;
SIGNAL \half_period~10_combout\ : std_logic;
SIGNAL \half_period~12_combout\ : std_logic;
SIGNAL \half_period~13_combout\ : std_logic;
SIGNAL \half_period~14_combout\ : std_logic;
SIGNAL \half_period~15_combout\ : std_logic;
SIGNAL \half_period~16_combout\ : std_logic;
SIGNAL \half_period[11]~feeder_combout\ : std_logic;
SIGNAL \half_period~17_combout\ : std_logic;
SIGNAL \half_period~18_combout\ : std_logic;
SIGNAL \snd_ms~2_wirecell_combout\ : std_logic;
SIGNAL \half_period~30_combout\ : std_logic;
SIGNAL \half_period~19_combout\ : std_logic;
SIGNAL \half_period~21_combout\ : std_logic;
SIGNAL \half_period~23_combout\ : std_logic;
SIGNAL \half_period~25_combout\ : std_logic;
SIGNAL \half_period~24_combout\ : std_logic;
SIGNAL \half_period~26_combout\ : std_logic;
SIGNAL \half_period~27_combout\ : std_logic;
SIGNAL \half_period~28_combout\ : std_logic;
SIGNAL \Add27~1\ : std_logic;
SIGNAL \Add27~3\ : std_logic;
SIGNAL \Add27~5\ : std_logic;
SIGNAL \Add27~7\ : std_logic;
SIGNAL \Add27~9\ : std_logic;
SIGNAL \Add27~11\ : std_logic;
SIGNAL \Add27~13\ : std_logic;
SIGNAL \Add27~15\ : std_logic;
SIGNAL \Add27~17\ : std_logic;
SIGNAL \Add27~19\ : std_logic;
SIGNAL \Add27~21\ : std_logic;
SIGNAL \Add27~23\ : std_logic;
SIGNAL \Add27~25\ : std_logic;
SIGNAL \Add27~27\ : std_logic;
SIGNAL \Add27~29\ : std_logic;
SIGNAL \Add27~31\ : std_logic;
SIGNAL \Add27~33\ : std_logic;
SIGNAL \Add27~34_combout\ : std_logic;
SIGNAL \tone_cnt[0]~20_combout\ : std_logic;
SIGNAL \half_period[3]~6_combout\ : std_logic;
SIGNAL \tone_cnt[3]~55_combout\ : std_logic;
SIGNAL \tone_cnt[3]~57_combout\ : std_logic;
SIGNAL \tone_cnt[0]~21\ : std_logic;
SIGNAL \tone_cnt[1]~22_combout\ : std_logic;
SIGNAL \tone_cnt[1]~23\ : std_logic;
SIGNAL \tone_cnt[2]~24_combout\ : std_logic;
SIGNAL \tone_cnt[2]~25\ : std_logic;
SIGNAL \tone_cnt[3]~26_combout\ : std_logic;
SIGNAL \tone_cnt[3]~27\ : std_logic;
SIGNAL \tone_cnt[4]~28_combout\ : std_logic;
SIGNAL \tone_cnt[4]~29\ : std_logic;
SIGNAL \tone_cnt[5]~30_combout\ : std_logic;
SIGNAL \tone_cnt[5]~31\ : std_logic;
SIGNAL \tone_cnt[6]~32_combout\ : std_logic;
SIGNAL \tone_cnt[6]~33\ : std_logic;
SIGNAL \tone_cnt[7]~34_combout\ : std_logic;
SIGNAL \tone_cnt[7]~35\ : std_logic;
SIGNAL \tone_cnt[8]~36_combout\ : std_logic;
SIGNAL \tone_cnt[8]~37\ : std_logic;
SIGNAL \tone_cnt[9]~38_combout\ : std_logic;
SIGNAL \tone_cnt[9]~39\ : std_logic;
SIGNAL \tone_cnt[10]~40_combout\ : std_logic;
SIGNAL \tone_cnt[10]~41\ : std_logic;
SIGNAL \tone_cnt[11]~42_combout\ : std_logic;
SIGNAL \tone_cnt[11]~43\ : std_logic;
SIGNAL \tone_cnt[12]~44_combout\ : std_logic;
SIGNAL \tone_cnt[12]~45\ : std_logic;
SIGNAL \tone_cnt[13]~46_combout\ : std_logic;
SIGNAL \tone_cnt[13]~47\ : std_logic;
SIGNAL \tone_cnt[14]~48_combout\ : std_logic;
SIGNAL \tone_cnt[14]~49\ : std_logic;
SIGNAL \tone_cnt[15]~50_combout\ : std_logic;
SIGNAL \tone_cnt[15]~51\ : std_logic;
SIGNAL \tone_cnt[16]~52_combout\ : std_logic;
SIGNAL \Add27~32_combout\ : std_logic;
SIGNAL \Add27~30_combout\ : std_logic;
SIGNAL \Add27~28_combout\ : std_logic;
SIGNAL \Add27~26_combout\ : std_logic;
SIGNAL \Add27~24_combout\ : std_logic;
SIGNAL \Add27~22_combout\ : std_logic;
SIGNAL \Add27~20_combout\ : std_logic;
SIGNAL \Add27~18_combout\ : std_logic;
SIGNAL \Add27~16_combout\ : std_logic;
SIGNAL \Add27~14_combout\ : std_logic;
SIGNAL \Add27~12_combout\ : std_logic;
SIGNAL \Add27~10_combout\ : std_logic;
SIGNAL \Add27~8_combout\ : std_logic;
SIGNAL \Add27~6_combout\ : std_logic;
SIGNAL \Add27~4_combout\ : std_logic;
SIGNAL \Add27~2_combout\ : std_logic;
SIGNAL \Add27~0_combout\ : std_logic;
SIGNAL \LessThan27~1_cout\ : std_logic;
SIGNAL \LessThan27~3_cout\ : std_logic;
SIGNAL \LessThan27~5_cout\ : std_logic;
SIGNAL \LessThan27~7_cout\ : std_logic;
SIGNAL \LessThan27~9_cout\ : std_logic;
SIGNAL \LessThan27~11_cout\ : std_logic;
SIGNAL \LessThan27~13_cout\ : std_logic;
SIGNAL \LessThan27~15_cout\ : std_logic;
SIGNAL \LessThan27~17_cout\ : std_logic;
SIGNAL \LessThan27~19_cout\ : std_logic;
SIGNAL \LessThan27~21_cout\ : std_logic;
SIGNAL \LessThan27~23_cout\ : std_logic;
SIGNAL \LessThan27~25_cout\ : std_logic;
SIGNAL \LessThan27~27_cout\ : std_logic;
SIGNAL \LessThan27~29_cout\ : std_logic;
SIGNAL \LessThan27~31_cout\ : std_logic;
SIGNAL \LessThan27~32_combout\ : std_logic;
SIGNAL \tone_wave~0_combout\ : std_logic;
SIGNAL \tone_wave~1_combout\ : std_logic;
SIGNAL \tone_wave~q\ : std_logic;
SIGNAL \buzzer_n~0_combout\ : std_logic;
SIGNAL tone_cnt : std_logic_vector(16 DOWNTO 0);
SIGNAL snd_ms : std_logic_vector(7 DOWNTO 0);
SIGNAL seg_n_reg : std_logic_vector(7 DOWNTO 0);
SIGNAL scan_idx : std_logic_vector(1 DOWNTO 0);
SIGNAL half_period : std_logic_vector(16 DOWNTO 0);
SIGNAL dig_n_reg : std_logic_vector(3 DOWNTO 0);
SIGNAL \ALT_INV_rst_n~input_o\ : std_logic;
SIGNAL \ALT_INV_Selector23~7_combout\ : std_logic;
SIGNAL \ALT_INV_snd_mode~15_combout\ : std_logic;
SIGNAL ALT_INV_seg_n_reg : std_logic_vector(6 DOWNTO 0);
SIGNAL ALT_INV_dig_n_reg : std_logic_vector(3 DOWNTO 0);
SIGNAL \ALT_INV_Selector20~1_combout\ : std_logic;
SIGNAL \ALT_INV_Selector21~4_combout\ : std_logic;
SIGNAL \ALT_INV_Selector22~2_combout\ : std_logic;

BEGIN

ww_clk_50m <= clk_50m;
ww_rst_n <= rst_n;
ww_tick_1ms <= tick_1ms;
\ww_game_state.ST_IDLE\ <= \game_state.ST_IDLE\;
\ww_game_state.ST_WAIT\ <= \game_state.ST_WAIT\;
\ww_game_state.ST_ACTIVE\ <= \game_state.ST_ACTIVE\;
\ww_game_state.ST_SHOW\ <= \game_state.ST_SHOW\;
\ww_game_state.ST_DONE\ <= \game_state.ST_DONE\;
ww_diff_level <= IEEE.STD_LOGIC_ARITH.CONV_STD_LOGIC_VECTOR(diff_level, 3);
ww_target_pos <= IEEE.STD_LOGIC_ARITH.CONV_STD_LOGIC_VECTOR(target_pos, 2);
ww_hits <= IEEE.STD_LOGIC_ARITH.CONV_STD_LOGIC_VECTOR(hits, 7);
ww_react_ms <= IEEE.STD_LOGIC_ARITH.CONV_STD_LOGIC_VECTOR(react_ms, 14);
ww_best_ms <= IEEE.STD_LOGIC_ARITH.CONV_STD_LOGIC_VECTOR(best_ms, 14);
ww_view_best <= view_best;
ww_round_ok <= round_ok;
ww_click_event <= click_event;
ww_start_event <= start_event;
ww_early_event <= early_event;
ww_hit_event <= hit_event;
ww_error_event <= error_event;
ww_finish_event <= finish_event;
led_n <= ww_led_n;
dig_n <= ww_dig_n;
seg_n <= ww_seg_n;
buzzer_n <= ww_buzzer_n;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\clk_50m~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk_50m~input_o\);
\ALT_INV_rst_n~input_o\ <= NOT \rst_n~input_o\;
\ALT_INV_Selector23~7_combout\ <= NOT \Selector23~7_combout\;
\ALT_INV_snd_mode~15_combout\ <= NOT \snd_mode~15_combout\;
ALT_INV_seg_n_reg(6) <= NOT seg_n_reg(6);
ALT_INV_seg_n_reg(5) <= NOT seg_n_reg(5);
ALT_INV_seg_n_reg(4) <= NOT seg_n_reg(4);
ALT_INV_seg_n_reg(3) <= NOT seg_n_reg(3);
ALT_INV_seg_n_reg(2) <= NOT seg_n_reg(2);
ALT_INV_seg_n_reg(1) <= NOT seg_n_reg(1);
ALT_INV_seg_n_reg(0) <= NOT seg_n_reg(0);
ALT_INV_dig_n_reg(3) <= NOT dig_n_reg(3);
ALT_INV_dig_n_reg(2) <= NOT dig_n_reg(2);
ALT_INV_dig_n_reg(1) <= NOT dig_n_reg(1);
ALT_INV_dig_n_reg(0) <= NOT dig_n_reg(0);
\ALT_INV_Selector20~1_combout\ <= NOT \Selector20~1_combout\;
\ALT_INV_Selector21~4_combout\ <= NOT \Selector21~4_combout\;
\ALT_INV_Selector22~2_combout\ <= NOT \Selector22~2_combout\;

-- Location: IOOBUF_X25_Y41_N2
\led_n[0]~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Selector23~7_combout\,
	devoe => ww_devoe,
	o => \led_n[0]~output_o\);

-- Location: IOOBUF_X52_Y13_N2
\led_n[1]~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Selector22~2_combout\,
	devoe => ww_devoe,
	o => \led_n[1]~output_o\);

-- Location: IOOBUF_X52_Y25_N2
\led_n[2]~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Selector21~4_combout\,
	devoe => ww_devoe,
	o => \led_n[2]~output_o\);

-- Location: IOOBUF_X25_Y41_N9
\led_n[3]~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Selector20~1_combout\,
	devoe => ww_devoe,
	o => \led_n[3]~output_o\);

-- Location: IOOBUF_X36_Y41_N2
\dig_n[0]~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_dig_n_reg(0),
	devoe => ww_devoe,
	o => \dig_n[0]~output_o\);

-- Location: IOOBUF_X43_Y41_N9
\dig_n[1]~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_dig_n_reg(1),
	devoe => ww_devoe,
	o => \dig_n[1]~output_o\);

-- Location: IOOBUF_X38_Y41_N9
\dig_n[2]~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_dig_n_reg(2),
	devoe => ww_devoe,
	o => \dig_n[2]~output_o\);

-- Location: IOOBUF_X36_Y41_N9
\dig_n[3]~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_dig_n_reg(3),
	devoe => ww_devoe,
	o => \dig_n[3]~output_o\);

-- Location: IOOBUF_X31_Y41_N2
\seg_n[0]~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_seg_n_reg(0),
	devoe => ww_devoe,
	o => \seg_n[0]~output_o\);

-- Location: IOOBUF_X29_Y41_N9
\seg_n[1]~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_seg_n_reg(1),
	devoe => ww_devoe,
	o => \seg_n[1]~output_o\);

-- Location: IOOBUF_X31_Y41_N16
\seg_n[2]~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_seg_n_reg(2),
	devoe => ww_devoe,
	o => \seg_n[2]~output_o\);

-- Location: IOOBUF_X29_Y41_N2
\seg_n[3]~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_seg_n_reg(3),
	devoe => ww_devoe,
	o => \seg_n[3]~output_o\);

-- Location: IOOBUF_X34_Y41_N9
\seg_n[4]~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_seg_n_reg(4),
	devoe => ww_devoe,
	o => \seg_n[4]~output_o\);

-- Location: IOOBUF_X41_Y41_N9
\seg_n[5]~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_seg_n_reg(5),
	devoe => ww_devoe,
	o => \seg_n[5]~output_o\);

-- Location: IOOBUF_X34_Y41_N2
\seg_n[6]~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_seg_n_reg(6),
	devoe => ww_devoe,
	o => \seg_n[6]~output_o\);

-- Location: IOOBUF_X14_Y0_N9
\seg_n[7]~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \seg_n[7]~output_o\);

-- Location: IOOBUF_X34_Y0_N9
\buzzer_n~output\ : cycloneiv_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \buzzer_n~0_combout\,
	devoe => ww_devoe,
	o => \buzzer_n~output_o\);

-- Location: IOIBUF_X52_Y32_N15
\game_state.ST_SHOW~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => \ww_game_state.ST_SHOW\,
	o => \game_state.ST_SHOW~input_o\);

-- Location: IOIBUF_X46_Y41_N22
\round_ok~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_round_ok,
	o => \round_ok~input_o\);

-- Location: IOIBUF_X41_Y41_N15
\game_state.ST_ACTIVE~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => \ww_game_state.ST_ACTIVE\,
	o => \game_state.ST_ACTIVE~input_o\);

-- Location: IOIBUF_X38_Y41_N1
\target_pos[1]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_target_pos(1),
	o => \target_pos[1]~input_o\);

-- Location: IOIBUF_X50_Y41_N1
\target_pos[0]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_target_pos(0),
	o => \target_pos[0]~input_o\);

-- Location: LCCOMB_X46_Y37_N4
\Selector16~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector16~0_combout\ = (\game_state.ST_ACTIVE~input_o\ & (!\target_pos[1]~input_o\ & !\target_pos[0]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_ACTIVE~input_o\,
	datac => \target_pos[1]~input_o\,
	datad => \target_pos[0]~input_o\,
	combout => \Selector16~0_combout\);

-- Location: IOIBUF_X52_Y9_N1
\diff_level[0]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_diff_level(0),
	o => \diff_level[0]~input_o\);

-- Location: IOIBUF_X52_Y32_N1
\diff_level[2]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_diff_level(2),
	o => \diff_level[2]~input_o\);

-- Location: IOIBUF_X52_Y10_N8
\diff_level[1]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_diff_level(1),
	o => \diff_level[1]~input_o\);

-- Location: IOIBUF_X52_Y25_N8
\game_state.ST_WAIT~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => \ww_game_state.ST_WAIT\,
	o => \game_state.ST_WAIT~input_o\);

-- Location: LCCOMB_X46_Y37_N10
\Selector23~4\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector23~4_combout\ = (!\game_state.ST_WAIT~input_o\ & !\game_state.ST_ACTIVE~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \game_state.ST_WAIT~input_o\,
	datad => \game_state.ST_ACTIVE~input_o\,
	combout => \Selector23~4_combout\);

-- Location: LCCOMB_X47_Y37_N2
\Selector23~5\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector23~5_combout\ = (\Selector23~4_combout\ & ((\diff_level[2]~input_o\) # ((!\diff_level[0]~input_o\ & !\diff_level[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \diff_level[0]~input_o\,
	datab => \diff_level[2]~input_o\,
	datac => \diff_level[1]~input_o\,
	datad => \Selector23~4_combout\,
	combout => \Selector23~5_combout\);

-- Location: LCCOMB_X46_Y37_N22
\Selector23~6\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector23~6_combout\ = (\game_state.ST_SHOW~input_o\ & (\round_ok~input_o\)) # (!\game_state.ST_SHOW~input_o\ & (((\Selector16~0_combout\) # (\Selector23~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110111011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_SHOW~input_o\,
	datab => \round_ok~input_o\,
	datac => \Selector16~0_combout\,
	datad => \Selector23~5_combout\,
	combout => \Selector23~6_combout\);

-- Location: IOIBUF_X43_Y41_N1
\game_state.ST_DONE~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => \ww_game_state.ST_DONE\,
	o => \game_state.ST_DONE~input_o\);

-- Location: IOIBUF_X41_Y41_N1
\hits[5]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_hits(5),
	o => \hits[5]~input_o\);

-- Location: IOIBUF_X52_Y10_N1
\hits[4]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_hits(4),
	o => \hits[4]~input_o\);

-- Location: IOIBUF_X52_Y18_N8
\hits[6]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_hits(6),
	o => \hits[6]~input_o\);

-- Location: IOIBUF_X23_Y41_N1
\hits[1]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_hits(1),
	o => \hits[1]~input_o\);

-- Location: IOIBUF_X52_Y31_N1
\hits[2]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_hits(2),
	o => \hits[2]~input_o\);

-- Location: IOIBUF_X52_Y23_N1
\hits[0]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_hits(0),
	o => \hits[0]~input_o\);

-- Location: IOIBUF_X48_Y41_N8
\hits[3]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_hits(3),
	o => \hits[3]~input_o\);

-- Location: LCCOMB_X48_Y38_N20
\LessThan26~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan26~0_combout\ = (\hits[1]~input_o\) # ((\hits[2]~input_o\) # ((\hits[0]~input_o\) # (\hits[3]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \hits[1]~input_o\,
	datab => \hits[2]~input_o\,
	datac => \hits[0]~input_o\,
	datad => \hits[3]~input_o\,
	combout => \LessThan26~0_combout\);

-- Location: LCCOMB_X48_Y38_N30
\LessThan26~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan26~1_combout\ = (\hits[5]~input_o\) # ((\hits[4]~input_o\) # ((\hits[6]~input_o\) # (\LessThan26~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \hits[5]~input_o\,
	datab => \hits[4]~input_o\,
	datac => \hits[6]~input_o\,
	datad => \LessThan26~0_combout\,
	combout => \LessThan26~1_combout\);

-- Location: LCCOMB_X47_Y37_N24
\Selector23~7\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector23~7_combout\ = (\game_state.ST_DONE~input_o\ & ((\LessThan26~1_combout\))) # (!\game_state.ST_DONE~input_o\ & (\Selector23~6_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Selector23~6_combout\,
	datac => \game_state.ST_DONE~input_o\,
	datad => \LessThan26~1_combout\,
	combout => \Selector23~7_combout\);

-- Location: LCCOMB_X46_Y37_N24
\Selector11~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector11~0_combout\ = (\game_state.ST_ACTIVE~input_o\ & (!\target_pos[1]~input_o\ & \target_pos[0]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_ACTIVE~input_o\,
	datac => \target_pos[1]~input_o\,
	datad => \target_pos[0]~input_o\,
	combout => \Selector11~0_combout\);

-- Location: LCCOMB_X47_Y37_N4
\Selector22~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector22~0_combout\ = (\diff_level[2]~input_o\) # (\diff_level[0]~input_o\ $ (!\diff_level[1]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110100101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \diff_level[0]~input_o\,
	datac => \diff_level[1]~input_o\,
	datad => \diff_level[2]~input_o\,
	combout => \Selector22~0_combout\);

-- Location: LCCOMB_X46_Y37_N26
\Selector22~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector22~1_combout\ = (!\game_state.ST_SHOW~input_o\ & ((\Selector11~0_combout\) # ((\Selector23~4_combout\ & \Selector22~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_SHOW~input_o\,
	datab => \Selector11~0_combout\,
	datac => \Selector23~4_combout\,
	datad => \Selector22~0_combout\,
	combout => \Selector22~1_combout\);

-- Location: LCCOMB_X48_Y37_N24
\Selector21~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector21~1_combout\ = (\game_state.ST_SHOW~input_o\ & \round_ok~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \game_state.ST_SHOW~input_o\,
	datad => \round_ok~input_o\,
	combout => \Selector21~1_combout\);

-- Location: LCCOMB_X47_Y37_N18
\Selector22~2\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector22~2_combout\ = (\game_state.ST_DONE~input_o\ & (\LessThan26~1_combout\)) # (!\game_state.ST_DONE~input_o\ & (((\Selector22~1_combout\) # (\Selector21~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101110111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan26~1_combout\,
	datab => \game_state.ST_DONE~input_o\,
	datac => \Selector22~1_combout\,
	datad => \Selector21~1_combout\,
	combout => \Selector22~2_combout\);

-- Location: LCCOMB_X46_Y37_N8
\Selector21~2\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector21~2_combout\ = (\game_state.ST_ACTIVE~input_o\ & (\target_pos[1]~input_o\ & !\target_pos[0]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_ACTIVE~input_o\,
	datac => \target_pos[1]~input_o\,
	datad => \target_pos[0]~input_o\,
	combout => \Selector21~2_combout\);

-- Location: LCCOMB_X47_Y37_N28
\Selector21~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector21~0_combout\ = (\game_state.ST_DONE~input_o\ & \LessThan26~1_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \game_state.ST_DONE~input_o\,
	datad => \LessThan26~1_combout\,
	combout => \Selector21~0_combout\);

-- Location: IOIBUF_X41_Y41_N22
\game_state.ST_IDLE~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => \ww_game_state.ST_IDLE\,
	o => \game_state.ST_IDLE~input_o\);

-- Location: LCCOMB_X47_Y37_N8
\Selector21~3\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector21~3_combout\ = (\game_state.ST_IDLE~input_o\ & ((\diff_level[2]~input_o\) # ((\diff_level[1]~input_o\) # (!\diff_level[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_IDLE~input_o\,
	datab => \diff_level[2]~input_o\,
	datac => \diff_level[1]~input_o\,
	datad => \diff_level[0]~input_o\,
	combout => \Selector21~3_combout\);

-- Location: LCCOMB_X47_Y37_N30
\Selector21~4\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector21~4_combout\ = (\Selector21~2_combout\) # ((\Selector21~0_combout\) # ((\Selector21~3_combout\) # (\Selector21~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector21~2_combout\,
	datab => \Selector21~0_combout\,
	datac => \Selector21~3_combout\,
	datad => \Selector21~1_combout\,
	combout => \Selector21~4_combout\);

-- Location: LCCOMB_X46_Y37_N14
\Selector20~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector20~0_combout\ = (\game_state.ST_ACTIVE~input_o\ & (\target_pos[1]~input_o\ & \target_pos[0]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_ACTIVE~input_o\,
	datac => \target_pos[1]~input_o\,
	datad => \target_pos[0]~input_o\,
	combout => \Selector20~0_combout\);

-- Location: LCCOMB_X47_Y37_N12
\Selector20~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector20~1_combout\ = (\Selector20~0_combout\) # ((\Selector21~0_combout\) # ((\game_state.ST_IDLE~input_o\) # (\Selector21~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector20~0_combout\,
	datab => \Selector21~0_combout\,
	datac => \game_state.ST_IDLE~input_o\,
	datad => \Selector21~1_combout\,
	combout => \Selector20~1_combout\);

-- Location: IOIBUF_X27_Y0_N15
\clk_50m~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk_50m,
	o => \clk_50m~input_o\);

-- Location: CLKCTRL_G17
\clk_50m~inputclkctrl\ : cycloneiv_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \clk_50m~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \clk_50m~inputclkctrl_outclk\);

-- Location: IOIBUF_X31_Y41_N22
\tick_1ms~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_tick_1ms,
	o => \tick_1ms~input_o\);

-- Location: IOIBUF_X31_Y41_N8
\rst_n~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_rst_n,
	o => \rst_n~input_o\);

-- Location: LCCOMB_X44_Y37_N22
\scan_idx~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \scan_idx~1_combout\ = (\rst_n~input_o\ & (\tick_1ms~input_o\ $ (scan_idx(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \tick_1ms~input_o\,
	datac => scan_idx(0),
	datad => \rst_n~input_o\,
	combout => \scan_idx~1_combout\);

-- Location: FF_X44_Y37_N23
\scan_idx[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \scan_idx~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => scan_idx(0));

-- Location: LCCOMB_X44_Y37_N20
\scan_idx~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \scan_idx~0_combout\ = (\rst_n~input_o\ & (scan_idx(1) $ (((scan_idx(0) & \tick_1ms~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => scan_idx(0),
	datab => \tick_1ms~input_o\,
	datac => scan_idx(1),
	datad => \rst_n~input_o\,
	combout => \scan_idx~0_combout\);

-- Location: FF_X44_Y37_N21
\scan_idx[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \scan_idx~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => scan_idx(1));

-- Location: LCCOMB_X44_Y37_N12
\next_scan~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \next_scan~0_combout\ = scan_idx(1) $ (((\tick_1ms~input_o\ & scan_idx(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \tick_1ms~input_o\,
	datac => scan_idx(0),
	datad => scan_idx(1),
	combout => \next_scan~0_combout\);

-- Location: IOIBUF_X48_Y41_N1
\best_ms[5]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_best_ms(5),
	o => \best_ms[5]~input_o\);

-- Location: IOIBUF_X27_Y41_N1
\best_ms[7]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_best_ms(7),
	o => \best_ms[7]~input_o\);

-- Location: IOIBUF_X27_Y41_N8
\best_ms[6]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_best_ms(6),
	o => \best_ms[6]~input_o\);

-- Location: IOIBUF_X50_Y41_N8
\best_ms[4]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_best_ms(4),
	o => \best_ms[4]~input_o\);

-- Location: LCCOMB_X48_Y38_N2
\Equal1~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Equal1~1_combout\ = (!\best_ms[5]~input_o\ & (!\best_ms[7]~input_o\ & (!\best_ms[6]~input_o\ & !\best_ms[4]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \best_ms[5]~input_o\,
	datab => \best_ms[7]~input_o\,
	datac => \best_ms[6]~input_o\,
	datad => \best_ms[4]~input_o\,
	combout => \Equal1~1_combout\);

-- Location: IOIBUF_X52_Y12_N1
\best_ms[9]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_best_ms(9),
	o => \best_ms[9]~input_o\);

-- Location: IOIBUF_X52_Y16_N1
\best_ms[10]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_best_ms(10),
	o => \best_ms[10]~input_o\);

-- Location: IOIBUF_X52_Y28_N8
\best_ms[8]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_best_ms(8),
	o => \best_ms[8]~input_o\);

-- Location: IOIBUF_X52_Y11_N1
\best_ms[11]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_best_ms(11),
	o => \best_ms[11]~input_o\);

-- Location: LCCOMB_X51_Y34_N20
\Equal1~2\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Equal1~2_combout\ = (\best_ms[9]~input_o\ & (\best_ms[10]~input_o\ & (\best_ms[8]~input_o\ & !\best_ms[11]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \best_ms[9]~input_o\,
	datab => \best_ms[10]~input_o\,
	datac => \best_ms[8]~input_o\,
	datad => \best_ms[11]~input_o\,
	combout => \Equal1~2_combout\);

-- Location: IOIBUF_X52_Y32_N8
\best_ms[12]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_best_ms(12),
	o => \best_ms[12]~input_o\);

-- Location: IOIBUF_X52_Y12_N8
\best_ms[13]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_best_ms(13),
	o => \best_ms[13]~input_o\);

-- Location: LCCOMB_X51_Y34_N22
\Equal1~3\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Equal1~3_combout\ = (\Equal1~2_combout\ & (!\best_ms[12]~input_o\ & \best_ms[13]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Equal1~2_combout\,
	datac => \best_ms[12]~input_o\,
	datad => \best_ms[13]~input_o\,
	combout => \Equal1~3_combout\);

-- Location: IOIBUF_X52_Y31_N8
\best_ms[0]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_best_ms(0),
	o => \best_ms[0]~input_o\);

-- Location: IOIBUF_X52_Y32_N22
\best_ms[2]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_best_ms(2),
	o => \best_ms[2]~input_o\);

-- Location: IOIBUF_X52_Y9_N8
\best_ms[3]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_best_ms(3),
	o => \best_ms[3]~input_o\);

-- Location: IOIBUF_X23_Y41_N8
\best_ms[1]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_best_ms(1),
	o => \best_ms[1]~input_o\);

-- Location: LCCOMB_X48_Y38_N16
\Equal1~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Equal1~0_combout\ = (\best_ms[0]~input_o\ & (\best_ms[2]~input_o\ & (\best_ms[3]~input_o\ & \best_ms[1]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \best_ms[0]~input_o\,
	datab => \best_ms[2]~input_o\,
	datac => \best_ms[3]~input_o\,
	datad => \best_ms[1]~input_o\,
	combout => \Equal1~0_combout\);

-- Location: LCCOMB_X48_Y38_N8
\format_proc~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \format_proc~0_combout\ = ((\Equal1~1_combout\ & (\Equal1~3_combout\ & \Equal1~0_combout\))) # (!\LessThan26~1_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan26~1_combout\,
	datab => \Equal1~1_combout\,
	datac => \Equal1~3_combout\,
	datad => \Equal1~0_combout\,
	combout => \format_proc~0_combout\);

-- Location: IOIBUF_X46_Y41_N8
\view_best~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_view_best,
	o => \view_best~input_o\);

-- Location: LCCOMB_X46_Y37_N28
\Selector8~2\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector8~2_combout\ = (!\format_proc~0_combout\ & \view_best~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \format_proc~0_combout\,
	datad => \view_best~input_o\,
	combout => \Selector8~2_combout\);

-- Location: LCCOMB_X46_Y37_N18
\Selector1~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector1~0_combout\ = (\game_state.ST_SHOW~input_o\ & !\round_ok~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_SHOW~input_o\,
	datad => \round_ok~input_o\,
	combout => \Selector1~0_combout\);

-- Location: LCCOMB_X46_Y37_N2
\Selector5~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector5~0_combout\ = (\game_state.ST_WAIT~input_o\) # ((\game_state.ST_ACTIVE~input_o\ & ((\target_pos[0]~input_o\) # (!\target_pos[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_ACTIVE~input_o\,
	datab => \target_pos[1]~input_o\,
	datac => \game_state.ST_WAIT~input_o\,
	datad => \target_pos[0]~input_o\,
	combout => \Selector5~0_combout\);

-- Location: LCCOMB_X46_Y37_N16
\Selector5~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector5~1_combout\ = (\Selector1~0_combout\) # ((\Selector5~0_combout\) # ((!\Selector8~2_combout\ & \game_state.ST_DONE~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector8~2_combout\,
	datab => \game_state.ST_DONE~input_o\,
	datac => \Selector1~0_combout\,
	datad => \Selector5~0_combout\,
	combout => \Selector5~1_combout\);

-- Location: LCCOMB_X46_Y37_N6
\Selector0~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector0~0_combout\ = (!\game_state.ST_WAIT~input_o\ & (((!\view_best~input_o\) # (!\game_state.ST_DONE~input_o\)) # (!\format_proc~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \format_proc~0_combout\,
	datab => \game_state.ST_DONE~input_o\,
	datac => \game_state.ST_WAIT~input_o\,
	datad => \view_best~input_o\,
	combout => \Selector0~0_combout\);

-- Location: LCCOMB_X46_Y37_N30
\Selector0~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector0~1_combout\ = ((\game_state.ST_ACTIVE~input_o\ & ((!\target_pos[1]~input_o\) # (!\target_pos[0]~input_o\)))) # (!\Selector0~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010101011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_ACTIVE~input_o\,
	datab => \target_pos[0]~input_o\,
	datac => \target_pos[1]~input_o\,
	datad => \Selector0~0_combout\,
	combout => \Selector0~1_combout\);

-- Location: LCCOMB_X46_Y37_N0
\Mux3~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux3~0_combout\ = (\Selector0~0_combout\ & ((\round_ok~input_o\) # (!\game_state.ST_SHOW~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_SHOW~input_o\,
	datab => \round_ok~input_o\,
	datad => \Selector0~0_combout\,
	combout => \Mux3~0_combout\);

-- Location: LCCOMB_X44_Y37_N2
\next_scan~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \next_scan~1_combout\ = \tick_1ms~input_o\ $ (scan_idx(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \tick_1ms~input_o\,
	datad => scan_idx(0),
	combout => \next_scan~1_combout\);

-- Location: LCCOMB_X44_Y37_N24
\Mux3~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux3~1_combout\ = (\next_scan~0_combout\ & (((\next_scan~1_combout\)))) # (!\next_scan~0_combout\ & ((\target_pos[1]~input_o\) # (\target_pos[0]~input_o\ $ (\next_scan~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111101010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \next_scan~0_combout\,
	datab => \target_pos[1]~input_o\,
	datac => \target_pos[0]~input_o\,
	datad => \next_scan~1_combout\,
	combout => \Mux3~1_combout\);

-- Location: LCCOMB_X44_Y37_N10
\Mux3~2\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux3~2_combout\ = (\next_scan~0_combout\ & (((\Mux3~1_combout\)))) # (!\next_scan~0_combout\ & (((\game_state.ST_ACTIVE~input_o\ & \Mux3~1_combout\)) # (!\Mux3~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111100000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \next_scan~0_combout\,
	datab => \game_state.ST_ACTIVE~input_o\,
	datac => \Mux3~0_combout\,
	datad => \Mux3~1_combout\,
	combout => \Mux3~2_combout\);

-- Location: LCCOMB_X44_Y37_N8
\Mux3~3\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux3~3_combout\ = (\next_scan~0_combout\ & ((\Mux3~2_combout\ & ((\Selector0~1_combout\))) # (!\Mux3~2_combout\ & (\Selector5~1_combout\)))) # (!\next_scan~0_combout\ & (((\Mux3~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \next_scan~0_combout\,
	datab => \Selector5~1_combout\,
	datac => \Selector0~1_combout\,
	datad => \Mux3~2_combout\,
	combout => \Mux3~3_combout\);

-- Location: IOIBUF_X52_Y18_N1
\react_ms[4]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_react_ms(4),
	o => \react_ms[4]~input_o\);

-- Location: LCCOMB_X48_Y38_N28
\num_to_bcd[4]~12\ : cycloneiv_lcell_comb
-- Equation(s):
-- \num_to_bcd[4]~12_combout\ = (\game_state.ST_DONE~input_o\ & ((\view_best~input_o\ & (\best_ms[4]~input_o\)) # (!\view_best~input_o\ & ((\hits[4]~input_o\))))) # (!\game_state.ST_DONE~input_o\ & (((\hits[4]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \best_ms[4]~input_o\,
	datab => \game_state.ST_DONE~input_o\,
	datac => \hits[4]~input_o\,
	datad => \view_best~input_o\,
	combout => \num_to_bcd[4]~12_combout\);

-- Location: LCCOMB_X48_Y38_N14
\num_to_bcd[4]~13\ : cycloneiv_lcell_comb
-- Equation(s):
-- \num_to_bcd[4]~13_combout\ = (\game_state.ST_SHOW~input_o\ & (\react_ms[4]~input_o\)) # (!\game_state.ST_SHOW~input_o\ & ((\num_to_bcd[4]~12_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_SHOW~input_o\,
	datac => \react_ms[4]~input_o\,
	datad => \num_to_bcd[4]~12_combout\,
	combout => \num_to_bcd[4]~13_combout\);

-- Location: LCCOMB_X47_Y37_N16
\num_to_bcd~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \num_to_bcd~0_combout\ = (\game_state.ST_DONE~input_o\ & \view_best~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \game_state.ST_DONE~input_o\,
	datad => \view_best~input_o\,
	combout => \num_to_bcd~0_combout\);

-- Location: IOIBUF_X52_Y13_N8
\react_ms[8]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_react_ms(8),
	o => \react_ms[8]~input_o\);

-- Location: LCCOMB_X50_Y34_N10
\num_to_bcd[8]~6\ : cycloneiv_lcell_comb
-- Equation(s):
-- \num_to_bcd[8]~6_combout\ = (\game_state.ST_SHOW~input_o\ & (((\react_ms[8]~input_o\)))) # (!\game_state.ST_SHOW~input_o\ & (\best_ms[8]~input_o\ & (\num_to_bcd~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \best_ms[8]~input_o\,
	datab => \game_state.ST_SHOW~input_o\,
	datac => \num_to_bcd~0_combout\,
	datad => \react_ms[8]~input_o\,
	combout => \num_to_bcd[8]~6_combout\);

-- Location: IOIBUF_X52_Y11_N8
\react_ms[9]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_react_ms(9),
	o => \react_ms[9]~input_o\);

-- Location: LCCOMB_X51_Y34_N2
\num_to_bcd[9]~5\ : cycloneiv_lcell_comb
-- Equation(s):
-- \num_to_bcd[9]~5_combout\ = (\game_state.ST_SHOW~input_o\ & (((\react_ms[9]~input_o\)))) # (!\game_state.ST_SHOW~input_o\ & (\best_ms[9]~input_o\ & (\num_to_bcd~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \best_ms[9]~input_o\,
	datab => \num_to_bcd~0_combout\,
	datac => \game_state.ST_SHOW~input_o\,
	datad => \react_ms[9]~input_o\,
	combout => \num_to_bcd[9]~5_combout\);

-- Location: IOIBUF_X52_Y16_N8
\react_ms[12]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_react_ms(12),
	o => \react_ms[12]~input_o\);

-- Location: LCCOMB_X51_Y34_N30
\num_to_bcd[12]~4\ : cycloneiv_lcell_comb
-- Equation(s):
-- \num_to_bcd[12]~4_combout\ = (\game_state.ST_SHOW~input_o\ & (((\react_ms[12]~input_o\)))) # (!\game_state.ST_SHOW~input_o\ & (\best_ms[12]~input_o\ & (\num_to_bcd~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_SHOW~input_o\,
	datab => \best_ms[12]~input_o\,
	datac => \num_to_bcd~0_combout\,
	datad => \react_ms[12]~input_o\,
	combout => \num_to_bcd[12]~4_combout\);

-- Location: IOIBUF_X52_Y30_N1
\react_ms[11]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_react_ms(11),
	o => \react_ms[11]~input_o\);

-- Location: LCCOMB_X51_Y34_N28
\num_to_bcd[11]~3\ : cycloneiv_lcell_comb
-- Equation(s):
-- \num_to_bcd[11]~3_combout\ = (\game_state.ST_SHOW~input_o\ & (((\react_ms[11]~input_o\)))) # (!\game_state.ST_SHOW~input_o\ & (\best_ms[11]~input_o\ & (\num_to_bcd~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_SHOW~input_o\,
	datab => \best_ms[11]~input_o\,
	datac => \num_to_bcd~0_combout\,
	datad => \react_ms[11]~input_o\,
	combout => \num_to_bcd[11]~3_combout\);

-- Location: IOIBUF_X52_Y15_N1
\react_ms[13]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_react_ms(13),
	o => \react_ms[13]~input_o\);

-- Location: LCCOMB_X51_Y34_N26
\num_to_bcd[13]~2\ : cycloneiv_lcell_comb
-- Equation(s):
-- \num_to_bcd[13]~2_combout\ = (\game_state.ST_SHOW~input_o\ & (((\react_ms[13]~input_o\)))) # (!\game_state.ST_SHOW~input_o\ & (\num_to_bcd~0_combout\ & ((\best_ms[13]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_SHOW~input_o\,
	datab => \num_to_bcd~0_combout\,
	datac => \react_ms[13]~input_o\,
	datad => \best_ms[13]~input_o\,
	combout => \num_to_bcd[13]~2_combout\);

-- Location: IOIBUF_X52_Y27_N1
\react_ms[10]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_react_ms(10),
	o => \react_ms[10]~input_o\);

-- Location: LCCOMB_X51_Y34_N12
\num_to_bcd[10]~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \num_to_bcd[10]~1_combout\ = (\game_state.ST_SHOW~input_o\ & (((\react_ms[10]~input_o\)))) # (!\game_state.ST_SHOW~input_o\ & (\num_to_bcd~0_combout\ & ((\best_ms[10]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_SHOW~input_o\,
	datab => \num_to_bcd~0_combout\,
	datac => \react_ms[10]~input_o\,
	datad => \best_ms[10]~input_o\,
	combout => \num_to_bcd[10]~1_combout\);

-- Location: LCCOMB_X51_Y34_N18
\bcd~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~1_combout\ = (\num_to_bcd[12]~4_combout\ & (!\num_to_bcd[10]~1_combout\ & (\num_to_bcd[11]~3_combout\ $ (!\num_to_bcd[13]~2_combout\)))) # (!\num_to_bcd[12]~4_combout\ & (!\num_to_bcd[11]~3_combout\ & (\num_to_bcd[13]~2_combout\ & 
-- \num_to_bcd[10]~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000010000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \num_to_bcd[12]~4_combout\,
	datab => \num_to_bcd[11]~3_combout\,
	datac => \num_to_bcd[13]~2_combout\,
	datad => \num_to_bcd[10]~1_combout\,
	combout => \bcd~1_combout\);

-- Location: LCCOMB_X51_Y34_N0
\bcd~2\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~2_combout\ = (\num_to_bcd[11]~3_combout\ & (!\num_to_bcd[13]~2_combout\ & ((\num_to_bcd[10]~1_combout\) # (!\num_to_bcd[12]~4_combout\)))) # (!\num_to_bcd[11]~3_combout\ & (\num_to_bcd[13]~2_combout\ & ((\num_to_bcd[12]~4_combout\) # 
-- (!\num_to_bcd[10]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010110000110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \num_to_bcd[12]~4_combout\,
	datab => \num_to_bcd[11]~3_combout\,
	datac => \num_to_bcd[13]~2_combout\,
	datad => \num_to_bcd[10]~1_combout\,
	combout => \bcd~2_combout\);

-- Location: LCCOMB_X51_Y34_N4
\bcd~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~0_combout\ = (\num_to_bcd[12]~4_combout\ & ((\num_to_bcd[11]~3_combout\ & (!\num_to_bcd[13]~2_combout\ & !\num_to_bcd[10]~1_combout\)) # (!\num_to_bcd[11]~3_combout\ & (\num_to_bcd[13]~2_combout\ & \num_to_bcd[10]~1_combout\)))) # 
-- (!\num_to_bcd[12]~4_combout\ & (\num_to_bcd[10]~1_combout\ $ (((!\num_to_bcd[11]~3_combout\ & \num_to_bcd[13]~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110010100011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \num_to_bcd[12]~4_combout\,
	datab => \num_to_bcd[11]~3_combout\,
	datac => \num_to_bcd[13]~2_combout\,
	datad => \num_to_bcd[10]~1_combout\,
	combout => \bcd~0_combout\);

-- Location: LCCOMB_X50_Y34_N2
\bcd~4\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~4_combout\ = (\bcd~2_combout\ & (!\num_to_bcd[9]~5_combout\ & ((!\bcd~0_combout\)))) # (!\bcd~2_combout\ & (\bcd~1_combout\ & ((\num_to_bcd[9]~5_combout\) # (\bcd~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110001011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \num_to_bcd[9]~5_combout\,
	datab => \bcd~1_combout\,
	datac => \bcd~2_combout\,
	datad => \bcd~0_combout\,
	combout => \bcd~4_combout\);

-- Location: LCCOMB_X50_Y34_N4
\bcd~5\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~5_combout\ = (\num_to_bcd[9]~5_combout\ & (((\bcd~0_combout\)))) # (!\num_to_bcd[9]~5_combout\ & ((\bcd~1_combout\ & ((!\bcd~0_combout\))) # (!\bcd~1_combout\ & (!\bcd~2_combout\ & \bcd~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \num_to_bcd[9]~5_combout\,
	datab => \bcd~1_combout\,
	datac => \bcd~2_combout\,
	datad => \bcd~0_combout\,
	combout => \bcd~5_combout\);

-- Location: LCCOMB_X50_Y34_N28
\bcd~3\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~3_combout\ = (\num_to_bcd[9]~5_combout\ & (!\bcd~1_combout\ & (!\bcd~2_combout\))) # (!\num_to_bcd[9]~5_combout\ & ((\bcd~1_combout\) # ((\bcd~2_combout\ & \bcd~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101011001000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \num_to_bcd[9]~5_combout\,
	datab => \bcd~1_combout\,
	datac => \bcd~2_combout\,
	datad => \bcd~0_combout\,
	combout => \bcd~3_combout\);

-- Location: LCCOMB_X50_Y34_N12
\bcd~8\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~8_combout\ = (\num_to_bcd[8]~6_combout\ & (((\bcd~3_combout\)))) # (!\num_to_bcd[8]~6_combout\ & ((\bcd~4_combout\ & ((!\bcd~3_combout\))) # (!\bcd~4_combout\ & (!\bcd~5_combout\ & \bcd~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \num_to_bcd[8]~6_combout\,
	datab => \bcd~4_combout\,
	datac => \bcd~5_combout\,
	datad => \bcd~3_combout\,
	combout => \bcd~8_combout\);

-- Location: LCCOMB_X50_Y34_N18
\bcd~7\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~7_combout\ = (\bcd~5_combout\ & (!\num_to_bcd[8]~6_combout\ & ((!\bcd~3_combout\)))) # (!\bcd~5_combout\ & (\bcd~4_combout\ & ((\num_to_bcd[8]~6_combout\) # (\bcd~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110001011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \num_to_bcd[8]~6_combout\,
	datab => \bcd~4_combout\,
	datac => \bcd~5_combout\,
	datad => \bcd~3_combout\,
	combout => \bcd~7_combout\);

-- Location: IOIBUF_X52_Y27_N8
\react_ms[7]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_react_ms(7),
	o => \react_ms[7]~input_o\);

-- Location: LCCOMB_X50_Y34_N30
\num_to_bcd[7]~7\ : cycloneiv_lcell_comb
-- Equation(s):
-- \num_to_bcd[7]~7_combout\ = (\game_state.ST_SHOW~input_o\ & (\react_ms[7]~input_o\)) # (!\game_state.ST_SHOW~input_o\ & (((\num_to_bcd~0_combout\ & \best_ms[7]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \react_ms[7]~input_o\,
	datab => \num_to_bcd~0_combout\,
	datac => \best_ms[7]~input_o\,
	datad => \game_state.ST_SHOW~input_o\,
	combout => \num_to_bcd[7]~7_combout\);

-- Location: LCCOMB_X50_Y34_N20
\bcd~6\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~6_combout\ = (\num_to_bcd[8]~6_combout\ & (!\bcd~4_combout\ & (!\bcd~5_combout\))) # (!\num_to_bcd[8]~6_combout\ & ((\bcd~4_combout\) # ((\bcd~5_combout\ & \bcd~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101011001000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \num_to_bcd[8]~6_combout\,
	datab => \bcd~4_combout\,
	datac => \bcd~5_combout\,
	datad => \bcd~3_combout\,
	combout => \bcd~6_combout\);

-- Location: LCCOMB_X50_Y34_N6
\bcd~10\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~10_combout\ = (\bcd~8_combout\ & (((!\num_to_bcd[7]~7_combout\ & !\bcd~6_combout\)))) # (!\bcd~8_combout\ & (\bcd~7_combout\ & ((\num_to_bcd[7]~7_combout\) # (\bcd~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010001001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~8_combout\,
	datab => \bcd~7_combout\,
	datac => \num_to_bcd[7]~7_combout\,
	datad => \bcd~6_combout\,
	combout => \bcd~10_combout\);

-- Location: LCCOMB_X50_Y34_N16
\bcd~9\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~9_combout\ = (\bcd~8_combout\ & (!\num_to_bcd[7]~7_combout\ & ((\bcd~7_combout\) # (\bcd~6_combout\)))) # (!\bcd~8_combout\ & (\bcd~7_combout\ $ ((\num_to_bcd[7]~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111000011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~8_combout\,
	datab => \bcd~7_combout\,
	datac => \num_to_bcd[7]~7_combout\,
	datad => \bcd~6_combout\,
	combout => \bcd~9_combout\);

-- Location: LCCOMB_X50_Y34_N0
\bcd~11\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~11_combout\ = (\bcd~7_combout\ & ((\num_to_bcd[7]~7_combout\ $ (!\bcd~6_combout\)))) # (!\bcd~7_combout\ & (\bcd~6_combout\ & ((\num_to_bcd[7]~7_combout\) # (!\bcd~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~8_combout\,
	datab => \bcd~7_combout\,
	datac => \num_to_bcd[7]~7_combout\,
	datad => \bcd~6_combout\,
	combout => \bcd~11_combout\);

-- Location: IOIBUF_X52_Y15_N8
\react_ms[6]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_react_ms(6),
	o => \react_ms[6]~input_o\);

-- Location: LCCOMB_X48_Y38_N6
\num_to_bcd[6]~8\ : cycloneiv_lcell_comb
-- Equation(s):
-- \num_to_bcd[6]~8_combout\ = (\game_state.ST_DONE~input_o\ & ((\view_best~input_o\ & (\best_ms[6]~input_o\)) # (!\view_best~input_o\ & ((\hits[6]~input_o\))))) # (!\game_state.ST_DONE~input_o\ & (((\hits[6]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \best_ms[6]~input_o\,
	datab => \game_state.ST_DONE~input_o\,
	datac => \hits[6]~input_o\,
	datad => \view_best~input_o\,
	combout => \num_to_bcd[6]~8_combout\);

-- Location: LCCOMB_X48_Y38_N24
\num_to_bcd[6]~9\ : cycloneiv_lcell_comb
-- Equation(s):
-- \num_to_bcd[6]~9_combout\ = (\game_state.ST_SHOW~input_o\ & (\react_ms[6]~input_o\)) # (!\game_state.ST_SHOW~input_o\ & ((\num_to_bcd[6]~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_SHOW~input_o\,
	datac => \react_ms[6]~input_o\,
	datad => \num_to_bcd[6]~8_combout\,
	combout => \num_to_bcd[6]~9_combout\);

-- Location: LCCOMB_X49_Y38_N30
\bcd~13\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~13_combout\ = (\bcd~11_combout\ & (((!\bcd~9_combout\ & !\num_to_bcd[6]~9_combout\)))) # (!\bcd~11_combout\ & (\bcd~10_combout\ & ((\bcd~9_combout\) # (\num_to_bcd[6]~9_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~10_combout\,
	datab => \bcd~9_combout\,
	datac => \bcd~11_combout\,
	datad => \num_to_bcd[6]~9_combout\,
	combout => \bcd~13_combout\);

-- Location: LCCOMB_X49_Y38_N28
\bcd~14\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~14_combout\ = (\bcd~10_combout\ & (\bcd~9_combout\ $ (((!\num_to_bcd[6]~9_combout\))))) # (!\bcd~10_combout\ & (\bcd~9_combout\ & ((\num_to_bcd[6]~9_combout\) # (!\bcd~11_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~10_combout\,
	datab => \bcd~9_combout\,
	datac => \bcd~11_combout\,
	datad => \num_to_bcd[6]~9_combout\,
	combout => \bcd~14_combout\);

-- Location: LCCOMB_X48_Y38_N22
\num_to_bcd[5]~10\ : cycloneiv_lcell_comb
-- Equation(s):
-- \num_to_bcd[5]~10_combout\ = (\game_state.ST_DONE~input_o\ & ((\view_best~input_o\ & (\best_ms[5]~input_o\)) # (!\view_best~input_o\ & ((\hits[5]~input_o\))))) # (!\game_state.ST_DONE~input_o\ & (((\hits[5]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \best_ms[5]~input_o\,
	datab => \game_state.ST_DONE~input_o\,
	datac => \hits[5]~input_o\,
	datad => \view_best~input_o\,
	combout => \num_to_bcd[5]~10_combout\);

-- Location: IOIBUF_X52_Y30_N8
\react_ms[5]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_react_ms(5),
	o => \react_ms[5]~input_o\);

-- Location: LCCOMB_X51_Y34_N8
\num_to_bcd[5]~11\ : cycloneiv_lcell_comb
-- Equation(s):
-- \num_to_bcd[5]~11_combout\ = (\game_state.ST_SHOW~input_o\ & ((\react_ms[5]~input_o\))) # (!\game_state.ST_SHOW~input_o\ & (\num_to_bcd[5]~10_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_SHOW~input_o\,
	datac => \num_to_bcd[5]~10_combout\,
	datad => \react_ms[5]~input_o\,
	combout => \num_to_bcd[5]~11_combout\);

-- Location: LCCOMB_X49_Y38_N0
\bcd~12\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~12_combout\ = (\bcd~10_combout\ & (((!\num_to_bcd[6]~9_combout\)))) # (!\bcd~10_combout\ & ((\bcd~11_combout\ & (\bcd~9_combout\ & !\num_to_bcd[6]~9_combout\)) # (!\bcd~11_combout\ & ((\num_to_bcd[6]~9_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010111101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~10_combout\,
	datab => \bcd~9_combout\,
	datac => \bcd~11_combout\,
	datad => \num_to_bcd[6]~9_combout\,
	combout => \bcd~12_combout\);

-- Location: LCCOMB_X49_Y38_N16
\bcd~16\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~16_combout\ = (\bcd~14_combout\ & (((!\num_to_bcd[5]~11_combout\ & !\bcd~12_combout\)))) # (!\bcd~14_combout\ & (\bcd~13_combout\ & ((\num_to_bcd[5]~11_combout\) # (\bcd~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001000101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~13_combout\,
	datab => \bcd~14_combout\,
	datac => \num_to_bcd[5]~11_combout\,
	datad => \bcd~12_combout\,
	combout => \bcd~16_combout\);

-- Location: LCCOMB_X49_Y38_N14
\bcd~17\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~17_combout\ = (\bcd~13_combout\ & ((\num_to_bcd[5]~11_combout\ $ (!\bcd~12_combout\)))) # (!\bcd~13_combout\ & (\bcd~12_combout\ & ((\num_to_bcd[5]~11_combout\) # (!\bcd~14_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~13_combout\,
	datab => \bcd~14_combout\,
	datac => \num_to_bcd[5]~11_combout\,
	datad => \bcd~12_combout\,
	combout => \bcd~17_combout\);

-- Location: LCCOMB_X49_Y38_N10
\bcd~15\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~15_combout\ = (\bcd~13_combout\ & (((!\num_to_bcd[5]~11_combout\)))) # (!\bcd~13_combout\ & ((\bcd~14_combout\ & (!\num_to_bcd[5]~11_combout\ & \bcd~12_combout\)) # (!\bcd~14_combout\ & (\num_to_bcd[5]~11_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111000011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~13_combout\,
	datab => \bcd~14_combout\,
	datac => \num_to_bcd[5]~11_combout\,
	datad => \bcd~12_combout\,
	combout => \bcd~15_combout\);

-- Location: LCCOMB_X49_Y38_N12
\bcd~20\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~20_combout\ = (\num_to_bcd[4]~13_combout\ & (((\bcd~15_combout\)))) # (!\num_to_bcd[4]~13_combout\ & ((\bcd~16_combout\ & ((!\bcd~15_combout\))) # (!\bcd~16_combout\ & (!\bcd~17_combout\ & \bcd~15_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \num_to_bcd[4]~13_combout\,
	datab => \bcd~16_combout\,
	datac => \bcd~17_combout\,
	datad => \bcd~15_combout\,
	combout => \bcd~20_combout\);

-- Location: LCCOMB_X49_Y38_N18
\bcd~19\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~19_combout\ = (\bcd~17_combout\ & (!\num_to_bcd[4]~13_combout\ & ((!\bcd~15_combout\)))) # (!\bcd~17_combout\ & (\bcd~16_combout\ & ((\num_to_bcd[4]~13_combout\) # (\bcd~15_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110001011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \num_to_bcd[4]~13_combout\,
	datab => \bcd~16_combout\,
	datac => \bcd~17_combout\,
	datad => \bcd~15_combout\,
	combout => \bcd~19_combout\);

-- Location: LCCOMB_X49_Y38_N8
\bcd~18\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~18_combout\ = (\num_to_bcd[4]~13_combout\ & (!\bcd~16_combout\ & (!\bcd~17_combout\))) # (!\num_to_bcd[4]~13_combout\ & ((\bcd~16_combout\) # ((\bcd~17_combout\ & \bcd~15_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101011001000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \num_to_bcd[4]~13_combout\,
	datab => \bcd~16_combout\,
	datac => \bcd~17_combout\,
	datad => \bcd~15_combout\,
	combout => \bcd~18_combout\);

-- Location: IOIBUF_X52_Y28_N1
\react_ms[3]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_react_ms(3),
	o => \react_ms[3]~input_o\);

-- Location: LCCOMB_X48_Y38_N12
\num_to_bcd[3]~14\ : cycloneiv_lcell_comb
-- Equation(s):
-- \num_to_bcd[3]~14_combout\ = (\view_best~input_o\ & ((\game_state.ST_DONE~input_o\ & (\best_ms[3]~input_o\)) # (!\game_state.ST_DONE~input_o\ & ((\hits[3]~input_o\))))) # (!\view_best~input_o\ & (((\hits[3]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \best_ms[3]~input_o\,
	datab => \view_best~input_o\,
	datac => \game_state.ST_DONE~input_o\,
	datad => \hits[3]~input_o\,
	combout => \num_to_bcd[3]~14_combout\);

-- Location: LCCOMB_X49_Y35_N4
\num_to_bcd[3]~15\ : cycloneiv_lcell_comb
-- Equation(s):
-- \num_to_bcd[3]~15_combout\ = (\game_state.ST_SHOW~input_o\ & (\react_ms[3]~input_o\)) # (!\game_state.ST_SHOW~input_o\ & ((\num_to_bcd[3]~14_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \react_ms[3]~input_o\,
	datac => \num_to_bcd[3]~14_combout\,
	datad => \game_state.ST_SHOW~input_o\,
	combout => \num_to_bcd[3]~15_combout\);

-- Location: LCCOMB_X49_Y38_N2
\bcd~23\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~23_combout\ = (\bcd~20_combout\ & (!\num_to_bcd[3]~15_combout\ & ((\bcd~19_combout\) # (\bcd~18_combout\)))) # (!\bcd~20_combout\ & (\bcd~19_combout\ $ (((\num_to_bcd[3]~15_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~20_combout\,
	datab => \bcd~19_combout\,
	datac => \bcd~18_combout\,
	datad => \num_to_bcd[3]~15_combout\,
	combout => \bcd~23_combout\);

-- Location: IOIBUF_X46_Y41_N1
\react_ms[2]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_react_ms(2),
	o => \react_ms[2]~input_o\);

-- Location: LCCOMB_X48_Y38_N26
\num_to_bcd[2]~16\ : cycloneiv_lcell_comb
-- Equation(s):
-- \num_to_bcd[2]~16_combout\ = (\game_state.ST_DONE~input_o\ & ((\view_best~input_o\ & ((\best_ms[2]~input_o\))) # (!\view_best~input_o\ & (\hits[2]~input_o\)))) # (!\game_state.ST_DONE~input_o\ & (((\hits[2]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100001110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_DONE~input_o\,
	datab => \view_best~input_o\,
	datac => \hits[2]~input_o\,
	datad => \best_ms[2]~input_o\,
	combout => \num_to_bcd[2]~16_combout\);

-- Location: LCCOMB_X46_Y38_N16
\num_to_bcd[2]~17\ : cycloneiv_lcell_comb
-- Equation(s):
-- \num_to_bcd[2]~17_combout\ = (\game_state.ST_SHOW~input_o\ & (\react_ms[2]~input_o\)) # (!\game_state.ST_SHOW~input_o\ & ((\num_to_bcd[2]~16_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \react_ms[2]~input_o\,
	datac => \game_state.ST_SHOW~input_o\,
	datad => \num_to_bcd[2]~16_combout\,
	combout => \num_to_bcd[2]~17_combout\);

-- Location: LCCOMB_X49_Y38_N24
\bcd~22\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~22_combout\ = (\bcd~20_combout\ & (((!\bcd~18_combout\ & !\num_to_bcd[3]~15_combout\)))) # (!\bcd~20_combout\ & (\bcd~19_combout\ & ((\bcd~18_combout\) # (\num_to_bcd[3]~15_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010001001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~20_combout\,
	datab => \bcd~19_combout\,
	datac => \bcd~18_combout\,
	datad => \num_to_bcd[3]~15_combout\,
	combout => \bcd~22_combout\);

-- Location: LCCOMB_X49_Y38_N26
\bcd~21\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~21_combout\ = (\bcd~19_combout\ & ((\bcd~18_combout\ $ (!\num_to_bcd[3]~15_combout\)))) # (!\bcd~19_combout\ & (\bcd~18_combout\ & ((\num_to_bcd[3]~15_combout\) # (!\bcd~20_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~20_combout\,
	datab => \bcd~19_combout\,
	datac => \bcd~18_combout\,
	datad => \num_to_bcd[3]~15_combout\,
	combout => \bcd~21_combout\);

-- Location: LCCOMB_X46_Y38_N10
\bcd~68\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~68_combout\ = (\num_to_bcd[2]~17_combout\ & (((!\bcd~22_combout\ & !\bcd~21_combout\)))) # (!\num_to_bcd[2]~17_combout\ & ((\bcd~22_combout\) # ((\bcd~23_combout\ & \bcd~21_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~23_combout\,
	datab => \num_to_bcd[2]~17_combout\,
	datac => \bcd~22_combout\,
	datad => \bcd~21_combout\,
	combout => \bcd~68_combout\);

-- Location: LCCOMB_X46_Y38_N6
\num_to_bcd[1]~18\ : cycloneiv_lcell_comb
-- Equation(s):
-- \num_to_bcd[1]~18_combout\ = (\view_best~input_o\ & ((\game_state.ST_DONE~input_o\ & ((\best_ms[1]~input_o\))) # (!\game_state.ST_DONE~input_o\ & (\hits[1]~input_o\)))) # (!\view_best~input_o\ & (\hits[1]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \hits[1]~input_o\,
	datab => \best_ms[1]~input_o\,
	datac => \view_best~input_o\,
	datad => \game_state.ST_DONE~input_o\,
	combout => \num_to_bcd[1]~18_combout\);

-- Location: IOIBUF_X46_Y41_N15
\react_ms[1]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_react_ms(1),
	o => \react_ms[1]~input_o\);

-- Location: LCCOMB_X46_Y38_N4
\num_to_bcd[1]~19\ : cycloneiv_lcell_comb
-- Equation(s):
-- \num_to_bcd[1]~19_combout\ = (\game_state.ST_SHOW~input_o\ & ((\react_ms[1]~input_o\))) # (!\game_state.ST_SHOW~input_o\ & (\num_to_bcd[1]~18_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \num_to_bcd[1]~18_combout\,
	datac => \game_state.ST_SHOW~input_o\,
	datad => \react_ms[1]~input_o\,
	combout => \num_to_bcd[1]~19_combout\);

-- Location: LCCOMB_X46_Y38_N26
\bcd~66\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~66_combout\ = (\bcd~21_combout\ & (!\bcd~23_combout\ & (!\num_to_bcd[2]~17_combout\))) # (!\bcd~21_combout\ & (\bcd~22_combout\ & ((\bcd~23_combout\) # (\num_to_bcd[2]~17_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~23_combout\,
	datab => \num_to_bcd[2]~17_combout\,
	datac => \bcd~22_combout\,
	datad => \bcd~21_combout\,
	combout => \bcd~66_combout\);

-- Location: LCCOMB_X46_Y38_N24
\bcd~67\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~67_combout\ = (\bcd~23_combout\ & ((\num_to_bcd[2]~17_combout\) # ((!\bcd~22_combout\ & !\bcd~21_combout\)))) # (!\bcd~23_combout\ & (!\num_to_bcd[2]~17_combout\ & (\bcd~22_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100010011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~23_combout\,
	datab => \num_to_bcd[2]~17_combout\,
	datac => \bcd~22_combout\,
	datad => \bcd~21_combout\,
	combout => \bcd~67_combout\);

-- Location: LCCOMB_X46_Y38_N28
\digits_bcd[0][2]~3\ : cycloneiv_lcell_comb
-- Equation(s):
-- \digits_bcd[0][2]~3_combout\ = (\bcd~68_combout\ & ((\num_to_bcd[1]~19_combout\) # ((!\bcd~66_combout\ & !\bcd~67_combout\)))) # (!\bcd~68_combout\ & (!\num_to_bcd[1]~19_combout\ & (\bcd~66_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100010011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~68_combout\,
	datab => \num_to_bcd[1]~19_combout\,
	datac => \bcd~66_combout\,
	datad => \bcd~67_combout\,
	combout => \digits_bcd[0][2]~3_combout\);

-- Location: LCCOMB_X47_Y37_N22
\Selector13~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector13~0_combout\ = (\Selector21~1_combout\) # ((\game_state.ST_DONE~input_o\ & ((!\view_best~input_o\) # (!\format_proc~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111101110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \format_proc~0_combout\,
	datab => \view_best~input_o\,
	datac => \game_state.ST_DONE~input_o\,
	datad => \Selector21~1_combout\,
	combout => \Selector13~0_combout\);

-- Location: LCCOMB_X46_Y38_N22
\Mux5~4\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux5~4_combout\ = (\Selector16~0_combout\) # ((\game_state.ST_IDLE~input_o\) # ((\digits_bcd[0][2]~3_combout\ & \Selector13~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector16~0_combout\,
	datab => \digits_bcd[0][2]~3_combout\,
	datac => \game_state.ST_IDLE~input_o\,
	datad => \Selector13~0_combout\,
	combout => \Mux5~4_combout\);

-- Location: LCCOMB_X46_Y38_N18
\bcd~24\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~24_combout\ = \bcd~22_combout\ $ ((((!\bcd~23_combout\ & !\num_to_bcd[2]~17_combout\)) # (!\bcd~21_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~23_combout\,
	datab => \num_to_bcd[2]~17_combout\,
	datac => \bcd~22_combout\,
	datad => \bcd~21_combout\,
	combout => \bcd~24_combout\);

-- Location: LCCOMB_X51_Y34_N24
\LessThan4~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan4~0_combout\ = (\num_to_bcd[13]~2_combout\ & ((\num_to_bcd[12]~4_combout\) # (\num_to_bcd[11]~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \num_to_bcd[12]~4_combout\,
	datab => \num_to_bcd[11]~3_combout\,
	datac => \num_to_bcd[13]~2_combout\,
	combout => \LessThan4~0_combout\);

-- Location: LCCOMB_X50_Y34_N26
\bcd~28\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~28_combout\ = \bcd~1_combout\ $ ((((!\num_to_bcd[9]~5_combout\ & !\bcd~0_combout\)) # (!\bcd~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001110010011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \num_to_bcd[9]~5_combout\,
	datab => \bcd~1_combout\,
	datac => \bcd~2_combout\,
	datad => \bcd~0_combout\,
	combout => \bcd~28_combout\);

-- Location: LCCOMB_X50_Y34_N24
\bcd~26\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~26_combout\ = \bcd~4_combout\ $ ((((!\num_to_bcd[8]~6_combout\ & !\bcd~3_combout\)) # (!\bcd~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001110010011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \num_to_bcd[8]~6_combout\,
	datab => \bcd~4_combout\,
	datac => \bcd~5_combout\,
	datad => \bcd~3_combout\,
	combout => \bcd~26_combout\);

-- Location: LCCOMB_X51_Y34_N10
\bcd~27\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~27_combout\ = (\num_to_bcd[12]~4_combout\ & ((\num_to_bcd[11]~3_combout\ & ((\num_to_bcd[10]~1_combout\) # (!\num_to_bcd[13]~2_combout\))) # (!\num_to_bcd[11]~3_combout\ & (!\num_to_bcd[13]~2_combout\ & \num_to_bcd[10]~1_combout\)))) # 
-- (!\num_to_bcd[12]~4_combout\ & (!\num_to_bcd[11]~3_combout\ & (\num_to_bcd[13]~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001101000011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \num_to_bcd[12]~4_combout\,
	datab => \num_to_bcd[11]~3_combout\,
	datac => \num_to_bcd[13]~2_combout\,
	datad => \num_to_bcd[10]~1_combout\,
	combout => \bcd~27_combout\);

-- Location: LCCOMB_X49_Y36_N30
\bcd~30\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~30_combout\ = (\LessThan4~0_combout\ & (\bcd~28_combout\ & ((\bcd~26_combout\) # (\bcd~27_combout\)))) # (!\LessThan4~0_combout\ & (!\bcd~28_combout\ & ((!\bcd~27_combout\) # (!\bcd~26_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100110010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan4~0_combout\,
	datab => \bcd~28_combout\,
	datac => \bcd~26_combout\,
	datad => \bcd~27_combout\,
	combout => \bcd~30_combout\);

-- Location: LCCOMB_X49_Y36_N16
\bcd~29\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~29_combout\ = (\bcd~26_combout\ & ((\LessThan4~0_combout\ & ((\bcd~27_combout\) # (!\bcd~28_combout\))) # (!\LessThan4~0_combout\ & ((\bcd~28_combout\) # (!\bcd~27_combout\))))) # (!\bcd~26_combout\ & (\bcd~27_combout\ $ (((\LessThan4~0_combout\ & 
-- \bcd~28_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011101111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan4~0_combout\,
	datab => \bcd~28_combout\,
	datac => \bcd~26_combout\,
	datad => \bcd~27_combout\,
	combout => \bcd~29_combout\);

-- Location: LCCOMB_X50_Y34_N22
\bcd~25\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~25_combout\ = \bcd~7_combout\ $ ((((!\num_to_bcd[7]~7_combout\ & !\bcd~6_combout\)) # (!\bcd~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100110010011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~8_combout\,
	datab => \bcd~7_combout\,
	datac => \num_to_bcd[7]~7_combout\,
	datad => \bcd~6_combout\,
	combout => \bcd~25_combout\);

-- Location: LCCOMB_X49_Y36_N28
\bcd~31\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~31_combout\ = (\bcd~26_combout\ & (\bcd~27_combout\ & (\LessThan4~0_combout\ $ (\bcd~28_combout\)))) # (!\bcd~26_combout\ & (\LessThan4~0_combout\ & (\bcd~28_combout\ & !\bcd~27_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110000000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan4~0_combout\,
	datab => \bcd~28_combout\,
	datac => \bcd~26_combout\,
	datad => \bcd~27_combout\,
	combout => \bcd~31_combout\);

-- Location: LCCOMB_X49_Y36_N26
\bcd~35\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~35_combout\ = (\bcd~29_combout\ & (((!\bcd~31_combout\) # (!\bcd~25_combout\)))) # (!\bcd~29_combout\ & (\bcd~25_combout\ & ((\bcd~30_combout\) # (\bcd~31_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~30_combout\,
	datab => \bcd~29_combout\,
	datac => \bcd~25_combout\,
	datad => \bcd~31_combout\,
	combout => \bcd~35_combout\);

-- Location: LCCOMB_X49_Y36_N24
\bcd~34\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~34_combout\ = (\bcd~30_combout\ & (((\bcd~29_combout\ & !\bcd~31_combout\)) # (!\bcd~25_combout\))) # (!\bcd~30_combout\ & ((\bcd~25_combout\ $ (\bcd~31_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~30_combout\,
	datab => \bcd~29_combout\,
	datac => \bcd~25_combout\,
	datad => \bcd~31_combout\,
	combout => \bcd~34_combout\);

-- Location: LCCOMB_X49_Y38_N20
\bcd~33\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~33_combout\ = \bcd~10_combout\ $ ((((!\bcd~9_combout\ & !\num_to_bcd[6]~9_combout\)) # (!\bcd~11_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~10_combout\,
	datab => \bcd~9_combout\,
	datac => \bcd~11_combout\,
	datad => \num_to_bcd[6]~9_combout\,
	combout => \bcd~33_combout\);

-- Location: LCCOMB_X49_Y36_N2
\bcd~32\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~32_combout\ = (\bcd~30_combout\ & (\bcd~29_combout\ & (\bcd~25_combout\))) # (!\bcd~30_combout\ & (\bcd~31_combout\ & ((!\bcd~25_combout\) # (!\bcd~29_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~30_combout\,
	datab => \bcd~29_combout\,
	datac => \bcd~25_combout\,
	datad => \bcd~31_combout\,
	combout => \bcd~32_combout\);

-- Location: LCCOMB_X49_Y36_N4
\bcd~39\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~39_combout\ = (\bcd~34_combout\ & (((!\bcd~32_combout\) # (!\bcd~33_combout\)))) # (!\bcd~34_combout\ & (\bcd~33_combout\ & ((\bcd~32_combout\) # (!\bcd~35_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~35_combout\,
	datab => \bcd~34_combout\,
	datac => \bcd~33_combout\,
	datad => \bcd~32_combout\,
	combout => \bcd~39_combout\);

-- Location: LCCOMB_X49_Y38_N6
\bcd~37\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~37_combout\ = \bcd~13_combout\ $ ((((!\num_to_bcd[5]~11_combout\ & !\bcd~12_combout\)) # (!\bcd~14_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100110010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~13_combout\,
	datab => \bcd~14_combout\,
	datac => \num_to_bcd[5]~11_combout\,
	datad => \bcd~12_combout\,
	combout => \bcd~37_combout\);

-- Location: LCCOMB_X49_Y36_N12
\bcd~36\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~36_combout\ = (\bcd~35_combout\ & (\bcd~32_combout\ & ((!\bcd~33_combout\) # (!\bcd~34_combout\)))) # (!\bcd~35_combout\ & (\bcd~34_combout\ & (\bcd~33_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110101001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~35_combout\,
	datab => \bcd~34_combout\,
	datac => \bcd~33_combout\,
	datad => \bcd~32_combout\,
	combout => \bcd~36_combout\);

-- Location: LCCOMB_X49_Y36_N6
\bcd~38\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~38_combout\ = (\bcd~35_combout\ & ((\bcd~33_combout\ $ (\bcd~32_combout\)))) # (!\bcd~35_combout\ & (((\bcd~34_combout\ & !\bcd~32_combout\)) # (!\bcd~33_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111100101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~35_combout\,
	datab => \bcd~34_combout\,
	datac => \bcd~33_combout\,
	datad => \bcd~32_combout\,
	combout => \bcd~38_combout\);

-- Location: LCCOMB_X48_Y36_N12
\bcd~40\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~40_combout\ = (\bcd~39_combout\ & (\bcd~36_combout\ & ((!\bcd~38_combout\) # (!\bcd~37_combout\)))) # (!\bcd~39_combout\ & (\bcd~37_combout\ & ((\bcd~38_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110010010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~39_combout\,
	datab => \bcd~37_combout\,
	datac => \bcd~36_combout\,
	datad => \bcd~38_combout\,
	combout => \bcd~40_combout\);

-- Location: LCCOMB_X48_Y36_N24
\bcd~43\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~43_combout\ = (\bcd~37_combout\ & ((\bcd~36_combout\ & ((!\bcd~38_combout\))) # (!\bcd~36_combout\ & ((\bcd~38_combout\) # (!\bcd~39_combout\))))) # (!\bcd~37_combout\ & (((\bcd~38_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111111000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~39_combout\,
	datab => \bcd~37_combout\,
	datac => \bcd~36_combout\,
	datad => \bcd~38_combout\,
	combout => \bcd~43_combout\);

-- Location: LCCOMB_X49_Y38_N4
\bcd~41\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~41_combout\ = \bcd~16_combout\ $ ((((!\num_to_bcd[4]~13_combout\ & !\bcd~15_combout\)) # (!\bcd~17_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001110010011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \num_to_bcd[4]~13_combout\,
	datab => \bcd~16_combout\,
	datac => \bcd~17_combout\,
	datad => \bcd~15_combout\,
	combout => \bcd~41_combout\);

-- Location: LCCOMB_X48_Y36_N18
\bcd~42\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~42_combout\ = (\bcd~39_combout\ & (\bcd~37_combout\ $ ((\bcd~36_combout\)))) # (!\bcd~39_combout\ & (((!\bcd~36_combout\ & \bcd~38_combout\)) # (!\bcd~37_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110100111001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~39_combout\,
	datab => \bcd~37_combout\,
	datac => \bcd~36_combout\,
	datad => \bcd~38_combout\,
	combout => \bcd~42_combout\);

-- Location: LCCOMB_X48_Y36_N22
\bcd~44\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~44_combout\ = (\bcd~43_combout\ & (\bcd~40_combout\ & ((!\bcd~42_combout\) # (!\bcd~41_combout\)))) # (!\bcd~43_combout\ & (((\bcd~41_combout\ & \bcd~42_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~40_combout\,
	datab => \bcd~43_combout\,
	datac => \bcd~41_combout\,
	datad => \bcd~42_combout\,
	combout => \bcd~44_combout\);

-- Location: LCCOMB_X48_Y36_N20
\bcd~46\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~46_combout\ = (\bcd~40_combout\ & (((!\bcd~41_combout\)))) # (!\bcd~40_combout\ & ((\bcd~43_combout\ & (\bcd~41_combout\)) # (!\bcd~43_combout\ & ((\bcd~42_combout\) # (!\bcd~41_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101101001011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~40_combout\,
	datab => \bcd~43_combout\,
	datac => \bcd~41_combout\,
	datad => \bcd~42_combout\,
	combout => \bcd~46_combout\);

-- Location: LCCOMB_X49_Y38_N22
\bcd~45\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~45_combout\ = \bcd~19_combout\ $ ((((!\bcd~18_combout\ & !\num_to_bcd[3]~15_combout\)) # (!\bcd~20_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100110010011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~20_combout\,
	datab => \bcd~19_combout\,
	datac => \bcd~18_combout\,
	datad => \num_to_bcd[3]~15_combout\,
	combout => \bcd~45_combout\);

-- Location: LCCOMB_X48_Y36_N6
\bcd~47\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~47_combout\ = (\bcd~40_combout\ & ((\bcd~41_combout\ $ (\bcd~42_combout\)))) # (!\bcd~40_combout\ & ((\bcd~42_combout\) # ((!\bcd~43_combout\ & \bcd~41_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111110110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~40_combout\,
	datab => \bcd~43_combout\,
	datac => \bcd~41_combout\,
	datad => \bcd~42_combout\,
	combout => \bcd~47_combout\);

-- Location: LCCOMB_X48_Y36_N2
\bcd~49\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~49_combout\ = (\bcd~44_combout\ & (((!\bcd~45_combout\)))) # (!\bcd~44_combout\ & ((\bcd~45_combout\ & ((\bcd~46_combout\) # (\bcd~47_combout\))) # (!\bcd~45_combout\ & ((!\bcd~47_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~44_combout\,
	datab => \bcd~46_combout\,
	datac => \bcd~45_combout\,
	datad => \bcd~47_combout\,
	combout => \bcd~49_combout\);

-- Location: LCCOMB_X48_Y36_N16
\bcd~50\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~50_combout\ = (\bcd~44_combout\ & (\bcd~46_combout\ $ ((\bcd~45_combout\)))) # (!\bcd~44_combout\ & ((\bcd~46_combout\) # ((\bcd~45_combout\ & !\bcd~47_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110110001111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~44_combout\,
	datab => \bcd~46_combout\,
	datac => \bcd~45_combout\,
	datad => \bcd~47_combout\,
	combout => \bcd~50_combout\);

-- Location: LCCOMB_X48_Y36_N0
\bcd~48\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~48_combout\ = (\bcd~47_combout\ & (\bcd~44_combout\ & ((!\bcd~45_combout\) # (!\bcd~46_combout\)))) # (!\bcd~47_combout\ & (((\bcd~46_combout\ & \bcd~45_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010101011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~44_combout\,
	datab => \bcd~46_combout\,
	datac => \bcd~45_combout\,
	datad => \bcd~47_combout\,
	combout => \bcd~48_combout\);

-- Location: LCCOMB_X43_Y37_N30
\LessThan23~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan23~0_combout\ = (\bcd~48_combout\) # ((!\bcd~50_combout\ & ((!\bcd~49_combout\) # (!\bcd~24_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~24_combout\,
	datab => \bcd~49_combout\,
	datac => \bcd~50_combout\,
	datad => \bcd~48_combout\,
	combout => \LessThan23~0_combout\);

-- Location: LCCOMB_X43_Y37_N26
\Selector12~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector12~0_combout\ = (\Selector13~0_combout\ & (\bcd~49_combout\ $ (((!\LessThan23~0_combout\) # (!\bcd~24_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000001001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~24_combout\,
	datab => \Selector13~0_combout\,
	datac => \LessThan23~0_combout\,
	datad => \bcd~49_combout\,
	combout => \Selector12~0_combout\);

-- Location: LCCOMB_X43_Y37_N24
\Mux5~5\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux5~5_combout\ = (\game_state.ST_IDLE~input_o\) # ((\Selector12~0_combout\) # (\Selector11~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_IDLE~input_o\,
	datac => \Selector12~0_combout\,
	datad => \Selector11~0_combout\,
	combout => \Mux5~5_combout\);

-- Location: LCCOMB_X44_Y37_N30
\Mux5~7\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux5~7_combout\ = (\Mux5~4_combout\ & ((\Mux5~5_combout\) # (\tick_1ms~input_o\ $ (!scan_idx(0))))) # (!\Mux5~4_combout\ & (\Mux5~5_combout\ & (\tick_1ms~input_o\ $ (scan_idx(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux5~4_combout\,
	datab => \Mux5~5_combout\,
	datac => \tick_1ms~input_o\,
	datad => scan_idx(0),
	combout => \Mux5~7_combout\);

-- Location: LCCOMB_X47_Y37_N10
\Selector1~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector1~1_combout\ = (!\Selector20~0_combout\ & (!\Selector1~0_combout\ & ((\view_best~input_o\) # (!\game_state.ST_DONE~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000100000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector20~0_combout\,
	datab => \Selector1~0_combout\,
	datac => \game_state.ST_DONE~input_o\,
	datad => \view_best~input_o\,
	combout => \Selector1~1_combout\);

-- Location: LCCOMB_X49_Y36_N10
\bcd~55\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~55_combout\ = \bcd~31_combout\ $ ((((\bcd~29_combout\ & \bcd~25_combout\)) # (!\bcd~30_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010101011010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~30_combout\,
	datab => \bcd~29_combout\,
	datac => \bcd~25_combout\,
	datad => \bcd~31_combout\,
	combout => \bcd~55_combout\);

-- Location: LCCOMB_X49_Y36_N20
\bcd~54\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~54_combout\ = (\LessThan4~0_combout\ & ((\bcd~28_combout\ & ((!\bcd~27_combout\))) # (!\bcd~28_combout\ & (!\bcd~26_combout\ & \bcd~27_combout\)))) # (!\LessThan4~0_combout\ & (\bcd~27_combout\ & ((!\bcd~26_combout\) # (!\bcd~28_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001011110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan4~0_combout\,
	datab => \bcd~28_combout\,
	datac => \bcd~26_combout\,
	datad => \bcd~27_combout\,
	combout => \bcd~54_combout\);

-- Location: LCCOMB_X49_Y36_N22
\bcd~53\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~53_combout\ = \bcd~32_combout\ $ (((\bcd~35_combout\) # ((\bcd~34_combout\ & \bcd~33_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010111101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~35_combout\,
	datab => \bcd~34_combout\,
	datac => \bcd~33_combout\,
	datad => \bcd~32_combout\,
	combout => \bcd~53_combout\);

-- Location: LCCOMB_X49_Y36_N0
\LessThan11~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan11~0_combout\ = (\LessThan4~0_combout\ & ((\bcd~27_combout\) # (!\bcd~28_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan4~0_combout\,
	datac => \bcd~28_combout\,
	datad => \bcd~27_combout\,
	combout => \LessThan11~0_combout\);

-- Location: LCCOMB_X49_Y37_N12
\bcd~58\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~58_combout\ = (\bcd~54_combout\ & (\bcd~53_combout\ & (\bcd~55_combout\ $ (\LessThan11~0_combout\)))) # (!\bcd~54_combout\ & (\bcd~55_combout\ & (!\bcd~53_combout\ & \LessThan11~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100001010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~55_combout\,
	datab => \bcd~54_combout\,
	datac => \bcd~53_combout\,
	datad => \LessThan11~0_combout\,
	combout => \bcd~58_combout\);

-- Location: LCCOMB_X49_Y37_N2
\bcd~57\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~57_combout\ = (\bcd~55_combout\ & (\LessThan11~0_combout\ & ((\bcd~54_combout\) # (\bcd~53_combout\)))) # (!\bcd~55_combout\ & (!\LessThan11~0_combout\ & ((!\bcd~53_combout\) # (!\bcd~54_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100000010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~55_combout\,
	datab => \bcd~54_combout\,
	datac => \bcd~53_combout\,
	datad => \LessThan11~0_combout\,
	combout => \bcd~57_combout\);

-- Location: LCCOMB_X48_Y36_N28
\bcd~52\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~52_combout\ = \bcd~36_combout\ $ (((\bcd~39_combout\) # ((\bcd~37_combout\ & \bcd~38_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~39_combout\,
	datab => \bcd~37_combout\,
	datac => \bcd~36_combout\,
	datad => \bcd~38_combout\,
	combout => \bcd~52_combout\);

-- Location: LCCOMB_X49_Y37_N0
\bcd~56\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~56_combout\ = (\bcd~54_combout\ & ((\bcd~55_combout\ & ((\bcd~53_combout\) # (!\LessThan11~0_combout\))) # (!\bcd~55_combout\ & ((\LessThan11~0_combout\) # (!\bcd~53_combout\))))) # (!\bcd~54_combout\ & (\bcd~53_combout\ $ (((\bcd~55_combout\ & 
-- \LessThan11~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101011010111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~55_combout\,
	datab => \bcd~54_combout\,
	datac => \bcd~53_combout\,
	datad => \LessThan11~0_combout\,
	combout => \bcd~56_combout\);

-- Location: LCCOMB_X49_Y37_N22
\bcd~70\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~70_combout\ = \bcd~58_combout\ $ ((((\bcd~52_combout\ & \bcd~56_combout\)) # (!\bcd~57_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101100110011001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~58_combout\,
	datab => \bcd~57_combout\,
	datac => \bcd~52_combout\,
	datad => \bcd~56_combout\,
	combout => \bcd~70_combout\);

-- Location: LCCOMB_X49_Y37_N28
\Add11~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add11~0_combout\ = (\bcd~54_combout\) # (!\bcd~55_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \bcd~54_combout\,
	datad => \bcd~55_combout\,
	combout => \Add11~0_combout\);

-- Location: LCCOMB_X49_Y37_N8
\bcd~69\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~69_combout\ = (\bcd~55_combout\ & ((\bcd~54_combout\ & ((\bcd~53_combout\) # (\LessThan11~0_combout\))) # (!\bcd~54_combout\ & ((!\LessThan11~0_combout\))))) # (!\bcd~55_combout\ & (((\bcd~53_combout\ & \LessThan11~0_combout\)) # 
-- (!\bcd~54_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100110110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~55_combout\,
	datab => \bcd~54_combout\,
	datac => \bcd~53_combout\,
	datad => \LessThan11~0_combout\,
	combout => \bcd~69_combout\);

-- Location: LCCOMB_X49_Y37_N30
\bcd~71\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~71_combout\ = (\bcd~70_combout\ & (((\bcd~69_combout\) # (!\LessThan11~0_combout\)) # (!\Add11~0_combout\))) # (!\bcd~70_combout\ & (\Add11~0_combout\ & ((\LessThan11~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~70_combout\,
	datab => \Add11~0_combout\,
	datac => \bcd~69_combout\,
	datad => \LessThan11~0_combout\,
	combout => \bcd~71_combout\);

-- Location: LCCOMB_X49_Y37_N4
\bcd~61\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~61_combout\ = (\bcd~58_combout\ & (((!\bcd~52_combout\)))) # (!\bcd~58_combout\ & ((\bcd~57_combout\ & ((\bcd~56_combout\) # (!\bcd~52_combout\))) # (!\bcd~57_combout\ & (\bcd~52_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111000011110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~58_combout\,
	datab => \bcd~57_combout\,
	datac => \bcd~52_combout\,
	datad => \bcd~56_combout\,
	combout => \bcd~61_combout\);

-- Location: LCCOMB_X49_Y37_N10
\bcd~62\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~62_combout\ = (\bcd~58_combout\ & ((\bcd~52_combout\ $ (\bcd~56_combout\)))) # (!\bcd~58_combout\ & ((\bcd~56_combout\) # ((\bcd~57_combout\ & \bcd~52_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~58_combout\,
	datab => \bcd~57_combout\,
	datac => \bcd~52_combout\,
	datad => \bcd~56_combout\,
	combout => \bcd~62_combout\);

-- Location: LCCOMB_X48_Y36_N10
\bcd~60\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~60_combout\ = \bcd~40_combout\ $ (((\bcd~43_combout\) # ((\bcd~41_combout\ & \bcd~42_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~40_combout\,
	datab => \bcd~43_combout\,
	datac => \bcd~41_combout\,
	datad => \bcd~42_combout\,
	combout => \bcd~60_combout\);

-- Location: LCCOMB_X49_Y37_N6
\bcd~59\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~59_combout\ = (\bcd~57_combout\ & (((\bcd~52_combout\ & \bcd~56_combout\)))) # (!\bcd~57_combout\ & (\bcd~58_combout\ & ((!\bcd~56_combout\) # (!\bcd~52_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~58_combout\,
	datab => \bcd~57_combout\,
	datac => \bcd~52_combout\,
	datad => \bcd~56_combout\,
	combout => \bcd~59_combout\);

-- Location: LCCOMB_X48_Y37_N14
\bcd~74\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~74_combout\ = \bcd~59_combout\ $ (((\bcd~62_combout\) # ((\bcd~61_combout\ & \bcd~60_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001111101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~61_combout\,
	datab => \bcd~62_combout\,
	datac => \bcd~60_combout\,
	datad => \bcd~59_combout\,
	combout => \bcd~74_combout\);

-- Location: LCCOMB_X49_Y37_N20
\bcd~72\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~72_combout\ = (!\bcd~69_combout\ & (((!\LessThan11~0_combout\) # (!\Add11~0_combout\)) # (!\bcd~70_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~70_combout\,
	datab => \Add11~0_combout\,
	datac => \bcd~69_combout\,
	datad => \LessThan11~0_combout\,
	combout => \bcd~72_combout\);

-- Location: LCCOMB_X49_Y37_N18
\bcd~73\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~73_combout\ = (\bcd~70_combout\ & (\Add11~0_combout\ & (\bcd~69_combout\ & \LessThan11~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~70_combout\,
	datab => \Add11~0_combout\,
	datac => \bcd~69_combout\,
	datad => \LessThan11~0_combout\,
	combout => \bcd~73_combout\);

-- Location: LCCOMB_X48_Y37_N30
\Selector2~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector2~1_combout\ = (\bcd~71_combout\ & (\bcd~74_combout\ & ((\bcd~73_combout\)))) # (!\bcd~71_combout\ & (((!\bcd~72_combout\ & !\bcd~73_combout\)) # (!\bcd~74_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100100010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~71_combout\,
	datab => \bcd~74_combout\,
	datac => \bcd~72_combout\,
	datad => \bcd~73_combout\,
	combout => \Selector2~1_combout\);

-- Location: LCCOMB_X47_Y37_N0
\Selector2~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector2~0_combout\ = (\game_state.ST_SHOW~input_o\) # ((!\format_proc~0_combout\ & \game_state.ST_DONE~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110011011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \format_proc~0_combout\,
	datab => \game_state.ST_SHOW~input_o\,
	datac => \game_state.ST_DONE~input_o\,
	combout => \Selector2~0_combout\);

-- Location: LCCOMB_X47_Y37_N6
\Mux5~2\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux5~2_combout\ = ((\Selector2~1_combout\ & \Selector2~0_combout\)) # (!\Selector1~1_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector1~1_combout\,
	datac => \Selector2~1_combout\,
	datad => \Selector2~0_combout\,
	combout => \Mux5~2_combout\);

-- Location: LCCOMB_X48_Y36_N30
\bcd~51\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~51_combout\ = \bcd~44_combout\ $ (((\bcd~47_combout\) # ((\bcd~46_combout\ & \bcd~45_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~44_combout\,
	datab => \bcd~46_combout\,
	datac => \bcd~45_combout\,
	datad => \bcd~47_combout\,
	combout => \bcd~51_combout\);

-- Location: LCCOMB_X48_Y37_N16
\bcd~64\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~64_combout\ = (\bcd~62_combout\ & ((\bcd~60_combout\ $ (\bcd~59_combout\)))) # (!\bcd~62_combout\ & (((\bcd~61_combout\ & !\bcd~59_combout\)) # (!\bcd~60_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111100011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~61_combout\,
	datab => \bcd~62_combout\,
	datac => \bcd~60_combout\,
	datad => \bcd~59_combout\,
	combout => \bcd~64_combout\);

-- Location: LCCOMB_X48_Y37_N4
\Selector7~5\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector7~5_combout\ = (\format_proc~0_combout\ & (\game_state.ST_SHOW~input_o\ & ((\round_ok~input_o\)))) # (!\format_proc~0_combout\ & ((\num_to_bcd~0_combout\) # ((\game_state.ST_SHOW~input_o\ & \round_ok~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \format_proc~0_combout\,
	datab => \game_state.ST_SHOW~input_o\,
	datac => \num_to_bcd~0_combout\,
	datad => \round_ok~input_o\,
	combout => \Selector7~5_combout\);

-- Location: LCCOMB_X48_Y37_N26
\bcd~65\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~65_combout\ = (\bcd~61_combout\ & (((!\bcd~59_combout\) # (!\bcd~60_combout\)))) # (!\bcd~61_combout\ & (\bcd~60_combout\ & ((\bcd~59_combout\) # (!\bcd~62_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~61_combout\,
	datab => \bcd~62_combout\,
	datac => \bcd~60_combout\,
	datad => \bcd~59_combout\,
	combout => \bcd~65_combout\);

-- Location: LCCOMB_X48_Y37_N18
\bcd~63\ : cycloneiv_lcell_comb
-- Equation(s):
-- \bcd~63_combout\ = (\bcd~62_combout\ & (\bcd~59_combout\ & ((!\bcd~60_combout\) # (!\bcd~61_combout\)))) # (!\bcd~62_combout\ & (\bcd~61_combout\ & (\bcd~60_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110110000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~61_combout\,
	datab => \bcd~62_combout\,
	datac => \bcd~60_combout\,
	datad => \bcd~59_combout\,
	combout => \bcd~63_combout\);

-- Location: LCCOMB_X48_Y37_N12
\LessThan24~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan24~0_combout\ = (\bcd~63_combout\) # ((!\bcd~65_combout\ & ((!\bcd~51_combout\) # (!\bcd~64_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~65_combout\,
	datab => \bcd~64_combout\,
	datac => \bcd~51_combout\,
	datad => \bcd~63_combout\,
	combout => \LessThan24~0_combout\);

-- Location: LCCOMB_X48_Y37_N20
\Selector7~4\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector7~4_combout\ = (\Selector7~5_combout\ & (\bcd~64_combout\ $ (((!\LessThan24~0_combout\) # (!\bcd~51_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~51_combout\,
	datab => \bcd~64_combout\,
	datac => \Selector7~5_combout\,
	datad => \LessThan24~0_combout\,
	combout => \Selector7~4_combout\);

-- Location: LCCOMB_X44_Y37_N6
\Mux5~3\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux5~3_combout\ = (\next_scan~1_combout\ & (((\Mux5~2_combout\)))) # (!\next_scan~1_combout\ & ((\Selector21~2_combout\) # ((\Selector7~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector21~2_combout\,
	datab => \Mux5~2_combout\,
	datac => \Selector7~4_combout\,
	datad => \next_scan~1_combout\,
	combout => \Mux5~3_combout\);

-- Location: LCCOMB_X44_Y37_N16
\Mux5~6\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux5~6_combout\ = (\next_scan~0_combout\ & ((\Mux5~3_combout\))) # (!\next_scan~0_combout\ & (\Mux5~7_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \next_scan~0_combout\,
	datac => \Mux5~7_combout\,
	datad => \Mux5~3_combout\,
	combout => \Mux5~6_combout\);

-- Location: LCCOMB_X48_Y37_N22
\digits_bcd[3][3]~2\ : cycloneiv_lcell_comb
-- Equation(s):
-- \digits_bcd[3][3]~2_combout\ = (\bcd~71_combout\ & ((\bcd~74_combout\ & (\bcd~72_combout\)) # (!\bcd~74_combout\ & ((\bcd~73_combout\))))) # (!\bcd~71_combout\ & (((\bcd~73_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~71_combout\,
	datab => \bcd~74_combout\,
	datac => \bcd~72_combout\,
	datad => \bcd~73_combout\,
	combout => \digits_bcd[3][3]~2_combout\);

-- Location: LCCOMB_X47_Y37_N20
\Selector1~2\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector1~2_combout\ = ((\game_state.ST_IDLE~input_o\) # ((\Selector2~0_combout\ & \digits_bcd[3][3]~2_combout\))) # (!\Selector1~1_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110111110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector1~1_combout\,
	datab => \Selector2~0_combout\,
	datac => \game_state.ST_IDLE~input_o\,
	datad => \digits_bcd[3][3]~2_combout\,
	combout => \Selector1~2_combout\);

-- Location: LCCOMB_X43_Y37_N6
\Add23~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add23~0_combout\ = (!\bcd~49_combout\) # (!\bcd~24_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~24_combout\,
	datad => \bcd~49_combout\,
	combout => \Add23~0_combout\);

-- Location: LCCOMB_X43_Y37_N8
\Selector11~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector11~1_combout\ = (\Selector13~0_combout\ & (\bcd~50_combout\ $ (((!\LessThan23~0_combout\) # (!\Add23~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add23~0_combout\,
	datab => \bcd~50_combout\,
	datac => \LessThan23~0_combout\,
	datad => \Selector13~0_combout\,
	combout => \Selector11~1_combout\);

-- Location: LCCOMB_X43_Y37_N22
\Selector11~2\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector11~2_combout\ = (\game_state.ST_IDLE~input_o\) # ((\Selector11~1_combout\) # (\Selector11~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_IDLE~input_o\,
	datac => \Selector11~1_combout\,
	datad => \Selector11~0_combout\,
	combout => \Selector11~2_combout\);

-- Location: LCCOMB_X48_Y37_N0
\digits_bcd[2][3]~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \digits_bcd[2][3]~1_combout\ = (\bcd~65_combout\ & (\bcd~63_combout\ & ((!\bcd~51_combout\) # (!\bcd~64_combout\)))) # (!\bcd~65_combout\ & (\bcd~64_combout\ & (\bcd~51_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110101001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~65_combout\,
	datab => \bcd~64_combout\,
	datac => \bcd~51_combout\,
	datad => \bcd~63_combout\,
	combout => \digits_bcd[2][3]~1_combout\);

-- Location: LCCOMB_X47_Y37_N26
\Selector6~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector6~0_combout\ = (\Selector21~2_combout\) # ((\game_state.ST_IDLE~input_o\) # ((\digits_bcd[2][3]~1_combout\ & \Selector7~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector21~2_combout\,
	datab => \digits_bcd[2][3]~1_combout\,
	datac => \game_state.ST_IDLE~input_o\,
	datad => \Selector7~5_combout\,
	combout => \Selector6~0_combout\);

-- Location: LCCOMB_X46_Y38_N8
\Add22~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add22~0_combout\ = (\bcd~68_combout\) # ((\game_state.ST_SHOW~input_o\ & ((\react_ms[1]~input_o\))) # (!\game_state.ST_SHOW~input_o\ & (\num_to_bcd[1]~18_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \num_to_bcd[1]~18_combout\,
	datab => \react_ms[1]~input_o\,
	datac => \game_state.ST_SHOW~input_o\,
	datad => \bcd~68_combout\,
	combout => \Add22~0_combout\);

-- Location: LCCOMB_X46_Y38_N14
\Selector16~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector16~1_combout\ = (\Selector13~0_combout\ & ((\bcd~67_combout\ & ((!\Add22~0_combout\))) # (!\bcd~67_combout\ & (\bcd~66_combout\ & \Add22~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~66_combout\,
	datab => \bcd~67_combout\,
	datac => \Add22~0_combout\,
	datad => \Selector13~0_combout\,
	combout => \Selector16~1_combout\);

-- Location: LCCOMB_X43_Y37_N20
\Selector16~2\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector16~2_combout\ = (\game_state.ST_IDLE~input_o\) # ((\Selector16~0_combout\) # (\Selector16~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_IDLE~input_o\,
	datab => \Selector16~0_combout\,
	datac => \Selector16~1_combout\,
	combout => \Selector16~2_combout\);

-- Location: LCCOMB_X43_Y37_N10
\Mux4~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux4~0_combout\ = (\next_scan~0_combout\ & ((\Selector6~0_combout\) # ((\next_scan~1_combout\)))) # (!\next_scan~0_combout\ & (((\Selector16~2_combout\ & !\next_scan~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector6~0_combout\,
	datab => \Selector16~2_combout\,
	datac => \next_scan~0_combout\,
	datad => \next_scan~1_combout\,
	combout => \Mux4~0_combout\);

-- Location: LCCOMB_X43_Y37_N16
\Mux4~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux4~1_combout\ = (\next_scan~1_combout\ & ((\Mux4~0_combout\ & (\Selector1~2_combout\)) # (!\Mux4~0_combout\ & ((\Selector11~2_combout\))))) # (!\next_scan~1_combout\ & (((\Mux4~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \next_scan~1_combout\,
	datab => \Selector1~2_combout\,
	datac => \Selector11~2_combout\,
	datad => \Mux4~0_combout\,
	combout => \Mux4~1_combout\);

-- Location: LCCOMB_X48_Y37_N6
\LessThan24~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan24~1_combout\ = (!\bcd~65_combout\ & ((!\bcd~64_combout\) # (!\bcd~51_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~65_combout\,
	datac => \bcd~51_combout\,
	datad => \bcd~64_combout\,
	combout => \LessThan24~1_combout\);

-- Location: LCCOMB_X48_Y37_N28
\Selector4~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector4~0_combout\ = (\game_state.ST_SHOW~input_o\ & (\LessThan24~1_combout\ $ (((\bcd~63_combout\))))) # (!\game_state.ST_SHOW~input_o\ & (\num_to_bcd~0_combout\ & (\LessThan24~1_combout\ $ (\bcd~63_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan24~1_combout\,
	datab => \game_state.ST_SHOW~input_o\,
	datac => \num_to_bcd~0_combout\,
	datad => \bcd~63_combout\,
	combout => \Selector4~0_combout\);

-- Location: LCCOMB_X48_Y37_N10
\Selector4~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector4~1_combout\ = (\Selector1~0_combout\) # ((\Selector4~0_combout\) # ((\format_proc~0_combout\ & \num_to_bcd~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \format_proc~0_combout\,
	datab => \Selector1~0_combout\,
	datac => \num_to_bcd~0_combout\,
	datad => \Selector4~0_combout\,
	combout => \Selector4~1_combout\);

-- Location: LCCOMB_X46_Y37_N12
\Selector9~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector9~0_combout\ = (\game_state.ST_DONE~input_o\) # ((\game_state.ST_SHOW~input_o\ & \round_ok~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_SHOW~input_o\,
	datab => \game_state.ST_DONE~input_o\,
	datad => \round_ok~input_o\,
	combout => \Selector9~0_combout\);

-- Location: LCCOMB_X43_Y37_N12
\Selector9~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector9~1_combout\ = (\Selector9~0_combout\ & (\bcd~48_combout\ $ (((\Add23~0_combout\ & !\bcd~50_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add23~0_combout\,
	datab => \bcd~50_combout\,
	datac => \Selector9~0_combout\,
	datad => \bcd~48_combout\,
	combout => \Selector9~1_combout\);

-- Location: LCCOMB_X43_Y37_N2
\Selector9~2\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector9~2_combout\ = (\game_state.ST_IDLE~input_o\) # ((\Selector9~1_combout\) # ((!\Selector8~2_combout\ & \game_state.ST_DONE~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_IDLE~input_o\,
	datab => \Selector8~2_combout\,
	datac => \game_state.ST_DONE~input_o\,
	datad => \Selector9~1_combout\,
	combout => \Selector9~2_combout\);

-- Location: IOIBUF_X52_Y23_N8
\react_ms[0]~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_react_ms(0),
	o => \react_ms[0]~input_o\);

-- Location: LCCOMB_X48_Y38_N0
\Selector19~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector19~0_combout\ = (\game_state.ST_SHOW~input_o\ & (\react_ms[0]~input_o\ & ((\game_state.ST_DONE~input_o\) # (\round_ok~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_SHOW~input_o\,
	datab => \game_state.ST_DONE~input_o\,
	datac => \react_ms[0]~input_o\,
	datad => \round_ok~input_o\,
	combout => \Selector19~0_combout\);

-- Location: LCCOMB_X48_Y38_N18
\Selector19~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector19~1_combout\ = (\game_state.ST_DONE~input_o\ & ((\view_best~input_o\ & (\best_ms[0]~input_o\)) # (!\view_best~input_o\ & ((\hits[0]~input_o\))))) # (!\game_state.ST_DONE~input_o\ & (((\hits[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \best_ms[0]~input_o\,
	datab => \game_state.ST_DONE~input_o\,
	datac => \hits[0]~input_o\,
	datad => \view_best~input_o\,
	combout => \Selector19~1_combout\);

-- Location: LCCOMB_X48_Y38_N4
\Selector19~2\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector19~2_combout\ = (\game_state.ST_SHOW~input_o\ & (\view_best~input_o\ & (\format_proc~0_combout\))) # (!\game_state.ST_SHOW~input_o\ & ((\Selector19~1_combout\) # ((\view_best~input_o\ & \format_proc~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_SHOW~input_o\,
	datab => \view_best~input_o\,
	datac => \format_proc~0_combout\,
	datad => \Selector19~1_combout\,
	combout => \Selector19~2_combout\);

-- Location: LCCOMB_X47_Y38_N28
\Selector19~3\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector19~3_combout\ = (\game_state.ST_IDLE~input_o\) # ((\Selector19~0_combout\) # ((\game_state.ST_DONE~input_o\ & \Selector19~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_IDLE~input_o\,
	datab => \Selector19~0_combout\,
	datac => \game_state.ST_DONE~input_o\,
	datad => \Selector19~2_combout\,
	combout => \Selector19~3_combout\);

-- Location: LCCOMB_X46_Y38_N2
\Selector14~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector14~0_combout\ = (\Selector9~0_combout\ & (\bcd~66_combout\ $ (((\Add22~0_combout\ & \bcd~67_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010100010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector9~0_combout\,
	datab => \Add22~0_combout\,
	datac => \bcd~66_combout\,
	datad => \bcd~67_combout\,
	combout => \Selector14~0_combout\);

-- Location: LCCOMB_X46_Y38_N20
\Selector14~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector14~1_combout\ = (\Selector14~0_combout\) # ((\view_best~input_o\ & (\format_proc~0_combout\ & \game_state.ST_DONE~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \view_best~input_o\,
	datab => \Selector14~0_combout\,
	datac => \format_proc~0_combout\,
	datad => \game_state.ST_DONE~input_o\,
	combout => \Selector14~1_combout\);

-- Location: LCCOMB_X43_Y37_N28
\Mux7~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux7~0_combout\ = (\next_scan~0_combout\ & (((\next_scan~1_combout\)))) # (!\next_scan~0_combout\ & ((\next_scan~1_combout\ & ((\Selector14~1_combout\))) # (!\next_scan~1_combout\ & (\Selector19~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector19~3_combout\,
	datab => \Selector14~1_combout\,
	datac => \next_scan~0_combout\,
	datad => \next_scan~1_combout\,
	combout => \Mux7~0_combout\);

-- Location: LCCOMB_X43_Y37_N14
\Mux7~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux7~1_combout\ = (\next_scan~0_combout\ & ((\Mux7~0_combout\ & (\Selector4~1_combout\)) # (!\Mux7~0_combout\ & ((\Selector9~2_combout\))))) # (!\next_scan~0_combout\ & (((\Mux7~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector4~1_combout\,
	datab => \Selector9~2_combout\,
	datac => \next_scan~0_combout\,
	datad => \Mux7~0_combout\,
	combout => \Mux7~1_combout\);

-- Location: LCCOMB_X44_Y37_N14
\dig_n_reg[1]~16\ : cycloneiv_lcell_comb
-- Equation(s):
-- \dig_n_reg[1]~16_combout\ = (!\Mux5~6_combout\ & (!\Mux4~1_combout\ & !\Mux7~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Mux5~6_combout\,
	datac => \Mux4~1_combout\,
	datad => \Mux7~1_combout\,
	combout => \dig_n_reg[1]~16_combout\);

-- Location: LCCOMB_X49_Y37_N24
\digits_bcd[3][1]~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \digits_bcd[3][1]~0_combout\ = (\bcd~74_combout\ & (!\bcd~73_combout\ & ((\bcd~71_combout\) # (!\bcd~72_combout\)))) # (!\bcd~74_combout\ & ((\bcd~73_combout\) # ((\bcd~72_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111010101100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~74_combout\,
	datab => \bcd~73_combout\,
	datac => \bcd~71_combout\,
	datad => \bcd~72_combout\,
	combout => \digits_bcd[3][1]~0_combout\);

-- Location: LCCOMB_X48_Y37_N8
\Selector3~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector3~0_combout\ = (\num_to_bcd~0_combout\ & (!\format_proc~0_combout\ & ((!\digits_bcd[3][1]~0_combout\)))) # (!\num_to_bcd~0_combout\ & (((!\digits_bcd[3][1]~0_combout\) # (!\Selector21~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001101011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \format_proc~0_combout\,
	datab => \Selector21~1_combout\,
	datac => \num_to_bcd~0_combout\,
	datad => \digits_bcd[3][1]~0_combout\,
	combout => \Selector3~0_combout\);

-- Location: LCCOMB_X43_Y37_N0
\Selector13~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector13~1_combout\ = ((\Selector13~0_combout\ & (\LessThan23~0_combout\ $ (!\bcd~24_combout\)))) # (!\Selector23~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101010101011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector23~4_combout\,
	datab => \Selector13~0_combout\,
	datac => \LessThan23~0_combout\,
	datad => \bcd~24_combout\,
	combout => \Selector13~1_combout\);

-- Location: LCCOMB_X46_Y38_N12
\LessThan22~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan22~0_combout\ = (\bcd~66_combout\) # ((\bcd~67_combout\ & ((\bcd~68_combout\) # (\num_to_bcd[1]~19_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~68_combout\,
	datab => \num_to_bcd[1]~19_combout\,
	datac => \bcd~66_combout\,
	datad => \bcd~67_combout\,
	combout => \LessThan22~0_combout\);

-- Location: LCCOMB_X46_Y37_N20
\Selector18~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector18~0_combout\ = (\game_state.ST_WAIT~input_o\) # ((\game_state.ST_ACTIVE~input_o\) # ((\game_state.ST_SHOW~input_o\ & !\round_ok~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_SHOW~input_o\,
	datab => \round_ok~input_o\,
	datac => \game_state.ST_WAIT~input_o\,
	datad => \game_state.ST_ACTIVE~input_o\,
	combout => \Selector18~0_combout\);

-- Location: LCCOMB_X46_Y38_N0
\Selector18~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector18~1_combout\ = (\game_state.ST_SHOW~input_o\) # ((\game_state.ST_DONE~input_o\ & ((!\format_proc~0_combout\) # (!\view_best~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \game_state.ST_SHOW~input_o\,
	datab => \view_best~input_o\,
	datac => \format_proc~0_combout\,
	datad => \game_state.ST_DONE~input_o\,
	combout => \Selector18~1_combout\);

-- Location: LCCOMB_X46_Y38_N30
\Selector18~2\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector18~2_combout\ = (\Selector18~0_combout\) # ((\Selector18~1_combout\ & (\LessThan22~0_combout\ $ (\num_to_bcd[1]~19_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan22~0_combout\,
	datab => \num_to_bcd[1]~19_combout\,
	datac => \Selector18~0_combout\,
	datad => \Selector18~1_combout\,
	combout => \Selector18~2_combout\);

-- Location: LCCOMB_X48_Y37_N2
\Selector8~3\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector8~3_combout\ = (\round_ok~input_o\ & (\bcd~51_combout\ $ (((!\LessThan24~0_combout\))))) # (!\round_ok~input_o\ & (!\game_state.ST_SHOW~input_o\ & (\bcd~51_combout\ $ (!\LessThan24~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000101001000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \bcd~51_combout\,
	datab => \round_ok~input_o\,
	datac => \game_state.ST_SHOW~input_o\,
	datad => \LessThan24~0_combout\,
	combout => \Selector8~3_combout\);

-- Location: LCCOMB_X47_Y37_N14
\Selector8~4\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Selector8~4_combout\ = (\Selector8~3_combout\ & (((\Selector8~2_combout\)) # (!\game_state.ST_DONE~input_o\))) # (!\Selector8~3_combout\ & (!\game_state.ST_DONE~input_o\ & (!\game_state.ST_SHOW~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101100100011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector8~3_combout\,
	datab => \game_state.ST_DONE~input_o\,
	datac => \game_state.ST_SHOW~input_o\,
	datad => \Selector8~2_combout\,
	combout => \Selector8~4_combout\);

-- Location: LCCOMB_X42_Y37_N0
\Mux6~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux6~0_combout\ = (\next_scan~1_combout\ & (((\next_scan~0_combout\)))) # (!\next_scan~1_combout\ & ((\next_scan~0_combout\ & ((\Selector8~4_combout\))) # (!\next_scan~0_combout\ & (\Selector18~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector18~2_combout\,
	datab => \Selector8~4_combout\,
	datac => \next_scan~1_combout\,
	datad => \next_scan~0_combout\,
	combout => \Mux6~0_combout\);

-- Location: LCCOMB_X42_Y37_N14
\Mux6~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux6~1_combout\ = (\next_scan~1_combout\ & ((\Mux6~0_combout\ & (\Selector3~0_combout\)) # (!\Mux6~0_combout\ & ((\Selector13~1_combout\))))) # (!\next_scan~1_combout\ & (((\Mux6~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector3~0_combout\,
	datab => \Selector13~1_combout\,
	datac => \next_scan~1_combout\,
	datad => \Mux6~0_combout\,
	combout => \Mux6~1_combout\);

-- Location: LCCOMB_X44_Y37_N28
\dig_n_reg[1]~17\ : cycloneiv_lcell_comb
-- Equation(s):
-- \dig_n_reg[1]~17_combout\ = (\rst_n~input_o\ & (((!\Mux6~1_combout\) # (!\dig_n_reg[1]~16_combout\)) # (!\Mux3~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst_n~input_o\,
	datab => \Mux3~3_combout\,
	datac => \dig_n_reg[1]~16_combout\,
	datad => \Mux6~1_combout\,
	combout => \dig_n_reg[1]~17_combout\);

-- Location: LCCOMB_X44_Y37_N0
\dig_n_reg~18\ : cycloneiv_lcell_comb
-- Equation(s):
-- \dig_n_reg~18_combout\ = (\dig_n_reg[1]~17_combout\ & ((scan_idx(0) & (\tick_1ms~input_o\ & scan_idx(1))) # (!scan_idx(0) & (!\tick_1ms~input_o\ & !scan_idx(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => scan_idx(0),
	datab => \tick_1ms~input_o\,
	datac => scan_idx(1),
	datad => \dig_n_reg[1]~17_combout\,
	combout => \dig_n_reg~18_combout\);

-- Location: FF_X44_Y37_N1
\dig_n_reg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \dig_n_reg~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => dig_n_reg(0));

-- Location: LCCOMB_X44_Y37_N26
\dig_n_reg~19\ : cycloneiv_lcell_comb
-- Equation(s):
-- \dig_n_reg~19_combout\ = (!scan_idx(1) & (\dig_n_reg[1]~17_combout\ & (scan_idx(0) $ (\tick_1ms~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => scan_idx(0),
	datab => \tick_1ms~input_o\,
	datac => scan_idx(1),
	datad => \dig_n_reg[1]~17_combout\,
	combout => \dig_n_reg~19_combout\);

-- Location: FF_X44_Y37_N27
\dig_n_reg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \dig_n_reg~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => dig_n_reg(1));

-- Location: LCCOMB_X44_Y37_N4
\dig_n_reg~20\ : cycloneiv_lcell_comb
-- Equation(s):
-- \dig_n_reg~20_combout\ = (\dig_n_reg[1]~17_combout\ & ((scan_idx(0) & (\tick_1ms~input_o\ & !scan_idx(1))) # (!scan_idx(0) & (!\tick_1ms~input_o\ & scan_idx(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => scan_idx(0),
	datab => \tick_1ms~input_o\,
	datac => scan_idx(1),
	datad => \dig_n_reg[1]~17_combout\,
	combout => \dig_n_reg~20_combout\);

-- Location: FF_X44_Y37_N5
\dig_n_reg[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \dig_n_reg~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => dig_n_reg(2));

-- Location: LCCOMB_X44_Y37_N18
\dig_n_reg~21\ : cycloneiv_lcell_comb
-- Equation(s):
-- \dig_n_reg~21_combout\ = (scan_idx(1) & (\dig_n_reg[1]~17_combout\ & (scan_idx(0) $ (\tick_1ms~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => scan_idx(0),
	datab => \tick_1ms~input_o\,
	datac => scan_idx(1),
	datad => \dig_n_reg[1]~17_combout\,
	combout => \dig_n_reg~21_combout\);

-- Location: FF_X44_Y37_N19
\dig_n_reg[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \dig_n_reg~21_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => dig_n_reg(3));

-- Location: LCCOMB_X42_Y37_N24
\Mux14~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux14~0_combout\ = (\Mux4~1_combout\ & ((\Mux6~1_combout\ & (\Mux7~1_combout\ $ (\Mux5~6_combout\))) # (!\Mux6~1_combout\ & (\Mux7~1_combout\ & \Mux5~6_combout\)))) # (!\Mux4~1_combout\ & (!\Mux6~1_combout\ & (\Mux7~1_combout\ $ (\Mux5~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010100110010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux4~1_combout\,
	datab => \Mux6~1_combout\,
	datac => \Mux7~1_combout\,
	datad => \Mux5~6_combout\,
	combout => \Mux14~0_combout\);

-- Location: LCCOMB_X42_Y37_N4
\Mux14~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux14~1_combout\ = (\rst_n~input_o\ & (!\Mux3~3_combout\ & !\Mux14~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst_n~input_o\,
	datac => \Mux3~3_combout\,
	datad => \Mux14~0_combout\,
	combout => \Mux14~1_combout\);

-- Location: FF_X42_Y37_N5
\seg_n_reg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \Mux14~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => seg_n_reg(0));

-- Location: LCCOMB_X42_Y37_N10
\Mux13~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux13~0_combout\ = (\Mux4~1_combout\ & (\Mux7~1_combout\ & (\Mux6~1_combout\))) # (!\Mux4~1_combout\ & (\Mux5~6_combout\ & (\Mux7~1_combout\ $ (\Mux6~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux4~1_combout\,
	datab => \Mux7~1_combout\,
	datac => \Mux6~1_combout\,
	datad => \Mux5~6_combout\,
	combout => \Mux13~0_combout\);

-- Location: LCCOMB_X42_Y37_N22
\Mux13~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux13~1_combout\ = (\rst_n~input_o\ & (!\Mux3~3_combout\ & !\Mux13~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst_n~input_o\,
	datac => \Mux3~3_combout\,
	datad => \Mux13~0_combout\,
	combout => \Mux13~1_combout\);

-- Location: FF_X42_Y37_N23
\seg_n_reg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \Mux13~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => seg_n_reg(1));

-- Location: LCCOMB_X42_Y37_N12
\Mux12~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux12~0_combout\ = (\Mux6~1_combout\ & ((\Mux7~1_combout\ & (\Mux4~1_combout\)) # (!\Mux7~1_combout\ & ((!\Mux5~6_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000010110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux4~1_combout\,
	datab => \Mux7~1_combout\,
	datac => \Mux6~1_combout\,
	datad => \Mux5~6_combout\,
	combout => \Mux12~0_combout\);

-- Location: LCCOMB_X42_Y37_N16
\Mux12~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux12~1_combout\ = (\rst_n~input_o\ & (!\Mux3~3_combout\ & !\Mux12~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst_n~input_o\,
	datac => \Mux3~3_combout\,
	datad => \Mux12~0_combout\,
	combout => \Mux12~1_combout\);

-- Location: FF_X42_Y37_N17
\seg_n_reg[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \Mux12~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => seg_n_reg(2));

-- Location: LCCOMB_X42_Y37_N6
\Mux11~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux11~0_combout\ = (\Mux7~1_combout\ & (!\Mux4~1_combout\ & (\Mux6~1_combout\ $ (!\Mux5~6_combout\)))) # (!\Mux7~1_combout\ & ((\Mux6~1_combout\ & (\Mux4~1_combout\)) # (!\Mux6~1_combout\ & ((\Mux5~6_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100101100011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux4~1_combout\,
	datab => \Mux6~1_combout\,
	datac => \Mux7~1_combout\,
	datad => \Mux5~6_combout\,
	combout => \Mux11~0_combout\);

-- Location: LCCOMB_X42_Y37_N26
\Mux11~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux11~1_combout\ = (\rst_n~input_o\ & (!\Mux3~3_combout\ & !\Mux11~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst_n~input_o\,
	datac => \Mux3~3_combout\,
	datad => \Mux11~0_combout\,
	combout => \Mux11~1_combout\);

-- Location: FF_X42_Y37_N27
\seg_n_reg[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \Mux11~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => seg_n_reg(3));

-- Location: LCCOMB_X42_Y37_N8
\Mux10~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux10~0_combout\ = (\Mux4~1_combout\) # ((\Mux7~1_combout\) # ((\Mux6~1_combout\) # (\Mux5~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux4~1_combout\,
	datab => \Mux7~1_combout\,
	datac => \Mux6~1_combout\,
	datad => \Mux5~6_combout\,
	combout => \Mux10~0_combout\);

-- Location: LCCOMB_X42_Y37_N18
\Mux10~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux10~1_combout\ = (\Mux4~1_combout\ & (\Mux7~1_combout\ & (!\Mux6~1_combout\))) # (!\Mux4~1_combout\ & ((\Mux7~1_combout\) # ((!\Mux6~1_combout\ & \Mux5~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100110101001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux4~1_combout\,
	datab => \Mux7~1_combout\,
	datac => \Mux6~1_combout\,
	datad => \Mux5~6_combout\,
	combout => \Mux10~1_combout\);

-- Location: LCCOMB_X42_Y37_N20
\Mux10~2\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux10~2_combout\ = (\rst_n~input_o\ & ((\Mux3~3_combout\ & (!\Mux10~0_combout\)) # (!\Mux3~3_combout\ & ((!\Mux10~1_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst_n~input_o\,
	datab => \Mux3~3_combout\,
	datac => \Mux10~0_combout\,
	datad => \Mux10~1_combout\,
	combout => \Mux10~2_combout\);

-- Location: FF_X42_Y37_N21
\seg_n_reg[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \Mux10~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => seg_n_reg(4));

-- Location: LCCOMB_X43_Y37_N18
\Mux9~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux9~0_combout\ = (!\Mux4~1_combout\ & ((\Mux5~6_combout\ & (\Mux7~1_combout\ & \Mux6~1_combout\)) # (!\Mux5~6_combout\ & ((\Mux7~1_combout\) # (\Mux6~1_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000100010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux5~6_combout\,
	datab => \Mux4~1_combout\,
	datac => \Mux7~1_combout\,
	datad => \Mux6~1_combout\,
	combout => \Mux9~0_combout\);

-- Location: LCCOMB_X43_Y37_N4
\Mux9~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux9~1_combout\ = (\rst_n~input_o\ & (!\Mux3~3_combout\ & !\Mux9~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \rst_n~input_o\,
	datac => \Mux3~3_combout\,
	datad => \Mux9~0_combout\,
	combout => \Mux9~1_combout\);

-- Location: FF_X43_Y37_N5
\seg_n_reg[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \Mux9~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => seg_n_reg(5));

-- Location: LCCOMB_X42_Y37_N28
\Mux8~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux8~0_combout\ = (\Mux6~1_combout\ & (\Mux7~1_combout\ & (\Mux4~1_combout\ $ (\Mux5~6_combout\)))) # (!\Mux6~1_combout\ & ((\Mux4~1_combout\) # ((\Mux5~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111001110100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux4~1_combout\,
	datab => \Mux6~1_combout\,
	datac => \Mux7~1_combout\,
	datad => \Mux5~6_combout\,
	combout => \Mux8~0_combout\);

-- Location: LCCOMB_X42_Y37_N30
\Mux8~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Mux8~1_combout\ = (\rst_n~input_o\ & ((\Mux6~1_combout\ & (!\Mux3~3_combout\ & !\Mux8~0_combout\)) # (!\Mux6~1_combout\ & (\Mux3~3_combout\ $ (\Mux8~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst_n~input_o\,
	datab => \Mux6~1_combout\,
	datac => \Mux3~3_combout\,
	datad => \Mux8~0_combout\,
	combout => \Mux8~1_combout\);

-- Location: FF_X42_Y37_N31
\seg_n_reg[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \Mux8~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => seg_n_reg(6));

-- Location: IOIBUF_X31_Y0_N22
\error_event~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_error_event,
	o => \error_event~input_o\);

-- Location: IOIBUF_X31_Y0_N15
\early_event~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_early_event,
	o => \early_event~input_o\);

-- Location: LCCOMB_X32_Y20_N4
\snd_ms~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_ms~0_combout\ = (!\error_event~input_o\ & !\early_event~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \error_event~input_o\,
	datac => \early_event~input_o\,
	combout => \snd_ms~0_combout\);

-- Location: IOIBUF_X31_Y0_N8
\click_event~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_click_event,
	o => \click_event~input_o\);

-- Location: IOIBUF_X34_Y0_N1
\hit_event~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_hit_event,
	o => \hit_event~input_o\);

-- Location: IOIBUF_X52_Y19_N8
\start_event~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_start_event,
	o => \start_event~input_o\);

-- Location: LCCOMB_X32_Y20_N14
\tone_cnt[3]~19\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tone_cnt[3]~19_combout\ = (\snd_ms~0_combout\ & (!\click_event~input_o\ & (!\hit_event~input_o\ & !\start_event~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \snd_ms~0_combout\,
	datab => \click_event~input_o\,
	datac => \hit_event~input_o\,
	datad => \start_event~input_o\,
	combout => \tone_cnt[3]~19_combout\);

-- Location: IOIBUF_X52_Y19_N1
\finish_event~input\ : cycloneiv_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_finish_event,
	o => \finish_event~input_o\);

-- Location: LCCOMB_X32_Y20_N30
\snd_ms~18\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_ms~18_combout\ = (!\hit_event~input_o\ & ((\error_event~input_o\) # ((!\early_event~input_o\ & \start_event~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \hit_event~input_o\,
	datab => \error_event~input_o\,
	datac => \early_event~input_o\,
	datad => \start_event~input_o\,
	combout => \snd_ms~18_combout\);

-- Location: LCCOMB_X32_Y20_N16
\snd_ms~19\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_ms~19_combout\ = (\rst_n~input_o\ & ((\snd_ms~18_combout\) # (\finish_event~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \snd_ms~18_combout\,
	datac => \rst_n~input_o\,
	datad => \finish_event~input_o\,
	combout => \snd_ms~19_combout\);

-- Location: LCCOMB_X34_Y21_N16
\tone_cnt[3]~54\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tone_cnt[3]~54_combout\ = (\tone_cnt[3]~19_combout\ & (!\finish_event~input_o\ & \rst_n~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tone_cnt[3]~19_combout\,
	datab => \finish_event~input_o\,
	datac => \rst_n~input_o\,
	combout => \tone_cnt[3]~54_combout\);

-- Location: LCCOMB_X31_Y22_N8
\half_period~22\ : cycloneiv_lcell_comb
-- Equation(s):
-- \half_period~22_combout\ = (\finish_event~input_o\ & \rst_n~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \finish_event~input_o\,
	datad => \rst_n~input_o\,
	combout => \half_period~22_combout\);

-- Location: LCCOMB_X34_Y22_N10
\snd_mode~16\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_mode~16_combout\ = (\LessThan28~1_combout\) # ((!\snd_mode.SND_OFF~q\) # (!\tick_1ms~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan28~1_combout\,
	datac => \tick_1ms~input_o\,
	datad => \snd_mode.SND_OFF~q\,
	combout => \snd_mode~16_combout\);

-- Location: LCCOMB_X34_Y22_N4
\snd_mode~17\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_mode~17_combout\ = (\half_period~22_combout\) # ((\tone_cnt[3]~54_combout\ & (\snd_mode.SND_CHIME_1~q\ & \snd_mode~16_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tone_cnt[3]~54_combout\,
	datab => \half_period~22_combout\,
	datac => \snd_mode.SND_CHIME_1~q\,
	datad => \snd_mode~16_combout\,
	combout => \snd_mode~17_combout\);

-- Location: FF_X34_Y22_N5
\snd_mode.SND_CHIME_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \snd_mode~17_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \snd_mode.SND_CHIME_1~q\);

-- Location: LCCOMB_X32_Y20_N0
\snd_ms~16\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_ms~16_combout\ = (!\hit_event~input_o\ & (!\finish_event~input_o\ & ((\error_event~input_o\) # (\early_event~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \hit_event~input_o\,
	datab => \error_event~input_o\,
	datac => \early_event~input_o\,
	datad => \finish_event~input_o\,
	combout => \snd_ms~16_combout\);

-- Location: LCCOMB_X34_Y21_N2
\tone_cnt[3]~56\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tone_cnt[3]~56_combout\ = (!\finish_event~input_o\ & \rst_n~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \finish_event~input_o\,
	datac => \rst_n~input_o\,
	combout => \tone_cnt[3]~56_combout\);

-- Location: LCCOMB_X34_Y21_N20
\snd_mode~15\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_mode~15_combout\ = (\tone_cnt[3]~54_combout\ & (((\LessThan28~1_combout\) # (!\tick_1ms~input_o\)) # (!\snd_mode.SND_OFF~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110001001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \snd_mode.SND_OFF~q\,
	datab => \tone_cnt[3]~54_combout\,
	datac => \tick_1ms~input_o\,
	datad => \LessThan28~1_combout\,
	combout => \snd_mode~15_combout\);

-- Location: LCCOMB_X34_Y21_N0
\snd_mode~18\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_mode~18_combout\ = (\hit_event~input_o\ & ((\tone_cnt[3]~56_combout\) # ((\snd_mode.SND_CHIRP_1~q\ & \snd_mode~15_combout\)))) # (!\hit_event~input_o\ & (((\snd_mode.SND_CHIRP_1~q\ & \snd_mode~15_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \hit_event~input_o\,
	datab => \tone_cnt[3]~56_combout\,
	datac => \snd_mode.SND_CHIRP_1~q\,
	datad => \snd_mode~15_combout\,
	combout => \snd_mode~18_combout\);

-- Location: FF_X34_Y21_N1
\snd_mode.SND_CHIRP_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \snd_mode~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \snd_mode.SND_CHIRP_1~q\);

-- Location: LCCOMB_X34_Y21_N22
\snd_ms~3\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_ms~3_combout\ = (\rst_n~input_o\ & ((\finish_event~input_o\) # (!\tone_cnt[3]~19_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000011010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tone_cnt[3]~19_combout\,
	datab => \finish_event~input_o\,
	datac => \rst_n~input_o\,
	combout => \snd_ms~3_combout\);

-- Location: LCCOMB_X34_Y22_N30
\snd_mode~19\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_mode~19_combout\ = (\tone_cnt[3]~54_combout\ & ((\snd_mode~16_combout\ & ((\snd_mode.SND_CHIME_2~q\))) # (!\snd_mode~16_combout\ & (\snd_mode.SND_CHIME_1~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tone_cnt[3]~54_combout\,
	datab => \snd_mode.SND_CHIME_1~q\,
	datac => \snd_mode.SND_CHIME_2~q\,
	datad => \snd_mode~16_combout\,
	combout => \snd_mode~19_combout\);

-- Location: FF_X34_Y22_N31
\snd_mode.SND_CHIME_2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \snd_mode~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \snd_mode.SND_CHIME_2~q\);

-- Location: LCCOMB_X34_Y22_N20
WideNor0 : cycloneiv_lcell_comb
-- Equation(s):
-- \WideNor0~combout\ = (!\snd_mode.SND_CHIME_2~q\ & (!\snd_mode.SND_CHIRP_1~q\ & !\snd_mode.SND_CHIME_1~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \snd_mode.SND_CHIME_2~q\,
	datab => \snd_mode.SND_CHIRP_1~q\,
	datac => \snd_mode.SND_CHIME_1~q\,
	combout => \WideNor0~combout\);

-- Location: LCCOMB_X32_Y20_N24
\snd_ms~5\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_ms~5_combout\ = (!\hit_event~input_o\ & (!\error_event~input_o\ & (\early_event~input_o\ & !\finish_event~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \hit_event~input_o\,
	datab => \error_event~input_o\,
	datac => \early_event~input_o\,
	datad => \finish_event~input_o\,
	combout => \snd_ms~5_combout\);

-- Location: LCCOMB_X32_Y20_N26
\half_period~20\ : cycloneiv_lcell_comb
-- Equation(s):
-- \half_period~20_combout\ = (!\error_event~input_o\ & (!\early_event~input_o\ & \start_event~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \error_event~input_o\,
	datac => \early_event~input_o\,
	datad => \start_event~input_o\,
	combout => \half_period~20_combout\);

-- Location: LCCOMB_X32_Y20_N2
\snd_ms~9\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_ms~9_combout\ = (!\finish_event~input_o\ & ((\hit_event~input_o\) # (!\half_period~20_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \hit_event~input_o\,
	datac => \half_period~20_combout\,
	datad => \finish_event~input_o\,
	combout => \snd_ms~9_combout\);

-- Location: LCCOMB_X31_Y22_N12
\snd_ms~4\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_ms~4_combout\ = (\tone_cnt[3]~19_combout\ & (\LessThan28~1_combout\ & (!\finish_event~input_o\ & \rst_n~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tone_cnt[3]~19_combout\,
	datab => \LessThan28~1_combout\,
	datac => \finish_event~input_o\,
	datad => \rst_n~input_o\,
	combout => \snd_ms~4_combout\);

-- Location: LCCOMB_X32_Y20_N12
\snd_ms~2\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_ms~2_combout\ = (\snd_ms~0_combout\ & (\click_event~input_o\ & (!\hit_event~input_o\ & !\start_event~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \snd_ms~0_combout\,
	datab => \click_event~input_o\,
	datac => \hit_event~input_o\,
	datad => \start_event~input_o\,
	combout => \snd_ms~2_combout\);

-- Location: LCCOMB_X30_Y22_N6
\Add29~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add29~0_combout\ = snd_ms(0) $ (VCC)
-- \Add29~1\ = CARRY(snd_ms(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => snd_ms(0),
	datad => VCC,
	combout => \Add29~0_combout\,
	cout => \Add29~1\);

-- Location: LCCOMB_X31_Y22_N6
\snd_ms~24\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_ms~24_combout\ = (\tone_cnt[3]~56_combout\ & ((\snd_ms~2_combout\) # ((\Add29~0_combout\ & \snd_ms~4_combout\)))) # (!\tone_cnt[3]~56_combout\ & (((\Add29~0_combout\ & \snd_ms~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tone_cnt[3]~56_combout\,
	datab => \snd_ms~2_combout\,
	datac => \Add29~0_combout\,
	datad => \snd_ms~4_combout\,
	combout => \snd_ms~24_combout\);

-- Location: LCCOMB_X34_Y22_N0
\snd_ms[6]~7\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_ms[6]~7_combout\ = (((\tick_1ms~input_o\ & \snd_mode.SND_OFF~q\)) # (!\tone_cnt[3]~19_combout\)) # (!\tone_cnt[3]~56_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011101110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tone_cnt[3]~56_combout\,
	datab => \tone_cnt[3]~19_combout\,
	datac => \tick_1ms~input_o\,
	datad => \snd_mode.SND_OFF~q\,
	combout => \snd_ms[6]~7_combout\);

-- Location: FF_X31_Y22_N7
\snd_ms[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \snd_ms~24_combout\,
	ena => \snd_ms[6]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => snd_ms(0));

-- Location: LCCOMB_X30_Y22_N8
\Add29~2\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add29~2_combout\ = (snd_ms(1) & (\Add29~1\ & VCC)) # (!snd_ms(1) & (!\Add29~1\))
-- \Add29~3\ = CARRY((!snd_ms(1) & !\Add29~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => snd_ms(1),
	datad => VCC,
	cin => \Add29~1\,
	combout => \Add29~2_combout\,
	cout => \Add29~3\);

-- Location: LCCOMB_X30_Y22_N0
\snd_ms~6\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_ms~6_combout\ = (\snd_ms~5_combout\ & ((\rst_n~input_o\) # ((\snd_ms~4_combout\ & \Add29~2_combout\)))) # (!\snd_ms~5_combout\ & (\snd_ms~4_combout\ & (\Add29~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \snd_ms~5_combout\,
	datab => \snd_ms~4_combout\,
	datac => \Add29~2_combout\,
	datad => \rst_n~input_o\,
	combout => \snd_ms~6_combout\);

-- Location: FF_X30_Y22_N1
\snd_ms[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \snd_ms~6_combout\,
	ena => \snd_ms[6]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => snd_ms(1));

-- Location: LCCOMB_X30_Y22_N10
\Add29~4\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add29~4_combout\ = (snd_ms(2) & ((GND) # (!\Add29~3\))) # (!snd_ms(2) & (\Add29~3\ $ (GND)))
-- \Add29~5\ = CARRY((snd_ms(2)) # (!\Add29~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => snd_ms(2),
	datad => VCC,
	cin => \Add29~3\,
	combout => \Add29~4_combout\,
	cout => \Add29~5\);

-- Location: LCCOMB_X31_Y22_N10
\snd_ms~8\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_ms~8_combout\ = (\LessThan28~1_combout\ & (\Add29~4_combout\)) # (!\LessThan28~1_combout\ & ((\snd_mode.SND_CHIME_2~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add29~4_combout\,
	datab => \LessThan28~1_combout\,
	datac => \snd_mode.SND_CHIME_2~q\,
	combout => \snd_ms~8_combout\);

-- Location: LCCOMB_X31_Y22_N0
\snd_ms~10\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_ms~10_combout\ = (\tone_cnt[3]~54_combout\ & (((\snd_ms~8_combout\)))) # (!\tone_cnt[3]~54_combout\ & (\rst_n~input_o\ & (\snd_ms~9_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst_n~input_o\,
	datab => \snd_ms~9_combout\,
	datac => \tone_cnt[3]~54_combout\,
	datad => \snd_ms~8_combout\,
	combout => \snd_ms~10_combout\);

-- Location: FF_X31_Y22_N1
\snd_ms[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \snd_ms~10_combout\,
	ena => \snd_ms[6]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => snd_ms(2));

-- Location: LCCOMB_X30_Y22_N12
\Add29~6\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add29~6_combout\ = (snd_ms(3) & (\Add29~5\ & VCC)) # (!snd_ms(3) & (!\Add29~5\))
-- \Add29~7\ = CARRY((!snd_ms(3) & !\Add29~5\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => snd_ms(3),
	datad => VCC,
	cin => \Add29~5\,
	combout => \Add29~6_combout\,
	cout => \Add29~7\);

-- Location: LCCOMB_X30_Y22_N22
\snd_ms~11\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_ms~11_combout\ = (\LessThan28~1_combout\ & (\Add29~6_combout\)) # (!\LessThan28~1_combout\ & ((\snd_mode.SND_CHIME_1~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Add29~6_combout\,
	datab => \LessThan28~1_combout\,
	datad => \snd_mode.SND_CHIME_1~q\,
	combout => \snd_ms~11_combout\);

-- Location: LCCOMB_X30_Y22_N2
\snd_ms~12\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_ms~12_combout\ = (\tone_cnt[3]~54_combout\ & (((\snd_ms~11_combout\)))) # (!\tone_cnt[3]~54_combout\ & (!\snd_ms~5_combout\ & (\rst_n~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \snd_ms~5_combout\,
	datab => \rst_n~input_o\,
	datac => \snd_ms~11_combout\,
	datad => \tone_cnt[3]~54_combout\,
	combout => \snd_ms~12_combout\);

-- Location: FF_X30_Y22_N3
\snd_ms[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \snd_ms~12_combout\,
	ena => \snd_ms[6]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => snd_ms(3));

-- Location: LCCOMB_X30_Y22_N14
\Add29~8\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add29~8_combout\ = (snd_ms(4) & ((GND) # (!\Add29~7\))) # (!snd_ms(4) & (\Add29~7\ $ (GND)))
-- \Add29~9\ = CARRY((snd_ms(4)) # (!\Add29~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => snd_ms(4),
	datad => VCC,
	cin => \Add29~7\,
	combout => \Add29~8_combout\,
	cout => \Add29~9\);

-- Location: LCCOMB_X30_Y22_N4
\snd_ms~13\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_ms~13_combout\ = (\tone_cnt[3]~54_combout\ & ((\LessThan28~1_combout\ & ((\Add29~8_combout\))) # (!\LessThan28~1_combout\ & (!\WideNor0~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \WideNor0~combout\,
	datab => \tone_cnt[3]~54_combout\,
	datac => \Add29~8_combout\,
	datad => \LessThan28~1_combout\,
	combout => \snd_ms~13_combout\);

-- Location: LCCOMB_X32_Y20_N6
\snd_ms~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_ms~1_combout\ = (!\hit_event~input_o\ & (!\error_event~input_o\ & (!\early_event~input_o\ & !\finish_event~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \hit_event~input_o\,
	datab => \error_event~input_o\,
	datac => \early_event~input_o\,
	datad => \finish_event~input_o\,
	combout => \snd_ms~1_combout\);

-- Location: LCCOMB_X31_Y22_N2
\snd_ms~14\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_ms~14_combout\ = (\snd_ms~13_combout\) # ((\snd_ms~3_combout\ & ((\start_event~input_o\) # (!\snd_ms~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \snd_ms~3_combout\,
	datab => \snd_ms~13_combout\,
	datac => \snd_ms~1_combout\,
	datad => \start_event~input_o\,
	combout => \snd_ms~14_combout\);

-- Location: FF_X31_Y22_N3
\snd_ms[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \snd_ms~14_combout\,
	ena => \snd_ms[6]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => snd_ms(4));

-- Location: LCCOMB_X30_Y22_N16
\Add29~10\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add29~10_combout\ = (snd_ms(5) & (\Add29~9\ & VCC)) # (!snd_ms(5) & (!\Add29~9\))
-- \Add29~11\ = CARRY((!snd_ms(5) & !\Add29~9\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => snd_ms(5),
	datad => VCC,
	cin => \Add29~9\,
	combout => \Add29~10_combout\,
	cout => \Add29~11\);

-- Location: LCCOMB_X34_Y22_N6
\snd_ms~15\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_ms~15_combout\ = (\LessThan28~1_combout\ & (((\Add29~10_combout\)))) # (!\LessThan28~1_combout\ & (!\snd_mode.SND_CHIRP_1~q\ & ((!\WideNor0~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010110001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan28~1_combout\,
	datab => \snd_mode.SND_CHIRP_1~q\,
	datac => \Add29~10_combout\,
	datad => \WideNor0~combout\,
	combout => \snd_ms~15_combout\);

-- Location: LCCOMB_X34_Y22_N18
\snd_ms~17\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_ms~17_combout\ = (\tone_cnt[3]~54_combout\ & (((\snd_ms~15_combout\)))) # (!\tone_cnt[3]~54_combout\ & (!\snd_ms~16_combout\ & (\rst_n~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \snd_ms~16_combout\,
	datab => \rst_n~input_o\,
	datac => \tone_cnt[3]~54_combout\,
	datad => \snd_ms~15_combout\,
	combout => \snd_ms~17_combout\);

-- Location: FF_X34_Y22_N19
\snd_ms[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \snd_ms~17_combout\,
	ena => \snd_ms[6]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => snd_ms(5));

-- Location: LCCOMB_X30_Y22_N18
\Add29~12\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add29~12_combout\ = (snd_ms(6) & ((GND) # (!\Add29~11\))) # (!snd_ms(6) & (\Add29~11\ $ (GND)))
-- \Add29~13\ = CARRY((snd_ms(6)) # (!\Add29~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => snd_ms(6),
	datad => VCC,
	cin => \Add29~11\,
	combout => \Add29~12_combout\,
	cout => \Add29~13\);

-- Location: LCCOMB_X30_Y22_N26
\snd_ms~20\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_ms~20_combout\ = (\LessThan28~1_combout\ & (((\Add29~12_combout\)))) # (!\LessThan28~1_combout\ & ((\snd_mode.SND_CHIME_1~q\) # ((\snd_mode.SND_CHIRP_1~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \snd_mode.SND_CHIME_1~q\,
	datab => \Add29~12_combout\,
	datac => \snd_mode.SND_CHIRP_1~q\,
	datad => \LessThan28~1_combout\,
	combout => \snd_ms~20_combout\);

-- Location: LCCOMB_X30_Y22_N30
\snd_ms~21\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_ms~21_combout\ = (\snd_ms~19_combout\) # ((\snd_ms~20_combout\ & \tone_cnt[3]~54_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \snd_ms~19_combout\,
	datac => \snd_ms~20_combout\,
	datad => \tone_cnt[3]~54_combout\,
	combout => \snd_ms~21_combout\);

-- Location: FF_X30_Y22_N31
\snd_ms[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \snd_ms~21_combout\,
	ena => \snd_ms[6]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => snd_ms(6));

-- Location: LCCOMB_X30_Y22_N24
\LessThan28~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan28~0_combout\ = (snd_ms(4)) # ((snd_ms(1)) # ((snd_ms(2)) # (snd_ms(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => snd_ms(4),
	datab => snd_ms(1),
	datac => snd_ms(2),
	datad => snd_ms(3),
	combout => \LessThan28~0_combout\);

-- Location: LCCOMB_X30_Y22_N20
\Add29~14\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add29~14_combout\ = \Add29~13\ $ (!snd_ms(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => snd_ms(7),
	cin => \Add29~13\,
	combout => \Add29~14_combout\);

-- Location: LCCOMB_X34_Y22_N24
\snd_ms~22\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_ms~22_combout\ = (\LessThan28~1_combout\ & ((\Add29~14_combout\))) # (!\LessThan28~1_combout\ & (\snd_mode.SND_CHIME_2~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \snd_mode.SND_CHIME_2~q\,
	datac => \LessThan28~1_combout\,
	datad => \Add29~14_combout\,
	combout => \snd_ms~22_combout\);

-- Location: LCCOMB_X34_Y22_N16
\snd_ms~23\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_ms~23_combout\ = (\tone_cnt[3]~54_combout\ & (((\snd_ms~22_combout\)))) # (!\tone_cnt[3]~54_combout\ & (\snd_ms~16_combout\ & (\rst_n~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \snd_ms~16_combout\,
	datab => \rst_n~input_o\,
	datac => \tone_cnt[3]~54_combout\,
	datad => \snd_ms~22_combout\,
	combout => \snd_ms~23_combout\);

-- Location: FF_X34_Y22_N17
\snd_ms[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \snd_ms~23_combout\,
	ena => \snd_ms[6]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => snd_ms(7));

-- Location: LCCOMB_X30_Y22_N28
\LessThan28~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan28~1_combout\ = (snd_ms(6)) # ((\LessThan28~0_combout\) # ((snd_ms(7)) # (snd_ms(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => snd_ms(6),
	datab => \LessThan28~0_combout\,
	datac => snd_ms(7),
	datad => snd_ms(5),
	combout => \LessThan28~1_combout\);

-- Location: LCCOMB_X34_Y21_N18
\snd_mode~13\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_mode~13_combout\ = ((!\LessThan28~1_combout\ & (\tick_1ms~input_o\ & \WideNor0~combout\))) # (!\snd_mode.SND_OFF~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111010101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \snd_mode.SND_OFF~q\,
	datab => \LessThan28~1_combout\,
	datac => \tick_1ms~input_o\,
	datad => \WideNor0~combout\,
	combout => \snd_mode~13_combout\);

-- Location: LCCOMB_X34_Y21_N6
\snd_mode~14\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_mode~14_combout\ = (\rst_n~input_o\ & (((\finish_event~input_o\) # (!\snd_mode~13_combout\)) # (!\tone_cnt[3]~19_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tone_cnt[3]~19_combout\,
	datab => \rst_n~input_o\,
	datac => \finish_event~input_o\,
	datad => \snd_mode~13_combout\,
	combout => \snd_mode~14_combout\);

-- Location: FF_X34_Y21_N7
\snd_mode.SND_OFF\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \snd_mode~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \snd_mode.SND_OFF~q\);

-- Location: LCCOMB_X32_Y21_N30
\half_period~7\ : cycloneiv_lcell_comb
-- Equation(s):
-- \half_period~7_combout\ = (!\hit_event~input_o\ & ((\early_event~input_o\) # (\error_event~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \early_event~input_o\,
	datab => \error_event~input_o\,
	datad => \hit_event~input_o\,
	combout => \half_period~7_combout\);

-- Location: LCCOMB_X34_Y21_N26
\~GND\ : cycloneiv_lcell_comb
-- Equation(s):
-- \~GND~combout\ = GND

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	combout => \~GND~combout\);

-- Location: LCCOMB_X34_Y22_N26
\half_period[3]~29\ : cycloneiv_lcell_comb
-- Equation(s):
-- \half_period[3]~29_combout\ = ((\tick_1ms~input_o\ & (!\LessThan28~1_combout\ & !\WideNor0~combout\))) # (!\tone_cnt[3]~54_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tone_cnt[3]~54_combout\,
	datab => \tick_1ms~input_o\,
	datac => \LessThan28~1_combout\,
	datad => \WideNor0~combout\,
	combout => \half_period[3]~29_combout\);

-- Location: FF_X32_Y21_N31
\half_period[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \half_period~7_combout\,
	asdata => \~GND~combout\,
	sclr => \ALT_INV_rst_n~input_o\,
	sload => \finish_event~input_o\,
	ena => \half_period[3]~29_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => half_period(15));

-- Location: LCCOMB_X32_Y21_N18
\half_period~8\ : cycloneiv_lcell_comb
-- Equation(s):
-- \half_period~8_combout\ = ((\snd_mode.SND_CHIME_1~q\) # ((!half_period(14) & \WideNor0~combout\))) # (!\tone_cnt[3]~54_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011111110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tone_cnt[3]~54_combout\,
	datab => half_period(14),
	datac => \snd_mode.SND_CHIME_1~q\,
	datad => \WideNor0~combout\,
	combout => \half_period~8_combout\);

-- Location: LCCOMB_X32_Y21_N24
\half_period~9\ : cycloneiv_lcell_comb
-- Equation(s):
-- \half_period~9_combout\ = ((\tone_cnt[3]~56_combout\ & ((\hit_event~input_o\) # (!\snd_ms~0_combout\)))) # (!\half_period~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101100111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tone_cnt[3]~56_combout\,
	datab => \half_period~8_combout\,
	datac => \snd_ms~0_combout\,
	datad => \hit_event~input_o\,
	combout => \half_period~9_combout\);

-- Location: FF_X32_Y21_N25
\half_period[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \half_period~9_combout\,
	ena => \ALT_INV_snd_mode~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => half_period(14));

-- Location: LCCOMB_X32_Y20_N20
\half_period~11\ : cycloneiv_lcell_comb
-- Equation(s):
-- \half_period~11_combout\ = (!\finish_event~input_o\ & ((\hit_event~input_o\) # ((\snd_ms~0_combout\ & !\start_event~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \snd_ms~0_combout\,
	datab => \finish_event~input_o\,
	datac => \hit_event~input_o\,
	datad => \start_event~input_o\,
	combout => \half_period~11_combout\);

-- Location: LCCOMB_X31_Y21_N22
\half_period~10\ : cycloneiv_lcell_comb
-- Equation(s):
-- \half_period~10_combout\ = (\snd_mode.SND_CHIRP_1~q\) # ((\snd_mode.SND_CHIME_2~q\) # ((!\snd_mode.SND_CHIME_1~q\ & !half_period(13))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \snd_mode.SND_CHIME_1~q\,
	datab => half_period(13),
	datac => \snd_mode.SND_CHIRP_1~q\,
	datad => \snd_mode.SND_CHIME_2~q\,
	combout => \half_period~10_combout\);

-- Location: LCCOMB_X32_Y21_N22
\half_period~12\ : cycloneiv_lcell_comb
-- Equation(s):
-- \half_period~12_combout\ = (\tone_cnt[3]~54_combout\ & (((!\half_period~10_combout\)))) # (!\tone_cnt[3]~54_combout\ & (!\half_period~11_combout\ & (\rst_n~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000010111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tone_cnt[3]~54_combout\,
	datab => \half_period~11_combout\,
	datac => \rst_n~input_o\,
	datad => \half_period~10_combout\,
	combout => \half_period~12_combout\);

-- Location: FF_X32_Y21_N23
\half_period[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \half_period~12_combout\,
	ena => \ALT_INV_snd_mode~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => half_period(13));

-- Location: LCCOMB_X31_Y21_N24
\half_period~13\ : cycloneiv_lcell_comb
-- Equation(s):
-- \half_period~13_combout\ = (\snd_mode.SND_CHIME_2~q\) # ((!\snd_mode.SND_CHIME_1~q\ & (half_period(12) & !\snd_mode.SND_CHIRP_1~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \snd_mode.SND_CHIME_1~q\,
	datab => half_period(12),
	datac => \snd_mode.SND_CHIRP_1~q\,
	datad => \snd_mode.SND_CHIME_2~q\,
	combout => \half_period~13_combout\);

-- Location: LCCOMB_X32_Y20_N18
\half_period~14\ : cycloneiv_lcell_comb
-- Equation(s):
-- \half_period~14_combout\ = (!\hit_event~input_o\ & !\finish_event~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \hit_event~input_o\,
	datad => \finish_event~input_o\,
	combout => \half_period~14_combout\);

-- Location: LCCOMB_X32_Y22_N8
\half_period~15\ : cycloneiv_lcell_comb
-- Equation(s):
-- \half_period~15_combout\ = (\half_period~13_combout\ & ((\tone_cnt[3]~54_combout\) # ((\rst_n~input_o\ & !\half_period~14_combout\)))) # (!\half_period~13_combout\ & (\rst_n~input_o\ & ((!\half_period~14_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \half_period~13_combout\,
	datab => \rst_n~input_o\,
	datac => \tone_cnt[3]~54_combout\,
	datad => \half_period~14_combout\,
	combout => \half_period~15_combout\);

-- Location: FF_X32_Y22_N9
\half_period[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \half_period~15_combout\,
	ena => \ALT_INV_snd_mode~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => half_period(12));

-- Location: LCCOMB_X32_Y20_N28
\half_period~16\ : cycloneiv_lcell_comb
-- Equation(s):
-- \half_period~16_combout\ = (\hit_event~input_o\) # ((\snd_ms~0_combout\ & ((\start_event~input_o\) # (!\click_event~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \snd_ms~0_combout\,
	datab => \click_event~input_o\,
	datac => \hit_event~input_o\,
	datad => \start_event~input_o\,
	combout => \half_period~16_combout\);

-- Location: LCCOMB_X32_Y21_N20
\half_period[11]~feeder\ : cycloneiv_lcell_comb
-- Equation(s):
-- \half_period[11]~feeder_combout\ = \half_period~16_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \half_period~16_combout\,
	combout => \half_period[11]~feeder_combout\);

-- Location: FF_X32_Y21_N21
\half_period[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \half_period[11]~feeder_combout\,
	asdata => VCC,
	sclr => \ALT_INV_rst_n~input_o\,
	sload => \finish_event~input_o\,
	ena => \half_period[3]~29_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => half_period(11));

-- Location: LCCOMB_X31_Y21_N30
\half_period~17\ : cycloneiv_lcell_comb
-- Equation(s):
-- \half_period~17_combout\ = (\snd_mode.SND_CHIRP_1~q\) # ((\snd_mode.SND_CHIME_2~q\) # ((!\snd_mode.SND_CHIME_1~q\ & half_period(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \snd_mode.SND_CHIME_1~q\,
	datab => half_period(10),
	datac => \snd_mode.SND_CHIRP_1~q\,
	datad => \snd_mode.SND_CHIME_2~q\,
	combout => \half_period~17_combout\);

-- Location: LCCOMB_X32_Y21_N28
\half_period~18\ : cycloneiv_lcell_comb
-- Equation(s):
-- \half_period~18_combout\ = (\snd_ms~1_combout\ & (\half_period~17_combout\ & ((\tone_cnt[3]~54_combout\)))) # (!\snd_ms~1_combout\ & ((\rst_n~input_o\) # ((\half_period~17_combout\ & \tone_cnt[3]~54_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \snd_ms~1_combout\,
	datab => \half_period~17_combout\,
	datac => \rst_n~input_o\,
	datad => \tone_cnt[3]~54_combout\,
	combout => \half_period~18_combout\);

-- Location: FF_X32_Y21_N29
\half_period[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \half_period~18_combout\,
	ena => \ALT_INV_snd_mode~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => half_period(10));

-- Location: LCCOMB_X32_Y21_N26
\snd_ms~2_wirecell\ : cycloneiv_lcell_comb
-- Equation(s):
-- \snd_ms~2_wirecell_combout\ = !\snd_ms~2_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \snd_ms~2_combout\,
	combout => \snd_ms~2_wirecell_combout\);

-- Location: FF_X32_Y21_N27
\half_period[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \snd_ms~2_wirecell_combout\,
	asdata => \~GND~combout\,
	sclr => \ALT_INV_rst_n~input_o\,
	sload => \finish_event~input_o\,
	ena => \half_period[3]~29_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => half_period(9));

-- Location: LCCOMB_X31_Y22_N4
\half_period~30\ : cycloneiv_lcell_comb
-- Equation(s):
-- \half_period~30_combout\ = (!\snd_ms~2_combout\ & (!\finish_event~input_o\ & \rst_n~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \snd_ms~2_combout\,
	datac => \finish_event~input_o\,
	datad => \rst_n~input_o\,
	combout => \half_period~30_combout\);

-- Location: FF_X32_Y22_N31
\half_period[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	asdata => \half_period~30_combout\,
	sload => VCC,
	ena => \half_period[3]~29_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => half_period(8));

-- Location: LCCOMB_X32_Y22_N4
\half_period~19\ : cycloneiv_lcell_comb
-- Equation(s):
-- \half_period~19_combout\ = (\snd_mode.SND_CHIRP_1~q\) # (((!half_period(5) & \WideNor0~combout\)) # (!\tone_cnt[3]~54_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111110101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \snd_mode.SND_CHIRP_1~q\,
	datab => half_period(5),
	datac => \tone_cnt[3]~54_combout\,
	datad => \WideNor0~combout\,
	combout => \half_period~19_combout\);

-- Location: LCCOMB_X32_Y22_N10
\half_period~21\ : cycloneiv_lcell_comb
-- Equation(s):
-- \half_period~21_combout\ = ((\snd_ms~3_combout\ & ((\half_period~20_combout\) # (!\half_period~14_combout\)))) # (!\half_period~19_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000111111001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \half_period~20_combout\,
	datab => \snd_ms~3_combout\,
	datac => \half_period~19_combout\,
	datad => \half_period~14_combout\,
	combout => \half_period~21_combout\);

-- Location: FF_X32_Y22_N11
\half_period[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \half_period~21_combout\,
	ena => \ALT_INV_snd_mode~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => half_period(5));

-- Location: FF_X32_Y22_N23
\half_period[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	asdata => \half_period~22_combout\,
	sload => VCC,
	ena => \half_period[3]~29_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => half_period(4));

-- Location: LCCOMB_X32_Y20_N8
\half_period~23\ : cycloneiv_lcell_comb
-- Equation(s):
-- \half_period~23_combout\ = (\rst_n~input_o\ & ((\finish_event~input_o\) # ((!\snd_ms~0_combout\ & !\hit_event~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \snd_ms~0_combout\,
	datab => \rst_n~input_o\,
	datac => \hit_event~input_o\,
	datad => \finish_event~input_o\,
	combout => \half_period~23_combout\);

-- Location: FF_X32_Y22_N21
\half_period[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	asdata => \half_period~23_combout\,
	sload => VCC,
	ena => \half_period[3]~29_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => half_period(3));

-- Location: LCCOMB_X32_Y20_N22
\half_period~25\ : cycloneiv_lcell_comb
-- Equation(s):
-- \half_period~25_combout\ = (!\hit_event~input_o\ & (\half_period~20_combout\ & !\finish_event~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \hit_event~input_o\,
	datac => \half_period~20_combout\,
	datad => \finish_event~input_o\,
	combout => \half_period~25_combout\);

-- Location: LCCOMB_X32_Y22_N2
\half_period~24\ : cycloneiv_lcell_comb
-- Equation(s):
-- \half_period~24_combout\ = (\snd_mode.SND_CHIME_1~q\) # ((!\snd_mode.SND_CHIRP_1~q\ & (half_period(1) & !\snd_mode.SND_CHIME_2~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \snd_mode.SND_CHIRP_1~q\,
	datab => \snd_mode.SND_CHIME_1~q\,
	datac => half_period(1),
	datad => \snd_mode.SND_CHIME_2~q\,
	combout => \half_period~24_combout\);

-- Location: LCCOMB_X32_Y22_N12
\half_period~26\ : cycloneiv_lcell_comb
-- Equation(s):
-- \half_period~26_combout\ = (\tone_cnt[3]~54_combout\ & (((\half_period~24_combout\)))) # (!\tone_cnt[3]~54_combout\ & (\half_period~25_combout\ & (\rst_n~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tone_cnt[3]~54_combout\,
	datab => \half_period~25_combout\,
	datac => \rst_n~input_o\,
	datad => \half_period~24_combout\,
	combout => \half_period~26_combout\);

-- Location: FF_X32_Y22_N13
\half_period[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \half_period~26_combout\,
	ena => \ALT_INV_snd_mode~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => half_period(1));

-- Location: LCCOMB_X32_Y22_N0
\half_period~27\ : cycloneiv_lcell_comb
-- Equation(s):
-- \half_period~27_combout\ = (\snd_mode.SND_CHIRP_1~q\) # ((half_period(0) & (!\snd_mode.SND_CHIME_1~q\ & !\snd_mode.SND_CHIME_2~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => half_period(0),
	datab => \snd_mode.SND_CHIME_1~q\,
	datac => \snd_mode.SND_CHIRP_1~q\,
	datad => \snd_mode.SND_CHIME_2~q\,
	combout => \half_period~27_combout\);

-- Location: LCCOMB_X32_Y22_N6
\half_period~28\ : cycloneiv_lcell_comb
-- Equation(s):
-- \half_period~28_combout\ = (\half_period~22_combout\) # ((\tone_cnt[3]~19_combout\ & (\half_period~27_combout\ & \tone_cnt[3]~56_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tone_cnt[3]~19_combout\,
	datab => \half_period~27_combout\,
	datac => \half_period~22_combout\,
	datad => \tone_cnt[3]~56_combout\,
	combout => \half_period~28_combout\);

-- Location: FF_X32_Y22_N7
\half_period[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \half_period~28_combout\,
	ena => \ALT_INV_snd_mode~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => half_period(0));

-- Location: LCCOMB_X32_Y22_N14
\Add27~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add27~0_combout\ = half_period(0) $ (VCC)
-- \Add27~1\ = CARRY(half_period(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => half_period(0),
	datad => VCC,
	combout => \Add27~0_combout\,
	cout => \Add27~1\);

-- Location: LCCOMB_X32_Y22_N16
\Add27~2\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add27~2_combout\ = (half_period(1) & (\Add27~1\ & VCC)) # (!half_period(1) & (!\Add27~1\))
-- \Add27~3\ = CARRY((!half_period(1) & !\Add27~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => half_period(1),
	datad => VCC,
	cin => \Add27~1\,
	combout => \Add27~2_combout\,
	cout => \Add27~3\);

-- Location: LCCOMB_X32_Y22_N18
\Add27~4\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add27~4_combout\ = \Add27~3\ $ (GND)
-- \Add27~5\ = CARRY(!\Add27~3\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => VCC,
	cin => \Add27~3\,
	combout => \Add27~4_combout\,
	cout => \Add27~5\);

-- Location: LCCOMB_X32_Y22_N20
\Add27~6\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add27~6_combout\ = (half_period(3) & (!\Add27~5\)) # (!half_period(3) & (\Add27~5\ & VCC))
-- \Add27~7\ = CARRY((half_period(3) & !\Add27~5\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => half_period(3),
	datad => VCC,
	cin => \Add27~5\,
	combout => \Add27~6_combout\,
	cout => \Add27~7\);

-- Location: LCCOMB_X32_Y22_N22
\Add27~8\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add27~8_combout\ = (half_period(4) & ((GND) # (!\Add27~7\))) # (!half_period(4) & (\Add27~7\ $ (GND)))
-- \Add27~9\ = CARRY((half_period(4)) # (!\Add27~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => half_period(4),
	datad => VCC,
	cin => \Add27~7\,
	combout => \Add27~8_combout\,
	cout => \Add27~9\);

-- Location: LCCOMB_X32_Y22_N24
\Add27~10\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add27~10_combout\ = (half_period(5) & (!\Add27~9\)) # (!half_period(5) & (\Add27~9\ & VCC))
-- \Add27~11\ = CARRY((half_period(5) & !\Add27~9\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101000001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => half_period(5),
	datad => VCC,
	cin => \Add27~9\,
	combout => \Add27~10_combout\,
	cout => \Add27~11\);

-- Location: LCCOMB_X32_Y22_N26
\Add27~12\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add27~12_combout\ = (half_period(12) & ((GND) # (!\Add27~11\))) # (!half_period(12) & (\Add27~11\ $ (GND)))
-- \Add27~13\ = CARRY((half_period(12)) # (!\Add27~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => half_period(12),
	datad => VCC,
	cin => \Add27~11\,
	combout => \Add27~12_combout\,
	cout => \Add27~13\);

-- Location: LCCOMB_X32_Y22_N28
\Add27~14\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add27~14_combout\ = (half_period(5) & (!\Add27~13\)) # (!half_period(5) & (\Add27~13\ & VCC))
-- \Add27~15\ = CARRY((half_period(5) & !\Add27~13\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101000001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => half_period(5),
	datad => VCC,
	cin => \Add27~13\,
	combout => \Add27~14_combout\,
	cout => \Add27~15\);

-- Location: LCCOMB_X32_Y22_N30
\Add27~16\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add27~16_combout\ = (half_period(8) & (\Add27~15\ $ (GND))) # (!half_period(8) & ((GND) # (!\Add27~15\)))
-- \Add27~17\ = CARRY((!\Add27~15\) # (!half_period(8)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010101011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => half_period(8),
	datad => VCC,
	cin => \Add27~15\,
	combout => \Add27~16_combout\,
	cout => \Add27~17\);

-- Location: LCCOMB_X32_Y21_N0
\Add27~18\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add27~18_combout\ = (half_period(9) & (\Add27~17\ & VCC)) # (!half_period(9) & (!\Add27~17\))
-- \Add27~19\ = CARRY((!half_period(9) & !\Add27~17\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => half_period(9),
	datad => VCC,
	cin => \Add27~17\,
	combout => \Add27~18_combout\,
	cout => \Add27~19\);

-- Location: LCCOMB_X32_Y21_N2
\Add27~20\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add27~20_combout\ = (half_period(10) & ((GND) # (!\Add27~19\))) # (!half_period(10) & (\Add27~19\ $ (GND)))
-- \Add27~21\ = CARRY((half_period(10)) # (!\Add27~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => half_period(10),
	datad => VCC,
	cin => \Add27~19\,
	combout => \Add27~20_combout\,
	cout => \Add27~21\);

-- Location: LCCOMB_X32_Y21_N4
\Add27~22\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add27~22_combout\ = (half_period(11) & (\Add27~21\ & VCC)) # (!half_period(11) & (!\Add27~21\))
-- \Add27~23\ = CARRY((!half_period(11) & !\Add27~21\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => half_period(11),
	datad => VCC,
	cin => \Add27~21\,
	combout => \Add27~22_combout\,
	cout => \Add27~23\);

-- Location: LCCOMB_X32_Y21_N6
\Add27~24\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add27~24_combout\ = (half_period(12) & ((GND) # (!\Add27~23\))) # (!half_period(12) & (\Add27~23\ $ (GND)))
-- \Add27~25\ = CARRY((half_period(12)) # (!\Add27~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => half_period(12),
	datad => VCC,
	cin => \Add27~23\,
	combout => \Add27~24_combout\,
	cout => \Add27~25\);

-- Location: LCCOMB_X32_Y21_N8
\Add27~26\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add27~26_combout\ = (half_period(13) & (!\Add27~25\)) # (!half_period(13) & (\Add27~25\ & VCC))
-- \Add27~27\ = CARRY((half_period(13) & !\Add27~25\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101000001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => half_period(13),
	datad => VCC,
	cin => \Add27~25\,
	combout => \Add27~26_combout\,
	cout => \Add27~27\);

-- Location: LCCOMB_X32_Y21_N10
\Add27~28\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add27~28_combout\ = (half_period(14) & (\Add27~27\ $ (GND))) # (!half_period(14) & ((GND) # (!\Add27~27\)))
-- \Add27~29\ = CARRY((!\Add27~27\) # (!half_period(14)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => half_period(14),
	datad => VCC,
	cin => \Add27~27\,
	combout => \Add27~28_combout\,
	cout => \Add27~29\);

-- Location: LCCOMB_X32_Y21_N12
\Add27~30\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add27~30_combout\ = (half_period(15) & (\Add27~29\ & VCC)) # (!half_period(15) & (!\Add27~29\))
-- \Add27~31\ = CARRY((!half_period(15) & !\Add27~29\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => half_period(15),
	datad => VCC,
	cin => \Add27~29\,
	combout => \Add27~30_combout\,
	cout => \Add27~31\);

-- Location: LCCOMB_X32_Y21_N14
\Add27~32\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add27~32_combout\ = (half_period(15) & ((GND) # (!\Add27~31\))) # (!half_period(15) & (\Add27~31\ $ (GND)))
-- \Add27~33\ = CARRY((half_period(15)) # (!\Add27~31\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => half_period(15),
	datad => VCC,
	cin => \Add27~31\,
	combout => \Add27~32_combout\,
	cout => \Add27~33\);

-- Location: LCCOMB_X32_Y21_N16
\Add27~34\ : cycloneiv_lcell_comb
-- Equation(s):
-- \Add27~34_combout\ = \Add27~33\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	cin => \Add27~33\,
	combout => \Add27~34_combout\);

-- Location: LCCOMB_X30_Y21_N16
\tone_cnt[0]~20\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tone_cnt[0]~20_combout\ = tone_cnt(0) $ (VCC)
-- \tone_cnt[0]~21\ = CARRY(tone_cnt(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => tone_cnt(0),
	datad => VCC,
	combout => \tone_cnt[0]~20_combout\,
	cout => \tone_cnt[0]~21\);

-- Location: LCCOMB_X30_Y21_N4
\half_period[3]~6\ : cycloneiv_lcell_comb
-- Equation(s):
-- \half_period[3]~6_combout\ = (\LessThan28~1_combout\) # ((\WideNor0~combout\) # (!\tick_1ms~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \LessThan28~1_combout\,
	datac => \tick_1ms~input_o\,
	datad => \WideNor0~combout\,
	combout => \half_period[3]~6_combout\);

-- Location: LCCOMB_X30_Y21_N6
\tone_cnt[3]~55\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tone_cnt[3]~55_combout\ = (((!\LessThan27~32_combout\) # (!\Add27~34_combout\)) # (!\half_period[3]~6_combout\)) # (!\tone_cnt[3]~54_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tone_cnt[3]~54_combout\,
	datab => \half_period[3]~6_combout\,
	datac => \Add27~34_combout\,
	datad => \LessThan27~32_combout\,
	combout => \tone_cnt[3]~55_combout\);

-- Location: LCCOMB_X34_Y21_N8
\tone_cnt[3]~57\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tone_cnt[3]~57_combout\ = ((\finish_event~input_o\) # ((\snd_mode.SND_OFF~q\) # (!\rst_n~input_o\))) # (!\tone_cnt[3]~19_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tone_cnt[3]~19_combout\,
	datab => \finish_event~input_o\,
	datac => \rst_n~input_o\,
	datad => \snd_mode.SND_OFF~q\,
	combout => \tone_cnt[3]~57_combout\);

-- Location: FF_X30_Y21_N17
\tone_cnt[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \tone_cnt[0]~20_combout\,
	sclr => \tone_cnt[3]~55_combout\,
	ena => \tone_cnt[3]~57_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tone_cnt(0));

-- Location: LCCOMB_X30_Y21_N18
\tone_cnt[1]~22\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tone_cnt[1]~22_combout\ = (tone_cnt(1) & (!\tone_cnt[0]~21\)) # (!tone_cnt(1) & ((\tone_cnt[0]~21\) # (GND)))
-- \tone_cnt[1]~23\ = CARRY((!\tone_cnt[0]~21\) # (!tone_cnt(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tone_cnt(1),
	datad => VCC,
	cin => \tone_cnt[0]~21\,
	combout => \tone_cnt[1]~22_combout\,
	cout => \tone_cnt[1]~23\);

-- Location: FF_X30_Y21_N19
\tone_cnt[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \tone_cnt[1]~22_combout\,
	sclr => \tone_cnt[3]~55_combout\,
	ena => \tone_cnt[3]~57_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tone_cnt(1));

-- Location: LCCOMB_X30_Y21_N20
\tone_cnt[2]~24\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tone_cnt[2]~24_combout\ = (tone_cnt(2) & (\tone_cnt[1]~23\ $ (GND))) # (!tone_cnt(2) & (!\tone_cnt[1]~23\ & VCC))
-- \tone_cnt[2]~25\ = CARRY((tone_cnt(2) & !\tone_cnt[1]~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tone_cnt(2),
	datad => VCC,
	cin => \tone_cnt[1]~23\,
	combout => \tone_cnt[2]~24_combout\,
	cout => \tone_cnt[2]~25\);

-- Location: FF_X30_Y21_N21
\tone_cnt[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \tone_cnt[2]~24_combout\,
	sclr => \tone_cnt[3]~55_combout\,
	ena => \tone_cnt[3]~57_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tone_cnt(2));

-- Location: LCCOMB_X30_Y21_N22
\tone_cnt[3]~26\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tone_cnt[3]~26_combout\ = (tone_cnt(3) & (!\tone_cnt[2]~25\)) # (!tone_cnt(3) & ((\tone_cnt[2]~25\) # (GND)))
-- \tone_cnt[3]~27\ = CARRY((!\tone_cnt[2]~25\) # (!tone_cnt(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tone_cnt(3),
	datad => VCC,
	cin => \tone_cnt[2]~25\,
	combout => \tone_cnt[3]~26_combout\,
	cout => \tone_cnt[3]~27\);

-- Location: FF_X30_Y21_N23
\tone_cnt[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \tone_cnt[3]~26_combout\,
	sclr => \tone_cnt[3]~55_combout\,
	ena => \tone_cnt[3]~57_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tone_cnt(3));

-- Location: LCCOMB_X30_Y21_N24
\tone_cnt[4]~28\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tone_cnt[4]~28_combout\ = (tone_cnt(4) & (\tone_cnt[3]~27\ $ (GND))) # (!tone_cnt(4) & (!\tone_cnt[3]~27\ & VCC))
-- \tone_cnt[4]~29\ = CARRY((tone_cnt(4) & !\tone_cnt[3]~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tone_cnt(4),
	datad => VCC,
	cin => \tone_cnt[3]~27\,
	combout => \tone_cnt[4]~28_combout\,
	cout => \tone_cnt[4]~29\);

-- Location: FF_X30_Y21_N25
\tone_cnt[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \tone_cnt[4]~28_combout\,
	sclr => \tone_cnt[3]~55_combout\,
	ena => \tone_cnt[3]~57_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tone_cnt(4));

-- Location: LCCOMB_X30_Y21_N26
\tone_cnt[5]~30\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tone_cnt[5]~30_combout\ = (tone_cnt(5) & (!\tone_cnt[4]~29\)) # (!tone_cnt(5) & ((\tone_cnt[4]~29\) # (GND)))
-- \tone_cnt[5]~31\ = CARRY((!\tone_cnt[4]~29\) # (!tone_cnt(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tone_cnt(5),
	datad => VCC,
	cin => \tone_cnt[4]~29\,
	combout => \tone_cnt[5]~30_combout\,
	cout => \tone_cnt[5]~31\);

-- Location: FF_X30_Y21_N27
\tone_cnt[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \tone_cnt[5]~30_combout\,
	sclr => \tone_cnt[3]~55_combout\,
	ena => \tone_cnt[3]~57_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tone_cnt(5));

-- Location: LCCOMB_X30_Y21_N28
\tone_cnt[6]~32\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tone_cnt[6]~32_combout\ = (tone_cnt(6) & (\tone_cnt[5]~31\ $ (GND))) # (!tone_cnt(6) & (!\tone_cnt[5]~31\ & VCC))
-- \tone_cnt[6]~33\ = CARRY((tone_cnt(6) & !\tone_cnt[5]~31\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tone_cnt(6),
	datad => VCC,
	cin => \tone_cnt[5]~31\,
	combout => \tone_cnt[6]~32_combout\,
	cout => \tone_cnt[6]~33\);

-- Location: FF_X30_Y21_N29
\tone_cnt[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \tone_cnt[6]~32_combout\,
	sclr => \tone_cnt[3]~55_combout\,
	ena => \tone_cnt[3]~57_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tone_cnt(6));

-- Location: LCCOMB_X30_Y21_N30
\tone_cnt[7]~34\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tone_cnt[7]~34_combout\ = (tone_cnt(7) & (!\tone_cnt[6]~33\)) # (!tone_cnt(7) & ((\tone_cnt[6]~33\) # (GND)))
-- \tone_cnt[7]~35\ = CARRY((!\tone_cnt[6]~33\) # (!tone_cnt(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tone_cnt(7),
	datad => VCC,
	cin => \tone_cnt[6]~33\,
	combout => \tone_cnt[7]~34_combout\,
	cout => \tone_cnt[7]~35\);

-- Location: FF_X30_Y21_N31
\tone_cnt[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \tone_cnt[7]~34_combout\,
	sclr => \tone_cnt[3]~55_combout\,
	ena => \tone_cnt[3]~57_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tone_cnt(7));

-- Location: LCCOMB_X30_Y20_N0
\tone_cnt[8]~36\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tone_cnt[8]~36_combout\ = (tone_cnt(8) & (\tone_cnt[7]~35\ $ (GND))) # (!tone_cnt(8) & (!\tone_cnt[7]~35\ & VCC))
-- \tone_cnt[8]~37\ = CARRY((tone_cnt(8) & !\tone_cnt[7]~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tone_cnt(8),
	datad => VCC,
	cin => \tone_cnt[7]~35\,
	combout => \tone_cnt[8]~36_combout\,
	cout => \tone_cnt[8]~37\);

-- Location: FF_X30_Y20_N1
\tone_cnt[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \tone_cnt[8]~36_combout\,
	sclr => \tone_cnt[3]~55_combout\,
	ena => \tone_cnt[3]~57_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tone_cnt(8));

-- Location: LCCOMB_X30_Y20_N2
\tone_cnt[9]~38\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tone_cnt[9]~38_combout\ = (tone_cnt(9) & (!\tone_cnt[8]~37\)) # (!tone_cnt(9) & ((\tone_cnt[8]~37\) # (GND)))
-- \tone_cnt[9]~39\ = CARRY((!\tone_cnt[8]~37\) # (!tone_cnt(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tone_cnt(9),
	datad => VCC,
	cin => \tone_cnt[8]~37\,
	combout => \tone_cnt[9]~38_combout\,
	cout => \tone_cnt[9]~39\);

-- Location: FF_X30_Y20_N3
\tone_cnt[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \tone_cnt[9]~38_combout\,
	sclr => \tone_cnt[3]~55_combout\,
	ena => \tone_cnt[3]~57_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tone_cnt(9));

-- Location: LCCOMB_X30_Y20_N4
\tone_cnt[10]~40\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tone_cnt[10]~40_combout\ = (tone_cnt(10) & (\tone_cnt[9]~39\ $ (GND))) # (!tone_cnt(10) & (!\tone_cnt[9]~39\ & VCC))
-- \tone_cnt[10]~41\ = CARRY((tone_cnt(10) & !\tone_cnt[9]~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tone_cnt(10),
	datad => VCC,
	cin => \tone_cnt[9]~39\,
	combout => \tone_cnt[10]~40_combout\,
	cout => \tone_cnt[10]~41\);

-- Location: FF_X30_Y20_N5
\tone_cnt[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \tone_cnt[10]~40_combout\,
	sclr => \tone_cnt[3]~55_combout\,
	ena => \tone_cnt[3]~57_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tone_cnt(10));

-- Location: LCCOMB_X30_Y20_N6
\tone_cnt[11]~42\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tone_cnt[11]~42_combout\ = (tone_cnt(11) & (!\tone_cnt[10]~41\)) # (!tone_cnt(11) & ((\tone_cnt[10]~41\) # (GND)))
-- \tone_cnt[11]~43\ = CARRY((!\tone_cnt[10]~41\) # (!tone_cnt(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tone_cnt(11),
	datad => VCC,
	cin => \tone_cnt[10]~41\,
	combout => \tone_cnt[11]~42_combout\,
	cout => \tone_cnt[11]~43\);

-- Location: FF_X30_Y20_N7
\tone_cnt[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \tone_cnt[11]~42_combout\,
	sclr => \tone_cnt[3]~55_combout\,
	ena => \tone_cnt[3]~57_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tone_cnt(11));

-- Location: LCCOMB_X30_Y20_N8
\tone_cnt[12]~44\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tone_cnt[12]~44_combout\ = (tone_cnt(12) & (\tone_cnt[11]~43\ $ (GND))) # (!tone_cnt(12) & (!\tone_cnt[11]~43\ & VCC))
-- \tone_cnt[12]~45\ = CARRY((tone_cnt(12) & !\tone_cnt[11]~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tone_cnt(12),
	datad => VCC,
	cin => \tone_cnt[11]~43\,
	combout => \tone_cnt[12]~44_combout\,
	cout => \tone_cnt[12]~45\);

-- Location: FF_X30_Y20_N9
\tone_cnt[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \tone_cnt[12]~44_combout\,
	sclr => \tone_cnt[3]~55_combout\,
	ena => \tone_cnt[3]~57_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tone_cnt(12));

-- Location: LCCOMB_X30_Y20_N10
\tone_cnt[13]~46\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tone_cnt[13]~46_combout\ = (tone_cnt(13) & (!\tone_cnt[12]~45\)) # (!tone_cnt(13) & ((\tone_cnt[12]~45\) # (GND)))
-- \tone_cnt[13]~47\ = CARRY((!\tone_cnt[12]~45\) # (!tone_cnt(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tone_cnt(13),
	datad => VCC,
	cin => \tone_cnt[12]~45\,
	combout => \tone_cnt[13]~46_combout\,
	cout => \tone_cnt[13]~47\);

-- Location: FF_X30_Y20_N11
\tone_cnt[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \tone_cnt[13]~46_combout\,
	sclr => \tone_cnt[3]~55_combout\,
	ena => \tone_cnt[3]~57_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tone_cnt(13));

-- Location: LCCOMB_X30_Y20_N12
\tone_cnt[14]~48\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tone_cnt[14]~48_combout\ = (tone_cnt(14) & (\tone_cnt[13]~47\ $ (GND))) # (!tone_cnt(14) & (!\tone_cnt[13]~47\ & VCC))
-- \tone_cnt[14]~49\ = CARRY((tone_cnt(14) & !\tone_cnt[13]~47\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tone_cnt(14),
	datad => VCC,
	cin => \tone_cnt[13]~47\,
	combout => \tone_cnt[14]~48_combout\,
	cout => \tone_cnt[14]~49\);

-- Location: FF_X30_Y20_N13
\tone_cnt[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \tone_cnt[14]~48_combout\,
	sclr => \tone_cnt[3]~55_combout\,
	ena => \tone_cnt[3]~57_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tone_cnt(14));

-- Location: LCCOMB_X30_Y20_N14
\tone_cnt[15]~50\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tone_cnt[15]~50_combout\ = (tone_cnt(15) & (!\tone_cnt[14]~49\)) # (!tone_cnt(15) & ((\tone_cnt[14]~49\) # (GND)))
-- \tone_cnt[15]~51\ = CARRY((!\tone_cnt[14]~49\) # (!tone_cnt(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => tone_cnt(15),
	datad => VCC,
	cin => \tone_cnt[14]~49\,
	combout => \tone_cnt[15]~50_combout\,
	cout => \tone_cnt[15]~51\);

-- Location: FF_X30_Y20_N15
\tone_cnt[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \tone_cnt[15]~50_combout\,
	sclr => \tone_cnt[3]~55_combout\,
	ena => \tone_cnt[3]~57_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tone_cnt(15));

-- Location: LCCOMB_X30_Y20_N16
\tone_cnt[16]~52\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tone_cnt[16]~52_combout\ = \tone_cnt[15]~51\ $ (!tone_cnt(16))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => tone_cnt(16),
	cin => \tone_cnt[15]~51\,
	combout => \tone_cnt[16]~52_combout\);

-- Location: FF_X30_Y20_N17
\tone_cnt[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \tone_cnt[16]~52_combout\,
	sclr => \tone_cnt[3]~55_combout\,
	ena => \tone_cnt[3]~57_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tone_cnt(16));

-- Location: LCCOMB_X31_Y22_N16
\LessThan27~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan27~1_cout\ = CARRY((\Add27~0_combout\ & !tone_cnt(0)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add27~0_combout\,
	datab => tone_cnt(0),
	datad => VCC,
	cout => \LessThan27~1_cout\);

-- Location: LCCOMB_X31_Y22_N18
\LessThan27~3\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan27~3_cout\ = CARRY((tone_cnt(1) & ((!\LessThan27~1_cout\) # (!\Add27~2_combout\))) # (!tone_cnt(1) & (!\Add27~2_combout\ & !\LessThan27~1_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tone_cnt(1),
	datab => \Add27~2_combout\,
	datad => VCC,
	cin => \LessThan27~1_cout\,
	cout => \LessThan27~3_cout\);

-- Location: LCCOMB_X31_Y22_N20
\LessThan27~5\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan27~5_cout\ = CARRY((tone_cnt(2) & (\Add27~4_combout\ & !\LessThan27~3_cout\)) # (!tone_cnt(2) & ((\Add27~4_combout\) # (!\LessThan27~3_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tone_cnt(2),
	datab => \Add27~4_combout\,
	datad => VCC,
	cin => \LessThan27~3_cout\,
	cout => \LessThan27~5_cout\);

-- Location: LCCOMB_X31_Y22_N22
\LessThan27~7\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan27~7_cout\ = CARRY((\Add27~6_combout\ & (tone_cnt(3) & !\LessThan27~5_cout\)) # (!\Add27~6_combout\ & ((tone_cnt(3)) # (!\LessThan27~5_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add27~6_combout\,
	datab => tone_cnt(3),
	datad => VCC,
	cin => \LessThan27~5_cout\,
	cout => \LessThan27~7_cout\);

-- Location: LCCOMB_X31_Y22_N24
\LessThan27~9\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan27~9_cout\ = CARRY((tone_cnt(4) & (\Add27~8_combout\ & !\LessThan27~7_cout\)) # (!tone_cnt(4) & ((\Add27~8_combout\) # (!\LessThan27~7_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tone_cnt(4),
	datab => \Add27~8_combout\,
	datad => VCC,
	cin => \LessThan27~7_cout\,
	cout => \LessThan27~9_cout\);

-- Location: LCCOMB_X31_Y22_N26
\LessThan27~11\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan27~11_cout\ = CARRY((tone_cnt(5) & ((!\LessThan27~9_cout\) # (!\Add27~10_combout\))) # (!tone_cnt(5) & (!\Add27~10_combout\ & !\LessThan27~9_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tone_cnt(5),
	datab => \Add27~10_combout\,
	datad => VCC,
	cin => \LessThan27~9_cout\,
	cout => \LessThan27~11_cout\);

-- Location: LCCOMB_X31_Y22_N28
\LessThan27~13\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan27~13_cout\ = CARRY((tone_cnt(6) & (\Add27~12_combout\ & !\LessThan27~11_cout\)) # (!tone_cnt(6) & ((\Add27~12_combout\) # (!\LessThan27~11_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tone_cnt(6),
	datab => \Add27~12_combout\,
	datad => VCC,
	cin => \LessThan27~11_cout\,
	cout => \LessThan27~13_cout\);

-- Location: LCCOMB_X31_Y22_N30
\LessThan27~15\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan27~15_cout\ = CARRY((tone_cnt(7) & ((!\LessThan27~13_cout\) # (!\Add27~14_combout\))) # (!tone_cnt(7) & (!\Add27~14_combout\ & !\LessThan27~13_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tone_cnt(7),
	datab => \Add27~14_combout\,
	datad => VCC,
	cin => \LessThan27~13_cout\,
	cout => \LessThan27~15_cout\);

-- Location: LCCOMB_X31_Y21_N0
\LessThan27~17\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan27~17_cout\ = CARRY((tone_cnt(8) & (\Add27~16_combout\ & !\LessThan27~15_cout\)) # (!tone_cnt(8) & ((\Add27~16_combout\) # (!\LessThan27~15_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tone_cnt(8),
	datab => \Add27~16_combout\,
	datad => VCC,
	cin => \LessThan27~15_cout\,
	cout => \LessThan27~17_cout\);

-- Location: LCCOMB_X31_Y21_N2
\LessThan27~19\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan27~19_cout\ = CARRY((tone_cnt(9) & ((!\LessThan27~17_cout\) # (!\Add27~18_combout\))) # (!tone_cnt(9) & (!\Add27~18_combout\ & !\LessThan27~17_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tone_cnt(9),
	datab => \Add27~18_combout\,
	datad => VCC,
	cin => \LessThan27~17_cout\,
	cout => \LessThan27~19_cout\);

-- Location: LCCOMB_X31_Y21_N4
\LessThan27~21\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan27~21_cout\ = CARRY((\Add27~20_combout\ & ((!\LessThan27~19_cout\) # (!tone_cnt(10)))) # (!\Add27~20_combout\ & (!tone_cnt(10) & !\LessThan27~19_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add27~20_combout\,
	datab => tone_cnt(10),
	datad => VCC,
	cin => \LessThan27~19_cout\,
	cout => \LessThan27~21_cout\);

-- Location: LCCOMB_X31_Y21_N6
\LessThan27~23\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan27~23_cout\ = CARRY((\Add27~22_combout\ & (tone_cnt(11) & !\LessThan27~21_cout\)) # (!\Add27~22_combout\ & ((tone_cnt(11)) # (!\LessThan27~21_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add27~22_combout\,
	datab => tone_cnt(11),
	datad => VCC,
	cin => \LessThan27~21_cout\,
	cout => \LessThan27~23_cout\);

-- Location: LCCOMB_X31_Y21_N8
\LessThan27~25\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan27~25_cout\ = CARRY((\Add27~24_combout\ & ((!\LessThan27~23_cout\) # (!tone_cnt(12)))) # (!\Add27~24_combout\ & (!tone_cnt(12) & !\LessThan27~23_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \Add27~24_combout\,
	datab => tone_cnt(12),
	datad => VCC,
	cin => \LessThan27~23_cout\,
	cout => \LessThan27~25_cout\);

-- Location: LCCOMB_X31_Y21_N10
\LessThan27~27\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan27~27_cout\ = CARRY((tone_cnt(13) & ((!\LessThan27~25_cout\) # (!\Add27~26_combout\))) # (!tone_cnt(13) & (!\Add27~26_combout\ & !\LessThan27~25_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tone_cnt(13),
	datab => \Add27~26_combout\,
	datad => VCC,
	cin => \LessThan27~25_cout\,
	cout => \LessThan27~27_cout\);

-- Location: LCCOMB_X31_Y21_N12
\LessThan27~29\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan27~29_cout\ = CARRY((tone_cnt(14) & (\Add27~28_combout\ & !\LessThan27~27_cout\)) # (!tone_cnt(14) & ((\Add27~28_combout\) # (!\LessThan27~27_cout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001001101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tone_cnt(14),
	datab => \Add27~28_combout\,
	datad => VCC,
	cin => \LessThan27~27_cout\,
	cout => \LessThan27~29_cout\);

-- Location: LCCOMB_X31_Y21_N14
\LessThan27~31\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan27~31_cout\ = CARRY((tone_cnt(15) & ((!\LessThan27~29_cout\) # (!\Add27~30_combout\))) # (!tone_cnt(15) & (!\Add27~30_combout\ & !\LessThan27~29_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tone_cnt(15),
	datab => \Add27~30_combout\,
	datad => VCC,
	cin => \LessThan27~29_cout\,
	cout => \LessThan27~31_cout\);

-- Location: LCCOMB_X31_Y21_N16
\LessThan27~32\ : cycloneiv_lcell_comb
-- Equation(s):
-- \LessThan27~32_combout\ = (tone_cnt(16) & (!\LessThan27~31_cout\ & \Add27~32_combout\)) # (!tone_cnt(16) & ((\Add27~32_combout\) # (!\LessThan27~31_cout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111100000101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => tone_cnt(16),
	datad => \Add27~32_combout\,
	cin => \LessThan27~31_cout\,
	combout => \LessThan27~32_combout\);

-- Location: LCCOMB_X34_Y21_N10
\tone_wave~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tone_wave~0_combout\ = \tone_wave~q\ $ (((\snd_mode.SND_OFF~q\ & ((!\LessThan27~32_combout\) # (!\Add27~34_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100011001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \snd_mode.SND_OFF~q\,
	datab => \tone_wave~q\,
	datac => \Add27~34_combout\,
	datad => \LessThan27~32_combout\,
	combout => \tone_wave~0_combout\);

-- Location: LCCOMB_X34_Y21_N28
\tone_wave~1\ : cycloneiv_lcell_comb
-- Equation(s):
-- \tone_wave~1_combout\ = (\tone_cnt[3]~19_combout\ & \tone_wave~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tone_cnt[3]~19_combout\,
	datad => \tone_wave~0_combout\,
	combout => \tone_wave~1_combout\);

-- Location: FF_X34_Y21_N29
tone_wave : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_50m~inputclkctrl_outclk\,
	d => \tone_wave~1_combout\,
	asdata => \~GND~combout\,
	sclr => \ALT_INV_rst_n~input_o\,
	sload => \finish_event~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \tone_wave~q\);

-- Location: LCCOMB_X34_Y21_N24
\buzzer_n~0\ : cycloneiv_lcell_comb
-- Equation(s):
-- \buzzer_n~0_combout\ = (\tone_wave~q\) # (!\snd_mode.SND_OFF~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \tone_wave~q\,
	datad => \snd_mode.SND_OFF~q\,
	combout => \buzzer_n~0_combout\);

ww_led_n(0) <= \led_n[0]~output_o\;

ww_led_n(1) <= \led_n[1]~output_o\;

ww_led_n(2) <= \led_n[2]~output_o\;

ww_led_n(3) <= \led_n[3]~output_o\;

ww_dig_n(0) <= \dig_n[0]~output_o\;

ww_dig_n(1) <= \dig_n[1]~output_o\;

ww_dig_n(2) <= \dig_n[2]~output_o\;

ww_dig_n(3) <= \dig_n[3]~output_o\;

ww_seg_n(0) <= \seg_n[0]~output_o\;

ww_seg_n(1) <= \seg_n[1]~output_o\;

ww_seg_n(2) <= \seg_n[2]~output_o\;

ww_seg_n(3) <= \seg_n[3]~output_o\;

ww_seg_n(4) <= \seg_n[4]~output_o\;

ww_seg_n(5) <= \seg_n[5]~output_o\;

ww_seg_n(6) <= \seg_n[6]~output_o\;

ww_seg_n(7) <= \seg_n[7]~output_o\;

ww_buzzer_n <= \buzzer_n~output_o\;
END structure;


