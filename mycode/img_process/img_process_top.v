`timescale 1ns/1ns
/*
数据按照32位写的，相当于每次读写4个像素
从低8位开始建立索引

input clk,
input reset_n,
input en,       //高电平脉冲启用模块
output reg busy_n,    //低电平忙，高电平空闲，上升沿可视为结束信号
sobel :input [DATA_WIDTH-1:0] threshold, //sobel算子阈值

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
output (reg) [31:0] dst_data

*/
module img_process_top
#(
    parameter DATA_WIDTH = 8,
    parameter IMAGE_WIDTH = 640,
    parameter PIXEL_COUNT = 76800
)
(
    input clk,          //pixel_clk
    input reset_n,      //异步复位信号
    input [4:0] en,     //高电平脉冲启用模块，从低到高依次为：转灰度、中值滤波、均值滤波、高斯滤波、sobel边缘检测
    output [4:0] busy_n,      //低电平忙，高电平空闲，上升沿可视为结束信号
    input [DATA_WIDTH-1:0] threshold, //sobel算子阈值

    //读
    output r_valid, //为高表示需要读取数据
    input r_ready,      //为高表示数据已经准备好
    output r_done,      //为高表示数据已经接收
    output [16:0] src_index,
    input [31:0] src_data,

    //写
    output w_valid,
    input w_ready,
    output w_done,
    output [16:0] dst_index,
    output [31:0] dst_data
);
//转灰度
wire        r_valid0;
wire        r_done0;
wire [16:0] src_index0;
wire        w_valid0;
wire        w_done0;
wire [16:0] dst_index0;
wire [31:0] dst_data0;

//中值滤波
wire        r_valid1;
wire        r_done1;
wire [16:0] src_index1;
wire        w_valid1;
wire        w_done1;
wire [16:0] dst_index1;
wire [31:0] dst_data1;

//均值滤波
wire        r_valid2;
wire        r_done2;
wire [16:0] src_index2;
wire        w_valid2;
wire        w_done2;
wire [16:0] dst_index2;
wire [31:0] dst_data2;

//高斯滤波
wire        r_valid3;
wire        r_done3;
wire [16:0] src_index3;
wire        w_valid3;
wire        w_done3;
wire [16:0] dst_index3;
wire [31:0] dst_data3;

//sobel边缘检测
wire        r_valid4;
wire        r_done4;
wire [16:0] src_index4;
wire        w_valid4;
wire        w_done4;
wire [16:0] dst_index4;
wire [31:0] dst_data4;

wire sobel_threshold;
assign sobel_threshold = en[4] ? threshold : 8'd0;

assign r_valid= en[0] ? r_valid0 :
                en[1] ? r_valid1 :
                en[2] ? r_valid2 :
                en[3] ? r_valid3 :
                en[4] ? r_valid4 :
                1'b0;

assign r_done = en[0] ? r_done0 :
                en[1] ? r_done1 :
                en[2] ? r_done2 :
                en[3] ? r_done3 :
                en[4] ? r_done4 :
                1'b0;

assign src_index =  en[0] ? src_index0 :
                    en[1] ? src_index1 :
                    en[2] ? src_index2 :
                    en[3] ? src_index3 :
                    en[4] ? src_index4 :
                    17'b0;

assign w_valid= en[0] ? w_valid0 :
                en[1] ? w_valid1 :
                en[2] ? w_valid2 :
                en[3] ? w_valid3 :
                en[4] ? w_valid4 :
                1'b0;

assign w_done = en[0] ? w_done0 :
                en[1] ? w_done1 :
                en[2] ? w_done2 :
                en[3] ? w_done3 :
                en[4] ? w_done4 :
                1'b0;

assign dst_index =  en[0] ? dst_index0 :
                    en[1] ? dst_index1 :
                    en[2] ? dst_index2 :
                    en[3] ? dst_index3 :
                    en[4] ? dst_index4 :
                    17'b0;

assign dst_data=en[0] ? dst_data0 :
                en[1] ? dst_data1 :
                en[2] ? dst_data2 :
                en[3] ? dst_data3 :
                en[4] ? dst_data4 :
                32'b0;

rgb332_gray #(
    .PROC_METHOD 	("FORMULA"  ),
    .PIXEL_COUNT 	(76800      ))
u_rgb332_gray(
    .clk       	(clk        ),
    .reset_n   	(reset_n    ),
    .en        	(en[0]      ),
    .busy_n    	(busy_n[0]  ),
    .r_valid   	(r_valid0   ),
    .r_ready   	(r_ready    ),
    .r_done    	(r_done0    ),
    .src_index 	(src_index0 ),
    .src_data  	(src_data   ),
    .w_valid   	(w_valid0   ),
    .w_ready   	(w_ready    ),
    .w_done    	(w_done0    ),
    .dst_index 	(dst_index0 ),
    .dst_data  	(dst_data0  )
);

median_filter #(
    .DATA_WIDTH  	(8      ),
    .IMAGE_WIDTH 	(640    ),
    .PIXEL_COUNT 	(76800  ))
u_median_filter(
    .clk       	(clk        ),
    .reset_n   	(reset_n    ),
    .en        	(en[1]      ),
    .busy_n    	(busy_n[1]  ),
    .r_valid   	(r_valid1   ),
    .r_ready   	(r_ready    ),
    .r_done    	(r_done1    ),
    .src_index 	(src_index1 ),
    .src_data  	(src_data   ),
    .w_valid   	(w_valid1   ),
    .w_ready   	(w_ready    ),
    .w_done    	(w_done1    ),
    .dst_index 	(dst_index1 ),
    .dst_data  	(dst_data1  )
);

mean_filter #(
    .DATA_WIDTH  	(8      ),
    .IMAGE_WIDTH 	(640    ),
    .PIXEL_COUNT 	(76800  ))
    u_mean_filter(
    .clk       	(clk        ),
    .reset_n   	(reset_n    ),
    .en        	(en[2]      ),
    .busy_n    	(busy_n[2]  ),
    .r_valid   	(r_valid2   ),
    .r_ready   	(r_ready    ),
    .r_done    	(r_done2    ),
    .src_index 	(src_index2 ),
    .src_data  	(src_data   ),
    .w_valid   	(w_valid2   ),
    .w_ready   	(w_ready    ),
    .w_done    	(w_done2    ),
    .dst_index 	(dst_index2 ),
    .dst_data  	(dst_data2  )
    );

gaussian_filiter #(
    .DATA_WIDTH  	(8      ),
    .IMAGE_WIDTH 	(640    ),
    .PIXEL_COUNT 	(76800  ))
    u_gaussian_filter(
    .clk       	(clk        ),
    .reset_n   	(reset_n    ),
    .en        	(en[3]      ),
    .busy_n    	(busy_n[3]  ),
    .r_valid   	(r_valid3   ),
    .r_ready   	(r_ready    ),
    .r_done    	(r_done3    ),
    .src_index 	(src_index3 ),
    .src_data  	(src_data   ),
    .w_valid   	(w_valid3   ),
    .w_ready   	(w_ready    ),
    .w_done    	(w_done3    ),
    .dst_index 	(dst_index3 ),
    .dst_data  	(dst_data3  )
    );

sobel #(
    .DATA_WIDTH  	(8      ),
    .IMAGE_WIDTH 	(640    ),
    .PIXEL_COUNT 	(76800  ))
    u_sobel(
    .clk       	(clk        ),
    .reset_n   	(reset_n    ),
    .en        	(en[4]      ),
    .busy_n    	(busy_n[4]  ),
    .threshold  (sobel_threshold     ),
    .r_valid   	(r_valid4   ),
    .r_ready   	(r_ready    ),
    .r_done    	(r_done4    ),
    .src_index 	(src_index4 ),
    .src_data  	(src_data   ),
    .w_valid   	(w_valid4   ),
    .w_ready   	(w_ready    ),
    .w_done    	(w_done4    ),
    .dst_index 	(dst_index4 ),
    .dst_data  	(dst_data4  )
    );

endmodule //img_process_top
