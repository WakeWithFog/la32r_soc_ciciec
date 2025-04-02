synth_design -top soc_top

opt_design

place_design

route_design

set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design]

write_debug_probes -force soc_top.ltx

write_bitstream -force -bin_file soc_top.bit
