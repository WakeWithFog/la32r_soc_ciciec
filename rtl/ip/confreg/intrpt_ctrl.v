//电平触发中断
module level_trig_one(
    input  int_pol,
    input  int_en,
    input  int_in,
    output int_state
);
    assign int_state = int_pol ? (int_en & int_in) : (int_en & ~int_in);
endmodule

//边沿触发中断
module edge_trig_one(
    input  clk,
    input  resetn,

    input  int_clr,
    input  int_pol,
    input  int_en,
    input  int_in,
    output int_state
);
    reg    int_valid;
    reg    int_in_d1;
    // 多级同步 减少亚稳态
    reg int_in_sync1, int_in_sync2;
    always @(posedge clk or negedge resetn) begin
        if (!resetn) begin
            int_in_sync1 <= 1'b0;
            int_in_sync2 <= 1'b0;
        end else begin
            int_in_sync1 <= int_in;
            int_in_sync2 <= int_in_sync1;
        end
    end


    always @(posedge clk or negedge resetn) begin
        if (!resetn) begin
          int_in_d1 <= 1'b0;         
        end
        else begin
          int_in_d1 <= int_in_sync2; 
        end
    end

    wire   edge_detect;
    assign edge_detect = int_pol ? (~int_in_d1 & int_in_sync2) : // 上升沿 
                                   (int_in_d1 & ~int_in_sync2) ; // 下降沿

    always @(posedge clk or negedge resetn) begin
        if (!resetn) begin
            int_valid <= 1'b0;
        end
        else begin
            if (int_clr) begin //清除
                int_valid <= 1'b0;
            end
            else if (edge_detect) begin //中断
                int_valid <= 1'b1;
            end                      
        end
    end

    assign int_state = int_valid & int_en;
endmodule

module intrpt_ctrl #(
    parameter INT = 32
)
(
    input sys_clk,
    input sys_resetn,
    input cpu_clk,
    input cpu_resetn,
    input [INT-1 : 0] int_en, //接收中断使能 EA
    input [INT-1 : 0] int_edge, // 0：电平触发  1：边沿触发
    input [INT-1 : 0] int_pol,  // 0：低电平触发/下降沿触发  1：高电平触发/上升沿触发
    input [INT-1 : 0] int_in,
    input [INT-1 : 0] int_clr,  //清除中断标志
    output[INT-1 : 0] int_state, //中断信号有效信号
    output int_out
);
//中断控制模块，缺少接口
    wire [INT-1 : 0] int_state_level;
    wire [INT-1 : 0] int_state_edge;
    genvar i;
    generate for(i = 0 ; i < INT ; i = i + 1) begin
        // output declaration of module level_trig_one
        level_trig_one u_level_trig_one(
            .int_pol   	(int_pol[i]    ),
            .int_en    	(int_en[i]     ),
            .int_in    	(int_in[i]     ),
            .int_state 	(int_state_level[i]  )
        );
        
        // output declaration of module edge_trig_one   
        edge_trig_one u_edge_trig_one(
            .clk       	(sys_clk        ),
            .resetn    	(sys_resetn    ),
            .int_clr   	(int_clr[i]    ),
            .int_pol   	(int_pol[i]    ),
            .int_en    	(int_en[i]     ),
            .int_in    	(int_in[i]     ),
            .int_state 	(int_state_edge[i]  )
        );

       // assign int_state[i] = int_edge[i] ? int_state_edge[i] : int_state_level[i];
    end
    endgenerate

    assign int_state = (int_edge & int_state_edge) | (~int_edge & int_state_level); 

    //跨时钟域，2级D触发器
    reg  int_valid ;
    reg  int_valid_d1 ;
    reg  int_valid_d2 ;

    always @(posedge sys_clk or negedge sys_resetn) begin
        if(!sys_resetn)begin
            int_valid <= 1'b0;
        end
        else begin
            int_valid <= |int_state; 
        end
    end

    always @(posedge cpu_clk or negedge cpu_resetn) begin
        if(!cpu_resetn) begin
            int_valid_d1 <= 1'b0;
            int_valid_d2 <= 1'b0;
        end
        else begin
            int_valid_d1 <= int_valid;
            int_valid_d2 <= int_valid_d1; 
        end
    end

    assign int_out =  int_valid_d2;

endmodule //intrpt_ctrl
