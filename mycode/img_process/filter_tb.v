`timescale 1ns/1ns
`define CLK_PERIOD 20

module median_filter_tb();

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
//parameter PROCESS = "MEDIAN";
parameter PROCESS = "MEAN";

generate
    if(PROCESS == "MEDIAN") begin:MEDIAN_FILTER
        // output declaration of module median_filter
        median_filter #(
        .DATA_WIDTH  	(8      ),
        .IMAGE_WIDTH 	(640    ),
        .PIXEL_COUNT 	(76800  ))
        u_median_filter(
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
    end
    else if(PROCESS == "MEAN") begin:MEAN_FILTER
        // output declaration of module median_filter
        mean_filter #(
        .DATA_WIDTH  	(8      ),
        .IMAGE_WIDTH 	(640    ),
        .PIXEL_COUNT 	(76800  ))
        u_mean_filter(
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
    end
    else if(PROCESS == "GAUSS") begin:GAUSS_FILTER
        // output declaration of module median_filter
        gaussian_filiter #(
        .DATA_WIDTH  	(8      ),
        .IMAGE_WIDTH 	(640    ),
        .PIXEL_COUNT 	(76800  ))
        u_gaussian_filter(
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
    end
endgenerate





endmodule //moduleName
