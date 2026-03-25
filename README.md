# 第九届集创赛龙芯中科杯前端代码  

## 项目简介  
基于赛题方初赛发布包进行开发，通过总线扩展添加了vga显示，并基于握手协议加入以下图像处理功能模块
- 灰度转换
- 中值滤波
- 均值滤波
- 高斯滤波
- sobel边缘检测

## 运行tcl脚本

在vivado tcl控制器下使用命令  

```tcl
cd ${path_to_la32_soc_ciciec}/fpga  
source ./create_project.tcl # 2019.2版本
```

## 添加的功能接口

1. ip/dvi/*  

## 注意以下更改，可能引发问题  

### create_project_2022_2.tcl  

加入新的文件夹 `PLL_2022_2`  
使用 `PLL_2022_2`下的.xci文件，这相当于将两个版本的pll ip分开进行操作  

### PLL_2022_2/clk_pll.xci  

+ 原有 `clk_pll.xci` 中路径定义存在潜在问题  

  ```clk_pll.xci
  "SHAREDDIR": [ { "value": "../../../fpga/project/ipgen/clk_pll" } ]
  ```

  1. 按照 `clk_pll.xci` 的 `gen_directory` 和 `OUTPUTDIR` 定义的路径，vivado将在 `${path_to_your_project}/ipgen/clk_pll` 下建立ip相关文件。  
  2. `clk_pll.xci` 文件中指定了 `SHAREDDIR` 为 `../../../fpga/project/ipgen/clk_pll`, 本意为在 `*.tcl` 脚本创建的 project 文件夹下指定位置继续进行  Generate Output Products 操作，但由于前述定义路径，现在的vivado识别ip所在的路径为 `${path_to_your_project}/ipgen/clk_pll`，又因为 `SHAREDDIR` 被指定为 `../../../fpga/project/ipgen/clk_pll`,最终若干依赖文件(`*.vh`)在 `${path_to_la32_soc_ciciec}/fpga/fpga/project/ipgen/clk_pll` 路径下生成。  
+ 上述问题不会导致工程的失败，但令人感到不整洁，通过将 `clk_pll.xci` 文件中  

  ```clk_pll.xci
  "SHAREDDIR": [ { "value": "../../../fpga/project/ipgen/clk_pll" } ]
  ```

  更改为  

  ```clk_pll.xci
  "SHAREDDIR": [ { "value": "../../../../fpga/project/ipgen/clk_pll" } ]
  ```

  或改为  

  ```clk_pll.xci
  "SHAREDDIR": [ { "value": "./" } ]
  ```

  可以解决上述问题  

### PLL_2019_2/*  

更改了clk_pll.xci产生的时钟  

1. 添加输出 40MHz 的 vga_clk  

### create_project.tcl  
将  
```tcl
add_files -norecurse -scan_for_includes ../rtl/ip/PLL_2019_2/clk_pll.xci
```  
改为  
```tcl
import_files -norecurse ../rtl/ip/PLL_2019_2/clk_pll.xci
```  
解决pll IP生成文件在/rtl/ip/PLL_2019_2文件夹下，创建工程时不会自动清理导致新工程综合错误  

## Bitstream  
soc_top.bit是之前完成的中断soc(无VGA)  
soc_top_1.bit 是无时序优化的soc, VGA外设地址为1f330000  
soc_top_good.bit 是时序优化后的soc, VGA外设地址为1f320000  

## 转换RGB332  
使用python文件, 将需要转换的图片放在该目录下, 生成FPGA用的rgb332_changed.bin和还原图片rgb332_retored.jpg, 使用时注意将python文件中的图片名字改为需要转换的图片名字  

## 参考
- [小梅哥zynq开发资料](https://fpga.cn/forum.php?mod=viewthread&tid=28719)

## 声明
本项目为团队参赛作品的备份记录，仅供学习参考。开发过程中参考了部分开源代码及网络资源，在此对原作者表示感谢。如相关内容涉及版权问题，请及时联系，我将在收到通知后的第一时间内进行删除。