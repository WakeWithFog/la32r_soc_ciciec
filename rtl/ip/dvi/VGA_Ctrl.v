module VGA_Ctrl(
        Clk, //系统输入时钟
        Rst_n,  //复位输入，低电平复位
        data_in,//待显示数据
        hcount, //VGA 行扫描计数器
        vcount, //VGA 场扫描计数器
        VGA_RGB,//VGA 数据输出
        VGA_HS, //VGA 行同步信号
        VGA_VS, //VGA 场同步信号
        VGA_BLK,//VGA 场消隐信号
        VGA_CLK //VGA 输出时钟
    );

    //----------------模块输入端口----------------
    input  Clk;//系统输入时钟
    input  Rst_n;
    input  [7:0]data_in;//待显示数据

    //----------------模块输出端口----------------
    output [10:0]hcount;
    output [10:0]vcount;
    output [7:0]VGA_RGB;  //VGA 数据输出
    output VGA_HS;           //VGA行同步信号
    output VGA_VS;           //VGA场同步信号
    output VGA_BLK;     //VGA 场消隐信号
    output VGA_CLK;     //VGA DAC输出时钟

    //将VGA控制器时钟信号取反输出，作为DAC数据锁存信号
    assign VGA_CLK = ~Clk;

    //----------------内部寄存器定义----------------
    reg [10:0] hcount_r;     //VGA行扫描计数器
    reg [10:0] vcount_r;     //VGA场扫描计数器
    
    //----------------内部连线定义----------------
    wire hcount_ov;
    wire vcount_ov;
    wire dat_act;//有效显示区标定

    //VGA行、场扫描时序参数表
    parameter VGA_HS_end=11'd127,
              hdat_begin=11'd215,
              hdat_end=11'd1015,
              hpixel_end=11'd1055,
              VGA_VS_end=11'd3,
              vdat_begin=11'd26,
              vdat_end=11'd626,
              vline_end=11'd627;

    assign hcount=dat_act?(hcount_r-hdat_begin):11'd0;
    assign vcount=dat_act?(vcount_r-vdat_begin):11'd0;

    //**********************VGA驱动部分**********************
    //行扫描
    always@(posedge Clk or negedge Rst_n)
        if(!Rst_n)
            hcount_r<=11'd0;
        else if(hcount_ov)
            hcount_r<=11'd0;
        else
            hcount_r<=hcount_r+11'd1;

    assign hcount_ov=(hcount_r==hpixel_end);

    //场扫描
    always@(posedge Clk or negedge Rst_n)
        if(!Rst_n)
            vcount_r<=11'd0;
        else if(hcount_ov) begin
            if(vcount_ov)
                vcount_r<=11'd0;
            else
                vcount_r<=vcount_r+11'd1;
        end
        else
            vcount_r<=vcount_r;
    assign  vcount_ov=(vcount_r==vline_end);
    //数据、同步信号输出
    assign dat_act=((hcount_r>=hdat_begin)&&(hcount_r<hdat_end))
           &&((vcount_r>=vdat_begin)&&(vcount_r<vdat_end));
    assign VGA_BLK = dat_act;
    assign VGA_HS=(hcount_r>VGA_HS_end);
    assign VGA_VS=(vcount_r>VGA_VS_end);
    assign VGA_RGB=(dat_act)?data_in:8'b000_000_00;
endmodule
