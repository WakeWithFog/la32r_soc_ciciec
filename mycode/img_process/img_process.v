/*
数据按照32位写的，相当于每次读写4个像素
从低8位开始建立索引

input en
output busy

读
output r_valid
input r_ready
output src_addr
input src_data

写
output w_valid
input w_ready
output dst_addr
output dst_data

output proc_done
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
    output r_valid,
    input r_ready,
    output reg r_done,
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

assign r_valid = !busy_n & !r_done;
assign r_enter = r_valid & r_ready;
assign w_done = w_valid & w_ready;

always @(posedge clk or negedge reset_n) begin
        if(!reset_n)
            r_done <= 1'b0;
        else if(r_enter)
            r_done <= 1'b1;
        else
            r_done <= 1'b0;
    end

always@(posedge clk or negedge reset_n) begin
        if(!reset_n)
            busy_n <= 1'd1;
        else if(src_index == PIXEL_COUNT)
            busy_n <= 1'd1;
        else if(en)
            busy_n <= 1'd0;
    end

always @(posedge clk or negedge reset_n) begin
    if(!reset_n) begin
        src_index <= 'd0;
    end
    else if(r_enter) begin
        src_index <= src_index + 1'd1;
    end
end

always @(posedge clk or negedge reset_n) begin
    if(!reset_n) begin
        w_valid <= 1'd0;
    end
    else if (r_enter & !w_done) begin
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
        dst_index <= dst_index + 'd1;
    end
end

assign {red_3b_i[0], green_3b_i[0], blue_2b_i[0]} = src_data[7:0];
assign {red_3b_i[1], green_3b_i[1], blue_2b_i[1]} = src_data[15:8];
assign {red_3b_i[2], green_3b_i[2], blue_2b_i[2]} = src_data[23:16];
assign {red_3b_i[3], green_3b_i[3], blue_2b_i[3]} = src_data[31:24];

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
        else if(r_enter) begin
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
        else if(r_enter) begin
            sum [0] <= red_x77 [0] + green_x150 [0]+ blue_x29 [0];
            sum [1] <= red_x77 [1] + green_x150 [1]+ blue_x29 [1];
            sum [2] <= red_x77 [2] + green_x150 [2]+ blue_x29 [2];
            sum [3] <= red_x77 [3] + green_x150 [3]+ blue_x29 [3];
        end
    end
    assign dst_data = {sum[3][10:3], sum[2][10:3], sum[1][10:3], sum[0][10:3]};
    //---------------------------------------------
    end

    // else begin: PROC_NONE
    // //---------------------------------------------
    // assign gray_8b_o = 8'h00;
    // always@(posedge clk or negedge reset_n) begin
    //     if(!reset_n)
    //         gray_valid <= 1'd0;
    //     else
    //         gray_valid <= rgb_valid;
    // end
    // //---------------------------------------------
    // end
endgenerate

endmodule //rgb332_gray




/*------------------module median_filter----------------*/
module median_filter
#(
    parameter DATA_WIDTH = 8
)
(
    input                      clk,    //pixel clk
    input                      reset_n,
    input     [DATA_WIDTH-1:0] data_in,
    input                      data_in_valid,
    input                      data_in_hs,
    input                      data_in_vs,

    output    [DATA_WIDTH-1:0] data_out,
    output reg                 data_out_valid,
    output reg                 data_out_hs,
    output reg                 data_out_vs
);
//line data
    wire [DATA_WIDTH-1:0] line0_data;
    wire [DATA_WIDTH-1:0] line1_data;
    wire [DATA_WIDTH-1:0] line2_data;
    //matrix 3x3 data
    reg  [DATA_WIDTH-1:0] row0_col0;
    reg  [DATA_WIDTH-1:0] row0_col1;
    reg  [DATA_WIDTH-1:0] row0_col2;

    reg  [DATA_WIDTH-1:0] row1_col0;
    reg  [DATA_WIDTH-1:0] row1_col1;
    reg  [DATA_WIDTH-1:0] row1_col2;

    reg  [DATA_WIDTH-1:0] row2_col0;
    reg  [DATA_WIDTH-1:0] row2_col1;
    reg  [DATA_WIDTH-1:0] row2_col2;

    wire [DATA_WIDTH-1:0] line0_max;
    wire [DATA_WIDTH-1:0] line0_mid;
    wire [DATA_WIDTH-1:0] line0_min;

    wire [DATA_WIDTH-1:0] line1_max;
    wire [DATA_WIDTH-1:0] line1_mid;
    wire [DATA_WIDTH-1:0] line1_min;

    wire [DATA_WIDTH-1:0] line2_max;
    wire [DATA_WIDTH-1:0] line2_mid;
    wire [DATA_WIDTH-1:0] line2_min;

    wire [DATA_WIDTH-1:0] max_max;
    wire [DATA_WIDTH-1:0] max_mid;
    wire [DATA_WIDTH-1:0] max_min;

    wire [DATA_WIDTH-1:0] mid_max;
    wire [DATA_WIDTH-1:0] mid_mid;
    wire [DATA_WIDTH-1:0] mid_min;

    wire [DATA_WIDTH-1:0] min_max;
    wire [DATA_WIDTH-1:0] min_mid;
    wire [DATA_WIDTH-1:0] min_min;

    wire [DATA_WIDTH-1:0] matrix_mid;
    //
    reg   data_in_valid_dly1;
    reg   data_in_valid_dly2;
    reg   data_in_valid_dly3;
    reg   data_in_hs_dly1;
    reg   data_in_hs_dly2;
    reg   data_in_hs_dly3;
    reg   data_in_vs_dly1;
    reg   data_in_vs_dly2;
    reg   data_in_vs_dly3;

    //3xline data
    shift_register_2taps
    #(
    .DATA_WIDTH ( DATA_WIDTH )
    )shift_register_2taps(
    .clk           (clk           ),
    .reset_n       (reset_n     ),
    .shiftin       (data_in       ),
    .shiftin_valid (data_in_valid ),

    .shiftout      (              ),
    .taps0x        (line0_data    ),
    .taps1x        (line1_data    )
    );

    assign line2_data = data_in;

    //----------------------------------------------------
    // matrix 3x3 data
    // row0_col0   row0_col1   row0_col2
    // row1_col0   row1_col1   row1_col2
    // row2_col0   row2_col1   row2_col2
    //----------------------------------------------------
    always @(posedge clk or negedge reset_n) begin
    if(!reset_n) begin
        row0_col0 <= 'd0;
        row0_col1 <= 'd0;
        row0_col2 <= 'd0;

        row1_col0 <= 'd0;
        row1_col1 <= 'd0;
        row1_col2 <= 'd0;

        row2_col0 <= 'd0;
        row2_col1 <= 'd0;
        row2_col2 <= 'd0;
    end
    else if(data_in_hs && data_in_vs)
        if(data_in_valid) begin
        row0_col2 <= line0_data;
        row0_col1 <= row0_col2;
        row0_col0 <= row0_col1;

        row1_col2 <= line1_data;
        row1_col1 <= row1_col2;
        row1_col0 <= row1_col1;

        row2_col2 <= line2_data;
        row2_col1 <= row2_col2;
        row2_col0 <= row2_col1;
        end
        else begin
        row0_col2 <= row0_col2;
        row0_col1 <= row0_col1;
        row0_col0 <= row0_col0;

        row1_col2 <= row1_col2;
        row1_col1 <= row1_col1;
        row1_col0 <= row1_col0;

        row2_col2 <= row2_col2;
        row2_col1 <= row2_col1;
        row2_col0 <= row2_col0;
        end
    else begin
        row0_col0 <= 'd0;
        row0_col1 <= 'd0;
        row0_col2 <= 'd0;

        row1_col0 <= 'd0;
        row1_col1 <= 'd0;
        row1_col2 <= 'd0;

        row2_col0 <= 'd0;
        row2_col1 <= 'd0;
        row2_col2 <= 'd0;
    end
    end

    always @(posedge clk)
    begin
    data_in_valid_dly1 <= data_in_valid;
    data_in_valid_dly2 <= data_in_valid_dly1;
    data_in_valid_dly3 <= data_in_valid_dly2;

    data_in_hs_dly1    <= data_in_hs;
    data_in_hs_dly2    <= data_in_hs_dly1;
    data_in_hs_dly3    <= data_in_hs_dly2;

    data_in_vs_dly1    <= data_in_vs;
    data_in_vs_dly2    <= data_in_vs_dly1;
    data_in_vs_dly3    <= data_in_vs_dly2;
    end

    //----------------------------------------------------
    // line0 of (max mid min)
    //----------------------------------------------------
    sort
    #(
    .DATA_WIDTH (DATA_WIDTH)
    )sort_line0
    (
    .clk           (clk                ),    //pixel clk
    .reset_n       (reset_n            ),
    .data_in_valid (data_in_valid_dly1 ),
    .data0_in      (row0_col0          ),
    .data1_in      (row0_col1          ),
    .data2_in      (row0_col2          ),

    .data_max_out  (line0_max          ),
    .data_mid_out  (line0_mid          ),
    .data_min_out  (line0_min          ),
    .data_out_valid(                   )
    );

    //----------------------------------------------------
    // line1 of (max mid min)
    //----------------------------------------------------
    sort
    #(
    .DATA_WIDTH (DATA_WIDTH)
    )sort_line1
    (
    .clk           (clk                ),    //pixel clk
    .reset_n       (reset_n            ),
    .data_in_valid (data_in_valid_dly1 ),
    .data0_in      (row1_col0          ),
    .data1_in      (row1_col1          ),
    .data2_in      (row1_col2          ),

    .data_max_out  (line1_max          ),
    .data_mid_out  (line1_mid          ),
    .data_min_out  (line1_min          ),
    .data_out_valid(                   )
    );

    //----------------------------------------------------
    // line1 of (max mid min)
    //----------------------------------------------------
    sort
    #(
    .DATA_WIDTH (DATA_WIDTH)
    )sort_line2
    (
    .clk           (clk                ),    //pixel clk
    .reset_n       (reset_n            ),
    .data_in_valid (data_in_valid_dly1 ),
    .data0_in      (row2_col0          ),
    .data1_in      (row2_col1          ),
    .data2_in      (row2_col2          ),

    .data_max_out  (line2_max          ),
    .data_mid_out  (line2_mid          ),
    .data_min_out  (line2_min          ),
    .data_out_valid(                   )
    );

    //----------------------------------------------------
    // max of (max mid min)
    //----------------------------------------------------
    sort
    #(
    .DATA_WIDTH (DATA_WIDTH)
    )sort_max
    (
    .clk           (clk                ),    //pixel clk
    .reset_n       (reset_n            ),
    .data_in_valid (data_in_valid_dly2 ),
    .data0_in      (line0_max          ),
    .data1_in      (line1_max          ),
    .data2_in      (line2_max          ),

    .data_max_out  (max_max            ),
    .data_mid_out  (max_mid            ),
    .data_min_out  (max_min            ),
    .data_out_valid(                   )
    );

    //----------------------------------------------------
    // mid of (max mid min)
    //----------------------------------------------------
    sort
    #(
    .DATA_WIDTH (DATA_WIDTH)
    )sort_mid
    (
    .clk           (clk                ),    //pixel clk
    .reset_n       (reset_n            ),
    .data_in_valid (data_in_valid_dly2 ),
    .data0_in      (line0_mid          ),
    .data1_in      (line1_mid          ),
    .data2_in      (line2_mid          ),

    .data_max_out  (mid_max            ),
    .data_mid_out  (mid_mid            ),
    .data_min_out  (mid_min            ),
    .data_out_valid(                   )
    );

    //----------------------------------------------------
    // min of (max mid min)
    //----------------------------------------------------
    sort
    #(
    .DATA_WIDTH (DATA_WIDTH)
    )sort_min
    (
    .clk           (clk                ),    //pixel clk
    .reset_n       (reset_n            ),
    .data_in_valid (data_in_valid_dly2 ),
    .data0_in      (line0_min          ),
    .data1_in      (line1_min          ),
    .data2_in      (line2_min          ),

    .data_max_out  (min_max            ),
    .data_mid_out  (min_mid            ),
    .data_min_out  (min_min            ),
    .data_out_valid(                   )
    );

    //----------------------------------------------------
    // matrix 3x3 of mid
    //----------------------------------------------------
    sort
    #(
    .DATA_WIDTH (DATA_WIDTH)
    )sort_matrix_mid
    (
    .clk           (clk                ),    //pixel clk
    .reset_n       (reset_n            ),
    .data_in_valid (data_in_valid_dly3 ),
    .data0_in      (max_min            ),
    .data1_in      (mid_mid            ),
    .data2_in      (min_max            ),

    .data_max_out  (                   ),
    .data_mid_out  (matrix_mid         ),
    .data_min_out  (                   ),
    .data_out_valid(                   )
    );

    //----------------------------------------------------
    //result
    //----------------------------------------------------
    assign data_out = matrix_mid;

    always @(posedge clk)
    begin
    data_out_valid <= data_in_valid_dly3;
    data_out_hs    <= data_in_hs_dly3;
    data_out_vs    <= data_in_vs_dly3;
    end

endmodule





/*-----------------module sort-------------------*/
module sort #(
    parameter DATA_WIDTH = 8
)(
    input clk, //pixel clk
    input reset_n,
    input data_in_valid,
    input [DATA_WIDTH-1:0] data0_in,
    input [DATA_WIDTH-1:0] data1_in,
    input [DATA_WIDTH-1:0] data2_in,
    output reg[DATA_WIDTH-1:0] data_max_out,
    output reg[DATA_WIDTH-1:0] data_mid_out,
    output reg[DATA_WIDTH-1:0] data_min_out,
    output reg data_out_valid
);
    always @(posedge clk or negedge reset_n) begin
        if(!reset_n) begin
            data_max_out <= 'd0;
            data_mid_out <= 'd0;
            data_min_out <= 'd0;
        end
        else if(data_in_valid) begin
            if((data0_in >= data1_in) && (data0_in >= data2_in)) begin
                data_max_out <= data0_in;
                if(data1_in >= data2_in) begin
                    data_mid_out <= data1_in;
                    data_min_out <= data2_in;
                end
                else begin
                    data_mid_out <= data2_in;
                    data_min_out <= data1_in;
                end
            end
            else if((data1_in > data0_in) && (data1_in >= data2_in)) begin
                data_max_out <= data1_in;
                if(data0_in >= data2_in) begin
                    data_mid_out <= data0_in;
                    data_min_out <= data2_in;
                end
                else begin
                    data_mid_out <= data2_in;
                    data_min_out <= data0_in;
                end
            end
            else if((data2_in > data0_in) && (data2_in > data1_in)) begin
                data_max_out <= data2_in;
                if(data0_in >= data1_in) begin
                    data_mid_out <= data0_in;
                    data_min_out <= data1_in;
                end
                else begin
                    data_mid_out <= data1_in;
                    data_min_out <= data0_in;
                end
            end
        end
    end
    always @(posedge clk or negedge reset_n)
    if(!reset_n)
        data_out_valid <= 1'b0;
    else if(data_in_valid)
        data_out_valid <= 1'b1;
    else
        data_out_valid <= 1'b0;
endmodule





/*---------------module shift_register_2taps---------------*/
module shift_register_2taps
#(
    parameter DATA_WIDTH = 8
)
(
    input                   clk,
    input                   reset_n,
    input  [DATA_WIDTH-1:0] shiftin,
    input                   shiftin_valid,

    output [DATA_WIDTH-1:0] shiftout,
    output [DATA_WIDTH-1:0] taps1x,
    output [DATA_WIDTH-1:0] taps0x
);

    assign shiftout = taps0x;

    shift_reg_ram  #(
        .LENGTH (400),
        .DATA_WIDTH (DATA_WIDTH)
    )
    shift_reg_ram_inst1(
    .D   (shiftin       ),// input wire [7 : 0] D
    .CLK (clk           ),// input wire CLK
    .reset_n(reset_n),
    .CE  (shiftin_valid ),// input wire CE
    .Q   (taps1x        ) // output wire [7 : 0] Q
    );

    shift_reg_ram  #(
        .LENGTH (400),
        .DATA_WIDTH (DATA_WIDTH)
    )
    shift_reg_ram_inst2(
    .D  (taps1x        ),// input wire [7 : 0] D
    .CLK(clk           ),// input wire CLK
    .reset_n(reset_n),
    .CE (shiftin_valid ),// input wire CE
    .Q  (taps0x        ) // output wire [7 : 0] Q
    );

endmodule




/*------------------shift_reg_ram--------------*/
module shift_reg_ram #(
    parameter LENGTH = 400,
    parameter DATA_WIDTH = 8
)(
    input [DATA_WIDTH-1:0] D,
    input CLK,
    input CE,
    input reset_n,
    output [DATA_WIDTH-1:0] Q
);

reg [DATA_WIDTH-1:0] data_reg[LENGTH-1:0];
always @(posedge CLK or negedge reset_n) begin
    if(!reset_n)begin
        data_reg[0] <= 'd0;
    end
    else if(CE)begin
        data_reg[0] <= D;
    end
end
for(genvar i = 1; i<LENGTH; i = i+1) begin:data_shift
    always @(posedge CLK or negedge reset_n) begin
        if(!reset_n)begin
            data_reg[i] <= 'd0;
        end
        else if(CE)begin
            data_reg[i] <= data_reg[i-1];
        end
    end
end
assign Q = data_reg[LENGTH-1];
endmodule