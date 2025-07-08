`timescale 1ns/1ns
/*
数据按照32位写的，相当于每次读写4个像素
从低8位开始建立索引

input clk,
input reset_n,
input en,       //高电平脉冲启用模块
output reg busy_n,    //低电平忙，高电平空闲，上升沿可视为结束信号

//读
output reg r_valid, //为高表示需要读取数据
input r_ready,      //为高表示数据已经准备好
output r_done,      //为高表示数据已经接收
output reg [16:0] src_index,
input [31:0] src_data,

//写
output reg w_valid,
input w_ready,
output w_done,
output reg [16:0] dst_index,
output [31:0] dst_data
*/

/*--------------module rgb332_gray----------------*/
module rgb332_gray #(
    parameter PROC_METHOD = "FORMULA",
    //"AVERAGE" :求平均法
    //"FORMULA" :直接公式法
    parameter PIXEL_COUNT = 17'd76800
)(
    input clk,
    input reset_n,
    input en,       //高电平脉冲启用模块
    output reg busy_n,    //低电平忙，高电平空闲，上升沿可视为结束信号

    //读
    output reg r_valid, //为高表示需要读取数据
    input r_ready,      //为高表示数据已经准备好
    output r_done,      //为高表示数据已经接收
    output reg [16:0] src_index,
    input [31:0] src_data,

    //写
    output reg w_valid,
    input w_ready,
    output w_done,
    output reg [16:0] dst_index,
    output [31:0] dst_data
);

wire [2:0] red_3b_i [3:0];
wire [2:0] green_3b_i [3:0];
wire [1:0] blue_2b_i [3:0];

assign r_done = r_valid & r_ready;
assign w_done = w_valid & w_ready;
wire w_alldone;
assign w_alldone = (dst_index == PIXEL_COUNT-1) & w_done;

always @(posedge clk or negedge reset_n) begin
        if(!reset_n)
            r_valid <= 1'b0;
        else if(en)
            r_valid <= 1'b1;
        else if(r_done)
            r_valid <= 1'b0;
        else if(!busy_n & w_done & !(dst_index == PIXEL_COUNT-1))
            r_valid <= 1'b1;
    end

always@(posedge clk or negedge reset_n) begin
        if(!reset_n)
            busy_n <= 1'd1;
        else if(w_alldone)
            busy_n <= 1'd1;
        else if(en)
            busy_n <= 1'd0;
    end

always @(posedge clk or negedge reset_n) begin
    if(!reset_n) begin
        src_index <= 'd0;
    end
    else if(r_done) begin
        if(src_index == PIXEL_COUNT-1)
            src_index <= 'd0;
        else
            src_index <= src_index + 1'd1;
    end
end

always @(posedge clk or negedge reset_n) begin
    if(!reset_n) begin
        w_valid <= 1'd0;
    end
    else if (r_done & !w_done) begin
        w_valid <= 1'd1;
    end
    else if (w_done)
        w_valid <= 1'd0;
end

always @(posedge clk or negedge reset_n) begin
    if(!reset_n) begin
        dst_index <= 'd0;
    end
    else if (w_done) begin
        if(dst_index == PIXEL_COUNT-1)
            dst_index <= 'd0;
        else
            dst_index <= dst_index + 'd1;
    end
end

assign {blue_2b_i[0], green_3b_i[0], red_3b_i[0]} = src_data[7:0];
assign {blue_2b_i[1], green_3b_i[1], red_3b_i[1]} = src_data[15:8];
assign {blue_2b_i[2], green_3b_i[2], red_3b_i[2]} = src_data[23:16];
assign {blue_2b_i[3], green_3b_i[3], red_3b_i[3]} = src_data[31:24];

generate
    if (PROC_METHOD == "AVERAGE") begin: PROC_AVERAGE
    //求平均法 GRAY = (R+B+G)<<3
    //---------------------------------------------
    wire [4:0] sum [3:0];
    reg [4:0] gray_r [3:0];

    assign sum[0] = red_3b_i[0] + green_3b_i[0] + blue_2b_i[0];
    assign sum[1] = red_3b_i[1] + green_3b_i[1] + blue_2b_i[1];
    assign sum[2] = red_3b_i[2] + green_3b_i[2] + blue_2b_i[2];
    assign sum[3] = red_3b_i[3] + green_3b_i[3] + blue_2b_i[3];

    always@(posedge clk or negedge reset_n)begin
        if(!reset_n) begin
            gray_r[0] <= 5'd0;
            gray_r[1] <= 5'd0;
            gray_r[2] <= 5'd0;
            gray_r[3] <= 5'd0;
        end
        else if(r_done) begin
            gray_r[0] <= sum[0];
            gray_r[1] <= sum[1];
            gray_r[2] <= sum[2];
            gray_r[3] <= sum[3];
        end
    end
    assign dst_data = {gray_r[3], 3'b0, 
                        gray_r[2], 3'b0, 
                        gray_r[1], 3'b0, 
                        gray_r[0], 3'b0};
    //---------------------------------------------
    end

    else if (PROC_METHOD == "FORMULA") begin: PROC_FORMULA
    //典型灰度转换公式 Gray = R*0.299+G*0.587+B*0.114=(R*77 + G*150 + B*29) >>3
    //---------------------------------------------
    wire [10:0] red_x77    [3:0];
    wire [10:0] green_x150 [3:0];
    wire [10:0] blue_x29   [3:0];
    reg  [10:0] sum        [3:0];
    //乘法转换成移位相加方式
    assign red_x77   [0] = (red_3b_i  [0] << 6) + (red_3b_i  [0] << 3) + (red_3b_i  [0] << 2) +  red_3b_i  [0];
    assign red_x77   [1] = (red_3b_i  [1] << 6) + (red_3b_i  [1] << 3) + (red_3b_i  [1] << 2) +  red_3b_i  [1];
    assign red_x77   [2] = (red_3b_i  [2] << 6) + (red_3b_i  [2] << 3) + (red_3b_i  [2] << 2) +  red_3b_i  [2];
    assign red_x77   [3] = (red_3b_i  [3] << 6) + (red_3b_i  [3] << 3) + (red_3b_i  [3] << 2) +  red_3b_i  [3];

    assign green_x150[0] = (green_3b_i[0] << 7) + (green_3b_i[0] << 4) + (green_3b_i[0] << 2) + (green_3b_i[0] <<1);
    assign green_x150[1] = (green_3b_i[1] << 7) + (green_3b_i[1] << 4) + (green_3b_i[1] << 2) + (green_3b_i[1] <<1);
    assign green_x150[2] = (green_3b_i[2] << 7) + (green_3b_i[2] << 4) + (green_3b_i[2] << 2) + (green_3b_i[2] <<1);
    assign green_x150[3] = (green_3b_i[3] << 7) + (green_3b_i[3] << 4) + (green_3b_i[3] << 2) + (green_3b_i[3] <<1);

    assign blue_x29  [0] = (blue_2b_i [0] << 4) + (blue_2b_i [0] << 3) + (blue_2b_i [0] << 2) +  blue_2b_i [0];
    assign blue_x29  [1] = (blue_2b_i [1] << 4) + (blue_2b_i [1] << 3) + (blue_2b_i [1] << 2) +  blue_2b_i [1];
    assign blue_x29  [2] = (blue_2b_i [2] << 4) + (blue_2b_i [2] << 3) + (blue_2b_i [2] << 2) +  blue_2b_i [2];
    assign blue_x29  [3] = (blue_2b_i [3] << 4) + (blue_2b_i [3] << 3) + (blue_2b_i [3] << 2) +  blue_2b_i [3];
    always@(posedge clk or negedge reset_n) begin
        if(!reset_n) begin
            sum [0] <= 16'd0;
            sum [1] <= 16'd0;
            sum [2] <= 16'd0;
            sum [3] <= 16'd0;
        end
        else if(r_done) begin
            sum [0] <= red_x77 [0] + green_x150 [0]+ blue_x29 [0];
            sum [1] <= red_x77 [1] + green_x150 [1]+ blue_x29 [1];
            sum [2] <= red_x77 [2] + green_x150 [2]+ blue_x29 [2];
            sum [3] <= red_x77 [3] + green_x150 [3]+ blue_x29 [3];
        end
    end
    assign dst_data = {sum[3][10:3], sum[2][10:3], sum[1][10:3], sum[0][10:3]};
    //---------------------------------------------
    end
endgenerate

endmodule //rgb332_gray