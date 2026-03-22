# 运行tcl脚本

在vivado tcl控制器下使用命令

```tcl  
cd ${path\_to\_la32\_soc\_ciciec}/fpga  
source ./create\_project.tcl # 2019.2版本
```

# 添加的功能接口

1. ip/dvi/\*

# 注意以下更改，可能引发问题

## create\_project\_2022\_2.tcl

加入新的文件夹 `PLL\_2022\_2`
使用 `PLL\_2022\_2`下的.xci文件，这相当于将两个版本的pll ip分开进行操作

## PLL\_2022\_2/clk\_pll.xci

* 原有 `clk\_pll.xci` 中路径定义存在潜在问题

```clk\_pll.xci
  "SHAREDDIR": \[ { "value": "../../../fpga/project/ipgen/clk\_pll" } ]
  ```

  1. 按照 `clk\_pll.xci` 的 `gen\_directory` 和 `OUTPUTDIR` 定义的路径，vivado将在 `${path\_to\_your\_project}/ipgen/clk\_pll` 下建立ip相关文件。
  2. `clk\_pll.xci` 文件中指定了 `SHAREDDIR` 为 `../../../fpga/project/ipgen/clk\_pll`, 本意为在 `\*.tcl` 脚本创建的 project 文件夹下指定位置继续进行  Generate Output Products 操作，但由于前述定义路径，现在的vivado识别ip所在的路径为 `${path\_to\_your\_project}/ipgen/clk\_pll`，又因为 `SHAREDDIR` 被指定为 `../../../fpga/project/ipgen/clk\_pll`,最终若干依赖文件(`\*.vh`)在 `${path\_to\_la32\_soc\_ciciec}/fpga/fpga/project/ipgen/clk\_pll` 路径下生成。

* 上述问题不会导致工程的失败，但令人感到不整洁，通过将 `clk\_pll.xci` 文件中

```clk\_pll.xci
  "SHAREDDIR": \[ { "value": "../../../fpga/project/ipgen/clk\_pll" } ]
  ```

  更改为

  ```clk\_pll.xci
    "SHAREDDIR": \[ { "value": "../../../../fpga/project/ipgen/clk\_pll" } ]
    ```

  或改为

  ```clk\_pll.xci
    "SHAREDDIR": \[ { "value": "./" } ]
    ```

  可以解决上述问题

  ## PLL\_2019\_2/\*

  更改了clk\_pll.xci产生的时钟

1. 添加输出 40MHz 的 vga\_clk

   ## create\_project.tcl

   将

   ```tcl
   add\_files -norecurse -scan\_for\_includes ../rtl/ip/PLL\_2019\_2/clk\_pll.xci
   ```  

   改为

   ```tcl
   import\_files -norecurse ../rtl/ip/PLL\_2019\_2/clk\_pll.xci
   ```  

   解决pll IP生成文件在/rtl/ip/PLL\_2019\_2文件夹下，创建工程时不会自动清理导致新工程综合错误

   ## Bitstream

   soc\_top.bit是之前完成的中断soc(无VGA)
   soc\_top\_1.bit 是无时序优化的soc, VGA外设地址为1f330000
   soc\_top\_good.bit 是时序优化后的soc, VGA外设地址为1f320000

   ## 转换RGB332

   使用python文件, 将需要转换的图片放在该目录下, 生成FPGA用的rgb332\_changed.bin和还原图片rgb332\_retored.jpg, 使用时注意将python文件中的图片名字改为需要转换的图片名字

