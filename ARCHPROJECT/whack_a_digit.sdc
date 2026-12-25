# 50 MHz system clock (20 ns period)
create_clock -name clk_50m -period 20.000 [get_ports {clk_50m}]
derive_clock_uncertainty

# Asynchronous external inputs (buttons and reset) and slow human-scale outputs
set_false_path -from [get_ports {rst_n btn_n[*]}]
set_false_path -to [get_ports {led_n[*] dig_n[*] seg_n[*] buzzer_n}]
