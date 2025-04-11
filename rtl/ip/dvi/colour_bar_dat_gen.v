module colour_bar_dat_gen(
    input reset_n,
    input disp_data_req,
    input [10:0] visible_hcount,
    input [10:0] visible_vcount,
    output reg [7:0] disp_data
);
    parameter DISP_WIDTH  = 800; 
    parameter DISP_HEIGHT = 600;

    localparam
        BLACK   = 8'b000_000_00,    //黑色 
        BLUE    = 8'b000_000_11,    //蓝色 
        RED     = 8'b111_000_00,    //红色 
        PURPPLE = 8'b111_000_11,    //紫色 
        GREEN   = 8'b000_111_00,    //绿色 
        CYAN    = 8'b000_111_11,    //青色 
        YELLOW  = 8'b111_111_00,    //黄色 
        WHITE   = 8'b111_111_11;    //白色
    localparam  
        R0_C0 = BLACK,  //第0行0列像素块 
        R0_C1 = BLUE,   //第0行1列像素块 
        R1_C0 = RED,    //第1行0列像素块
        R1_C1 = PURPPLE,//第1行1列像素块 
        R2_C0 = GREEN,  //第2行0列像素块 
        R2_C1 = CYAN,   //第2行1列像素块 
        R3_C0 = YELLOW, //第3行0列像素块 
        R3_C1 = WHITE;  //第3行1列像素块

    assign C0_act = visible_hcount >= 0            && visible_hcount < DISP_WIDTH/2;        //正在扫描第0列条纹 
    assign C1_act = visible_hcount >= DISP_WIDTH/2 && visible_hcount < DISP_WIDTH;          //正在扫描第1列条纹 
    
    assign R0_act = visible_vcount >= 0                && visible_vcount < DISP_HEIGHT/4;   //正在扫描第0行条纹 
    assign R1_act = visible_vcount >= DISP_HEIGHT/4    && visible_vcount < DISP_HEIGHT/2;   //正在扫描第1行条纹 
    assign R2_act = visible_vcount >= DISP_HEIGHT/2    && visible_vcount < DISP_HEIGHT/4*3; //正在扫描第2行条纹 
    assign R3_act = visible_vcount >= DISP_HEIGHT/4*3  && visible_vcount < DISP_HEIGHT;     //正在扫描第3行条纹

    wire R0_C0_act = R0_act & C0_act;   //第0行0列像素块被扫描中 
    wire R0_C1_act = R0_act & C1_act;   //第0行1列像素块被扫描中 
    wire R1_C0_act = R1_act & C0_act;   //第1行0列像素块被扫描中 
    wire R1_C1_act = R1_act & C1_act;   //第1行1列像素块被扫描中 
    wire R2_C0_act = R2_act & C0_act;   //第2行0列像素块被扫描中 
    wire R2_C1_act = R2_act & C1_act;   //第2行1列像素块被扫描中 
    wire R3_C0_act = R3_act & C0_act;   //第3行0列像素块被扫描中 
    wire R3_C1_act = R3_act & C1_act;   //第3行1列像素块被扫描中 

    always@(*) 
        case({R3_C1_act,R3_C0_act,R2_C1_act,R2_C0_act, 
                R1_C1_act,R1_C0_act,R0_C1_act,R0_C0_act}) 
            8'b0000_0001:disp_data = R0_C0; 
            8'b0000_0010:disp_data = R0_C1; 
            8'b0000_0100:disp_data = R1_C0; 
            8'b0000_1000:disp_data = R1_C1; 
            8'b0001_0000:disp_data = R2_C0; 
            8'b0010_0000:disp_data = R2_C1; 
            8'b0100_0000:disp_data = R3_C0; 
            8'b1000_0000:disp_data = R3_C1; 
            default:disp_data = R0_C0; 
    endcase 


endmodule //colour_bar_dat_gen
