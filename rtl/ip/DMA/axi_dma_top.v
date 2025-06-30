module axi_dma_top #(
    parameter ADDR_WIDTH = 32,
    parameter DATA_WIDTH = 32,
    parameter PADDR = 8
) (
        /*-------Axi4 Master-------*/
        //ar
        output          ar_valid,
        input           ar_ready,
        output   [ 3:0] ar_id,
        output   [31:0] ar_addr,
        output   [ 7:0] ar_len,
        output   [ 2:0] ar_size,
        output   [ 1:0] ar_burst,
        // output   [ 1:0] arlock,
        // output   [ 3:0] arcache,
        // output   [ 2:0] arprot,

        //r
        input           r_valid,
        output          r_ready,
        input    [ 3:0] r_id,
        input    [31:0] r_data,
        input    [ 1:0] r_resp,
        input           r_last,

        //aw
        output          aw_valid,
        input           aw_ready,
        output   [ 3:0] aw_id,
        output   [31:0] aw_addr,
        output   [ 7:0] aw_len,
        output   [ 2:0] aw_size,
        output   [ 1:0] aw_burst,
        // output   [ 1:0] awlock,
        // output   [ 3:0] awcache,
        // output   [ 2:0] awprot,

        //w
        // output   [ 3:0] wid,
        output          w_valid,
        input           w_ready,
        output   [31:0] w_data,
        output   [ 3:0] w_strb,
        output          w_last,

        //b
        input           b_valid,
        output          b_ready,
        input    [ 3:0] b_id,
        input    [ 1:0] b_resp,

        /*-------Apb Slaver reg config-------*/
        
        input  wire [PADDR - 1 :0]         apb_PADDR,
        input  wire [0:0]                  apb_PSEL,
        input  wire                        apb_PENABLE,
        output wire                        apb_PREADY,
        input  wire                        apb_PWRITE,
        input  wire [DATA_WIDTH - 1:0]     apb_PWDATA,
        output reg  [DATA_WIDTH - 1:0]     apb_PRDATA,

        /*-------dma-------*/
        output wire          dma_done,
        input  wire          clk,
        input  wire          resetn


);
    /*
    三段式状态机：

    DMA基础功能：并行读写传输、流水线状态机轮转、中断

    内部缓存策略：StreamFIFO(流式) /  PingPong Buffer（帧传输）
    寄存器功能：
    0x00: src  数据传输源地址                   |         0x04: dst 数据传输目的地址
    0x08: transmit  数据读写传输模式[len, size, burst]拼接
    0x0c: status  DMA状态寄存器                  
    */
// dma register
    reg [ADDR_WIDTH - 1 : 0] reg_src_addr;
    reg [ADDR_WIDTH - 1 : 0] reg_dst_addr;
    reg [DATA_WIDTH - 1 : 0] reg_transmit; //len 
    reg [DATA_WIDTH - 1 : 0] reg_status;
    
    wire write_en;
    assign write_en = apb_PSEL && apb_PENABLE && apb_PWRITE;
    assign apb_PREADY = 1'b1;

    always @(posedge clk or negedge resetn) begin
        if (!resetn) begin
            reg_src_addr <= 0;
            reg_dst_addr <= 0;
            reg_transmit <= 0;
            reg_status   <= 0;
        end
        else if(write_en)begin
            case(apb_PADDR)
                    8'h00: reg_src_addr <= apb_PWDATA;
                    8'h04: reg_dst_addr <= apb_PWDATA;
                    8'h08: reg_transmit   <= apb_PWDATA;
                    8'h0c: reg_status    <= apb_PWDATA;
            endcase        
        end
    end

    always @(*) begin
        case(apb_PADDR)
            8'h00: apb_PRDATA = reg_src_addr ;
            8'h04: apb_PRDATA = reg_dst_addr ;
            8'h08: apb_PRDATA = reg_transmit ;
            8'h0c: apb_PRDATA = reg_status   ;
            default: apb_PRDATA = 32'b0;
        endcase    
    end

//fsm
    localparam  IDLE   = 2'b00,
                SERUP  = 2'b01,
                WORK   = 2'b11,
                DONE   = 2'b10;

    reg [1 :0] state;

    always @(posedge clk or negedge resetn) begin
        if (!resetn) begin
            reg_src_addr <= 0;
            reg_dst_addr <= 0;
            reg_transmit <= 0;
            reg_status   <= 0;
        end
        
    end

endmodule