module axi_interface (
    // AXI Write Address Channel
    input  wire [31:0] axi_awaddr,
    input  wire        axi_awvalid,
    output wire        axi_awready,

    // AXI Write Data Channel
    input  wire [63:0] axi_wdata,
    input  wire [7:0]  axi_wstrb,
    input  wire        axi_wvalid,
    output wire        axi_wready,

    // AXI Write Response Channel
    output wire [1:0]  axi_bresp,
    output wire        axi_bvalid,
    input  wire        axi_bready,

    // AXI Read Address Channel
    input  wire [31:0] axi_araddr,
    input  wire        axi_arvalid,
    output wire        axi_arready,

    // AXI Read Data Channel
    output wire [63:0] axi_rdata,
    output wire [1:0]  axi_rresp,
    output wire        axi_rvalid,
    input  wire        axi_rready,

    // DDR3 Interface
    output wire [31:0] ddr3_addr,
    output wire [2:0]  ddr3_cmd,
    output wire        ddr3_en,
    input  wire        ddr3_ready,
    inout  wire [63:0] ddr3_dq,
    output wire        ddr3_dqs,
    output wire        ddr3_clk
);

    // Internal Signals
    reg [31:0] write_address;
    reg [63:0] write_data;
    reg write_enable;

    reg [31:0] read_address;
    reg read_enable;
    reg [63:0] read_data;

    // Write Address Channel
    always @(posedge axi_awvalid or negedge axi_bready) begin
        if (axi_bready) begin
            write_address <= axi_awaddr;
            write_enable  <= 1;
        end else begin
            write_enable  <= 0;
        end
    end
    assign axi_awready = ~write_enable;

    // Write Data Channel
    always @(posedge axi_wvalid or negedge axi_bready) begin
        if (axi_bready) begin
            write_data <= axi_wdata;
        end
    end
    assign axi_wready = axi_bready;

    // Write Response
    assign axi_bresp  = 2'b00;  // OKAY
    assign axi_bvalid = write_enable;

    // Read Address Channel
    always @(posedge axi_arvalid or negedge axi_rready) begin
        if (axi_rready) begin
            read_address <= axi_araddr;
            read_enable  <= 1;
        end else begin
            read_enable  <= 0;
        end
    end
    assign axi_arready = ~read_enable;

    // Read Data Channel
    always @(posedge ddr3_ready) begin
        read_data <= ddr3_dq;  // Read data from DDR3
    end
    assign axi_rdata  = read_data;
    assign axi_rresp  = 2'b00;  // OKAY
    assign axi_rvalid = read_enable;

    // DDR3 Write Command
    assign ddr3_addr = write_address;
    assign ddr3_cmd  = write_enable ? 3'b000 : 3'b111;  // 000 = WRITE, 111 = NO OP
    assign ddr3_en   = write_enable;

    // DDR3 Read Command
    assign ddr3_addr = read_address;
    assign ddr3_cmd  = read_enable ? 3'b001 : 3'b111;  // 001 = READ, 111 = NO OP
    assign ddr3_en   = read_enable;

endmodule