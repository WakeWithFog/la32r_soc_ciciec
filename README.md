# 运行tcl脚本  
在vivado tcl控制器下使用命令  
```tcl
cd ${path_to_la32_soc_ciciec}/fpga  
source ./create_project_2022_2.tcl # 2022.2版本直接用这个就行
```

# 值得注意的更改
## create_project_2022_2.tcl  
1. 加入新的文件夹`PLL_2022_2`  
使用`PLL_2022_2`下的.xci文件，这相当于将两个版本的pll ip分开进行操作  
2. 更改导入ip的命令  
+ 原有脚本中 `add_files -norecurse -scan_for_includes ../rtl/ip/PLL_2019_2/clk_pll.xci` 命令存在潜在问题  
    + 由于vivado检测到路径移动(暂不清楚检测原理)，vivado会在项目默认路径 `${path_to_your_project}/ipgen/clk_pll` 下重建ip文件。
    + *.xci 文件中指定了生成路径为 `../../../fpga/project/ipgen/clk_pll`, 本意为在 *.tcl 脚本创建的 project 文件夹下指定位置继续进行  Generate Output Products 操作，但由于前述重建ip问题，现在的路径为 `${path_to_la32_soc_ciciec}/fpga/fpga//project/ipgen/clk_pll`。  
+ 上述问题不会导致工程的失败，但令人感到不整洁，通过将命令 `add_files -norecurse -scan_for_includes ../rtl/ip/PLL_2019_2/clk_pll.xci`更改为 `import_ip ../rtl/ip/PLL_2022_2/clk_pll.xci` 解决了上述问题