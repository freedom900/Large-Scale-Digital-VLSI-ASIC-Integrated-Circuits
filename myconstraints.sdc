create_clock -name clk -period 5 -waveform {0 2.5} [get_ports clk]

set_clock_latency 0.25 clk

set_clock_uncertainty -setup 0.015 [get_clocks clk]

set_clock_uncertainty -hold 0.01 [get_clocks clk]

set_clock_transition 0.05 clk

set_output_delay -add_delay 0.75 -max -clock clk [all_outputs]

set_output_delay -add_delay 0.25 -min -clock clk [all_outputs]

set_load 0.4 -max [all_outputs]

set_load 0.05 -min [all_outputs]

set_input_delay -add_delay 0.75 -max -clock clk [all_inputs]

set_input_delay -add_delay 0.25 -min -clock clk [all_inputs]

set_driving_cell -lib_cell BUFX4 -max [all_inputs]

set_driving_cell -lib_cell BUFX8 -min [all_inputs]
