`timescale 1ns/1ns
`define CLK_PERIOD 20

module rgb332_gray_tb();

// output declaration of module rgb332_gray
reg clk;
reg reset_n;
reg en;       //高电平脉冲启用模块
wire  busy_n;    //低电平忙，高电平空闲，上升沿可视为结束信号

//读
wire r_valid;
reg r_ready;
wire r_done;
wire [16:0] src_index;
reg [31:0] src_data;

//写
wire w_valid;
reg w_ready;
wire w_done;
wire [16:0] dst_index;
wire [31:0] dst_data;

initial clk = 1'b1;
always #(`CLK_PERIOD/2) clk = ~clk;

initial begin
    reset_n = 1'b0;
    en = 1'b0;
    r_ready = 1'b0;
    w_ready = 1'b0;
    src_data = 32'd0;
    #201;
    reset_n = 1'b1;
    #200;

    en = 1'b1;
    #`CLK_PERIOD
    en = ~en;
    
//    repeat(480*640) @(posedge clk)begin
//                r_ready = 1'b1;
//                src_data = $random % 256;
//            end
    
end

always @(posedge clk) begin
    if(reset_n) begin
        if(r_valid)begin
            if(!r_ready)begin
                r_ready = 1'b1;
                src_data = $random;
            end
        end
        if(r_done)
            r_ready = 1'b0;
        if(w_valid)
            w_ready = 1'b1;
        if(w_done)
            w_ready = 1'b0;
    end
end
parameter PROC_METHOD = "FORMULA";
wire [2:0] red_3b_i [3:0];
wire [2:0] green_3b_i [3:0];
wire [1:0] blue_2b_i [3:0];

assign {blue_2b_i[0], green_3b_i[0], red_3b_i[0]} = src_data[7:0];
assign {blue_2b_i[1], green_3b_i[1], red_3b_i[1]} = src_data[15:8];
assign {blue_2b_i[2], green_3b_i[2], red_3b_i[2]} = src_data[23:16];
assign {blue_2b_i[3], green_3b_i[3], red_3b_i[3]} = src_data[31:24];

wire [4:0] sum [3:0];
reg [4:0] gray_r [3:0];

assign sum[0] = red_3b_i[0] + green_3b_i[0] + blue_2b_i[0];
assign sum[1] = red_3b_i[1] + green_3b_i[1] + blue_2b_i[1];
assign sum[2] = red_3b_i[2] + green_3b_i[2] + blue_2b_i[2];
assign sum[3] = red_3b_i[3] + green_3b_i[3] + blue_2b_i[3];

generate 
    if(PROC_METHOD == "AVERAGE") begin:PROC_AVERAGE
        always@(posedge clk) begin
            if(!reset_n) begin
                gray_r[0] <= 5'd0;
                gray_r[1] <= 5'd0;
                gray_r[2] <= 5'd0;
                gray_r[3] <= 5'd0;
            end
            else if(r_done) begin //如果是原来的版本应为 r_valid & r_ready
                gray_r[0] <= sum[0];
                gray_r[1] <= sum[1];
                gray_r[2] <= sum[2];
                gray_r[3] <= sum[3];
            end
        end
        wire [31:0] dst_data1;
        assign dst_data1 = {gray_r[3], 3'b0, 
                    gray_r[2], 3'b0, 
                    gray_r[1], 3'b0, 
                    gray_r[0], 3'b0};
    end
    else if(PROC_METHOD == "FORMULA") begin:PROC_FORMULA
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
            else if(r_done) begin //如果是原来的版本应为 r_valid & r_ready
                sum [0] <= red_x77 [0] + green_x150 [0]+ blue_x29 [0];
                sum [1] <= red_x77 [1] + green_x150 [1]+ blue_x29 [1];
                sum [2] <= red_x77 [2] + green_x150 [2]+ blue_x29 [2];
                sum [3] <= red_x77 [3] + green_x150 [3]+ blue_x29 [3];
        end
    end
    wire [31:0] dst_data1;
    assign dst_data1 = {sum[3][10:3], sum[2][10:3], sum[1][10:3], sum[0][10:3]};
    end
endgenerate

rgb332_gray #(
    .PROC_METHOD 	("FORMULA"  ),
    .PIXEL_COUNT 	(76800      ))
u_rgb332_gray(
    .clk       	(clk        ),
    .reset_n   	(reset_n    ),
    .en        	(en         ),
    .busy_n    	(busy_n     ),
    .r_valid   	(r_valid    ),
    .r_ready   	(r_ready    ),
    .r_done    	(r_done     ),
    .src_index 	(src_index  ),
    .src_data  	(src_data   ),
    .w_valid   	(w_valid    ),
    .w_ready   	(w_ready    ),
    .w_done    	(w_done     ),
    .dst_index 	(dst_index  ),
    .dst_data  	(dst_data   )
);



endmodule //moduleName
