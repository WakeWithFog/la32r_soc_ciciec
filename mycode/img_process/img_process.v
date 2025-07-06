`timescale 1ns/1ns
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




/*------------------module median_filter----------------*/
module median_filter
#(
    parameter DATA_WIDTH = 8,
    parameter IMAGE_WIDTH = 640,
    parameter PIXEL_COUNT = 76800
)
(
    input clk,          //pixel_clk
    input reset_n,      //异步复位信号
    input en,           //高电平脉冲启用模块
    output reg busy_n,  //低电平忙，高电平空闲，上升沿可视为结束信号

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
    output reg [31:0] dst_data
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
    wire [DATA_WIDTH-1:0] data_out;
    //
    reg   data_in_valid_dly1;
    reg   data_in_valid_dly2;
    reg   data_in_valid_dly3;
    reg   data_in_valid_dly4;
    reg [1:0] cnt;

    assign r_done = r_valid & r_ready;
    assign w_done = w_valid & w_ready;
    
    reg r_alldone;//全部读完
    always@(posedge clk or negedge reset_n) begin
        if(!reset_n)
            r_alldone <= 1'd0;
        else if((src_index==17'd0) & w_done)
            r_alldone <= 1'd1;
        else if(en)
            r_alldone <= 1'd0;
    end

    reg [7:0] counter;// 行数据计数

    wire w_alldone;//全部写完
    assign w_alldone = (dst_index==PIXEL_COUNT-1) & w_done;

    wire regfull;//第一个移位寄存器已满，可以输出
    assign regfull = (src_index==IMAGE_WIDTH/4 - 1) & r_done;

    wire pixel_done;//像素处理完毕
    assign pixel_done = (   data_in_valid_dly4                             & (cnt[1]==1'd0))| //前两个像素处理完毕
                        ((  r_done              &   !(counter==IMAGE_WIDTH/4-1))  & (cnt==2'd2)   )| //第三个像素（标号为2）需要读，读完处理完毕
                        ((  (src_index=='d0)    &   data_in_valid_dly4)    & (cnt==2'd2)   )| //数据已经全部读完，第三个像素（标号为2）处理完即可
                        ((  (counter==IMAGE_WIDTH/4-1) &   data_in_valid_dly4)    & (cnt==2'd2)   ); //当前行最后四个像素不需要读，第三个像素（标号为2）处理完即可

    wire data_proc_start;//开始处理新的32位数据
    assign data_proc_start = (cnt==2'd3) & (regfull | w_done) & !w_alldone;

    wire r_req; // 需要新的数据
    assign r_req = data_in_valid_dly4 & (cnt==2'd2);

    reg r_shifter;//连续读以注满移位寄存器，电平信号，高电平说明开始连续读
    always@(posedge clk or negedge reset_n) begin
        if(!reset_n)
            r_shifter <= 1'd0;
        else if(regfull)
            r_shifter <= 1'd0;
        else if(en)
            r_shifter <= 1'd1;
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
        if(!reset_n)
            r_valid <= 1'b0;
        else if(regfull)
            r_valid <= 1'b0;
        else if(en | r_shifter)
            r_valid <= 1'b1;
        else if(r_req & !r_alldone)
            r_valid <= 1'b1;
        else if(r_done)
            r_valid <= 1'b0;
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
            dst_index <= 'd0;
        end
        else if (w_done) begin
            if(dst_index == PIXEL_COUNT-1)
                dst_index <= 'd0;
            else
                dst_index <= dst_index + 'd1;
        end
    end


    // wire data_in0;
    // wire data_in1;
    // wire data_in2;
    // wire data_in3;
    // assign data_in0 = src_data[7:0];
    // assign data_in1 = src_data[15:8];
    // assign data_in2 = src_data[23:16];
    // assign data_in3 = src_data[31:24];

    wire [31:0] line0_data32;
    wire [31:0] line1_data32;
    wire [31:0] line2_data32;

    //3xline data
    shift_register_2taps
    #(
    .DATA_WIDTH ( 32 ),
    .LENGTH     (IMAGE_WIDTH/4)
    )shift_register_2taps(
    .clk           (clk           ),
    .reset_n       (reset_n     ),
    .shiftin       (line2_data32       ),
    .shiftin_valid (r_done |(r_alldone&w_done) ),

    .shiftout      (              ),
    .taps0x        (line0_data32    ),
    .taps1x        (line1_data32    )
    );

    assign line2_data32 = r_alldone ? 32'd0 : src_data;

    assign line0_data = cnt==2'd0 ? line0_data32[15:8] :
                        cnt==2'd1 ? line0_data32[23:16] :
                        cnt==2'd2 ? line0_data32[31:24] :
                        cnt==2'd3 ? line0_data32[7:0] :
                        8'd0;
    assign line1_data = cnt==2'd0 ? line1_data32[15:8] :
                        cnt==2'd1 ? line1_data32[23:16] :
                        cnt==2'd2 ? line1_data32[31:24] :
                        cnt==2'd3 ? line1_data32[7:0] :
                        8'd0;
    assign line2_data = cnt==2'd0 ? line2_data32[15:8] :
                        cnt==2'd1 ? line2_data32[23:16] :
                        cnt==2'd2 ? line2_data32[31:24] :
                        cnt==2'd3 ? line2_data32[7:0] :
                        8'd0;

    // reg data_proc_start_dly1; //已经读入新的32位数据
    // always @(posedge clk) begin
    //     data_proc_start_dly1 <= data_proc_start;
    // end

    // wire start_3x3;//每像素传输开始时保持一个周期
    // assign start_3x3 = data_proc_start_dly1 | pixel_done;
    reg start_3x3;
    always @(posedge clk or negedge reset_n) begin
        if(!reset_n) begin
            start_3x3 <= 1'd0;
        end
        else if (!start_3x3 & (data_proc_start | pixel_done)) begin
            start_3x3 <= 1'd1;
        end
        else if (start_3x3)
            start_3x3 <= 1'd0;
    end

    always@(posedge clk or negedge reset_n) begin
        if(!reset_n)
            cnt <= 2'd3;
        else if(data_proc_start | pixel_done)
            cnt <= cnt + 1'd1;
    end

    always@(posedge clk or negedge reset_n)begin
        if(!reset_n)
            counter <= 8'd0;
        else if(w_done)
            if(counter == IMAGE_WIDTH/4 - 1)
                counter <= 8'd0;
            else
                counter <= counter + 1'd1;
    end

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
    else if(!(counter == 8'd0 & cnt == 2'd0))
        if(start_3x3) begin
        row0_col2 <= (counter==IMAGE_WIDTH/4-1&cnt==2'd3) ? 8'b0 : line0_data;
        row0_col1 <= row0_col2;
        row0_col0 <= row0_col1;

        row1_col2 <= (counter==IMAGE_WIDTH/4-1&cnt==2'd3) ? 8'b0 : line1_data;
        row1_col1 <= row1_col2;
        row1_col0 <= row1_col1;

        row2_col2 <= (counter==IMAGE_WIDTH/4-1&cnt==2'd3) ? 8'b0 : line2_data;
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
        row0_col1 <= line0_data32[7:0];
        row0_col2 <= line0_data32[15:8];

        row1_col0 <= 'd0;
        row1_col1 <= line1_data32[7:0];
        row1_col2 <= line1_data32[15:8];

        row2_col0 <= 'd0;
        row2_col1 <= line2_data32[7:0];
        row2_col2 <= line2_data32[15:8];
    end
    end

    always @(posedge clk or negedge reset_n) begin
        if(!reset_n)begin
            data_in_valid_dly1 <= 'd0;
            data_in_valid_dly2 <= 'd0;
            data_in_valid_dly3 <= 'd0;
            data_in_valid_dly4 <= 'd0;
        end
        else begin
            data_in_valid_dly1 <= start_3x3;
            data_in_valid_dly2 <= data_in_valid_dly1;
            data_in_valid_dly3 <= data_in_valid_dly2;
            data_in_valid_dly4 <= data_in_valid_dly3;
        end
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

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            w_valid <= 1'd0;
        else if((cnt==2'd3) & data_in_valid_dly4 & !w_done)
            w_valid <= 1'd1;
        else if (w_done)
            w_valid <= 1'd0;
    end

    // assign dst_data = reset_n ? 
    //                             (data_in_valid_dly4?{data_out, dst_data[31:8]}:dst_data) : 
    //                             32'd0;
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            dst_data <= 32'd0;
        else if(data_in_valid_dly4)
            dst_data <= {data_out, dst_data[31:8]};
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
    parameter DATA_WIDTH = 32,
    parameter LENGTH = 160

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
        .LENGTH (LENGTH),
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
        .LENGTH (LENGTH),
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


/*-------------------------------------------
------------------mean_filiter---------------
---------------------------------------------*/
module mean_filter
#(
    parameter DATA_WIDTH = 8,
    parameter IMAGE_WIDTH = 640,
    parameter PIXEL_COUNT = 76800
)
(
    input clk,          //pixel_clk
    input reset_n,      //异步复位信号
    input en,           //高电平脉冲启用模块
    output reg busy_n,  //低电平忙，高电平空闲，上升沿可视为结束信号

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
    output reg [31:0] dst_data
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
    
    reg  [DATA_WIDTH+2:0] data_out_tmp;
    reg data_in_valid_dly1;
    reg data_in_valid_dly2;
    reg [1:0] cnt;

    assign r_done = r_valid & r_ready;
    assign w_done = w_valid & w_ready;
    
    reg r_alldone;//全部读完
    always@(posedge clk or negedge reset_n) begin
        if(!reset_n)
            r_alldone <= 1'd0;
        else if((src_index==17'd0) & w_done)
            r_alldone <= 1'd1;
        else if(en)
            r_alldone <= 1'd0;
    end

    reg [7:0] counter;// 行数据计数

    wire w_alldone;//全部写完
    assign w_alldone = (dst_index==PIXEL_COUNT-1) & w_done;

    wire regfull;//第一个移位寄存器已满，可以输出
    assign regfull = (src_index==IMAGE_WIDTH/4 - 1) & r_done;

    wire pixel_done;//像素处理完毕
    assign pixel_done = (   data_in_valid_dly2                             & (cnt[1]==1'd0))| //前两个像素处理完毕
                        ((  r_done              &   !(counter==IMAGE_WIDTH/4-1))  & (cnt==2'd2)   )| //第三个像素（标号为2）需要读，读完处理完毕
                        ((  (src_index=='d0)    &   data_in_valid_dly2)    & (cnt==2'd2)   )| //数据已经全部读完，第三个像素（标号为2）处理完即可
                        ((  (counter==IMAGE_WIDTH/4-1) &   data_in_valid_dly2)    & (cnt==2'd2)   ); //当前行最后四个像素不需要读，第三个像素（标号为2）处理完即可

    wire data_proc_start;//开始处理新的32位数据
    assign data_proc_start = (cnt==2'd3) & (regfull | w_done) & !w_alldone;

    wire r_req; // 需要新的数据
    assign r_req = data_in_valid_dly2 & (cnt==2'd2);

    reg r_shifter;//连续读以注满移位寄存器，电平信号，高电平说明开始连续读
    always@(posedge clk or negedge reset_n) begin
        if(!reset_n)
            r_shifter <= 1'd0;
        else if(regfull)
            r_shifter <= 1'd0;
        else if(en)
            r_shifter <= 1'd1;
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
        if(!reset_n)
            r_valid <= 1'b0;
        else if(regfull)
            r_valid <= 1'b0;
        else if(en | r_shifter)
            r_valid <= 1'b1;
        else if(r_req & !r_alldone)
            r_valid <= 1'b1;
        else if(r_done)
            r_valid <= 1'b0;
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
            dst_index <= 'd0;
        end
        else if (w_done) begin
            if(dst_index == PIXEL_COUNT-1)
                dst_index <= 'd0;
            else
                dst_index <= dst_index + 'd1;
        end
    end

    wire [31:0] line0_data32;
    wire [31:0] line1_data32;
    wire [31:0] line2_data32;

    //3xline data
    shift_register_2taps
    #(
    .DATA_WIDTH ( 32 ),
    .LENGTH     (IMAGE_WIDTH/4)
    )shift_register_2taps(
    .clk           (clk           ),
    .reset_n       (reset_n     ),
    .shiftin       (line2_data32       ),
    .shiftin_valid (r_done |(r_alldone&w_done) ),

    .shiftout      (              ),
    .taps0x        (line0_data32    ),
    .taps1x        (line1_data32    )
    );

    assign line2_data32 = r_alldone ? 32'd0 : src_data;

    assign line0_data = cnt==2'd0 ? line0_data32[15:8] :
                        cnt==2'd1 ? line0_data32[23:16] :
                        cnt==2'd2 ? line0_data32[31:24] :
                        cnt==2'd3 ? line0_data32[7:0] :
                        8'd0;
    assign line1_data = cnt==2'd0 ? line1_data32[15:8] :
                        cnt==2'd1 ? line1_data32[23:16] :
                        cnt==2'd2 ? line1_data32[31:24] :
                        cnt==2'd3 ? line1_data32[7:0] :
                        8'd0;
    assign line2_data = cnt==2'd0 ? line2_data32[15:8] :
                        cnt==2'd1 ? line2_data32[23:16] :
                        cnt==2'd2 ? line2_data32[31:24] :
                        cnt==2'd3 ? line2_data32[7:0] :
                        8'd0;

    reg start_3x3;
    always @(posedge clk or negedge reset_n) begin
        if(!reset_n) begin
            start_3x3 <= 1'd0;
        end
        else if (!start_3x3 & (data_proc_start | pixel_done)) begin
            start_3x3 <= 1'd1;
        end
        else if (start_3x3)
            start_3x3 <= 1'd0;
    end

    always@(posedge clk or negedge reset_n) begin
        if(!reset_n)
            cnt <= 2'd3;
        else if(data_proc_start | pixel_done)
            cnt <= cnt + 1'd1;
    end

    always@(posedge clk or negedge reset_n)begin
        if(!reset_n)
            counter <= 8'd0;
        else if(w_done)
            if(counter == IMAGE_WIDTH/4 - 1)
                counter <= 8'd0;
            else
                counter <= counter + 1'd1;
    end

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
    else if(!(counter == 8'd0 & cnt == 2'd0))
        if(start_3x3) begin
        row0_col2 <= (counter==IMAGE_WIDTH/4-1&cnt==2'd3) ? 8'b0 : line0_data;
        row0_col1 <= row0_col2;
        row0_col0 <= row0_col1;

        row1_col2 <= (counter==IMAGE_WIDTH/4-1&cnt==2'd3) ? 8'b0 : line1_data;
        row1_col1 <= row1_col2;
        row1_col0 <= row1_col1;

        row2_col2 <= (counter==IMAGE_WIDTH/4-1&cnt==2'd3) ? 8'b0 : line2_data;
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
        row0_col1 <= line0_data32[7:0];
        row0_col2 <= line0_data32[15:8];

        row1_col0 <= 'd0;
        row1_col1 <= line1_data32[7:0];
        row1_col2 <= line1_data32[15:8];

        row2_col0 <= 'd0;
        row2_col1 <= line2_data32[7:0];
        row2_col2 <= line2_data32[15:8];
    end
    end

    always @(posedge clk or negedge reset_n) begin
        if(!reset_n)begin
            data_in_valid_dly1 <= 'd0;
            data_in_valid_dly2 <= 'd0;
        end
        else begin
            data_in_valid_dly1 <= start_3x3;
            data_in_valid_dly2 <= data_in_valid_dly1;
        end
    end

    always @(posedge clk or negedge reset_n) begin
        if(!reset_n)
            data_out_tmp <= 'd0;
        else if(data_in_valid_dly1)
            data_out_tmp <= (row0_col0 + row0_col1 + row0_col2 +
                                row1_col0 + row1_col2 +
                                row2_col0 + row2_col1 + row2_col2 );
        end
    
    wire [DATA_WIDTH-1:0] data_out;
    assign data_out = data_out_tmp[DATA_WIDTH+2:3];

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            w_valid <= 1'd0;
        else if((cnt==2'd3) & data_in_valid_dly2 & !w_done)
            w_valid <= 1'd1;
        else if (w_done)
            w_valid <= 1'd0;
    end

    // assign dst_data = reset_n ? 
    //                             (data_in_valid_dly2?{data_out, dst_data[31:8]}:dst_data) : 
    //                             32'd0;

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            dst_data <= 32'd0;
        else if(data_in_valid_dly2)
            dst_data <= {data_out, dst_data[31:8]};
    end
endmodule



/*-------------------------------------------
------------------gaussian_filiter---------------
---------------------------------------------*/
module gaussian_filiter
#(
    parameter DATA_WIDTH = 8,
    parameter IMAGE_WIDTH = 640,
    parameter PIXEL_COUNT = 76800
)
(
    input clk,          //pixel_clk
    input reset_n,      //异步复位信号
    input en,           //高电平脉冲启用模块
    output reg busy_n,  //低电平忙，高电平空闲，上升沿可视为结束信号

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
    output reg [31:0] dst_data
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

    wire  [DATA_WIDTH+1:0] row0_col0_10;
    wire  [DATA_WIDTH+1:0] row0_col1_10;
    wire  [DATA_WIDTH+1:0] row0_col2_10;
    wire  [DATA_WIDTH+1:0] row1_col0_10;
    wire  [DATA_WIDTH+1:0] row1_col1_10;
    wire  [DATA_WIDTH+1:0] row1_col2_10;
    wire  [DATA_WIDTH+1:0] row2_col0_10;
    wire  [DATA_WIDTH+1:0] row2_col1_10;
    wire  [DATA_WIDTH+1:0] row2_col2_10;

    assign row0_col0_10 = {2'd0,row0_col0};
    assign row0_col1_10 = {2'd0,row0_col1};
    assign row0_col2_10 = {2'd0,row0_col2};
    assign row1_col0_10 = {2'd0,row1_col0};
    assign row1_col1_10 = {2'd0,row1_col1};
    assign row1_col2_10 = {2'd0,row1_col2};
    assign row2_col0_10 = {2'd0,row2_col0};
    assign row2_col1_10 = {2'd0,row2_col1};
    assign row2_col2_10 = {2'd0,row2_col2};

    reg[DATA_WIDTH+3:0] data_out_tmp;
    reg data_in_valid_dly1;
    reg data_in_valid_dly2;
    reg [1:0] cnt;

    assign r_done = r_valid & r_ready;
    assign w_done = w_valid & w_ready;
    
    reg r_alldone;//全部读完
    always@(posedge clk or negedge reset_n) begin
        if(!reset_n)
            r_alldone <= 1'd0;
        else if((src_index==17'd0) & w_done)
            r_alldone <= 1'd1;
        else if(en)
            r_alldone <= 1'd0;
    end

    reg [7:0] counter;// 行数据计数

    wire w_alldone;//全部写完
    assign w_alldone = (dst_index==PIXEL_COUNT-1) & w_done;

    wire regfull;//第一个移位寄存器已满，可以输出
    assign regfull = (src_index==IMAGE_WIDTH/4 - 1) & r_done;

    wire pixel_done;//像素处理完毕
    assign pixel_done = (   data_in_valid_dly2                             & (cnt[1]==1'd0))| //前两个像素处理完毕
                        ((  r_done              &   !(counter==IMAGE_WIDTH/4-1))  & (cnt==2'd2)   )| //第三个像素（标号为2）需要读，读完处理完毕
                        ((  (src_index=='d0)    &   data_in_valid_dly2)    & (cnt==2'd2)   )| //数据已经全部读完，第三个像素（标号为2）处理完即可
                        ((  (counter==IMAGE_WIDTH/4-1) &   data_in_valid_dly2)    & (cnt==2'd2)   ); //当前行最后四个像素不需要读，第三个像素（标号为2）处理完即可

    wire data_proc_start;//开始处理新的32位数据
    assign data_proc_start = (cnt==2'd3) & (regfull | w_done) & !w_alldone;

    wire r_req; // 需要新的数据
    assign r_req = data_in_valid_dly2 & (cnt==2'd2);

    reg r_shifter;//连续读以注满移位寄存器，电平信号，高电平说明开始连续读
    always@(posedge clk or negedge reset_n) begin
        if(!reset_n)
            r_shifter <= 1'd0;
        else if(regfull)
            r_shifter <= 1'd0;
        else if(en)
            r_shifter <= 1'd1;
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
        if(!reset_n)
            r_valid <= 1'b0;
        else if(regfull)
            r_valid <= 1'b0;
        else if(en | r_shifter)
            r_valid <= 1'b1;
        else if(r_req & !r_alldone)
            r_valid <= 1'b1;
        else if(r_done)
            r_valid <= 1'b0;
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
            dst_index <= 'd0;
        end
        else if (w_done) begin
            if(dst_index == PIXEL_COUNT-1)
                dst_index <= 'd0;
            else
                dst_index <= dst_index + 'd1;
        end
    end

    wire [31:0] line0_data32;
    wire [31:0] line1_data32;
    wire [31:0] line2_data32;

    //3xline data
    shift_register_2taps
    #(
    .DATA_WIDTH ( 32 ),
    .LENGTH     (IMAGE_WIDTH/4)
    )shift_register_2taps(
    .clk           (clk           ),
    .reset_n       (reset_n     ),
    .shiftin       (line2_data32       ),
    .shiftin_valid (r_done |(r_alldone&w_done) ),

    .shiftout      (              ),
    .taps0x        (line0_data32    ),
    .taps1x        (line1_data32    )
    );

    assign line2_data32 = r_alldone ? 32'd0 : src_data;

    assign line0_data = cnt==2'd0 ? line0_data32[15:8] :
                        cnt==2'd1 ? line0_data32[23:16] :
                        cnt==2'd2 ? line0_data32[31:24] :
                        cnt==2'd3 ? line0_data32[7:0] :
                        8'd0;
    assign line1_data = cnt==2'd0 ? line1_data32[15:8] :
                        cnt==2'd1 ? line1_data32[23:16] :
                        cnt==2'd2 ? line1_data32[31:24] :
                        cnt==2'd3 ? line1_data32[7:0] :
                        8'd0;
    assign line2_data = cnt==2'd0 ? line2_data32[15:8] :
                        cnt==2'd1 ? line2_data32[23:16] :
                        cnt==2'd2 ? line2_data32[31:24] :
                        cnt==2'd3 ? line2_data32[7:0] :
                        8'd0;

    reg start_3x3;
    always @(posedge clk or negedge reset_n) begin
        if(!reset_n) begin
            start_3x3 <= 1'd0;
        end
        else if (!start_3x3 & (data_proc_start | pixel_done)) begin
            start_3x3 <= 1'd1;
        end
        else if (start_3x3)
            start_3x3 <= 1'd0;
    end

    always@(posedge clk or negedge reset_n) begin
        if(!reset_n)
            cnt <= 2'd3;
        else if(data_proc_start | pixel_done)
            cnt <= cnt + 1'd1;
    end

    always@(posedge clk or negedge reset_n)begin
        if(!reset_n)
            counter <= 8'd0;
        else if(w_done)
            if(counter == IMAGE_WIDTH/4 - 1)
                counter <= 8'd0;
            else
                counter <= counter + 1'd1;
    end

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
    else if(!(counter == 8'd0 & cnt == 2'd0))
        if(start_3x3) begin
        row0_col2 <= (counter==IMAGE_WIDTH/4-1&cnt==2'd3) ? 8'b0 : line0_data;
        row0_col1 <= row0_col2;
        row0_col0 <= row0_col1;

        row1_col2 <= (counter==IMAGE_WIDTH/4-1&cnt==2'd3) ? 8'b0 : line1_data;
        row1_col1 <= row1_col2;
        row1_col0 <= row1_col1;

        row2_col2 <= (counter==IMAGE_WIDTH/4-1&cnt==2'd3) ? 8'b0 : line2_data;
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
        row0_col1 <= line0_data32[7:0];
        row0_col2 <= line0_data32[15:8];

        row1_col0 <= 'd0;
        row1_col1 <= line1_data32[7:0];
        row1_col2 <= line1_data32[15:8];

        row2_col0 <= 'd0;
        row2_col1 <= line2_data32[7:0];
        row2_col2 <= line2_data32[15:8];
    end
    end

    always @(posedge clk or negedge reset_n) begin
        if(!reset_n)begin
            data_in_valid_dly1 <= 'd0;
            data_in_valid_dly2 <= 'd0;
        end
        else begin
            data_in_valid_dly1 <= start_3x3;
            data_in_valid_dly2 <= data_in_valid_dly1;
        end
    end

    always @(posedge clk or negedge reset_n) begin
        if(!reset_n)
            data_out_tmp <= 'd0;
        else if(data_in_valid_dly1)
            data_out_tmp <= (row0_col0_10    + (row0_col1_10<<1) + row0_col2_10    +
                            (row1_col0_10<<1) + (row1_col1_10<<2) + (row1_col2_10<<1) +
                            row2_col0_10    + (row2_col1_10<<1) + row2_col2_10    );
        end
    
    wire [DATA_WIDTH-1:0] data_out;
    assign data_out = data_out_tmp[DATA_WIDTH+3:4];

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            w_valid <= 1'd0;
        else if((cnt==2'd3) & data_in_valid_dly2 & !w_done)
            w_valid <= 1'd1;
        else if (w_done)
            w_valid <= 1'd0;
    end

    // assign dst_data = reset_n ? 
    //                             (data_in_valid_dly2?{data_out, dst_data[31:8]}:dst_data) : 
    //                             32'd0;

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            dst_data <= 32'd0;
        else if(data_in_valid_dly2)
            dst_data <= {data_out, dst_data[31:8]};
    end
endmodule