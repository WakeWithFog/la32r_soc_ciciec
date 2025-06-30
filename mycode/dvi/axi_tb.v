`timescale 1ns/1ps
module axi_tb();

reg reset;
reg clk;
reg clk_vga_sim;

initial
begin
    clk = 1'b0;
    clk_vga_sim = 1'b0;
    reset = 1'b1;
    #2000;
    reset = 1'b0;
end

always #10 clk=~clk;
always #12 clk_vga_sim = ~clk_vga_sim;

wire sys_clk;
assign sys_clk = clk;

rst_sync u_rst_sys(
    .clk(sys_clk),
    .rst_n_in(~reset),
    .rst_n_out(sys_resetn)
);

reg  [3 :0]   s_awid;
reg  [31:0]   s_awaddr;
reg  [7 :0]   s_awlen;
reg  [2 :0]   s_awsize;
reg  [1 :0]   s_awburst;
reg           s_awlock;
reg  [3 :0]   s_awcache;
reg  [2 :0]   s_awprot;
reg           s_awvalid;
reg  [3 :0]   s_wid;
reg  [31:0]   s_wdata;
reg  [3 :0]   s_wstrb;
reg           s_wlast;
reg           s_wvalid;
reg           s_bready;
reg  [3 :0]   s_arid;
reg  [31:0]   s_araddr;
reg  [7 :0]   s_arlen;
reg  [2 :0]   s_arsize;
reg  [1 :0]   s_arburst;
reg           s_arlock;
reg  [3 :0]   s_arcache;
reg  [2 :0]   s_arprot;
reg           s_arvalid;
reg           s_rready;
initial begin
s_awid = 0;
s_awaddr = 32'h00007777;
s_awlen = 0;
s_awsize = 0;
s_awburst = 0;
s_awlock = 0;
s_awcache = 0;
s_awprot = 0;
s_awvalid = 1;
s_wid = 0;
s_wdata = 32'h44332211;
s_wstrb = 0;
s_wlast = 1;
s_wvalid = 1;
s_bready = 1;
s_arid = 0;
s_araddr = 0;
s_arlen = 0;
s_arsize = 0;
s_arburst = 0;
s_arlock = 0;
s_arcache = 0;
s_arprot = 0;
s_arvalid = 0;
s_rready = 0;
end
// output declaration of module vga_axi
wire s_awready;
wire s_wready;
wire [3:0] s_bid;
wire [1:0] s_bresp;
wire s_bvalid;
wire s_arready;
wire [3:0] s_rid;
wire [31:0] s_rdata;
wire [1:0] s_rresp;
wire s_rlast;
wire s_rvalid;
wire [7:0] VGA_RGB;
wire VGA_HS;
wire VGA_VS;
wire VGA_BLK;
wire VGA_CLK;

always begin
    # 200
        s_wdata = ~s_wdata;
end

vga_axi u_vga_axi(
    .aclk      	(sys_clk       ),
    .aresetn   	(sys_resetn    ),
    .vga_clk   	(clk_vga_sim    ),
    .s_awid    	(s_awid     ),
    .s_awaddr  	(s_awaddr   ),
    .s_awlen   	(s_awlen    ),
    .s_awsize  	(s_awsize   ),
    .s_awburst 	(s_awburst  ),
    .s_awlock  	(s_awlock   ),
    .s_awcache 	(s_awcache  ),
    .s_awprot  	(s_awprot   ),
    .s_awvalid 	(s_awvalid  ),
    .s_awready 	(s_awready  ),
    .s_wid     	(s_wid      ),
    .s_wdata   	(s_wdata    ),
    .s_wstrb   	(s_wstrb    ),
    .s_wlast   	(s_wlast    ),
    .s_wvalid  	(s_wvalid   ),
    .s_wready  	(s_wready   ),
    .s_bid     	(s_bid      ),
    .s_bresp   	(s_bresp    ),
    .s_bvalid  	(s_bvalid   ),
    .s_bready  	(s_bready   ),
    .s_arid    	(s_arid     ),
    .s_araddr  	(s_araddr   ),
    .s_arlen   	(s_arlen    ),
    .s_arsize  	(s_arsize   ),
    .s_arburst 	(s_arburst  ),
    .s_arlock  	(s_arlock   ),
    .s_arcache 	(s_arcache  ),
    .s_arprot  	(s_arprot   ),
    .s_arvalid 	(s_arvalid  ),
    .s_arready 	(s_arready  ),
    .s_rid     	(s_rid      ),
    .s_rdata   	(s_rdata    ),
    .s_rresp   	(s_rresp    ),
    .s_rlast   	(s_rlast    ),
    .s_rvalid  	(s_rvalid   ),
    .s_rready  	(s_rready   ),
    .VGA_RGB   	(VGA_RGB    ),
    .VGA_HS    	(VGA_HS     ),
    .VGA_VS    	(VGA_VS     ),
    .VGA_BLK   	(VGA_BLK    ),
    .VGA_CLK   	(VGA_CLK    )
);

endmodule


module rst_sync(
	input clk,
	input rst_n_in,
	output rst_n_out
);

	reg [1:0] delay;
	always @(posedge clk or negedge rst_n_in) begin
		if(~rst_n_in) begin
			delay <= 2'b00;
		end
		else begin
			delay <= {delay[0],1'b1};
		end
	end
	assign rst_n_out = delay[1];
 
endmodule