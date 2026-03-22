`timescale 1ns/1ns
/*-------------------------------------------
--------------------sobel-------------------
---------------------------------------------*/
module sobel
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
    input [DATA_WIDTH-1:0] threshold, //sobel算子阈值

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

    wire  [DATA_WIDTH:0] row0_col0_9;
    wire  [DATA_WIDTH:0] row0_col1_9;
    wire  [DATA_WIDTH:0] row0_col2_9;
    wire  [DATA_WIDTH:0] row1_col0_9;
    wire  [DATA_WIDTH:0] row1_col1_9;
    wire  [DATA_WIDTH:0] row1_col2_9;
    wire  [DATA_WIDTH:0] row2_col0_9;
    wire  [DATA_WIDTH:0] row2_col1_9;
    wire  [DATA_WIDTH:0] row2_col2_9;

    wire Gx_is_positive;
    wire Gy_is_positive;
    reg [DATA_WIDTH+1:0] Gx_absolute; //high bit expansion 2bit
    reg [DATA_WIDTH+1:0] Gy_absolute; //high bit expansion 2bit

    assign row0_col0_9 = {1'd0,row0_col0};
    assign row0_col1_9 = {1'd0,row0_col1};
    assign row0_col2_9 = {1'd0,row0_col2};
    assign row1_col0_9 = {1'd0,row1_col0};
    assign row1_col1_9 = {1'd0,row1_col1};
    assign row1_col2_9 = {1'd0,row1_col2};
    assign row2_col0_9 = {1'd0,row2_col0};
    assign row2_col1_9 = {1'd0,row2_col1};
    assign row2_col2_9 = {1'd0,row2_col2};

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
    assign pixel_done = //前两个像素处理完毕
                        (   data_in_valid_dly2                                              & (cnt[1]==1'd0))|
                        //第三个像素（标号为2）需要读，读完处理完毕
                        ((  r_done                      &   !(counter==IMAGE_WIDTH/4-1))    & (cnt==2'd2)   )|
                        //数据已经全部读完，第三个像素（标号为2）处理完即可
                        ((  (src_index=='d0)            &   data_in_valid_dly2)             & (cnt==2'd2)   )|
                        //当前行最后四个像素不需要读，第三个像素（标号为2）处理完即可
                        ((  (counter==IMAGE_WIDTH/4-1)  &   data_in_valid_dly2)             & (cnt==2'd2)   );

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
    .shiftin_valid (r_done |(r_alldone&data_in_valid_dly1&(cnt==2'd2)) ),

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

    //----------------------------------------------------
    // mask x mask y
    //[-1,0,1] [ 1, 2, 1]
    //[-2,0,2] [ 0, 0, 0]
    //[-1,0,1] [-1,-2,-1]
    //----------------------------------------------------

    wire [DATA_WIDTH+1:0] checkx_1,checkx_2; 
    assign checkx_1 = (row0_col2 + (row1_col2_9<<1) + row2_col2);
    assign checkx_2 = (row0_col0 + (row1_col0_9<<1) + row2_col0);

    wire [DATA_WIDTH+1:0] checky_1,checky_2; 
    assign checky_1 = (row0_col0 + (row0_col1_9<<1) + row0_col2);
    assign checky_2 = (row2_col0 + (row2_col1_9<<1) + row2_col2);

    assign Gx_is_positive = checkx_1 >= checkx_2;
    assign Gy_is_positive = checky_1 >= checky_2;

    always @(posedge clk or negedge reset_n) begin
        if(!reset_n)
            Gx_absolute <= 'd0;
        else if(data_in_valid_dly1) begin
            if(Gx_is_positive)
                Gx_absolute <=  checkx_1 - checkx_2;
            else
                Gx_absolute <=  checkx_2 - checkx_1;
        end
    end
    always @(posedge clk or negedge reset_n) begin
        if(!reset_n)
            Gy_absolute <= 'd0;
        else if(data_in_valid_dly1) begin
            if(Gy_is_positive)
                Gy_absolute <=  checky_1 - checky_2;
            else
                Gy_absolute <=  checky_2 - checky_1;
        end
    end

    //----------------------------------------------------
    //result
    //----------------------------------------------------
    wire [DATA_WIDTH+2:0] data_out;
    assign data_out = Gx_absolute + Gy_absolute;
    always @(posedge clk or negedge reset_n) begin
        if(!reset_n)
            dst_data <= 32'b0;
        else if(data_in_valid_dly2) begin
            dst_data <= (data_out[DATA_WIDTH+2:3]>threshold) ? {8'b11111111, dst_data[31:8]} : {8'd0, dst_data[31:8]};
        end
    end

    always @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            w_valid <= 1'd0;
        else if((cnt==2'd3) & data_in_valid_dly2 & !w_done)
            w_valid <= 1'd1;
        else if (w_done)
            w_valid <= 1'd0;
    end

endmodule