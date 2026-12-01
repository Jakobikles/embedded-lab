create_debug_core u_ila_0 ila
set_property ALL_PROBE_SAME_MU true [get_debug_cores u_ila_0]
set_property ALL_PROBE_SAME_MU_CNT 4 [get_debug_cores u_ila_0]
set_property C_ADV_TRIGGER true [get_debug_cores u_ila_0]
set_property C_DATA_DEPTH 4096 [get_debug_cores u_ila_0]
set_property C_EN_STRG_QUAL true [get_debug_cores u_ila_0]
set_property C_INPUT_PIPE_STAGES 0 [get_debug_cores u_ila_0]
set_property C_TRIGIN_EN false [get_debug_cores u_ila_0]
set_property C_TRIGOUT_EN false [get_debug_cores u_ila_0]
set_property port_width 1 [get_debug_ports u_ila_0/clk]
connect_debug_port u_ila_0/clk [get_nets [list clk_wiz/inst/clk_out1]]
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe0]
set_property port_width 32 [get_debug_ports u_ila_0/probe0]
connect_debug_port u_ila_0/probe0 [get_nets [list {u_mc_pi/x_sq[0]} {u_mc_pi/x_sq[1]} {u_mc_pi/x_sq[2]} {u_mc_pi/x_sq[3]} {u_mc_pi/x_sq[4]} {u_mc_pi/x_sq[5]} {u_mc_pi/x_sq[6]} {u_mc_pi/x_sq[7]} {u_mc_pi/x_sq[8]} {u_mc_pi/x_sq[9]} {u_mc_pi/x_sq[10]} {u_mc_pi/x_sq[11]} {u_mc_pi/x_sq[12]} {u_mc_pi/x_sq[13]} {u_mc_pi/x_sq[14]} {u_mc_pi/x_sq[15]} {u_mc_pi/x_sq[16]} {u_mc_pi/x_sq[17]} {u_mc_pi/x_sq[18]} {u_mc_pi/x_sq[19]} {u_mc_pi/x_sq[20]} {u_mc_pi/x_sq[21]} {u_mc_pi/x_sq[22]} {u_mc_pi/x_sq[23]} {u_mc_pi/x_sq[24]} {u_mc_pi/x_sq[25]} {u_mc_pi/x_sq[26]} {u_mc_pi/x_sq[27]} {u_mc_pi/x_sq[28]} {u_mc_pi/x_sq[29]} {u_mc_pi/x_sq[30]} {u_mc_pi/x_sq[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe1]
set_property port_width 16 [get_debug_ports u_ila_0/probe1]
connect_debug_port u_ila_0/probe1 [get_nets [list {u_mc_pi/y[0]} {u_mc_pi/y[1]} {u_mc_pi/y[2]} {u_mc_pi/y[3]} {u_mc_pi/y[4]} {u_mc_pi/y[5]} {u_mc_pi/y[6]} {u_mc_pi/y[7]} {u_mc_pi/y[8]} {u_mc_pi/y[9]} {u_mc_pi/y[10]} {u_mc_pi/y[11]} {u_mc_pi/y[12]} {u_mc_pi/y[13]} {u_mc_pi/y[14]} {u_mc_pi/y[15]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe2]
set_property port_width 32 [get_debug_ports u_ila_0/probe2]
connect_debug_port u_ila_0/probe2 [get_nets [list {u_rng/trng_word[0]} {u_rng/trng_word[1]} {u_rng/trng_word[2]} {u_rng/trng_word[3]} {u_rng/trng_word[4]} {u_rng/trng_word[5]} {u_rng/trng_word[6]} {u_rng/trng_word[7]} {u_rng/trng_word[8]} {u_rng/trng_word[9]} {u_rng/trng_word[10]} {u_rng/trng_word[11]} {u_rng/trng_word[12]} {u_rng/trng_word[13]} {u_rng/trng_word[14]} {u_rng/trng_word[15]} {u_rng/trng_word[16]} {u_rng/trng_word[17]} {u_rng/trng_word[18]} {u_rng/trng_word[19]} {u_rng/trng_word[20]} {u_rng/trng_word[21]} {u_rng/trng_word[22]} {u_rng/trng_word[23]} {u_rng/trng_word[24]} {u_rng/trng_word[25]} {u_rng/trng_word[26]} {u_rng/trng_word[27]} {u_rng/trng_word[28]} {u_rng/trng_word[29]} {u_rng/trng_word[30]} {u_rng/trng_word[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe3]
set_property port_width 32 [get_debug_ports u_ila_0/probe3]
connect_debug_port u_ila_0/probe3 [get_nets [list {u_rng/lfsr_word[0]} {u_rng/lfsr_word[1]} {u_rng/lfsr_word[2]} {u_rng/lfsr_word[3]} {u_rng/lfsr_word[4]} {u_rng/lfsr_word[5]} {u_rng/lfsr_word[6]} {u_rng/lfsr_word[7]} {u_rng/lfsr_word[8]} {u_rng/lfsr_word[9]} {u_rng/lfsr_word[10]} {u_rng/lfsr_word[11]} {u_rng/lfsr_word[12]} {u_rng/lfsr_word[13]} {u_rng/lfsr_word[14]} {u_rng/lfsr_word[15]} {u_rng/lfsr_word[16]} {u_rng/lfsr_word[17]} {u_rng/lfsr_word[18]} {u_rng/lfsr_word[19]} {u_rng/lfsr_word[20]} {u_rng/lfsr_word[21]} {u_rng/lfsr_word[22]} {u_rng/lfsr_word[23]} {u_rng/lfsr_word[24]} {u_rng/lfsr_word[25]} {u_rng/lfsr_word[26]} {u_rng/lfsr_word[27]} {u_rng/lfsr_word[28]} {u_rng/lfsr_word[29]} {u_rng/lfsr_word[30]} {u_rng/lfsr_word[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe4]
set_property port_width 32 [get_debug_ports u_ila_0/probe4]
connect_debug_port u_ila_0/probe4 [get_nets [list {word[0]} {word[1]} {word[2]} {word[3]} {word[4]} {word[5]} {word[6]} {word[7]} {word[8]} {word[9]} {word[10]} {word[11]} {word[12]} {word[13]} {word[14]} {word[15]} {word[16]} {word[17]} {word[18]} {word[19]} {word[20]} {word[21]} {word[22]} {word[23]} {word[24]} {word[25]} {word[26]} {word[27]} {word[28]} {word[29]} {word[30]} {word[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe5]
set_property port_width 32 [get_debug_ports u_ila_0/probe5]
connect_debug_port u_ila_0/probe5 [get_nets [list {trip_cnt[0]} {trip_cnt[1]} {trip_cnt[2]} {trip_cnt[3]} {trip_cnt[4]} {trip_cnt[5]} {trip_cnt[6]} {trip_cnt[7]} {trip_cnt[8]} {trip_cnt[9]} {trip_cnt[10]} {trip_cnt[11]} {trip_cnt[12]} {trip_cnt[13]} {trip_cnt[14]} {trip_cnt[15]} {trip_cnt[16]} {trip_cnt[17]} {trip_cnt[18]} {trip_cnt[19]} {trip_cnt[20]} {trip_cnt[21]} {trip_cnt[22]} {trip_cnt[23]} {trip_cnt[24]} {trip_cnt[25]} {trip_cnt[26]} {trip_cnt[27]} {trip_cnt[28]} {trip_cnt[29]} {trip_cnt[30]} {trip_cnt[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe6]
set_property port_width 32 [get_debug_ports u_ila_0/probe6]
connect_debug_port u_ila_0/probe6 [get_nets [list {trials[0]} {trials[1]} {trials[2]} {trials[3]} {trials[4]} {trials[5]} {trials[6]} {trials[7]} {trials[8]} {trials[9]} {trials[10]} {trials[11]} {trials[12]} {trials[13]} {trials[14]} {trials[15]} {trials[16]} {trials[17]} {trials[18]} {trials[19]} {trials[20]} {trials[21]} {trials[22]} {trials[23]} {trials[24]} {trials[25]} {trials[26]} {trials[27]} {trials[28]} {trials[29]} {trials[30]} {trials[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe7]
set_property port_width 32 [get_debug_ports u_ila_0/probe7]
connect_debug_port u_ila_0/probe7 [get_nets [list {over[0]} {over[1]} {over[2]} {over[3]} {over[4]} {over[5]} {over[6]} {over[7]} {over[8]} {over[9]} {over[10]} {over[11]} {over[12]} {over[13]} {over[14]} {over[15]} {over[16]} {over[17]} {over[18]} {over[19]} {over[20]} {over[21]} {over[22]} {over[23]} {over[24]} {over[25]} {over[26]} {over[27]} {over[28]} {over[29]} {over[30]} {over[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe8]
set_property port_width 32 [get_debug_ports u_ila_0/probe8]
connect_debug_port u_ila_0/probe8 [get_nets [list {u_mc_pi/y_sq[0]} {u_mc_pi/y_sq[1]} {u_mc_pi/y_sq[2]} {u_mc_pi/y_sq[3]} {u_mc_pi/y_sq[4]} {u_mc_pi/y_sq[5]} {u_mc_pi/y_sq[6]} {u_mc_pi/y_sq[7]} {u_mc_pi/y_sq[8]} {u_mc_pi/y_sq[9]} {u_mc_pi/y_sq[10]} {u_mc_pi/y_sq[11]} {u_mc_pi/y_sq[12]} {u_mc_pi/y_sq[13]} {u_mc_pi/y_sq[14]} {u_mc_pi/y_sq[15]} {u_mc_pi/y_sq[16]} {u_mc_pi/y_sq[17]} {u_mc_pi/y_sq[18]} {u_mc_pi/y_sq[19]} {u_mc_pi/y_sq[20]} {u_mc_pi/y_sq[21]} {u_mc_pi/y_sq[22]} {u_mc_pi/y_sq[23]} {u_mc_pi/y_sq[24]} {u_mc_pi/y_sq[25]} {u_mc_pi/y_sq[26]} {u_mc_pi/y_sq[27]} {u_mc_pi/y_sq[28]} {u_mc_pi/y_sq[29]} {u_mc_pi/y_sq[30]} {u_mc_pi/y_sq[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe9]
set_property port_width 16 [get_debug_ports u_ila_0/probe9]
connect_debug_port u_ila_0/probe9 [get_nets [list {u_mc_pi/x[0]} {u_mc_pi/x[1]} {u_mc_pi/x[2]} {u_mc_pi/x[3]} {u_mc_pi/x[4]} {u_mc_pi/x[5]} {u_mc_pi/x[6]} {u_mc_pi/x[7]} {u_mc_pi/x[8]} {u_mc_pi/x[9]} {u_mc_pi/x[10]} {u_mc_pi/x[11]} {u_mc_pi/x[12]} {u_mc_pi/x[13]} {u_mc_pi/x[14]} {u_mc_pi/x[15]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe10]
set_property port_width 33 [get_debug_ports u_ila_0/probe10]
connect_debug_port u_ila_0/probe10 [get_nets [list {u_mc_pi/sum[0]} {u_mc_pi/sum[1]} {u_mc_pi/sum[2]} {u_mc_pi/sum[3]} {u_mc_pi/sum[4]} {u_mc_pi/sum[5]} {u_mc_pi/sum[6]} {u_mc_pi/sum[7]} {u_mc_pi/sum[8]} {u_mc_pi/sum[9]} {u_mc_pi/sum[10]} {u_mc_pi/sum[11]} {u_mc_pi/sum[12]} {u_mc_pi/sum[13]} {u_mc_pi/sum[14]} {u_mc_pi/sum[15]} {u_mc_pi/sum[16]} {u_mc_pi/sum[17]} {u_mc_pi/sum[18]} {u_mc_pi/sum[19]} {u_mc_pi/sum[20]} {u_mc_pi/sum[21]} {u_mc_pi/sum[22]} {u_mc_pi/sum[23]} {u_mc_pi/sum[24]} {u_mc_pi/sum[25]} {u_mc_pi/sum[26]} {u_mc_pi/sum[27]} {u_mc_pi/sum[28]} {u_mc_pi/sum[29]} {u_mc_pi/sum[30]} {u_mc_pi/sum[31]} {u_mc_pi/sum[32]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe11]
set_property port_width 1 [get_debug_ports u_ila_0/probe11]
connect_debug_port u_ila_0/probe11 [get_nets [list u_mc_pi/b1]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe12]
set_property port_width 1 [get_debug_ports u_ila_0/probe12]
connect_debug_port u_ila_0/probe12 [get_nets [list u_mc_pi/b2]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe13]
set_property port_width 1 [get_debug_ports u_ila_0/probe13]
connect_debug_port u_ila_0/probe13 [get_nets [list u_mc_pi/b3]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe14]
set_property port_width 1 [get_debug_ports u_ila_0/probe14]
connect_debug_port u_ila_0/probe14 [get_nets [list u_rng/validity]]
set_property C_CLK_INPUT_FREQ_HZ 300000000 [get_debug_cores dbg_hub]
set_property C_ENABLE_CLK_DIVIDER false [get_debug_cores dbg_hub]
set_property C_USER_SCAN_CHAIN 1 [get_debug_cores dbg_hub]
connect_debug_port dbg_hub/clk [get_nets clk_50]
