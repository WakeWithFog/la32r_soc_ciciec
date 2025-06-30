`timescale 1ns/1ps
`define VGA_ADDR 16'h7777 //此处更改地址

module vga_axi(
    input           aclk,
    input           aresetn,

    input           vga_clk,

    input  [3 :0]   s_awid,
    input  [31:0]   s_awaddr,
    input  [7 :0]   s_awlen,
    input  [2 :0]   s_awsize,
    input  [1 :0]   s_awburst,
    input           s_awlock,
    input  [3 :0]   s_awcache,
    input  [2 :0]   s_awprot,
    input           s_awvalid,
    output          s_awready,

    input  [3 :0]   s_wid,
    input  [31:0]   s_wdata,
    input  [3 :0]   s_wstrb,
    input           s_wlast,
    input           s_wvalid,
    output reg      s_wready,

    output [3 :0]   s_bid,
    output [1 :0]   s_bresp,
    output reg      s_bvalid,
    input           s_bready,

    input  [3 :0]   s_arid,
    input  [31:0]   s_araddr,
    input  [7 :0]   s_arlen,
    input  [2 :0]   s_arsize,
    input  [1 :0]   s_arburst,
    input           s_arlock,
    input  [3 :0]   s_arcache,
    input  [2 :0]   s_arprot,
    input           s_arvalid,
    output          s_arready,

    output [3 :0]   s_rid,
    output reg [31:0]   s_rdata,
    output [1 :0]   s_rresp,
    output reg      s_rlast,
    output reg      s_rvalid,
    input           s_rready,
    
    // DVI接口外设输出
    output [7:0]    VGA_RGB,    //TFT 数据输出
    output          VGA_HS,     //TFT 行同步信号
    output          VGA_VS,     //TFT 场同步信号
    output          VGA_BLK,    //VGA 场消隐信号
    output          VGA_CLK     //VGA DAC输出时钟
);

reg busy,write,R_or_W;

wire ar_enter = s_arvalid & s_arready;
wire r_retire = s_rvalid & s_rready & s_rlast;
wire aw_enter = s_awvalid & s_awready;
wire w_enter  = s_wvalid & s_wready & s_wlast;
wire b_retire = s_bvalid & s_bready;

assign s_arready = ~busy & (!R_or_W| !s_awvalid);
assign s_awready = ~busy & ( R_or_W| !s_arvalid);

always@(posedge aclk)
    if(~aresetn) busy <= 1'b0;
    else if(ar_enter|aw_enter) busy <= 1'b1;
    else if(r_retire|b_retire) busy <= 1'b0;

reg [3 :0] buf_id;
reg [31:0] buf_addr;
reg [7 :0] buf_len;
reg [2 :0] buf_size;
reg [1 :0] buf_burst;
reg        buf_lock;
reg [3 :0] buf_cache;
reg [2 :0] buf_prot;

always@(posedge aclk)
    if(~aresetn) begin
        R_or_W      <= 1'b0;
        buf_id      <= 4'b0;
        buf_addr    <= 32'b0;
        buf_len     <= 8'b0;
        buf_size    <= 3'b0;
        buf_burst   <= 2'b0;
        buf_lock    <= 1'b0;
        buf_cache   <= 4'b0;
        buf_prot    <= 3'b0;
    end
    else
    if(ar_enter | aw_enter) begin
        R_or_W      <= ar_enter;
        buf_id      <= ar_enter ? s_arid   : s_awid   ;
        buf_addr    <= ar_enter ? s_araddr : s_awaddr ;
        buf_len     <= ar_enter ? s_arlen  : s_awlen  ;
        buf_size    <= ar_enter ? s_arsize : s_awsize ;
        buf_burst   <= ar_enter ? s_arburst: s_awburst;
        buf_lock    <= ar_enter ? s_arlock : s_awlock ;
        buf_cache   <= ar_enter ? s_arcache: s_awcache;
        buf_prot    <= ar_enter ? s_arprot : s_awprot ;
    end

always@(posedge aclk)
    if(~aresetn) write <= 1'b0;
    else if(aw_enter) write <= 1'b1;
    else if(ar_enter)  write <= 1'b0;

always@(posedge aclk)
    if(~aresetn) s_wready <= 1'b0;
    else if(aw_enter) s_wready <= 1'b1;
    else if(w_enter & s_wlast) s_wready <= 1'b0;

wire [31:0] rdata_d = 32'b0;

always @(posedge aclk) begin
    if(~aresetn) begin
        s_rdata  <= 32'b0;
        s_rvalid <= 1'b0;
        s_rlast  <= 1'b0;
    end
    else if(busy & !write & !r_retire) begin
        s_rdata <= rdata_d;
        s_rvalid <= 1'b1;
        s_rlast <= 1'b1; 
    end
    else if(r_retire) begin
        s_rvalid <= 1'b0;
    end
end

/*-------此处使用的是握手处理跨时钟域--------
----------因为dvi数据不应该延迟弃用---------*/

reg [2:0] vga_end;
reg [1:0] vga_send;
reg vga_stop;
reg vga_send_a;
reg [31:0] vga_buf;
wire [8:0] vga_data;
reg [1:0] vga_data_sel;

wire vga_enable = w_enter & (buf_addr[15:0]==`VGA_ADDR);
wire vga_over = (vga_end[2]^vga_end[1]) & !vga_stop;

always@(posedge aclk)   
    if(~aresetn) s_bvalid <= 1'b0;
    else if(vga_over) s_bvalid <= 1'b1;
    else if(b_retire) s_bvalid <= 1'b0;

assign s_rid   = buf_id;
assign s_bid   = buf_id;
assign s_bresp = 2'b0;
assign s_rresp = 2'b0;



always@(posedge aclk) begin
    if(~aresetn) begin
        vga_buf <= 32'b0;
    end
    else if(vga_enable) begin
        vga_buf <= s_wdata; 
    end
    else if(vga_end[1]) begin
        vga_buf <= 32'b0;
    end
end

always@(posedge aclk) begin
    if(~aresetn) begin
        vga_send_a <= 1'b0;
    end
    else if(vga_enable & !vga_end[1]) begin
        vga_send_a <= 1'b1;
    end
    else if(vga_end[1]) begin
        vga_send_a <= 1'b0;
    end
end

always @(posedge vga_clk or negedge aresetn) begin
    if(~aresetn) begin
        vga_send <= 2'd0;
    end
    else begin
        vga_send[0] <= vga_send_a;
        vga_send[1] <= vga_send[0];
    end
end

always @(posedge vga_clk or negedge aresetn) begin
    if(~aresetn) begin
        vga_data_sel <= 2'd0;
        vga_stop <= 1'd0;
    end
    else if(vga_end[1] & !vga_send[1])begin
        vga_data_sel <= 2'd0;
        vga_stop <= 1'd0;
    end
    else if(vga_data_sel==2'd3) begin
        vga_stop <= 1'd1;
    end
    else if(vga_send[1]) begin
        vga_data_sel <= vga_data_sel + 2'd1;
    end
end

always @(posedge aclk) begin
    if(~aresetn)begin
        vga_end <= 3'd0;
    end
    else 
        vga_end[0] <= vga_stop;
        vga_end[1] <= vga_end[0];
        vga_end[2] <= vga_end[1];
end

wire vga_valid = vga_send[1] & vga_stop;
assign vga_data = (vga_data_sel==2'd0) ? s_wdata[7:0]:
                ((vga_data_sel==2'd1) ? s_wdata[15:8] :
                ((vga_data_sel==2'd2) ? s_wdata[23:16] : s_wdata[31:24]));

endmodule //vga_axi
