# synth_design -top soc_top
# opt_design
# place_design
# route_design
# set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design]
# write_debug_probes -force soc_top.ltx
# write_bitstream -force -bin_file soc_top.bit

# SET PROJECT NAME
# set  project_name Loongson_Soc
# set  project_path ./project
# set project_part xc7a200tfbg676-1
# set outputDir /builds/ciciec-034/la32r_soc_ciciec/fpga/out

# # 5. 综合配置与执行
# set_property strategy Flow_AreaOptimized_high [get_runs synth_1]
# launch_runs synth_1 -jobs 16
# wait_on_run synth_1

# # 6. 实现（布局布线）配置
# set_property strategy Performance_Explore [get_runs impl_1]
# launch_runs impl_1 -jobs 16
# wait_on_run impl_1

# # 7. 生成Bit文件
# open_run impl_1
# # write_bitstream -force "$outputDir/${project_name}.bit"
# write_bitstream -jobs 16

# 8. 生成资源利用率报告
# report_utilization -hierarchical -file "$outputDir/utilization.rpt"

# # 9. 生成时序报告
# report_timing_summary -delay_type max -max_paths 10 -input_pins -file "$outputDir/timing_summary.rpt"
# report_timing -from [get_clocks] -to [get_clocks] -file "$outputDir/timing_details.rpt"


launch_runs impl_1 -to_step write_bitstream -jobs 16