module dvi_top(
        Clk,        //50MHZ 时钟
        Rst_n,
        VGA_RGB,    //TFT 数据输出
        VGA_HS,     //TFT 行同步信号
        VGA_VS,     //TFT 场同步信号
        VGA_BLK,    //VGA 场消隐信号
        VGA_CLK     //VGA DAC输出时钟
    );

    input Clk;
    input Rst_n;
    output [7:0]VGA_RGB;
    output VGA_HS;
    output VGA_VS;
    output VGA_BLK;     //VGA 场消隐信号
    output VGA_CLK;     //VGA DAC输出时钟

    wire [7:0]disp_data;
    wire [10:0]hcount;
    wire [10:0]vcount;

    parameter DISP_WIDTH  = 800; 
    parameter DISP_HEIGHT = 600;

    VGA_Ctrl VGA_Ctrl(
                    .Clk(Clk),           //系统输入时钟25MHZ
                    .Rst_n(Rst_n),
                    .data_in(disp_data),    //待显示数据
                    .hcount(hcount),        //VGA行扫描计数器
                    .vcount(vcount),        //VGA场扫描计数器
                    .VGA_RGB(VGA_RGB),      //VGA数据输出
                    .VGA_HS(VGA_HS),        //VGA行同步信号
                    .VGA_VS(VGA_VS),        //VGA场同步信号
                    .VGA_BLK(VGA_BLK),      //VGA 场消隐信号
                    .VGA_CLK(VGA_CLK)       //VGA DAC输出时钟
                );

    colour_bar_dat_gen #( 
        .DISP_WIDTH(DISP_WIDTH), 
        .DISP_HEIGHT(DISP_HEIGHT) 
    )colour_bar_dat_gen ( 
    .reset_n(Rst_n), 
    .disp_data_req(1'b1), 
    .visible_hcount(hcount), 
    .visible_vcount(vcount), 
    .disp_data(disp_data) 
    ); 

endmodule //color_bar_dat_gen
