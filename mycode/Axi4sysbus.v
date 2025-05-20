// Generator : SpinalHDL v1.10.2a    git head : a348a60b7e8b6a455c72e1536ec3d74a2ea16935
// Component : Axi4sysbus
// Git hash  : fd2d7842981b34af51d4a62dc984acd67c07bd31

 //内含AXI-APB Bridge、UART、SPI、IIC、TIMER
`timescale 1ns/1ps

module Axi4sysbus (
  input  wire          resetn,
  input  wire          clk,
  input  wire          axiIn_awvalid,
  output wire          axiIn_awready,
  input  wire [31:0]   axiIn_awaddr,
  input  wire [3:0]    axiIn_awid,
  input  wire [7:0]    axiIn_awlen,
  input  wire [2:0]    axiIn_awsize,
  input  wire [1:0]    axiIn_awburst,
  input  wire [0:0]    axiIn_awlock,
  input  wire [3:0]    axiIn_awcache,
  input  wire [2:0]    axiIn_awprot,
  input  wire          axiIn_wvalid,
  output wire          axiIn_wready,
  input  wire [31:0]   axiIn_wdata,
  input  wire [3:0]    axiIn_wstrb,
  input  wire          axiIn_wlast,
  output wire          axiIn_bvalid,
  input  wire          axiIn_bready,
  output wire [3:0]    axiIn_bid,
  output wire [1:0]    axiIn_bresp,
  input  wire          axiIn_arvalid,
  output wire          axiIn_arready,
  input  wire [31:0]   axiIn_araddr,
  input  wire [3:0]    axiIn_arid,
  input  wire [7:0]    axiIn_arlen,
  input  wire [2:0]    axiIn_arsize,
  input  wire [1:0]    axiIn_arburst,
  input  wire [0:0]    axiIn_arlock,
  input  wire [3:0]    axiIn_arcache,
  input  wire [2:0]    axiIn_arprot,
  output wire          axiIn_rvalid,
  input  wire          axiIn_rready,
  output wire [31:0]   axiIn_rdata,
  output wire [3:0]    axiIn_rid,
  output wire [1:0]    axiIn_rresp,
  output wire          axiIn_rlast,
  output wire          axiOut_0_awvalid,
  input  wire          axiOut_0_awready,
  output wire [31:0]   axiOut_0_awaddr,
  output wire [4:0]    axiOut_0_awid,
  output wire [7:0]    axiOut_0_awlen,
  output wire [2:0]    axiOut_0_awsize,
  output wire [1:0]    axiOut_0_awburst,
  output wire [0:0]    axiOut_0_awlock,
  output wire [3:0]    axiOut_0_awcache,
  output wire [2:0]    axiOut_0_awprot,
  output wire          axiOut_0_wvalid,
  input  wire          axiOut_0_wready,
  output wire [31:0]   axiOut_0_wdata,
  output wire [3:0]    axiOut_0_wstrb,
  output wire          axiOut_0_wlast,
  input  wire          axiOut_0_bvalid,
  output wire          axiOut_0_bready,
  input  wire [4:0]    axiOut_0_bid,
  input  wire [1:0]    axiOut_0_bresp,
  output wire          axiOut_0_arvalid,
  input  wire          axiOut_0_arready,
  output wire [31:0]   axiOut_0_araddr,
  output wire [4:0]    axiOut_0_arid,
  output wire [7:0]    axiOut_0_arlen,
  output wire [2:0]    axiOut_0_arsize,
  output wire [1:0]    axiOut_0_arburst,
  output wire [0:0]    axiOut_0_arlock,
  output wire [3:0]    axiOut_0_arcache,
  output wire [2:0]    axiOut_0_arprot,
  input  wire          axiOut_0_rvalid,
  output wire          axiOut_0_rready,
  input  wire [31:0]   axiOut_0_rdata,
  input  wire [4:0]    axiOut_0_rid,
  input  wire [1:0]    axiOut_0_rresp,
  input  wire          axiOut_0_rlast,
  output wire          axiOut_1_awvalid,
  input  wire          axiOut_1_awready,
  output wire [31:0]   axiOut_1_awaddr,
  output wire [4:0]    axiOut_1_awid,
  output wire [7:0]    axiOut_1_awlen,
  output wire [2:0]    axiOut_1_awsize,
  output wire [1:0]    axiOut_1_awburst,
  output wire [0:0]    axiOut_1_awlock,
  output wire [3:0]    axiOut_1_awcache,
  output wire [2:0]    axiOut_1_awprot,
  output wire          axiOut_1_wvalid,
  input  wire          axiOut_1_wready,
  output wire [31:0]   axiOut_1_wdata,
  output wire [3:0]    axiOut_1_wstrb,
  output wire          axiOut_1_wlast,
  input  wire          axiOut_1_bvalid,
  output wire          axiOut_1_bready,
  input  wire [4:0]    axiOut_1_bid,
  input  wire [1:0]    axiOut_1_bresp,
  output wire          axiOut_1_arvalid,
  input  wire          axiOut_1_arready,
  output wire [31:0]   axiOut_1_araddr,
  output wire [4:0]    axiOut_1_arid,
  output wire [7:0]    axiOut_1_arlen,
  output wire [2:0]    axiOut_1_arsize,
  output wire [1:0]    axiOut_1_arburst,
  output wire [0:0]    axiOut_1_arlock,
  output wire [3:0]    axiOut_1_arcache,
  output wire [2:0]    axiOut_1_arprot,
  input  wire          axiOut_1_rvalid,
  output wire          axiOut_1_rready,
  input  wire [31:0]   axiOut_1_rdata,
  input  wire [4:0]    axiOut_1_rid,
  input  wire [1:0]    axiOut_1_rresp,
  input  wire          axiOut_1_rlast,
  output wire          axiOut_2_awvalid,
  input  wire          axiOut_2_awready,
  output wire [31:0]   axiOut_2_awaddr,
  output wire [4:0]    axiOut_2_awid,
  output wire [7:0]    axiOut_2_awlen,
  output wire [2:0]    axiOut_2_awsize,
  output wire [1:0]    axiOut_2_awburst,
  output wire [0:0]    axiOut_2_awlock,
  output wire [3:0]    axiOut_2_awcache,
  output wire [2:0]    axiOut_2_awprot,
  output wire          axiOut_2_wvalid,
  input  wire          axiOut_2_wready,
  output wire [31:0]   axiOut_2_wdata,
  output wire [3:0]    axiOut_2_wstrb,
  output wire          axiOut_2_wlast,
  input  wire          axiOut_2_bvalid,
  output wire          axiOut_2_bready,
  input  wire [4:0]    axiOut_2_bid,
  input  wire [1:0]    axiOut_2_bresp,
  output wire          axiOut_2_arvalid,
  input  wire          axiOut_2_arready,
  output wire [31:0]   axiOut_2_araddr,
  output wire [4:0]    axiOut_2_arid,
  output wire [7:0]    axiOut_2_arlen,
  output wire [2:0]    axiOut_2_arsize,
  output wire [1:0]    axiOut_2_arburst,
  output wire [0:0]    axiOut_2_arlock,
  output wire [3:0]    axiOut_2_arcache,
  output wire [2:0]    axiOut_2_arprot,
  input  wire          axiOut_2_rvalid,
  output wire          axiOut_2_rready,
  input  wire [31:0]   axiOut_2_rdata,
  input  wire [4:0]    axiOut_2_rid,
  input  wire [1:0]    axiOut_2_rresp,
  input  wire          axiOut_2_rlast,
  output wire          axiOut_3_awvalid,
  input  wire          axiOut_3_awready,
  output wire [31:0]   axiOut_3_awaddr,
  output wire [4:0]    axiOut_3_awid,
  output wire [7:0]    axiOut_3_awlen,
  output wire [2:0]    axiOut_3_awsize,
  output wire [1:0]    axiOut_3_awburst,
  output wire [0:0]    axiOut_3_awlock,
  output wire [3:0]    axiOut_3_awcache,
  output wire [2:0]    axiOut_3_awprot,
  output wire          axiOut_3_wvalid,
  input  wire          axiOut_3_wready,
  output wire [31:0]   axiOut_3_wdata,
  output wire [3:0]    axiOut_3_wstrb,
  output wire          axiOut_3_wlast,
  input  wire          axiOut_3_bvalid,
  output wire          axiOut_3_bready,
  input  wire [4:0]    axiOut_3_bid,
  input  wire [1:0]    axiOut_3_bresp,
  output wire          axiOut_3_arvalid,
  input  wire          axiOut_3_arready,
  output wire [31:0]   axiOut_3_araddr,
  output wire [4:0]    axiOut_3_arid,
  output wire [7:0]    axiOut_3_arlen,
  output wire [2:0]    axiOut_3_arsize,
  output wire [1:0]    axiOut_3_arburst,
  output wire [0:0]    axiOut_3_arlock,
  output wire [3:0]    axiOut_3_arcache,
  output wire [2:0]    axiOut_3_arprot,
  input  wire          axiOut_3_rvalid,
  output wire          axiOut_3_rready,
  input  wire [31:0]   axiOut_3_rdata,
  input  wire [4:0]    axiOut_3_rid,
  input  wire [1:0]    axiOut_3_rresp,
  input  wire          axiOut_3_rlast,
  output wire          uart_txd,
  input  wire          uart_rxd,
  output wire [0:0]    spi_ss,
  output wire          spi_sclk,
  output wire          spi_mosi,
  input  wire          spi_miso,
  inout  wire [0:0]    i2c_scl,
  inout  wire [0:0]    i2c_sda
);

  wire       [19:0]   axi_apbBridge_io_axi_aw_payload_addr;
  wire       [19:0]   axi_apbBridge_io_axi_ar_payload_addr;
  wire       [3:0]    axiIn_readOnly_decoder_io_outputs_0_r_payload_id;
  wire       [3:0]    axiIn_readOnly_decoder_io_outputs_1_r_payload_id;
  wire       [3:0]    axiIn_readOnly_decoder_io_outputs_2_r_payload_id;
  wire       [3:0]    axiIn_readOnly_decoder_io_outputs_3_r_payload_id;
  wire       [3:0]    axiIn_writeOnly_decoder_io_outputs_0_b_payload_id;
  wire       [3:0]    axiIn_writeOnly_decoder_io_outputs_1_b_payload_id;
  wire       [3:0]    axiIn_writeOnly_decoder_io_outputs_2_b_payload_id;
  wire       [3:0]    axiIn_writeOnly_decoder_io_outputs_3_b_payload_id;
  wire       [4:0]    axi_uartCtrl_io_apb_PADDR;
  wire       [7:0]    axi_i2cCtrl_io_apb_PADDR;
  wire       [7:0]    axi_spiCtrl_io_apb_PADDR;
  wire       [7:0]    axi_timerCtrl_io_apb_PADDR;
  wire                axi_apbBridge_io_axi_ar_ready;
  wire                axi_apbBridge_io_axi_aw_ready;
  wire                axi_apbBridge_io_axi_w_ready;
  wire                axi_apbBridge_io_axi_r_valid;
  wire       [31:0]   axi_apbBridge_io_axi_r_payload_data;
  wire       [3:0]    axi_apbBridge_io_axi_r_payload_id;
  wire       [1:0]    axi_apbBridge_io_axi_r_payload_resp;
  wire                axi_apbBridge_io_axi_r_payload_last;
  wire                axi_apbBridge_io_axi_b_valid;
  wire       [3:0]    axi_apbBridge_io_axi_b_payload_id;
  wire       [1:0]    axi_apbBridge_io_axi_b_payload_resp;
  wire       [19:0]   axi_apbBridge_io_apb_PADDR;
  wire       [0:0]    axi_apbBridge_io_apb_PSEL;
  wire                axi_apbBridge_io_apb_PENABLE;
  wire                axi_apbBridge_io_apb_PWRITE;
  wire       [31:0]   axi_apbBridge_io_apb_PWDATA;
  wire                axiIn_readOnly_decoder_io_input_ar_ready;
  wire                axiIn_readOnly_decoder_io_input_r_valid;
  wire       [31:0]   axiIn_readOnly_decoder_io_input_r_payload_data;
  wire       [3:0]    axiIn_readOnly_decoder_io_input_r_payload_id;
  wire       [1:0]    axiIn_readOnly_decoder_io_input_r_payload_resp;
  wire                axiIn_readOnly_decoder_io_input_r_payload_last;
  wire                axiIn_readOnly_decoder_io_outputs_0_ar_valid;
  wire       [31:0]   axiIn_readOnly_decoder_io_outputs_0_ar_payload_addr;
  wire       [3:0]    axiIn_readOnly_decoder_io_outputs_0_ar_payload_id;
  wire       [7:0]    axiIn_readOnly_decoder_io_outputs_0_ar_payload_len;
  wire       [2:0]    axiIn_readOnly_decoder_io_outputs_0_ar_payload_size;
  wire       [1:0]    axiIn_readOnly_decoder_io_outputs_0_ar_payload_burst;
  wire       [0:0]    axiIn_readOnly_decoder_io_outputs_0_ar_payload_lock;
  wire       [3:0]    axiIn_readOnly_decoder_io_outputs_0_ar_payload_cache;
  wire       [2:0]    axiIn_readOnly_decoder_io_outputs_0_ar_payload_prot;
  wire                axiIn_readOnly_decoder_io_outputs_0_r_ready;
  wire                axiIn_readOnly_decoder_io_outputs_1_ar_valid;
  wire       [31:0]   axiIn_readOnly_decoder_io_outputs_1_ar_payload_addr;
  wire       [3:0]    axiIn_readOnly_decoder_io_outputs_1_ar_payload_id;
  wire       [7:0]    axiIn_readOnly_decoder_io_outputs_1_ar_payload_len;
  wire       [2:0]    axiIn_readOnly_decoder_io_outputs_1_ar_payload_size;
  wire       [1:0]    axiIn_readOnly_decoder_io_outputs_1_ar_payload_burst;
  wire       [0:0]    axiIn_readOnly_decoder_io_outputs_1_ar_payload_lock;
  wire       [3:0]    axiIn_readOnly_decoder_io_outputs_1_ar_payload_cache;
  wire       [2:0]    axiIn_readOnly_decoder_io_outputs_1_ar_payload_prot;
  wire                axiIn_readOnly_decoder_io_outputs_1_r_ready;
  wire                axiIn_readOnly_decoder_io_outputs_2_ar_valid;
  wire       [31:0]   axiIn_readOnly_decoder_io_outputs_2_ar_payload_addr;
  wire       [3:0]    axiIn_readOnly_decoder_io_outputs_2_ar_payload_id;
  wire       [7:0]    axiIn_readOnly_decoder_io_outputs_2_ar_payload_len;
  wire       [2:0]    axiIn_readOnly_decoder_io_outputs_2_ar_payload_size;
  wire       [1:0]    axiIn_readOnly_decoder_io_outputs_2_ar_payload_burst;
  wire       [0:0]    axiIn_readOnly_decoder_io_outputs_2_ar_payload_lock;
  wire       [3:0]    axiIn_readOnly_decoder_io_outputs_2_ar_payload_cache;
  wire       [2:0]    axiIn_readOnly_decoder_io_outputs_2_ar_payload_prot;
  wire                axiIn_readOnly_decoder_io_outputs_2_r_ready;
  wire                axiIn_readOnly_decoder_io_outputs_3_ar_valid;
  wire       [31:0]   axiIn_readOnly_decoder_io_outputs_3_ar_payload_addr;
  wire       [3:0]    axiIn_readOnly_decoder_io_outputs_3_ar_payload_id;
  wire       [7:0]    axiIn_readOnly_decoder_io_outputs_3_ar_payload_len;
  wire       [2:0]    axiIn_readOnly_decoder_io_outputs_3_ar_payload_size;
  wire       [1:0]    axiIn_readOnly_decoder_io_outputs_3_ar_payload_burst;
  wire       [0:0]    axiIn_readOnly_decoder_io_outputs_3_ar_payload_lock;
  wire       [3:0]    axiIn_readOnly_decoder_io_outputs_3_ar_payload_cache;
  wire       [2:0]    axiIn_readOnly_decoder_io_outputs_3_ar_payload_prot;
  wire                axiIn_readOnly_decoder_io_outputs_3_r_ready;
  wire                axiIn_readOnly_decoder_io_outputs_4_ar_valid;
  wire       [31:0]   axiIn_readOnly_decoder_io_outputs_4_ar_payload_addr;
  wire       [3:0]    axiIn_readOnly_decoder_io_outputs_4_ar_payload_id;
  wire       [7:0]    axiIn_readOnly_decoder_io_outputs_4_ar_payload_len;
  wire       [2:0]    axiIn_readOnly_decoder_io_outputs_4_ar_payload_size;
  wire       [1:0]    axiIn_readOnly_decoder_io_outputs_4_ar_payload_burst;
  wire       [0:0]    axiIn_readOnly_decoder_io_outputs_4_ar_payload_lock;
  wire       [3:0]    axiIn_readOnly_decoder_io_outputs_4_ar_payload_cache;
  wire       [2:0]    axiIn_readOnly_decoder_io_outputs_4_ar_payload_prot;
  wire                axiIn_readOnly_decoder_io_outputs_4_r_ready;
  wire                axiIn_writeOnly_decoder_io_input_aw_ready;
  wire                axiIn_writeOnly_decoder_io_input_w_ready;
  wire                axiIn_writeOnly_decoder_io_input_b_valid;
  wire       [3:0]    axiIn_writeOnly_decoder_io_input_b_payload_id;
  wire       [1:0]    axiIn_writeOnly_decoder_io_input_b_payload_resp;
  wire                axiIn_writeOnly_decoder_io_outputs_0_aw_valid;
  wire       [31:0]   axiIn_writeOnly_decoder_io_outputs_0_aw_payload_addr;
  wire       [3:0]    axiIn_writeOnly_decoder_io_outputs_0_aw_payload_id;
  wire       [7:0]    axiIn_writeOnly_decoder_io_outputs_0_aw_payload_len;
  wire       [2:0]    axiIn_writeOnly_decoder_io_outputs_0_aw_payload_size;
  wire       [1:0]    axiIn_writeOnly_decoder_io_outputs_0_aw_payload_burst;
  wire       [0:0]    axiIn_writeOnly_decoder_io_outputs_0_aw_payload_lock;
  wire       [3:0]    axiIn_writeOnly_decoder_io_outputs_0_aw_payload_cache;
  wire       [2:0]    axiIn_writeOnly_decoder_io_outputs_0_aw_payload_prot;
  wire                axiIn_writeOnly_decoder_io_outputs_0_w_valid;
  wire       [31:0]   axiIn_writeOnly_decoder_io_outputs_0_w_payload_data;
  wire       [3:0]    axiIn_writeOnly_decoder_io_outputs_0_w_payload_strb;
  wire                axiIn_writeOnly_decoder_io_outputs_0_w_payload_last;
  wire                axiIn_writeOnly_decoder_io_outputs_0_b_ready;
  wire                axiIn_writeOnly_decoder_io_outputs_1_aw_valid;
  wire       [31:0]   axiIn_writeOnly_decoder_io_outputs_1_aw_payload_addr;
  wire       [3:0]    axiIn_writeOnly_decoder_io_outputs_1_aw_payload_id;
  wire       [7:0]    axiIn_writeOnly_decoder_io_outputs_1_aw_payload_len;
  wire       [2:0]    axiIn_writeOnly_decoder_io_outputs_1_aw_payload_size;
  wire       [1:0]    axiIn_writeOnly_decoder_io_outputs_1_aw_payload_burst;
  wire       [0:0]    axiIn_writeOnly_decoder_io_outputs_1_aw_payload_lock;
  wire       [3:0]    axiIn_writeOnly_decoder_io_outputs_1_aw_payload_cache;
  wire       [2:0]    axiIn_writeOnly_decoder_io_outputs_1_aw_payload_prot;
  wire                axiIn_writeOnly_decoder_io_outputs_1_w_valid;
  wire       [31:0]   axiIn_writeOnly_decoder_io_outputs_1_w_payload_data;
  wire       [3:0]    axiIn_writeOnly_decoder_io_outputs_1_w_payload_strb;
  wire                axiIn_writeOnly_decoder_io_outputs_1_w_payload_last;
  wire                axiIn_writeOnly_decoder_io_outputs_1_b_ready;
  wire                axiIn_writeOnly_decoder_io_outputs_2_aw_valid;
  wire       [31:0]   axiIn_writeOnly_decoder_io_outputs_2_aw_payload_addr;
  wire       [3:0]    axiIn_writeOnly_decoder_io_outputs_2_aw_payload_id;
  wire       [7:0]    axiIn_writeOnly_decoder_io_outputs_2_aw_payload_len;
  wire       [2:0]    axiIn_writeOnly_decoder_io_outputs_2_aw_payload_size;
  wire       [1:0]    axiIn_writeOnly_decoder_io_outputs_2_aw_payload_burst;
  wire       [0:0]    axiIn_writeOnly_decoder_io_outputs_2_aw_payload_lock;
  wire       [3:0]    axiIn_writeOnly_decoder_io_outputs_2_aw_payload_cache;
  wire       [2:0]    axiIn_writeOnly_decoder_io_outputs_2_aw_payload_prot;
  wire                axiIn_writeOnly_decoder_io_outputs_2_w_valid;
  wire       [31:0]   axiIn_writeOnly_decoder_io_outputs_2_w_payload_data;
  wire       [3:0]    axiIn_writeOnly_decoder_io_outputs_2_w_payload_strb;
  wire                axiIn_writeOnly_decoder_io_outputs_2_w_payload_last;
  wire                axiIn_writeOnly_decoder_io_outputs_2_b_ready;
  wire                axiIn_writeOnly_decoder_io_outputs_3_aw_valid;
  wire       [31:0]   axiIn_writeOnly_decoder_io_outputs_3_aw_payload_addr;
  wire       [3:0]    axiIn_writeOnly_decoder_io_outputs_3_aw_payload_id;
  wire       [7:0]    axiIn_writeOnly_decoder_io_outputs_3_aw_payload_len;
  wire       [2:0]    axiIn_writeOnly_decoder_io_outputs_3_aw_payload_size;
  wire       [1:0]    axiIn_writeOnly_decoder_io_outputs_3_aw_payload_burst;
  wire       [0:0]    axiIn_writeOnly_decoder_io_outputs_3_aw_payload_lock;
  wire       [3:0]    axiIn_writeOnly_decoder_io_outputs_3_aw_payload_cache;
  wire       [2:0]    axiIn_writeOnly_decoder_io_outputs_3_aw_payload_prot;
  wire                axiIn_writeOnly_decoder_io_outputs_3_w_valid;
  wire       [31:0]   axiIn_writeOnly_decoder_io_outputs_3_w_payload_data;
  wire       [3:0]    axiIn_writeOnly_decoder_io_outputs_3_w_payload_strb;
  wire                axiIn_writeOnly_decoder_io_outputs_3_w_payload_last;
  wire                axiIn_writeOnly_decoder_io_outputs_3_b_ready;
  wire                axiIn_writeOnly_decoder_io_outputs_4_aw_valid;
  wire       [31:0]   axiIn_writeOnly_decoder_io_outputs_4_aw_payload_addr;
  wire       [3:0]    axiIn_writeOnly_decoder_io_outputs_4_aw_payload_id;
  wire       [7:0]    axiIn_writeOnly_decoder_io_outputs_4_aw_payload_len;
  wire       [2:0]    axiIn_writeOnly_decoder_io_outputs_4_aw_payload_size;
  wire       [1:0]    axiIn_writeOnly_decoder_io_outputs_4_aw_payload_burst;
  wire       [0:0]    axiIn_writeOnly_decoder_io_outputs_4_aw_payload_lock;
  wire       [3:0]    axiIn_writeOnly_decoder_io_outputs_4_aw_payload_cache;
  wire       [2:0]    axiIn_writeOnly_decoder_io_outputs_4_aw_payload_prot;
  wire                axiIn_writeOnly_decoder_io_outputs_4_w_valid;
  wire       [31:0]   axiIn_writeOnly_decoder_io_outputs_4_w_payload_data;
  wire       [3:0]    axiIn_writeOnly_decoder_io_outputs_4_w_payload_strb;
  wire                axiIn_writeOnly_decoder_io_outputs_4_w_payload_last;
  wire                axiIn_writeOnly_decoder_io_outputs_4_b_ready;
  wire                axi_uartCtrl_io_apb_PREADY;
  wire       [31:0]   axi_uartCtrl_io_apb_PRDATA;
  wire                axi_uartCtrl_io_uart_txd;
  wire                axi_uartCtrl_io_interrupt;
  wire                axi_i2cCtrl_io_apb_PREADY;
  wire       [31:0]   axi_i2cCtrl_io_apb_PRDATA;
  wire                axi_i2cCtrl_io_i2c_scl_write;
  wire                axi_i2cCtrl_io_i2c_sda_write;
  wire                axi_i2cCtrl_io_interrupt;
  wire                axi_spiCtrl_io_apb_PREADY;
  wire       [31:0]   axi_spiCtrl_io_apb_PRDATA;
  wire                axi_spiCtrl_io_spi_sclk;
  wire                axi_spiCtrl_io_spi_mosi;
  wire       [0:0]    axi_spiCtrl_io_spi_ss;
  wire                axi_spiCtrl_io_interrupt;
  wire                axi_timerCtrl_io_apb_PREADY;
  wire       [31:0]   axi_timerCtrl_io_apb_PRDATA;
  wire                axi_timerCtrl_io_apb_PSLVERROR;
  wire                axi_timerCtrl_io_interrupt;
  wire                io_apb_decoder_io_input_PREADY;
  wire       [31:0]   io_apb_decoder_io_input_PRDATA;
  wire                io_apb_decoder_io_input_PSLVERROR;
  wire       [19:0]   io_apb_decoder_io_output_PADDR;
  wire       [3:0]    io_apb_decoder_io_output_PSEL;
  wire                io_apb_decoder_io_output_PENABLE;
  wire                io_apb_decoder_io_output_PWRITE;
  wire       [31:0]   io_apb_decoder_io_output_PWDATA;
  wire                apb3Router_1_io_input_PREADY;
  wire       [31:0]   apb3Router_1_io_input_PRDATA;
  wire                apb3Router_1_io_input_PSLVERROR;
  wire       [19:0]   apb3Router_1_io_outputs_0_PADDR;
  wire       [0:0]    apb3Router_1_io_outputs_0_PSEL;
  wire                apb3Router_1_io_outputs_0_PENABLE;
  wire                apb3Router_1_io_outputs_0_PWRITE;
  wire       [31:0]   apb3Router_1_io_outputs_0_PWDATA;
  wire       [19:0]   apb3Router_1_io_outputs_1_PADDR;
  wire       [0:0]    apb3Router_1_io_outputs_1_PSEL;
  wire                apb3Router_1_io_outputs_1_PENABLE;
  wire                apb3Router_1_io_outputs_1_PWRITE;
  wire       [31:0]   apb3Router_1_io_outputs_1_PWDATA;
  wire       [19:0]   apb3Router_1_io_outputs_2_PADDR;
  wire       [0:0]    apb3Router_1_io_outputs_2_PSEL;
  wire                apb3Router_1_io_outputs_2_PENABLE;
  wire                apb3Router_1_io_outputs_2_PWRITE;
  wire       [31:0]   apb3Router_1_io_outputs_2_PWDATA;
  wire       [19:0]   apb3Router_1_io_outputs_3_PADDR;
  wire       [0:0]    apb3Router_1_io_outputs_3_PSEL;
  wire                apb3Router_1_io_outputs_3_PENABLE;
  wire                apb3Router_1_io_outputs_3_PWRITE;
  wire       [31:0]   apb3Router_1_io_outputs_3_PWDATA;
  wire       [0:0]    _zz_when_InOutWrapper_l15_2;
  wire       [0:0]    _zz_when_InOutWrapper_l15_1_1;
  wire       [0:0]    _zz_i2c_scl_1;
  wire       [0:0]    _zz_i2c_sda_1;
  reg                 _zz_i2c_sda;
  reg                 _zz_i2c_scl;
  wire                _zz_when_InOutWrapper_l15;
  wire                _zz_io_i2c_sda_read;
  wire                _zz_when_InOutWrapper_l15_1;
  wire                _zz_io_i2c_scl_read;
  wire                axiIn_readOnly_ar_valid;
  wire                axiIn_readOnly_ar_ready;
  wire       [31:0]   axiIn_readOnly_ar_payload_addr;
  wire       [3:0]    axiIn_readOnly_ar_payload_id;
  wire       [7:0]    axiIn_readOnly_ar_payload_len;
  wire       [2:0]    axiIn_readOnly_ar_payload_size;
  wire       [1:0]    axiIn_readOnly_ar_payload_burst;
  wire       [0:0]    axiIn_readOnly_ar_payload_lock;
  wire       [3:0]    axiIn_readOnly_ar_payload_cache;
  wire       [2:0]    axiIn_readOnly_ar_payload_prot;
  wire                axiIn_readOnly_r_valid;
  wire                axiIn_readOnly_r_ready;
  wire       [31:0]   axiIn_readOnly_r_payload_data;
  wire       [3:0]    axiIn_readOnly_r_payload_id;
  wire       [1:0]    axiIn_readOnly_r_payload_resp;
  wire                axiIn_readOnly_r_payload_last;
  wire                axiIn_writeOnly_aw_valid;
  wire                axiIn_writeOnly_aw_ready;
  wire       [31:0]   axiIn_writeOnly_aw_payload_addr;
  wire       [3:0]    axiIn_writeOnly_aw_payload_id;
  wire       [7:0]    axiIn_writeOnly_aw_payload_len;
  wire       [2:0]    axiIn_writeOnly_aw_payload_size;
  wire       [1:0]    axiIn_writeOnly_aw_payload_burst;
  wire       [0:0]    axiIn_writeOnly_aw_payload_lock;
  wire       [3:0]    axiIn_writeOnly_aw_payload_cache;
  wire       [2:0]    axiIn_writeOnly_aw_payload_prot;
  wire                axiIn_writeOnly_w_valid;
  wire                axiIn_writeOnly_w_ready;
  wire       [31:0]   axiIn_writeOnly_w_payload_data;
  wire       [3:0]    axiIn_writeOnly_w_payload_strb;
  wire                axiIn_writeOnly_w_payload_last;
  wire                axiIn_writeOnly_b_valid;
  wire                axiIn_writeOnly_b_ready;
  wire       [3:0]    axiIn_writeOnly_b_payload_id;
  wire       [1:0]    axiIn_writeOnly_b_payload_resp;
  wire                toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_valid;
  wire                toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_ready;
  wire       [31:0]   toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_addr;
  wire       [3:0]    toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_id;
  wire       [7:0]    toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_len;
  wire       [2:0]    toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_size;
  wire       [1:0]    toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_burst;
  wire       [0:0]    toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_lock;
  wire       [3:0]    toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_cache;
  wire       [2:0]    toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_prot;
  reg                 toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_rValid;
  wire                toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_fire;
  wire                toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_valid;
  wire                toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_ready;
  wire       [31:0]   toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_payload_addr;
  wire       [3:0]    toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_payload_id;
  wire       [7:0]    toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_payload_len;
  wire       [2:0]    toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_payload_size;
  wire       [1:0]    toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_payload_burst;
  wire       [0:0]    toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_payload_lock;
  wire       [3:0]    toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_payload_cache;
  wire       [2:0]    toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_payload_prot;
  reg                 toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_rValid;
  wire                toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_fire;
  wire                toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_valid;
  wire                toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_ready;
  wire       [31:0]   toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_payload_addr;
  wire       [3:0]    toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_payload_id;
  wire       [7:0]    toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_payload_len;
  wire       [2:0]    toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_payload_size;
  wire       [1:0]    toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_payload_burst;
  wire       [0:0]    toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_payload_lock;
  wire       [3:0]    toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_payload_cache;
  wire       [2:0]    toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_payload_prot;
  reg                 toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_rValid;
  wire                toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_fire;
  wire                toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_valid;
  wire                toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_ready;
  wire       [31:0]   toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_payload_addr;
  wire       [3:0]    toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_payload_id;
  wire       [7:0]    toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_payload_len;
  wire       [2:0]    toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_payload_size;
  wire       [1:0]    toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_payload_burst;
  wire       [0:0]    toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_payload_lock;
  wire       [3:0]    toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_payload_cache;
  wire       [2:0]    toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_payload_prot;
  reg                 toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_rValid;
  wire                toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_fire;
  wire                toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_valid;
  wire                toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_ready;
  wire       [31:0]   toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_addr;
  wire       [3:0]    toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_id;
  wire       [7:0]    toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_len;
  wire       [2:0]    toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_size;
  wire       [1:0]    toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_burst;
  wire       [0:0]    toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_lock;
  wire       [3:0]    toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_cache;
  wire       [2:0]    toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_prot;
  reg                 toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_rValid;
  wire                toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_fire;
  wire                toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_valid;
  wire                toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_ready;
  wire       [31:0]   toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_payload_addr;
  wire       [3:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_payload_id;
  wire       [7:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_payload_len;
  wire       [2:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_payload_size;
  wire       [1:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_payload_burst;
  wire       [0:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_payload_lock;
  wire       [3:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_payload_cache;
  wire       [2:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_payload_prot;
  reg                 toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_rValid;
  wire                toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_fire;
  wire                toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_valid;
  wire                toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_ready;
  wire       [31:0]   toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_payload_addr;
  wire       [3:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_payload_id;
  wire       [7:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_payload_len;
  wire       [2:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_payload_size;
  wire       [1:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_payload_burst;
  wire       [0:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_payload_lock;
  wire       [3:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_payload_cache;
  wire       [2:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_payload_prot;
  reg                 toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_rValid;
  wire                toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_fire;
  wire                toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_valid;
  wire                toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_ready;
  wire       [31:0]   toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_payload_addr;
  wire       [3:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_payload_id;
  wire       [7:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_payload_len;
  wire       [2:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_payload_size;
  wire       [1:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_payload_burst;
  wire       [0:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_payload_lock;
  wire       [3:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_payload_cache;
  wire       [2:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_payload_prot;
  reg                 toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_rValid;
  wire                toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_fire;
  wire                toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_valid;
  wire                toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_ready;
  wire       [31:0]   toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_payload_addr;
  wire       [3:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_payload_id;
  wire       [7:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_payload_len;
  wire       [2:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_payload_size;
  wire       [1:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_payload_burst;
  wire       [0:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_payload_lock;
  wire       [3:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_payload_cache;
  wire       [2:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_payload_prot;
  reg                 toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_rValid;
  wire                toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_fire;
  wire                toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_valid;
  wire                toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_ready;
  wire       [31:0]   toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_payload_addr;
  wire       [3:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_payload_id;
  wire       [7:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_payload_len;
  wire       [2:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_payload_size;
  wire       [1:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_payload_burst;
  wire       [0:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_payload_lock;
  wire       [3:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_payload_cache;
  wire       [2:0]    toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_payload_prot;
  reg                 toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_rValid;
  wire                toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_fire;
  wire       [0:0]    _zz_io_i2c_scl_read_1;
  wire                when_InOutWrapper_l15;
  wire       [0:0]    _zz_io_i2c_sda_read_1;
  wire                when_InOutWrapper_l15_1;

  assign _zz_when_InOutWrapper_l15_2 = (~ _zz_when_InOutWrapper_l15_1);
  assign _zz_when_InOutWrapper_l15_1_1 = (~ _zz_when_InOutWrapper_l15);
  assign _zz_i2c_scl_1 = 1'b0;
  assign _zz_i2c_sda_1 = 1'b0;
  Axi4ToApb3Bridge axi_apbBridge (
    .io_axi_aw_valid         (toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_valid             ), //i
    .io_axi_aw_ready         (axi_apbBridge_io_axi_aw_ready                                                ), //o
    .io_axi_aw_payload_addr  (axi_apbBridge_io_axi_aw_payload_addr[19:0]                                   ), //i
    .io_axi_aw_payload_id    (toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_payload_id[3:0]   ), //i
    .io_axi_aw_payload_len   (toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_payload_len[7:0]  ), //i
    .io_axi_aw_payload_size  (toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_payload_size[2:0] ), //i
    .io_axi_aw_payload_burst (toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_payload_burst[1:0]), //i
    .io_axi_aw_payload_lock  (toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_payload_lock      ), //i
    .io_axi_aw_payload_cache (toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_payload_cache[3:0]), //i
    .io_axi_aw_payload_prot  (toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_payload_prot[2:0] ), //i
    .io_axi_w_valid          (axiIn_writeOnly_decoder_io_outputs_4_w_valid                                 ), //i
    .io_axi_w_ready          (axi_apbBridge_io_axi_w_ready                                                 ), //o
    .io_axi_w_payload_data   (axiIn_writeOnly_decoder_io_outputs_4_w_payload_data[31:0]                    ), //i
    .io_axi_w_payload_strb   (axiIn_writeOnly_decoder_io_outputs_4_w_payload_strb[3:0]                     ), //i
    .io_axi_w_payload_last   (axiIn_writeOnly_decoder_io_outputs_4_w_payload_last                          ), //i
    .io_axi_b_valid          (axi_apbBridge_io_axi_b_valid                                                 ), //o
    .io_axi_b_ready          (axiIn_writeOnly_decoder_io_outputs_4_b_ready                                 ), //i
    .io_axi_b_payload_id     (axi_apbBridge_io_axi_b_payload_id[3:0]                                       ), //o
    .io_axi_b_payload_resp   (axi_apbBridge_io_axi_b_payload_resp[1:0]                                     ), //o
    .io_axi_ar_valid         (toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_valid              ), //i
    .io_axi_ar_ready         (axi_apbBridge_io_axi_ar_ready                                                ), //o
    .io_axi_ar_payload_addr  (axi_apbBridge_io_axi_ar_payload_addr[19:0]                                   ), //i
    .io_axi_ar_payload_id    (toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_id[3:0]    ), //i
    .io_axi_ar_payload_len   (toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_len[7:0]   ), //i
    .io_axi_ar_payload_size  (toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_size[2:0]  ), //i
    .io_axi_ar_payload_burst (toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_burst[1:0] ), //i
    .io_axi_ar_payload_lock  (toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_lock       ), //i
    .io_axi_ar_payload_cache (toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_cache[3:0] ), //i
    .io_axi_ar_payload_prot  (toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_prot[2:0]  ), //i
    .io_axi_r_valid          (axi_apbBridge_io_axi_r_valid                                                 ), //o
    .io_axi_r_ready          (axiIn_readOnly_decoder_io_outputs_4_r_ready                                  ), //i
    .io_axi_r_payload_data   (axi_apbBridge_io_axi_r_payload_data[31:0]                                    ), //o
    .io_axi_r_payload_id     (axi_apbBridge_io_axi_r_payload_id[3:0]                                       ), //o
    .io_axi_r_payload_resp   (axi_apbBridge_io_axi_r_payload_resp[1:0]                                     ), //o
    .io_axi_r_payload_last   (axi_apbBridge_io_axi_r_payload_last                                          ), //o
    .io_apb_PADDR            (axi_apbBridge_io_apb_PADDR[19:0]                                             ), //o
    .io_apb_PSEL             (axi_apbBridge_io_apb_PSEL                                                    ), //o
    .io_apb_PENABLE          (axi_apbBridge_io_apb_PENABLE                                                 ), //o
    .io_apb_PREADY           (io_apb_decoder_io_input_PREADY                                               ), //i
    .io_apb_PWRITE           (axi_apbBridge_io_apb_PWRITE                                                  ), //o
    .io_apb_PWDATA           (axi_apbBridge_io_apb_PWDATA[31:0]                                            ), //o
    .io_apb_PRDATA           (io_apb_decoder_io_input_PRDATA[31:0]                                         ), //i
    .io_apb_PSLVERROR        (io_apb_decoder_io_input_PSLVERROR                                            ), //i
    .clk                     (clk                                                                          ), //i
    .resetn                  (resetn                                                                       )  //i
  );
  Axi4ReadOnlyDecoder axiIn_readOnly_decoder (
    .io_input_ar_valid             (axiIn_readOnly_ar_valid                                       ), //i
    .io_input_ar_ready             (axiIn_readOnly_decoder_io_input_ar_ready                      ), //o
    .io_input_ar_payload_addr      (axiIn_readOnly_ar_payload_addr[31:0]                          ), //i
    .io_input_ar_payload_id        (axiIn_readOnly_ar_payload_id[3:0]                             ), //i
    .io_input_ar_payload_len       (axiIn_readOnly_ar_payload_len[7:0]                            ), //i
    .io_input_ar_payload_size      (axiIn_readOnly_ar_payload_size[2:0]                           ), //i
    .io_input_ar_payload_burst     (axiIn_readOnly_ar_payload_burst[1:0]                          ), //i
    .io_input_ar_payload_lock      (axiIn_readOnly_ar_payload_lock                                ), //i
    .io_input_ar_payload_cache     (axiIn_readOnly_ar_payload_cache[3:0]                          ), //i
    .io_input_ar_payload_prot      (axiIn_readOnly_ar_payload_prot[2:0]                           ), //i
    .io_input_r_valid              (axiIn_readOnly_decoder_io_input_r_valid                       ), //o
    .io_input_r_ready              (axiIn_readOnly_r_ready                                        ), //i
    .io_input_r_payload_data       (axiIn_readOnly_decoder_io_input_r_payload_data[31:0]          ), //o
    .io_input_r_payload_id         (axiIn_readOnly_decoder_io_input_r_payload_id[3:0]             ), //o
    .io_input_r_payload_resp       (axiIn_readOnly_decoder_io_input_r_payload_resp[1:0]           ), //o
    .io_input_r_payload_last       (axiIn_readOnly_decoder_io_input_r_payload_last                ), //o
    .io_outputs_0_ar_valid         (axiIn_readOnly_decoder_io_outputs_0_ar_valid                  ), //o
    .io_outputs_0_ar_ready         (toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_fire), //i
    .io_outputs_0_ar_payload_addr  (axiIn_readOnly_decoder_io_outputs_0_ar_payload_addr[31:0]     ), //o
    .io_outputs_0_ar_payload_id    (axiIn_readOnly_decoder_io_outputs_0_ar_payload_id[3:0]        ), //o
    .io_outputs_0_ar_payload_len   (axiIn_readOnly_decoder_io_outputs_0_ar_payload_len[7:0]       ), //o
    .io_outputs_0_ar_payload_size  (axiIn_readOnly_decoder_io_outputs_0_ar_payload_size[2:0]      ), //o
    .io_outputs_0_ar_payload_burst (axiIn_readOnly_decoder_io_outputs_0_ar_payload_burst[1:0]     ), //o
    .io_outputs_0_ar_payload_lock  (axiIn_readOnly_decoder_io_outputs_0_ar_payload_lock           ), //o
    .io_outputs_0_ar_payload_cache (axiIn_readOnly_decoder_io_outputs_0_ar_payload_cache[3:0]     ), //o
    .io_outputs_0_ar_payload_prot  (axiIn_readOnly_decoder_io_outputs_0_ar_payload_prot[2:0]      ), //o
    .io_outputs_0_r_valid          (axiOut_0_rvalid                                               ), //i
    .io_outputs_0_r_ready          (axiIn_readOnly_decoder_io_outputs_0_r_ready                   ), //o
    .io_outputs_0_r_payload_data   (axiOut_0_rdata[31:0]                                          ), //i
    .io_outputs_0_r_payload_id     (axiIn_readOnly_decoder_io_outputs_0_r_payload_id[3:0]         ), //i
    .io_outputs_0_r_payload_resp   (axiOut_0_rresp[1:0]                                           ), //i
    .io_outputs_0_r_payload_last   (axiOut_0_rlast                                                ), //i
    .io_outputs_1_ar_valid         (axiIn_readOnly_decoder_io_outputs_1_ar_valid                  ), //o
    .io_outputs_1_ar_ready         (toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_fire), //i
    .io_outputs_1_ar_payload_addr  (axiIn_readOnly_decoder_io_outputs_1_ar_payload_addr[31:0]     ), //o
    .io_outputs_1_ar_payload_id    (axiIn_readOnly_decoder_io_outputs_1_ar_payload_id[3:0]        ), //o
    .io_outputs_1_ar_payload_len   (axiIn_readOnly_decoder_io_outputs_1_ar_payload_len[7:0]       ), //o
    .io_outputs_1_ar_payload_size  (axiIn_readOnly_decoder_io_outputs_1_ar_payload_size[2:0]      ), //o
    .io_outputs_1_ar_payload_burst (axiIn_readOnly_decoder_io_outputs_1_ar_payload_burst[1:0]     ), //o
    .io_outputs_1_ar_payload_lock  (axiIn_readOnly_decoder_io_outputs_1_ar_payload_lock           ), //o
    .io_outputs_1_ar_payload_cache (axiIn_readOnly_decoder_io_outputs_1_ar_payload_cache[3:0]     ), //o
    .io_outputs_1_ar_payload_prot  (axiIn_readOnly_decoder_io_outputs_1_ar_payload_prot[2:0]      ), //o
    .io_outputs_1_r_valid          (axiOut_1_rvalid                                               ), //i
    .io_outputs_1_r_ready          (axiIn_readOnly_decoder_io_outputs_1_r_ready                   ), //o
    .io_outputs_1_r_payload_data   (axiOut_1_rdata[31:0]                                          ), //i
    .io_outputs_1_r_payload_id     (axiIn_readOnly_decoder_io_outputs_1_r_payload_id[3:0]         ), //i
    .io_outputs_1_r_payload_resp   (axiOut_1_rresp[1:0]                                           ), //i
    .io_outputs_1_r_payload_last   (axiOut_1_rlast                                                ), //i
    .io_outputs_2_ar_valid         (axiIn_readOnly_decoder_io_outputs_2_ar_valid                  ), //o
    .io_outputs_2_ar_ready         (toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_fire), //i
    .io_outputs_2_ar_payload_addr  (axiIn_readOnly_decoder_io_outputs_2_ar_payload_addr[31:0]     ), //o
    .io_outputs_2_ar_payload_id    (axiIn_readOnly_decoder_io_outputs_2_ar_payload_id[3:0]        ), //o
    .io_outputs_2_ar_payload_len   (axiIn_readOnly_decoder_io_outputs_2_ar_payload_len[7:0]       ), //o
    .io_outputs_2_ar_payload_size  (axiIn_readOnly_decoder_io_outputs_2_ar_payload_size[2:0]      ), //o
    .io_outputs_2_ar_payload_burst (axiIn_readOnly_decoder_io_outputs_2_ar_payload_burst[1:0]     ), //o
    .io_outputs_2_ar_payload_lock  (axiIn_readOnly_decoder_io_outputs_2_ar_payload_lock           ), //o
    .io_outputs_2_ar_payload_cache (axiIn_readOnly_decoder_io_outputs_2_ar_payload_cache[3:0]     ), //o
    .io_outputs_2_ar_payload_prot  (axiIn_readOnly_decoder_io_outputs_2_ar_payload_prot[2:0]      ), //o
    .io_outputs_2_r_valid          (axiOut_2_rvalid                                               ), //i
    .io_outputs_2_r_ready          (axiIn_readOnly_decoder_io_outputs_2_r_ready                   ), //o
    .io_outputs_2_r_payload_data   (axiOut_2_rdata[31:0]                                          ), //i
    .io_outputs_2_r_payload_id     (axiIn_readOnly_decoder_io_outputs_2_r_payload_id[3:0]         ), //i
    .io_outputs_2_r_payload_resp   (axiOut_2_rresp[1:0]                                           ), //i
    .io_outputs_2_r_payload_last   (axiOut_2_rlast                                                ), //i
    .io_outputs_3_ar_valid         (axiIn_readOnly_decoder_io_outputs_3_ar_valid                  ), //o
    .io_outputs_3_ar_ready         (toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_fire), //i
    .io_outputs_3_ar_payload_addr  (axiIn_readOnly_decoder_io_outputs_3_ar_payload_addr[31:0]     ), //o
    .io_outputs_3_ar_payload_id    (axiIn_readOnly_decoder_io_outputs_3_ar_payload_id[3:0]        ), //o
    .io_outputs_3_ar_payload_len   (axiIn_readOnly_decoder_io_outputs_3_ar_payload_len[7:0]       ), //o
    .io_outputs_3_ar_payload_size  (axiIn_readOnly_decoder_io_outputs_3_ar_payload_size[2:0]      ), //o
    .io_outputs_3_ar_payload_burst (axiIn_readOnly_decoder_io_outputs_3_ar_payload_burst[1:0]     ), //o
    .io_outputs_3_ar_payload_lock  (axiIn_readOnly_decoder_io_outputs_3_ar_payload_lock           ), //o
    .io_outputs_3_ar_payload_cache (axiIn_readOnly_decoder_io_outputs_3_ar_payload_cache[3:0]     ), //o
    .io_outputs_3_ar_payload_prot  (axiIn_readOnly_decoder_io_outputs_3_ar_payload_prot[2:0]      ), //o
    .io_outputs_3_r_valid          (axiOut_3_rvalid                                               ), //i
    .io_outputs_3_r_ready          (axiIn_readOnly_decoder_io_outputs_3_r_ready                   ), //o
    .io_outputs_3_r_payload_data   (axiOut_3_rdata[31:0]                                          ), //i
    .io_outputs_3_r_payload_id     (axiIn_readOnly_decoder_io_outputs_3_r_payload_id[3:0]         ), //i
    .io_outputs_3_r_payload_resp   (axiOut_3_rresp[1:0]                                           ), //i
    .io_outputs_3_r_payload_last   (axiOut_3_rlast                                                ), //i
    .io_outputs_4_ar_valid         (axiIn_readOnly_decoder_io_outputs_4_ar_valid                  ), //o
    .io_outputs_4_ar_ready         (toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_fire), //i
    .io_outputs_4_ar_payload_addr  (axiIn_readOnly_decoder_io_outputs_4_ar_payload_addr[31:0]     ), //o
    .io_outputs_4_ar_payload_id    (axiIn_readOnly_decoder_io_outputs_4_ar_payload_id[3:0]        ), //o
    .io_outputs_4_ar_payload_len   (axiIn_readOnly_decoder_io_outputs_4_ar_payload_len[7:0]       ), //o
    .io_outputs_4_ar_payload_size  (axiIn_readOnly_decoder_io_outputs_4_ar_payload_size[2:0]      ), //o
    .io_outputs_4_ar_payload_burst (axiIn_readOnly_decoder_io_outputs_4_ar_payload_burst[1:0]     ), //o
    .io_outputs_4_ar_payload_lock  (axiIn_readOnly_decoder_io_outputs_4_ar_payload_lock           ), //o
    .io_outputs_4_ar_payload_cache (axiIn_readOnly_decoder_io_outputs_4_ar_payload_cache[3:0]     ), //o
    .io_outputs_4_ar_payload_prot  (axiIn_readOnly_decoder_io_outputs_4_ar_payload_prot[2:0]      ), //o
    .io_outputs_4_r_valid          (axi_apbBridge_io_axi_r_valid                                  ), //i
    .io_outputs_4_r_ready          (axiIn_readOnly_decoder_io_outputs_4_r_ready                   ), //o
    .io_outputs_4_r_payload_data   (axi_apbBridge_io_axi_r_payload_data[31:0]                     ), //i
    .io_outputs_4_r_payload_id     (axi_apbBridge_io_axi_r_payload_id[3:0]                        ), //i
    .io_outputs_4_r_payload_resp   (axi_apbBridge_io_axi_r_payload_resp[1:0]                      ), //i
    .io_outputs_4_r_payload_last   (axi_apbBridge_io_axi_r_payload_last                           ), //i
    .clk                           (clk                                                           ), //i
    .resetn                        (resetn                                                        )  //i
  );
  Axi4WriteOnlyDecoder axiIn_writeOnly_decoder (
    .io_input_aw_valid             (axiIn_writeOnly_aw_valid                                       ), //i
    .io_input_aw_ready             (axiIn_writeOnly_decoder_io_input_aw_ready                      ), //o
    .io_input_aw_payload_addr      (axiIn_writeOnly_aw_payload_addr[31:0]                          ), //i
    .io_input_aw_payload_id        (axiIn_writeOnly_aw_payload_id[3:0]                             ), //i
    .io_input_aw_payload_len       (axiIn_writeOnly_aw_payload_len[7:0]                            ), //i
    .io_input_aw_payload_size      (axiIn_writeOnly_aw_payload_size[2:0]                           ), //i
    .io_input_aw_payload_burst     (axiIn_writeOnly_aw_payload_burst[1:0]                          ), //i
    .io_input_aw_payload_lock      (axiIn_writeOnly_aw_payload_lock                                ), //i
    .io_input_aw_payload_cache     (axiIn_writeOnly_aw_payload_cache[3:0]                          ), //i
    .io_input_aw_payload_prot      (axiIn_writeOnly_aw_payload_prot[2:0]                           ), //i
    .io_input_w_valid              (axiIn_writeOnly_w_valid                                        ), //i
    .io_input_w_ready              (axiIn_writeOnly_decoder_io_input_w_ready                       ), //o
    .io_input_w_payload_data       (axiIn_writeOnly_w_payload_data[31:0]                           ), //i
    .io_input_w_payload_strb       (axiIn_writeOnly_w_payload_strb[3:0]                            ), //i
    .io_input_w_payload_last       (axiIn_writeOnly_w_payload_last                                 ), //i
    .io_input_b_valid              (axiIn_writeOnly_decoder_io_input_b_valid                       ), //o
    .io_input_b_ready              (axiIn_writeOnly_b_ready                                        ), //i
    .io_input_b_payload_id         (axiIn_writeOnly_decoder_io_input_b_payload_id[3:0]             ), //o
    .io_input_b_payload_resp       (axiIn_writeOnly_decoder_io_input_b_payload_resp[1:0]           ), //o
    .io_outputs_0_aw_valid         (axiIn_writeOnly_decoder_io_outputs_0_aw_valid                  ), //o
    .io_outputs_0_aw_ready         (toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_fire), //i
    .io_outputs_0_aw_payload_addr  (axiIn_writeOnly_decoder_io_outputs_0_aw_payload_addr[31:0]     ), //o
    .io_outputs_0_aw_payload_id    (axiIn_writeOnly_decoder_io_outputs_0_aw_payload_id[3:0]        ), //o
    .io_outputs_0_aw_payload_len   (axiIn_writeOnly_decoder_io_outputs_0_aw_payload_len[7:0]       ), //o
    .io_outputs_0_aw_payload_size  (axiIn_writeOnly_decoder_io_outputs_0_aw_payload_size[2:0]      ), //o
    .io_outputs_0_aw_payload_burst (axiIn_writeOnly_decoder_io_outputs_0_aw_payload_burst[1:0]     ), //o
    .io_outputs_0_aw_payload_lock  (axiIn_writeOnly_decoder_io_outputs_0_aw_payload_lock           ), //o
    .io_outputs_0_aw_payload_cache (axiIn_writeOnly_decoder_io_outputs_0_aw_payload_cache[3:0]     ), //o
    .io_outputs_0_aw_payload_prot  (axiIn_writeOnly_decoder_io_outputs_0_aw_payload_prot[2:0]      ), //o
    .io_outputs_0_w_valid          (axiIn_writeOnly_decoder_io_outputs_0_w_valid                   ), //o
    .io_outputs_0_w_ready          (axiOut_0_wready                                                ), //i
    .io_outputs_0_w_payload_data   (axiIn_writeOnly_decoder_io_outputs_0_w_payload_data[31:0]      ), //o
    .io_outputs_0_w_payload_strb   (axiIn_writeOnly_decoder_io_outputs_0_w_payload_strb[3:0]       ), //o
    .io_outputs_0_w_payload_last   (axiIn_writeOnly_decoder_io_outputs_0_w_payload_last            ), //o
    .io_outputs_0_b_valid          (axiOut_0_bvalid                                                ), //i
    .io_outputs_0_b_ready          (axiIn_writeOnly_decoder_io_outputs_0_b_ready                   ), //o
    .io_outputs_0_b_payload_id     (axiIn_writeOnly_decoder_io_outputs_0_b_payload_id[3:0]         ), //i
    .io_outputs_0_b_payload_resp   (axiOut_0_bresp[1:0]                                            ), //i
    .io_outputs_1_aw_valid         (axiIn_writeOnly_decoder_io_outputs_1_aw_valid                  ), //o
    .io_outputs_1_aw_ready         (toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_fire), //i
    .io_outputs_1_aw_payload_addr  (axiIn_writeOnly_decoder_io_outputs_1_aw_payload_addr[31:0]     ), //o
    .io_outputs_1_aw_payload_id    (axiIn_writeOnly_decoder_io_outputs_1_aw_payload_id[3:0]        ), //o
    .io_outputs_1_aw_payload_len   (axiIn_writeOnly_decoder_io_outputs_1_aw_payload_len[7:0]       ), //o
    .io_outputs_1_aw_payload_size  (axiIn_writeOnly_decoder_io_outputs_1_aw_payload_size[2:0]      ), //o
    .io_outputs_1_aw_payload_burst (axiIn_writeOnly_decoder_io_outputs_1_aw_payload_burst[1:0]     ), //o
    .io_outputs_1_aw_payload_lock  (axiIn_writeOnly_decoder_io_outputs_1_aw_payload_lock           ), //o
    .io_outputs_1_aw_payload_cache (axiIn_writeOnly_decoder_io_outputs_1_aw_payload_cache[3:0]     ), //o
    .io_outputs_1_aw_payload_prot  (axiIn_writeOnly_decoder_io_outputs_1_aw_payload_prot[2:0]      ), //o
    .io_outputs_1_w_valid          (axiIn_writeOnly_decoder_io_outputs_1_w_valid                   ), //o
    .io_outputs_1_w_ready          (axiOut_1_wready                                                ), //i
    .io_outputs_1_w_payload_data   (axiIn_writeOnly_decoder_io_outputs_1_w_payload_data[31:0]      ), //o
    .io_outputs_1_w_payload_strb   (axiIn_writeOnly_decoder_io_outputs_1_w_payload_strb[3:0]       ), //o
    .io_outputs_1_w_payload_last   (axiIn_writeOnly_decoder_io_outputs_1_w_payload_last            ), //o
    .io_outputs_1_b_valid          (axiOut_1_bvalid                                                ), //i
    .io_outputs_1_b_ready          (axiIn_writeOnly_decoder_io_outputs_1_b_ready                   ), //o
    .io_outputs_1_b_payload_id     (axiIn_writeOnly_decoder_io_outputs_1_b_payload_id[3:0]         ), //i
    .io_outputs_1_b_payload_resp   (axiOut_1_bresp[1:0]                                            ), //i
    .io_outputs_2_aw_valid         (axiIn_writeOnly_decoder_io_outputs_2_aw_valid                  ), //o
    .io_outputs_2_aw_ready         (toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_fire), //i
    .io_outputs_2_aw_payload_addr  (axiIn_writeOnly_decoder_io_outputs_2_aw_payload_addr[31:0]     ), //o
    .io_outputs_2_aw_payload_id    (axiIn_writeOnly_decoder_io_outputs_2_aw_payload_id[3:0]        ), //o
    .io_outputs_2_aw_payload_len   (axiIn_writeOnly_decoder_io_outputs_2_aw_payload_len[7:0]       ), //o
    .io_outputs_2_aw_payload_size  (axiIn_writeOnly_decoder_io_outputs_2_aw_payload_size[2:0]      ), //o
    .io_outputs_2_aw_payload_burst (axiIn_writeOnly_decoder_io_outputs_2_aw_payload_burst[1:0]     ), //o
    .io_outputs_2_aw_payload_lock  (axiIn_writeOnly_decoder_io_outputs_2_aw_payload_lock           ), //o
    .io_outputs_2_aw_payload_cache (axiIn_writeOnly_decoder_io_outputs_2_aw_payload_cache[3:0]     ), //o
    .io_outputs_2_aw_payload_prot  (axiIn_writeOnly_decoder_io_outputs_2_aw_payload_prot[2:0]      ), //o
    .io_outputs_2_w_valid          (axiIn_writeOnly_decoder_io_outputs_2_w_valid                   ), //o
    .io_outputs_2_w_ready          (axiOut_2_wready                                                ), //i
    .io_outputs_2_w_payload_data   (axiIn_writeOnly_decoder_io_outputs_2_w_payload_data[31:0]      ), //o
    .io_outputs_2_w_payload_strb   (axiIn_writeOnly_decoder_io_outputs_2_w_payload_strb[3:0]       ), //o
    .io_outputs_2_w_payload_last   (axiIn_writeOnly_decoder_io_outputs_2_w_payload_last            ), //o
    .io_outputs_2_b_valid          (axiOut_2_bvalid                                                ), //i
    .io_outputs_2_b_ready          (axiIn_writeOnly_decoder_io_outputs_2_b_ready                   ), //o
    .io_outputs_2_b_payload_id     (axiIn_writeOnly_decoder_io_outputs_2_b_payload_id[3:0]         ), //i
    .io_outputs_2_b_payload_resp   (axiOut_2_bresp[1:0]                                            ), //i
    .io_outputs_3_aw_valid         (axiIn_writeOnly_decoder_io_outputs_3_aw_valid                  ), //o
    .io_outputs_3_aw_ready         (toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_fire), //i
    .io_outputs_3_aw_payload_addr  (axiIn_writeOnly_decoder_io_outputs_3_aw_payload_addr[31:0]     ), //o
    .io_outputs_3_aw_payload_id    (axiIn_writeOnly_decoder_io_outputs_3_aw_payload_id[3:0]        ), //o
    .io_outputs_3_aw_payload_len   (axiIn_writeOnly_decoder_io_outputs_3_aw_payload_len[7:0]       ), //o
    .io_outputs_3_aw_payload_size  (axiIn_writeOnly_decoder_io_outputs_3_aw_payload_size[2:0]      ), //o
    .io_outputs_3_aw_payload_burst (axiIn_writeOnly_decoder_io_outputs_3_aw_payload_burst[1:0]     ), //o
    .io_outputs_3_aw_payload_lock  (axiIn_writeOnly_decoder_io_outputs_3_aw_payload_lock           ), //o
    .io_outputs_3_aw_payload_cache (axiIn_writeOnly_decoder_io_outputs_3_aw_payload_cache[3:0]     ), //o
    .io_outputs_3_aw_payload_prot  (axiIn_writeOnly_decoder_io_outputs_3_aw_payload_prot[2:0]      ), //o
    .io_outputs_3_w_valid          (axiIn_writeOnly_decoder_io_outputs_3_w_valid                   ), //o
    .io_outputs_3_w_ready          (axiOut_3_wready                                                ), //i
    .io_outputs_3_w_payload_data   (axiIn_writeOnly_decoder_io_outputs_3_w_payload_data[31:0]      ), //o
    .io_outputs_3_w_payload_strb   (axiIn_writeOnly_decoder_io_outputs_3_w_payload_strb[3:0]       ), //o
    .io_outputs_3_w_payload_last   (axiIn_writeOnly_decoder_io_outputs_3_w_payload_last            ), //o
    .io_outputs_3_b_valid          (axiOut_3_bvalid                                                ), //i
    .io_outputs_3_b_ready          (axiIn_writeOnly_decoder_io_outputs_3_b_ready                   ), //o
    .io_outputs_3_b_payload_id     (axiIn_writeOnly_decoder_io_outputs_3_b_payload_id[3:0]         ), //i
    .io_outputs_3_b_payload_resp   (axiOut_3_bresp[1:0]                                            ), //i
    .io_outputs_4_aw_valid         (axiIn_writeOnly_decoder_io_outputs_4_aw_valid                  ), //o
    .io_outputs_4_aw_ready         (toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_fire), //i
    .io_outputs_4_aw_payload_addr  (axiIn_writeOnly_decoder_io_outputs_4_aw_payload_addr[31:0]     ), //o
    .io_outputs_4_aw_payload_id    (axiIn_writeOnly_decoder_io_outputs_4_aw_payload_id[3:0]        ), //o
    .io_outputs_4_aw_payload_len   (axiIn_writeOnly_decoder_io_outputs_4_aw_payload_len[7:0]       ), //o
    .io_outputs_4_aw_payload_size  (axiIn_writeOnly_decoder_io_outputs_4_aw_payload_size[2:0]      ), //o
    .io_outputs_4_aw_payload_burst (axiIn_writeOnly_decoder_io_outputs_4_aw_payload_burst[1:0]     ), //o
    .io_outputs_4_aw_payload_lock  (axiIn_writeOnly_decoder_io_outputs_4_aw_payload_lock           ), //o
    .io_outputs_4_aw_payload_cache (axiIn_writeOnly_decoder_io_outputs_4_aw_payload_cache[3:0]     ), //o
    .io_outputs_4_aw_payload_prot  (axiIn_writeOnly_decoder_io_outputs_4_aw_payload_prot[2:0]      ), //o
    .io_outputs_4_w_valid          (axiIn_writeOnly_decoder_io_outputs_4_w_valid                   ), //o
    .io_outputs_4_w_ready          (axi_apbBridge_io_axi_w_ready                                   ), //i
    .io_outputs_4_w_payload_data   (axiIn_writeOnly_decoder_io_outputs_4_w_payload_data[31:0]      ), //o
    .io_outputs_4_w_payload_strb   (axiIn_writeOnly_decoder_io_outputs_4_w_payload_strb[3:0]       ), //o
    .io_outputs_4_w_payload_last   (axiIn_writeOnly_decoder_io_outputs_4_w_payload_last            ), //o
    .io_outputs_4_b_valid          (axi_apbBridge_io_axi_b_valid                                   ), //i
    .io_outputs_4_b_ready          (axiIn_writeOnly_decoder_io_outputs_4_b_ready                   ), //o
    .io_outputs_4_b_payload_id     (axi_apbBridge_io_axi_b_payload_id[3:0]                         ), //i
    .io_outputs_4_b_payload_resp   (axi_apbBridge_io_axi_b_payload_resp[1:0]                       ), //i
    .clk                           (clk                                                            ), //i
    .resetn                        (resetn                                                         )  //i
  );
  Apb3UartCtrl axi_uartCtrl (
    .io_apb_PADDR   (axi_uartCtrl_io_apb_PADDR[4:0]        ), //i
    .io_apb_PSEL    (apb3Router_1_io_outputs_0_PSEL        ), //i
    .io_apb_PENABLE (apb3Router_1_io_outputs_0_PENABLE     ), //i
    .io_apb_PREADY  (axi_uartCtrl_io_apb_PREADY            ), //o
    .io_apb_PWRITE  (apb3Router_1_io_outputs_0_PWRITE      ), //i
    .io_apb_PWDATA  (apb3Router_1_io_outputs_0_PWDATA[31:0]), //i
    .io_apb_PRDATA  (axi_uartCtrl_io_apb_PRDATA[31:0]      ), //o
    .io_uart_txd    (axi_uartCtrl_io_uart_txd              ), //o
    .io_uart_rxd    (uart_rxd                              ), //i
    .io_interrupt   (axi_uartCtrl_io_interrupt             ), //o
    .clk            (clk                                   ), //i
    .resetn         (resetn                                )  //i
  );
  Apb3I2cCtrl axi_i2cCtrl (
    .io_apb_PADDR     (axi_i2cCtrl_io_apb_PADDR[7:0]         ), //i
    .io_apb_PSEL      (apb3Router_1_io_outputs_1_PSEL        ), //i
    .io_apb_PENABLE   (apb3Router_1_io_outputs_1_PENABLE     ), //i
    .io_apb_PREADY    (axi_i2cCtrl_io_apb_PREADY             ), //o
    .io_apb_PWRITE    (apb3Router_1_io_outputs_1_PWRITE      ), //i
    .io_apb_PWDATA    (apb3Router_1_io_outputs_1_PWDATA[31:0]), //i
    .io_apb_PRDATA    (axi_i2cCtrl_io_apb_PRDATA[31:0]       ), //o
    .io_i2c_sda_write (axi_i2cCtrl_io_i2c_sda_write          ), //o
    .io_i2c_sda_read  (_zz_io_i2c_sda_read                   ), //i
    .io_i2c_scl_write (axi_i2cCtrl_io_i2c_scl_write          ), //o
    .io_i2c_scl_read  (_zz_io_i2c_scl_read                   ), //i
    .io_interrupt     (axi_i2cCtrl_io_interrupt              ), //o
    .clk              (clk                                   ), //i
    .resetn           (resetn                                )  //i
  );
  Apb3SpiMasterCtrl axi_spiCtrl (
    .io_apb_PADDR   (axi_spiCtrl_io_apb_PADDR[7:0]         ), //i
    .io_apb_PSEL    (apb3Router_1_io_outputs_3_PSEL        ), //i
    .io_apb_PENABLE (apb3Router_1_io_outputs_3_PENABLE     ), //i
    .io_apb_PREADY  (axi_spiCtrl_io_apb_PREADY             ), //o
    .io_apb_PWRITE  (apb3Router_1_io_outputs_3_PWRITE      ), //i
    .io_apb_PWDATA  (apb3Router_1_io_outputs_3_PWDATA[31:0]), //i
    .io_apb_PRDATA  (axi_spiCtrl_io_apb_PRDATA[31:0]       ), //o
    .io_spi_ss      (axi_spiCtrl_io_spi_ss                 ), //o
    .io_spi_sclk    (axi_spiCtrl_io_spi_sclk               ), //o
    .io_spi_mosi    (axi_spiCtrl_io_spi_mosi               ), //o
    .io_spi_miso    (spi_miso                              ), //i
    .io_interrupt   (axi_spiCtrl_io_interrupt              ), //o
    .clk            (clk                                   ), //i
    .resetn         (resetn                                )  //i
  );
  PinsecTimerCtrl axi_timerCtrl (
    .io_apb_PADDR     (axi_timerCtrl_io_apb_PADDR[7:0]       ), //i
    .io_apb_PSEL      (apb3Router_1_io_outputs_2_PSEL        ), //i
    .io_apb_PENABLE   (apb3Router_1_io_outputs_2_PENABLE     ), //i
    .io_apb_PREADY    (axi_timerCtrl_io_apb_PREADY           ), //o
    .io_apb_PWRITE    (apb3Router_1_io_outputs_2_PWRITE      ), //i
    .io_apb_PWDATA    (apb3Router_1_io_outputs_2_PWDATA[31:0]), //i
    .io_apb_PRDATA    (axi_timerCtrl_io_apb_PRDATA[31:0]     ), //o
    .io_apb_PSLVERROR (axi_timerCtrl_io_apb_PSLVERROR        ), //o
    .io_interrupt     (axi_timerCtrl_io_interrupt            ), //o
    .clk              (clk                                   ), //i
    .resetn           (resetn                                )  //i
  );
  Apb3Decoder io_apb_decoder (
    .io_input_PADDR      (axi_apbBridge_io_apb_PADDR[19:0]     ), //i
    .io_input_PSEL       (axi_apbBridge_io_apb_PSEL            ), //i
    .io_input_PENABLE    (axi_apbBridge_io_apb_PENABLE         ), //i
    .io_input_PREADY     (io_apb_decoder_io_input_PREADY       ), //o
    .io_input_PWRITE     (axi_apbBridge_io_apb_PWRITE          ), //i
    .io_input_PWDATA     (axi_apbBridge_io_apb_PWDATA[31:0]    ), //i
    .io_input_PRDATA     (io_apb_decoder_io_input_PRDATA[31:0] ), //o
    .io_input_PSLVERROR  (io_apb_decoder_io_input_PSLVERROR    ), //o
    .io_output_PADDR     (io_apb_decoder_io_output_PADDR[19:0] ), //o
    .io_output_PSEL      (io_apb_decoder_io_output_PSEL[3:0]   ), //o
    .io_output_PENABLE   (io_apb_decoder_io_output_PENABLE     ), //o
    .io_output_PREADY    (apb3Router_1_io_input_PREADY         ), //i
    .io_output_PWRITE    (io_apb_decoder_io_output_PWRITE      ), //o
    .io_output_PWDATA    (io_apb_decoder_io_output_PWDATA[31:0]), //o
    .io_output_PRDATA    (apb3Router_1_io_input_PRDATA[31:0]   ), //i
    .io_output_PSLVERROR (apb3Router_1_io_input_PSLVERROR      )  //i
  );
  Apb3Router apb3Router_1 (
    .io_input_PADDR         (io_apb_decoder_io_output_PADDR[19:0]  ), //i
    .io_input_PSEL          (io_apb_decoder_io_output_PSEL[3:0]    ), //i
    .io_input_PENABLE       (io_apb_decoder_io_output_PENABLE      ), //i
    .io_input_PREADY        (apb3Router_1_io_input_PREADY          ), //o
    .io_input_PWRITE        (io_apb_decoder_io_output_PWRITE       ), //i
    .io_input_PWDATA        (io_apb_decoder_io_output_PWDATA[31:0] ), //i
    .io_input_PRDATA        (apb3Router_1_io_input_PRDATA[31:0]    ), //o
    .io_input_PSLVERROR     (apb3Router_1_io_input_PSLVERROR       ), //o
    .io_outputs_0_PADDR     (apb3Router_1_io_outputs_0_PADDR[19:0] ), //o
    .io_outputs_0_PSEL      (apb3Router_1_io_outputs_0_PSEL        ), //o
    .io_outputs_0_PENABLE   (apb3Router_1_io_outputs_0_PENABLE     ), //o
    .io_outputs_0_PREADY    (axi_uartCtrl_io_apb_PREADY            ), //i
    .io_outputs_0_PWRITE    (apb3Router_1_io_outputs_0_PWRITE      ), //o
    .io_outputs_0_PWDATA    (apb3Router_1_io_outputs_0_PWDATA[31:0]), //o
    .io_outputs_0_PRDATA    (axi_uartCtrl_io_apb_PRDATA[31:0]      ), //i
    .io_outputs_0_PSLVERROR (1'b0                                  ), //i
    .io_outputs_1_PADDR     (apb3Router_1_io_outputs_1_PADDR[19:0] ), //o
    .io_outputs_1_PSEL      (apb3Router_1_io_outputs_1_PSEL        ), //o
    .io_outputs_1_PENABLE   (apb3Router_1_io_outputs_1_PENABLE     ), //o
    .io_outputs_1_PREADY    (axi_i2cCtrl_io_apb_PREADY             ), //i
    .io_outputs_1_PWRITE    (apb3Router_1_io_outputs_1_PWRITE      ), //o
    .io_outputs_1_PWDATA    (apb3Router_1_io_outputs_1_PWDATA[31:0]), //o
    .io_outputs_1_PRDATA    (axi_i2cCtrl_io_apb_PRDATA[31:0]       ), //i
    .io_outputs_1_PSLVERROR (1'b0                                  ), //i
    .io_outputs_2_PADDR     (apb3Router_1_io_outputs_2_PADDR[19:0] ), //o
    .io_outputs_2_PSEL      (apb3Router_1_io_outputs_2_PSEL        ), //o
    .io_outputs_2_PENABLE   (apb3Router_1_io_outputs_2_PENABLE     ), //o
    .io_outputs_2_PREADY    (axi_timerCtrl_io_apb_PREADY           ), //i
    .io_outputs_2_PWRITE    (apb3Router_1_io_outputs_2_PWRITE      ), //o
    .io_outputs_2_PWDATA    (apb3Router_1_io_outputs_2_PWDATA[31:0]), //o
    .io_outputs_2_PRDATA    (axi_timerCtrl_io_apb_PRDATA[31:0]     ), //i
    .io_outputs_2_PSLVERROR (axi_timerCtrl_io_apb_PSLVERROR        ), //i
    .io_outputs_3_PADDR     (apb3Router_1_io_outputs_3_PADDR[19:0] ), //o
    .io_outputs_3_PSEL      (apb3Router_1_io_outputs_3_PSEL        ), //o
    .io_outputs_3_PENABLE   (apb3Router_1_io_outputs_3_PENABLE     ), //o
    .io_outputs_3_PREADY    (axi_spiCtrl_io_apb_PREADY             ), //i
    .io_outputs_3_PWRITE    (apb3Router_1_io_outputs_3_PWRITE      ), //o
    .io_outputs_3_PWDATA    (apb3Router_1_io_outputs_3_PWDATA[31:0]), //o
    .io_outputs_3_PRDATA    (axi_spiCtrl_io_apb_PRDATA[31:0]       ), //i
    .io_outputs_3_PSLVERROR (1'b0                                  ), //i
    .clk                    (clk                                   ), //i
    .resetn                 (resetn                                )  //i
  );
  assign i2c_scl[0] = _zz_i2c_scl ? _zz_i2c_scl_1[0] : 1'bz;
  assign i2c_sda[0] = _zz_i2c_sda ? _zz_i2c_sda_1[0] : 1'bz;
  always @(*) begin
    _zz_i2c_sda = 1'b0;
    if(when_InOutWrapper_l15_1) begin
      _zz_i2c_sda = 1'b1;
    end
  end

  always @(*) begin
    _zz_i2c_scl = 1'b0;
    if(when_InOutWrapper_l15) begin
      _zz_i2c_scl = 1'b1;
    end
  end

  assign axiOut_0_arvalid = toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_valid;
  assign axiOut_0_araddr = toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_addr;
  assign axiOut_0_arid = {1'd0, toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_id};
  assign axiOut_0_arlen = toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_len;
  assign axiOut_0_arsize = toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_size;
  assign axiOut_0_arburst = toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_burst;
  assign axiOut_0_arlock = toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_lock;
  assign axiOut_0_arcache = toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_cache;
  assign axiOut_0_arprot = toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_prot;
  assign axiOut_0_rready = axiIn_readOnly_decoder_io_outputs_0_r_ready;
  assign axiOut_0_awvalid = toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_valid;
  assign axiOut_0_awaddr = toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_payload_addr;
  assign axiOut_0_awid = {1'd0, toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_payload_id};
  assign axiOut_0_awlen = toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_payload_len;
  assign axiOut_0_awsize = toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_payload_size;
  assign axiOut_0_awburst = toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_payload_burst;
  assign axiOut_0_awlock = toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_payload_lock;
  assign axiOut_0_awcache = toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_payload_cache;
  assign axiOut_0_awprot = toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_payload_prot;
  assign axiOut_0_wvalid = axiIn_writeOnly_decoder_io_outputs_0_w_valid;
  assign axiOut_0_wdata = axiIn_writeOnly_decoder_io_outputs_0_w_payload_data;
  assign axiOut_0_wstrb = axiIn_writeOnly_decoder_io_outputs_0_w_payload_strb;
  assign axiOut_0_wlast = axiIn_writeOnly_decoder_io_outputs_0_w_payload_last;
  assign axiOut_0_bready = axiIn_writeOnly_decoder_io_outputs_0_b_ready;
  assign axiOut_1_arvalid = toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_valid;
  assign axiOut_1_araddr = toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_payload_addr;
  assign axiOut_1_arid = {1'd0, toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_payload_id};
  assign axiOut_1_arlen = toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_payload_len;
  assign axiOut_1_arsize = toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_payload_size;
  assign axiOut_1_arburst = toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_payload_burst;
  assign axiOut_1_arlock = toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_payload_lock;
  assign axiOut_1_arcache = toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_payload_cache;
  assign axiOut_1_arprot = toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_payload_prot;
  assign axiOut_1_rready = axiIn_readOnly_decoder_io_outputs_1_r_ready;
  assign axiOut_1_awvalid = toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_valid;
  assign axiOut_1_awaddr = toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_payload_addr;
  assign axiOut_1_awid = {1'd0, toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_payload_id};
  assign axiOut_1_awlen = toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_payload_len;
  assign axiOut_1_awsize = toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_payload_size;
  assign axiOut_1_awburst = toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_payload_burst;
  assign axiOut_1_awlock = toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_payload_lock;
  assign axiOut_1_awcache = toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_payload_cache;
  assign axiOut_1_awprot = toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_payload_prot;
  assign axiOut_1_wvalid = axiIn_writeOnly_decoder_io_outputs_1_w_valid;
  assign axiOut_1_wdata = axiIn_writeOnly_decoder_io_outputs_1_w_payload_data;
  assign axiOut_1_wstrb = axiIn_writeOnly_decoder_io_outputs_1_w_payload_strb;
  assign axiOut_1_wlast = axiIn_writeOnly_decoder_io_outputs_1_w_payload_last;
  assign axiOut_1_bready = axiIn_writeOnly_decoder_io_outputs_1_b_ready;
  assign axiOut_2_arvalid = toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_valid;
  assign axiOut_2_araddr = toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_payload_addr;
  assign axiOut_2_arid = {1'd0, toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_payload_id};
  assign axiOut_2_arlen = toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_payload_len;
  assign axiOut_2_arsize = toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_payload_size;
  assign axiOut_2_arburst = toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_payload_burst;
  assign axiOut_2_arlock = toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_payload_lock;
  assign axiOut_2_arcache = toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_payload_cache;
  assign axiOut_2_arprot = toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_payload_prot;
  assign axiOut_2_rready = axiIn_readOnly_decoder_io_outputs_2_r_ready;
  assign axiOut_2_awvalid = toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_valid;
  assign axiOut_2_awaddr = toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_payload_addr;
  assign axiOut_2_awid = {1'd0, toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_payload_id};
  assign axiOut_2_awlen = toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_payload_len;
  assign axiOut_2_awsize = toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_payload_size;
  assign axiOut_2_awburst = toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_payload_burst;
  assign axiOut_2_awlock = toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_payload_lock;
  assign axiOut_2_awcache = toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_payload_cache;
  assign axiOut_2_awprot = toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_payload_prot;
  assign axiOut_2_wvalid = axiIn_writeOnly_decoder_io_outputs_2_w_valid;
  assign axiOut_2_wdata = axiIn_writeOnly_decoder_io_outputs_2_w_payload_data;
  assign axiOut_2_wstrb = axiIn_writeOnly_decoder_io_outputs_2_w_payload_strb;
  assign axiOut_2_wlast = axiIn_writeOnly_decoder_io_outputs_2_w_payload_last;
  assign axiOut_2_bready = axiIn_writeOnly_decoder_io_outputs_2_b_ready;
  assign axiOut_3_arvalid = toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_valid;
  assign axiOut_3_araddr = toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_payload_addr;
  assign axiOut_3_arid = {1'd0, toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_payload_id};
  assign axiOut_3_arlen = toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_payload_len;
  assign axiOut_3_arsize = toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_payload_size;
  assign axiOut_3_arburst = toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_payload_burst;
  assign axiOut_3_arlock = toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_payload_lock;
  assign axiOut_3_arcache = toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_payload_cache;
  assign axiOut_3_arprot = toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_payload_prot;
  assign axiOut_3_rready = axiIn_readOnly_decoder_io_outputs_3_r_ready;
  assign axiOut_3_awvalid = toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_valid;
  assign axiOut_3_awaddr = toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_payload_addr;
  assign axiOut_3_awid = {1'd0, toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_payload_id};
  assign axiOut_3_awlen = toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_payload_len;
  assign axiOut_3_awsize = toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_payload_size;
  assign axiOut_3_awburst = toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_payload_burst;
  assign axiOut_3_awlock = toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_payload_lock;
  assign axiOut_3_awcache = toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_payload_cache;
  assign axiOut_3_awprot = toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_payload_prot;
  assign axiOut_3_wvalid = axiIn_writeOnly_decoder_io_outputs_3_w_valid;
  assign axiOut_3_wdata = axiIn_writeOnly_decoder_io_outputs_3_w_payload_data;
  assign axiOut_3_wstrb = axiIn_writeOnly_decoder_io_outputs_3_w_payload_strb;
  assign axiOut_3_wlast = axiIn_writeOnly_decoder_io_outputs_3_w_payload_last;
  assign axiOut_3_bready = axiIn_writeOnly_decoder_io_outputs_3_b_ready;
  assign axi_apbBridge_io_axi_ar_payload_addr = toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_addr[19:0];
  assign axi_apbBridge_io_axi_aw_payload_addr = toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_payload_addr[19:0];
  assign axiIn_readOnly_ar_valid = axiIn_arvalid;
  assign axiIn_arready = axiIn_readOnly_ar_ready;
  assign axiIn_readOnly_ar_payload_addr = axiIn_araddr;
  assign axiIn_readOnly_ar_payload_id = axiIn_arid;
  assign axiIn_readOnly_ar_payload_len = axiIn_arlen;
  assign axiIn_readOnly_ar_payload_size = axiIn_arsize;
  assign axiIn_readOnly_ar_payload_burst = axiIn_arburst;
  assign axiIn_readOnly_ar_payload_lock = axiIn_arlock;
  assign axiIn_readOnly_ar_payload_cache = axiIn_arcache;
  assign axiIn_readOnly_ar_payload_prot = axiIn_arprot;
  assign axiIn_rvalid = axiIn_readOnly_r_valid;
  assign axiIn_readOnly_r_ready = axiIn_rready;
  assign axiIn_rdata = axiIn_readOnly_r_payload_data;
  assign axiIn_rlast = axiIn_readOnly_r_payload_last;
  assign axiIn_rid = axiIn_readOnly_r_payload_id;
  assign axiIn_rresp = axiIn_readOnly_r_payload_resp;
  assign axiIn_writeOnly_aw_valid = axiIn_awvalid;
  assign axiIn_awready = axiIn_writeOnly_aw_ready;
  assign axiIn_writeOnly_aw_payload_addr = axiIn_awaddr;
  assign axiIn_writeOnly_aw_payload_id = axiIn_awid;
  assign axiIn_writeOnly_aw_payload_len = axiIn_awlen;
  assign axiIn_writeOnly_aw_payload_size = axiIn_awsize;
  assign axiIn_writeOnly_aw_payload_burst = axiIn_awburst;
  assign axiIn_writeOnly_aw_payload_lock = axiIn_awlock;
  assign axiIn_writeOnly_aw_payload_cache = axiIn_awcache;
  assign axiIn_writeOnly_aw_payload_prot = axiIn_awprot;
  assign axiIn_writeOnly_w_valid = axiIn_wvalid;
  assign axiIn_wready = axiIn_writeOnly_w_ready;
  assign axiIn_writeOnly_w_payload_data = axiIn_wdata;
  assign axiIn_writeOnly_w_payload_strb = axiIn_wstrb;
  assign axiIn_writeOnly_w_payload_last = axiIn_wlast;
  assign axiIn_bvalid = axiIn_writeOnly_b_valid;
  assign axiIn_writeOnly_b_ready = axiIn_bready;
  assign axiIn_bid = axiIn_writeOnly_b_payload_id;
  assign axiIn_bresp = axiIn_writeOnly_b_payload_resp;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_fire = (toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_valid && toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_ready);
  assign toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_valid = toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_rValid;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_addr = axiIn_readOnly_decoder_io_outputs_0_ar_payload_addr;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_id = axiIn_readOnly_decoder_io_outputs_0_ar_payload_id;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_len = axiIn_readOnly_decoder_io_outputs_0_ar_payload_len;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_size = axiIn_readOnly_decoder_io_outputs_0_ar_payload_size;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_burst = axiIn_readOnly_decoder_io_outputs_0_ar_payload_burst;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_lock = axiIn_readOnly_decoder_io_outputs_0_ar_payload_lock;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_cache = axiIn_readOnly_decoder_io_outputs_0_ar_payload_cache;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_prot = axiIn_readOnly_decoder_io_outputs_0_ar_payload_prot;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_ready = axiOut_0_arready;
  assign axiIn_readOnly_decoder_io_outputs_0_r_payload_id = axiOut_0_rid[3:0];
  assign toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_fire = (toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_valid && toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_ready);
  assign toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_valid = toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_rValid;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_payload_addr = axiIn_readOnly_decoder_io_outputs_1_ar_payload_addr;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_payload_id = axiIn_readOnly_decoder_io_outputs_1_ar_payload_id;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_payload_len = axiIn_readOnly_decoder_io_outputs_1_ar_payload_len;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_payload_size = axiIn_readOnly_decoder_io_outputs_1_ar_payload_size;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_payload_burst = axiIn_readOnly_decoder_io_outputs_1_ar_payload_burst;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_payload_lock = axiIn_readOnly_decoder_io_outputs_1_ar_payload_lock;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_payload_cache = axiIn_readOnly_decoder_io_outputs_1_ar_payload_cache;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_payload_prot = axiIn_readOnly_decoder_io_outputs_1_ar_payload_prot;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_ready = axiOut_1_arready;
  assign axiIn_readOnly_decoder_io_outputs_1_r_payload_id = axiOut_1_rid[3:0];
  assign toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_fire = (toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_valid && toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_ready);
  assign toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_valid = toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_rValid;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_payload_addr = axiIn_readOnly_decoder_io_outputs_2_ar_payload_addr;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_payload_id = axiIn_readOnly_decoder_io_outputs_2_ar_payload_id;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_payload_len = axiIn_readOnly_decoder_io_outputs_2_ar_payload_len;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_payload_size = axiIn_readOnly_decoder_io_outputs_2_ar_payload_size;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_payload_burst = axiIn_readOnly_decoder_io_outputs_2_ar_payload_burst;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_payload_lock = axiIn_readOnly_decoder_io_outputs_2_ar_payload_lock;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_payload_cache = axiIn_readOnly_decoder_io_outputs_2_ar_payload_cache;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_payload_prot = axiIn_readOnly_decoder_io_outputs_2_ar_payload_prot;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_ready = axiOut_2_arready;
  assign axiIn_readOnly_decoder_io_outputs_2_r_payload_id = axiOut_2_rid[3:0];
  assign toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_fire = (toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_valid && toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_ready);
  assign toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_valid = toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_rValid;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_payload_addr = axiIn_readOnly_decoder_io_outputs_3_ar_payload_addr;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_payload_id = axiIn_readOnly_decoder_io_outputs_3_ar_payload_id;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_payload_len = axiIn_readOnly_decoder_io_outputs_3_ar_payload_len;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_payload_size = axiIn_readOnly_decoder_io_outputs_3_ar_payload_size;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_payload_burst = axiIn_readOnly_decoder_io_outputs_3_ar_payload_burst;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_payload_lock = axiIn_readOnly_decoder_io_outputs_3_ar_payload_lock;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_payload_cache = axiIn_readOnly_decoder_io_outputs_3_ar_payload_cache;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_payload_prot = axiIn_readOnly_decoder_io_outputs_3_ar_payload_prot;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_ready = axiOut_3_arready;
  assign axiIn_readOnly_decoder_io_outputs_3_r_payload_id = axiOut_3_rid[3:0];
  assign toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_fire = (toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_valid && toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_ready);
  assign toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_valid = toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_rValid;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_addr = axiIn_readOnly_decoder_io_outputs_4_ar_payload_addr;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_id = axiIn_readOnly_decoder_io_outputs_4_ar_payload_id;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_len = axiIn_readOnly_decoder_io_outputs_4_ar_payload_len;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_size = axiIn_readOnly_decoder_io_outputs_4_ar_payload_size;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_burst = axiIn_readOnly_decoder_io_outputs_4_ar_payload_burst;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_lock = axiIn_readOnly_decoder_io_outputs_4_ar_payload_lock;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_cache = axiIn_readOnly_decoder_io_outputs_4_ar_payload_cache;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_prot = axiIn_readOnly_decoder_io_outputs_4_ar_payload_prot;
  assign toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_ready = axi_apbBridge_io_axi_ar_ready;
  assign axiIn_readOnly_ar_ready = axiIn_readOnly_decoder_io_input_ar_ready;
  assign axiIn_readOnly_r_valid = axiIn_readOnly_decoder_io_input_r_valid;
  assign axiIn_readOnly_r_payload_data = axiIn_readOnly_decoder_io_input_r_payload_data;
  assign axiIn_readOnly_r_payload_last = axiIn_readOnly_decoder_io_input_r_payload_last;
  assign axiIn_readOnly_r_payload_id = axiIn_readOnly_decoder_io_input_r_payload_id;
  assign axiIn_readOnly_r_payload_resp = axiIn_readOnly_decoder_io_input_r_payload_resp;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_fire = (toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_valid && toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_ready);
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_valid = toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_rValid;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_payload_addr = axiIn_writeOnly_decoder_io_outputs_0_aw_payload_addr;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_payload_id = axiIn_writeOnly_decoder_io_outputs_0_aw_payload_id;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_payload_len = axiIn_writeOnly_decoder_io_outputs_0_aw_payload_len;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_payload_size = axiIn_writeOnly_decoder_io_outputs_0_aw_payload_size;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_payload_burst = axiIn_writeOnly_decoder_io_outputs_0_aw_payload_burst;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_payload_lock = axiIn_writeOnly_decoder_io_outputs_0_aw_payload_lock;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_payload_cache = axiIn_writeOnly_decoder_io_outputs_0_aw_payload_cache;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_payload_prot = axiIn_writeOnly_decoder_io_outputs_0_aw_payload_prot;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_ready = axiOut_0_awready;
  assign axiIn_writeOnly_decoder_io_outputs_0_b_payload_id = axiOut_0_bid[3:0];
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_fire = (toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_valid && toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_ready);
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_valid = toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_rValid;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_payload_addr = axiIn_writeOnly_decoder_io_outputs_1_aw_payload_addr;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_payload_id = axiIn_writeOnly_decoder_io_outputs_1_aw_payload_id;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_payload_len = axiIn_writeOnly_decoder_io_outputs_1_aw_payload_len;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_payload_size = axiIn_writeOnly_decoder_io_outputs_1_aw_payload_size;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_payload_burst = axiIn_writeOnly_decoder_io_outputs_1_aw_payload_burst;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_payload_lock = axiIn_writeOnly_decoder_io_outputs_1_aw_payload_lock;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_payload_cache = axiIn_writeOnly_decoder_io_outputs_1_aw_payload_cache;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_payload_prot = axiIn_writeOnly_decoder_io_outputs_1_aw_payload_prot;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_ready = axiOut_1_awready;
  assign axiIn_writeOnly_decoder_io_outputs_1_b_payload_id = axiOut_1_bid[3:0];
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_fire = (toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_valid && toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_ready);
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_valid = toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_rValid;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_payload_addr = axiIn_writeOnly_decoder_io_outputs_2_aw_payload_addr;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_payload_id = axiIn_writeOnly_decoder_io_outputs_2_aw_payload_id;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_payload_len = axiIn_writeOnly_decoder_io_outputs_2_aw_payload_len;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_payload_size = axiIn_writeOnly_decoder_io_outputs_2_aw_payload_size;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_payload_burst = axiIn_writeOnly_decoder_io_outputs_2_aw_payload_burst;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_payload_lock = axiIn_writeOnly_decoder_io_outputs_2_aw_payload_lock;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_payload_cache = axiIn_writeOnly_decoder_io_outputs_2_aw_payload_cache;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_payload_prot = axiIn_writeOnly_decoder_io_outputs_2_aw_payload_prot;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_ready = axiOut_2_awready;
  assign axiIn_writeOnly_decoder_io_outputs_2_b_payload_id = axiOut_2_bid[3:0];
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_fire = (toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_valid && toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_ready);
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_valid = toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_rValid;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_payload_addr = axiIn_writeOnly_decoder_io_outputs_3_aw_payload_addr;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_payload_id = axiIn_writeOnly_decoder_io_outputs_3_aw_payload_id;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_payload_len = axiIn_writeOnly_decoder_io_outputs_3_aw_payload_len;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_payload_size = axiIn_writeOnly_decoder_io_outputs_3_aw_payload_size;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_payload_burst = axiIn_writeOnly_decoder_io_outputs_3_aw_payload_burst;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_payload_lock = axiIn_writeOnly_decoder_io_outputs_3_aw_payload_lock;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_payload_cache = axiIn_writeOnly_decoder_io_outputs_3_aw_payload_cache;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_payload_prot = axiIn_writeOnly_decoder_io_outputs_3_aw_payload_prot;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_ready = axiOut_3_awready;
  assign axiIn_writeOnly_decoder_io_outputs_3_b_payload_id = axiOut_3_bid[3:0];
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_fire = (toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_valid && toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_ready);
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_valid = toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_rValid;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_payload_addr = axiIn_writeOnly_decoder_io_outputs_4_aw_payload_addr;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_payload_id = axiIn_writeOnly_decoder_io_outputs_4_aw_payload_id;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_payload_len = axiIn_writeOnly_decoder_io_outputs_4_aw_payload_len;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_payload_size = axiIn_writeOnly_decoder_io_outputs_4_aw_payload_size;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_payload_burst = axiIn_writeOnly_decoder_io_outputs_4_aw_payload_burst;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_payload_lock = axiIn_writeOnly_decoder_io_outputs_4_aw_payload_lock;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_payload_cache = axiIn_writeOnly_decoder_io_outputs_4_aw_payload_cache;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_payload_prot = axiIn_writeOnly_decoder_io_outputs_4_aw_payload_prot;
  assign toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_ready = axi_apbBridge_io_axi_aw_ready;
  assign axiIn_writeOnly_aw_ready = axiIn_writeOnly_decoder_io_input_aw_ready;
  assign axiIn_writeOnly_w_ready = axiIn_writeOnly_decoder_io_input_w_ready;
  assign axiIn_writeOnly_b_valid = axiIn_writeOnly_decoder_io_input_b_valid;
  assign axiIn_writeOnly_b_payload_id = axiIn_writeOnly_decoder_io_input_b_payload_id;
  assign axiIn_writeOnly_b_payload_resp = axiIn_writeOnly_decoder_io_input_b_payload_resp;
  assign axi_uartCtrl_io_apb_PADDR = apb3Router_1_io_outputs_0_PADDR[4:0];
  assign axi_i2cCtrl_io_apb_PADDR = apb3Router_1_io_outputs_1_PADDR[7:0];
  assign axi_timerCtrl_io_apb_PADDR = apb3Router_1_io_outputs_2_PADDR[7:0];
  assign axi_spiCtrl_io_apb_PADDR = apb3Router_1_io_outputs_3_PADDR[7:0];
  assign uart_txd = axi_uartCtrl_io_uart_txd;
  assign _zz_when_InOutWrapper_l15 = axi_i2cCtrl_io_i2c_sda_write;
  assign _zz_when_InOutWrapper_l15_1 = axi_i2cCtrl_io_i2c_scl_write;
  assign spi_ss = axi_spiCtrl_io_spi_ss;
  assign spi_sclk = axi_spiCtrl_io_spi_sclk;
  assign spi_mosi = axi_spiCtrl_io_spi_mosi;
  assign when_InOutWrapper_l15 = _zz_when_InOutWrapper_l15_2[0];
  assign _zz_io_i2c_scl_read_1[0] = i2c_scl[0];
  assign _zz_io_i2c_scl_read = _zz_io_i2c_scl_read_1[0];
  assign when_InOutWrapper_l15_1 = _zz_when_InOutWrapper_l15_1_1[0];
  assign _zz_io_i2c_sda_read_1[0] = i2c_sda[0];
  assign _zz_io_i2c_sda_read = _zz_io_i2c_sda_read_1[0];
  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_rValid <= 1'b0;
      toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_rValid <= 1'b0;
      toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_rValid <= 1'b0;
      toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_rValid <= 1'b0;
      toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_rValid <= 1'b0;
      toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_rValid <= 1'b0;
      toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_rValid <= 1'b0;
      toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_rValid <= 1'b0;
      toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_rValid <= 1'b0;
      toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_rValid <= 1'b0;
    end else begin
      if(axiIn_readOnly_decoder_io_outputs_0_ar_valid) begin
        toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_rValid <= 1'b1;
      end
      if(toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_fire) begin
        toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_rValid <= 1'b0;
      end
      if(axiIn_readOnly_decoder_io_outputs_1_ar_valid) begin
        toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_rValid <= 1'b1;
      end
      if(toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_validPipe_fire) begin
        toplevel_axiIn_readOnly_decoder_io_outputs_1_ar_rValid <= 1'b0;
      end
      if(axiIn_readOnly_decoder_io_outputs_2_ar_valid) begin
        toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_rValid <= 1'b1;
      end
      if(toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_validPipe_fire) begin
        toplevel_axiIn_readOnly_decoder_io_outputs_2_ar_rValid <= 1'b0;
      end
      if(axiIn_readOnly_decoder_io_outputs_3_ar_valid) begin
        toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_rValid <= 1'b1;
      end
      if(toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_validPipe_fire) begin
        toplevel_axiIn_readOnly_decoder_io_outputs_3_ar_rValid <= 1'b0;
      end
      if(axiIn_readOnly_decoder_io_outputs_4_ar_valid) begin
        toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_rValid <= 1'b1;
      end
      if(toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_fire) begin
        toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_rValid <= 1'b0;
      end
      if(axiIn_writeOnly_decoder_io_outputs_0_aw_valid) begin
        toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_rValid <= 1'b1;
      end
      if(toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_validPipe_fire) begin
        toplevel_axiIn_writeOnly_decoder_io_outputs_0_aw_rValid <= 1'b0;
      end
      if(axiIn_writeOnly_decoder_io_outputs_1_aw_valid) begin
        toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_rValid <= 1'b1;
      end
      if(toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_validPipe_fire) begin
        toplevel_axiIn_writeOnly_decoder_io_outputs_1_aw_rValid <= 1'b0;
      end
      if(axiIn_writeOnly_decoder_io_outputs_2_aw_valid) begin
        toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_rValid <= 1'b1;
      end
      if(toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_validPipe_fire) begin
        toplevel_axiIn_writeOnly_decoder_io_outputs_2_aw_rValid <= 1'b0;
      end
      if(axiIn_writeOnly_decoder_io_outputs_3_aw_valid) begin
        toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_rValid <= 1'b1;
      end
      if(toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_validPipe_fire) begin
        toplevel_axiIn_writeOnly_decoder_io_outputs_3_aw_rValid <= 1'b0;
      end
      if(axiIn_writeOnly_decoder_io_outputs_4_aw_valid) begin
        toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_rValid <= 1'b1;
      end
      if(toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_fire) begin
        toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_rValid <= 1'b0;
      end
    end
  end


endmodule

module Apb3Router (
  input  wire [19:0]   io_input_PADDR,
  input  wire [3:0]    io_input_PSEL,
  input  wire          io_input_PENABLE,
  output wire          io_input_PREADY,
  input  wire          io_input_PWRITE,
  input  wire [31:0]   io_input_PWDATA,
  output wire [31:0]   io_input_PRDATA,
  output wire          io_input_PSLVERROR,
  output wire [19:0]   io_outputs_0_PADDR,
  output wire [0:0]    io_outputs_0_PSEL,
  output wire          io_outputs_0_PENABLE,
  input  wire          io_outputs_0_PREADY,
  output wire          io_outputs_0_PWRITE,
  output wire [31:0]   io_outputs_0_PWDATA,
  input  wire [31:0]   io_outputs_0_PRDATA,
  input  wire          io_outputs_0_PSLVERROR,
  output wire [19:0]   io_outputs_1_PADDR,
  output wire [0:0]    io_outputs_1_PSEL,
  output wire          io_outputs_1_PENABLE,
  input  wire          io_outputs_1_PREADY,
  output wire          io_outputs_1_PWRITE,
  output wire [31:0]   io_outputs_1_PWDATA,
  input  wire [31:0]   io_outputs_1_PRDATA,
  input  wire          io_outputs_1_PSLVERROR,
  output wire [19:0]   io_outputs_2_PADDR,
  output wire [0:0]    io_outputs_2_PSEL,
  output wire          io_outputs_2_PENABLE,
  input  wire          io_outputs_2_PREADY,
  output wire          io_outputs_2_PWRITE,
  output wire [31:0]   io_outputs_2_PWDATA,
  input  wire [31:0]   io_outputs_2_PRDATA,
  input  wire          io_outputs_2_PSLVERROR,
  output wire [19:0]   io_outputs_3_PADDR,
  output wire [0:0]    io_outputs_3_PSEL,
  output wire          io_outputs_3_PENABLE,
  input  wire          io_outputs_3_PREADY,
  output wire          io_outputs_3_PWRITE,
  output wire [31:0]   io_outputs_3_PWDATA,
  input  wire [31:0]   io_outputs_3_PRDATA,
  input  wire          io_outputs_3_PSLVERROR,
  input  wire          clk,
  input  wire          resetn
);

  reg                 _zz_io_input_PREADY;
  reg        [31:0]   _zz_io_input_PRDATA;
  reg                 _zz_io_input_PSLVERROR;
  wire                _zz_selIndex;
  wire                _zz_selIndex_1;
  wire                _zz_selIndex_2;
  reg        [1:0]    selIndex;

  always @(*) begin
    case(selIndex)
      2'b00 : begin
        _zz_io_input_PREADY = io_outputs_0_PREADY;
        _zz_io_input_PRDATA = io_outputs_0_PRDATA;
        _zz_io_input_PSLVERROR = io_outputs_0_PSLVERROR;
      end
      2'b01 : begin
        _zz_io_input_PREADY = io_outputs_1_PREADY;
        _zz_io_input_PRDATA = io_outputs_1_PRDATA;
        _zz_io_input_PSLVERROR = io_outputs_1_PSLVERROR;
      end
      2'b10 : begin
        _zz_io_input_PREADY = io_outputs_2_PREADY;
        _zz_io_input_PRDATA = io_outputs_2_PRDATA;
        _zz_io_input_PSLVERROR = io_outputs_2_PSLVERROR;
      end
      default : begin
        _zz_io_input_PREADY = io_outputs_3_PREADY;
        _zz_io_input_PRDATA = io_outputs_3_PRDATA;
        _zz_io_input_PSLVERROR = io_outputs_3_PSLVERROR;
      end
    endcase
  end

  assign io_outputs_0_PADDR = io_input_PADDR;
  assign io_outputs_0_PENABLE = io_input_PENABLE;
  assign io_outputs_0_PSEL[0] = io_input_PSEL[0];
  assign io_outputs_0_PWRITE = io_input_PWRITE;
  assign io_outputs_0_PWDATA = io_input_PWDATA;
  assign io_outputs_1_PADDR = io_input_PADDR;
  assign io_outputs_1_PENABLE = io_input_PENABLE;
  assign io_outputs_1_PSEL[0] = io_input_PSEL[1];
  assign io_outputs_1_PWRITE = io_input_PWRITE;
  assign io_outputs_1_PWDATA = io_input_PWDATA;
  assign io_outputs_2_PADDR = io_input_PADDR;
  assign io_outputs_2_PENABLE = io_input_PENABLE;
  assign io_outputs_2_PSEL[0] = io_input_PSEL[2];
  assign io_outputs_2_PWRITE = io_input_PWRITE;
  assign io_outputs_2_PWDATA = io_input_PWDATA;
  assign io_outputs_3_PADDR = io_input_PADDR;
  assign io_outputs_3_PENABLE = io_input_PENABLE;
  assign io_outputs_3_PSEL[0] = io_input_PSEL[3];
  assign io_outputs_3_PWRITE = io_input_PWRITE;
  assign io_outputs_3_PWDATA = io_input_PWDATA;
  assign _zz_selIndex = io_input_PSEL[3];
  assign _zz_selIndex_1 = (io_input_PSEL[1] || _zz_selIndex);
  assign _zz_selIndex_2 = (io_input_PSEL[2] || _zz_selIndex);
  assign io_input_PREADY = _zz_io_input_PREADY;
  assign io_input_PRDATA = _zz_io_input_PRDATA;
  assign io_input_PSLVERROR = _zz_io_input_PSLVERROR;
  always @(posedge clk) begin
    selIndex <= {_zz_selIndex_2,_zz_selIndex_1};
  end


endmodule

module Apb3Decoder (
  input  wire [19:0]   io_input_PADDR,
  input  wire [0:0]    io_input_PSEL,
  input  wire          io_input_PENABLE,
  output reg           io_input_PREADY,
  input  wire          io_input_PWRITE,
  input  wire [31:0]   io_input_PWDATA,
  output wire [31:0]   io_input_PRDATA,
  output reg           io_input_PSLVERROR,
  output wire [19:0]   io_output_PADDR,
  output reg  [3:0]    io_output_PSEL,
  output wire          io_output_PENABLE,
  input  wire          io_output_PREADY,
  output wire          io_output_PWRITE,
  output wire [31:0]   io_output_PWDATA,
  input  wire [31:0]   io_output_PRDATA,
  input  wire          io_output_PSLVERROR
);

  wire                when_Apb3Decoder_l88;

  assign io_output_PADDR = io_input_PADDR;
  assign io_output_PENABLE = io_input_PENABLE;
  assign io_output_PWRITE = io_input_PWRITE;
  assign io_output_PWDATA = io_input_PWDATA;
  always @(*) begin
    io_output_PSEL[0] = (((io_input_PADDR & (~ 20'h00fff)) == 20'h0) && io_input_PSEL[0]);
    io_output_PSEL[1] = (((io_input_PADDR & (~ 20'h00fff)) == 20'h10000) && io_input_PSEL[0]);
    io_output_PSEL[2] = (((io_input_PADDR & (~ 20'h00fff)) == 20'h20000) && io_input_PSEL[0]);
    io_output_PSEL[3] = (((io_input_PADDR & (~ 20'h00fff)) == 20'h30000) && io_input_PSEL[0]);
  end

  always @(*) begin
    io_input_PREADY = io_output_PREADY;
    if(when_Apb3Decoder_l88) begin
      io_input_PREADY = 1'b1;
    end
  end

  assign io_input_PRDATA = io_output_PRDATA;
  always @(*) begin
    io_input_PSLVERROR = io_output_PSLVERROR;
    if(when_Apb3Decoder_l88) begin
      io_input_PSLVERROR = 1'b1;
    end
  end

  assign when_Apb3Decoder_l88 = (io_input_PSEL[0] && (io_output_PSEL == 4'b0000));

endmodule

module PinsecTimerCtrl (
  input  wire [7:0]    io_apb_PADDR,
  input  wire [0:0]    io_apb_PSEL,
  input  wire          io_apb_PENABLE,
  output wire          io_apb_PREADY,
  input  wire          io_apb_PWRITE,
  input  wire [31:0]   io_apb_PWDATA,
  output reg  [31:0]   io_apb_PRDATA,
  output wire          io_apb_PSLVERROR,
  output wire          io_interrupt,
  input  wire          clk,
  input  wire          resetn
);

  wire                timerA_io_tick;
  wire                timerA_io_clear;
  wire                timerB_io_tick;
  wire                timerB_io_clear;
  wire                timerC_io_tick;
  wire                timerC_io_clear;
  reg        [2:0]    interruptCtrl_1_io_inputs;
  reg        [2:0]    interruptCtrl_1_io_clears;
  wire                prescaler_1_io_overflow;
  wire                timerA_io_full;
  wire       [31:0]   timerA_io_value;
  wire                timerB_io_full;
  wire       [15:0]   timerB_io_value;
  wire                timerC_io_full;
  wire       [15:0]   timerC_io_value;
  wire       [2:0]    interruptCtrl_1_io_pendings;
  wire                busCtrl_readErrorFlag;
  wire                busCtrl_writeErrorFlag;
  wire                busCtrl_askWrite;
  wire                busCtrl_askRead;
  wire                busCtrl_doWrite;
  wire                busCtrl_doRead;
  reg        [15:0]   _zz_io_limit;
  reg                 _zz_io_clear;
  reg        [1:0]    timerABridge_ticksEnable;
  reg        [0:0]    timerABridge_clearsEnable;
  reg                 timerABridge_busClearing;
  reg        [31:0]   axi_timerCtrl_timerA_io_limit_driver;
  reg                 when_Timer_l40;
  reg                 when_Timer_l44;
  reg        [1:0]    timerBBridge_ticksEnable;
  reg        [0:0]    timerBBridge_clearsEnable;
  reg                 timerBBridge_busClearing;
  reg        [15:0]   axi_timerCtrl_timerB_io_limit_driver;
  reg                 when_Timer_l40_1;
  reg                 when_Timer_l44_1;
  reg        [1:0]    timerCBridge_ticksEnable;
  reg        [0:0]    timerCBridge_clearsEnable;
  reg                 timerCBridge_busClearing;
  reg        [15:0]   axi_timerCtrl_timerC_io_limit_driver;
  reg                 when_Timer_l40_2;
  reg                 when_Timer_l44_2;
  reg        [2:0]    axi_timerCtrl_interruptCtrl_1_io_masks_driver;

  Prescaler prescaler_1 (
    .io_clear    (_zz_io_clear           ), //i
    .io_limit    (_zz_io_limit[15:0]     ), //i
    .io_overflow (prescaler_1_io_overflow), //o
    .clk         (clk                    ), //i
    .resetn      (resetn                 )  //i
  );
  Timer timerA (
    .io_tick  (timerA_io_tick                            ), //i
    .io_clear (timerA_io_clear                           ), //i
    .io_limit (axi_timerCtrl_timerA_io_limit_driver[31:0]), //i
    .io_full  (timerA_io_full                            ), //o
    .io_value (timerA_io_value[31:0]                     ), //o
    .clk      (clk                                       ), //i
    .resetn   (resetn                                    )  //i
  );
  Timer_1 timerB (
    .io_tick  (timerB_io_tick                            ), //i
    .io_clear (timerB_io_clear                           ), //i
    .io_limit (axi_timerCtrl_timerB_io_limit_driver[15:0]), //i
    .io_full  (timerB_io_full                            ), //o
    .io_value (timerB_io_value[15:0]                     ), //o
    .clk      (clk                                       ), //i
    .resetn   (resetn                                    )  //i
  );
  Timer_1 timerC (
    .io_tick  (timerC_io_tick                            ), //i
    .io_clear (timerC_io_clear                           ), //i
    .io_limit (axi_timerCtrl_timerC_io_limit_driver[15:0]), //i
    .io_full  (timerC_io_full                            ), //o
    .io_value (timerC_io_value[15:0]                     ), //o
    .clk      (clk                                       ), //i
    .resetn   (resetn                                    )  //i
  );
  InterruptCtrl interruptCtrl_1 (
    .io_inputs   (interruptCtrl_1_io_inputs[2:0]                    ), //i
    .io_clears   (interruptCtrl_1_io_clears[2:0]                    ), //i
    .io_masks    (axi_timerCtrl_interruptCtrl_1_io_masks_driver[2:0]), //i
    .io_pendings (interruptCtrl_1_io_pendings[2:0]                  ), //o
    .clk         (clk                                               ), //i
    .resetn      (resetn                                            )  //i
  );
  assign busCtrl_readErrorFlag = 1'b0;
  assign busCtrl_writeErrorFlag = 1'b0;
  assign io_apb_PREADY = 1'b1;
  always @(*) begin
    io_apb_PRDATA = 32'h0;
    case(io_apb_PADDR)
      8'h0 : begin
        io_apb_PRDATA[15 : 0] = _zz_io_limit;
      end
      8'h40 : begin
        io_apb_PRDATA[1 : 0] = timerABridge_ticksEnable;
        io_apb_PRDATA[16 : 16] = timerABridge_clearsEnable;
      end
      8'h44 : begin
        io_apb_PRDATA[31 : 0] = axi_timerCtrl_timerA_io_limit_driver;
      end
      8'h48 : begin
        io_apb_PRDATA[31 : 0] = timerA_io_value;
      end
      8'h50 : begin
        io_apb_PRDATA[1 : 0] = timerBBridge_ticksEnable;
        io_apb_PRDATA[16 : 16] = timerBBridge_clearsEnable;
      end
      8'h54 : begin
        io_apb_PRDATA[15 : 0] = axi_timerCtrl_timerB_io_limit_driver;
      end
      8'h58 : begin
        io_apb_PRDATA[15 : 0] = timerB_io_value;
      end
      8'h60 : begin
        io_apb_PRDATA[1 : 0] = timerCBridge_ticksEnable;
        io_apb_PRDATA[16 : 16] = timerCBridge_clearsEnable;
      end
      8'h64 : begin
        io_apb_PRDATA[15 : 0] = axi_timerCtrl_timerC_io_limit_driver;
      end
      8'h68 : begin
        io_apb_PRDATA[15 : 0] = timerC_io_value;
      end
      8'h10 : begin
        io_apb_PRDATA[2 : 0] = interruptCtrl_1_io_pendings;
      end
      8'h14 : begin
        io_apb_PRDATA[2 : 0] = axi_timerCtrl_interruptCtrl_1_io_masks_driver;
      end
      default : begin
      end
    endcase
  end

  assign busCtrl_askWrite = ((io_apb_PSEL[0] && io_apb_PENABLE) && io_apb_PWRITE);
  assign busCtrl_askRead = ((io_apb_PSEL[0] && io_apb_PENABLE) && (! io_apb_PWRITE));
  assign busCtrl_doWrite = (((io_apb_PSEL[0] && io_apb_PENABLE) && io_apb_PREADY) && io_apb_PWRITE);
  assign busCtrl_doRead = (((io_apb_PSEL[0] && io_apb_PENABLE) && io_apb_PREADY) && (! io_apb_PWRITE));
  assign io_apb_PSLVERROR = ((busCtrl_doWrite && busCtrl_writeErrorFlag) || (busCtrl_doRead && busCtrl_readErrorFlag));
  always @(*) begin
    _zz_io_clear = 1'b0;
    case(io_apb_PADDR)
      8'h0 : begin
        if(busCtrl_doWrite) begin
          _zz_io_clear = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    timerABridge_busClearing = 1'b0;
    if(when_Timer_l40) begin
      timerABridge_busClearing = 1'b1;
    end
    if(when_Timer_l44) begin
      timerABridge_busClearing = 1'b1;
    end
  end

  always @(*) begin
    when_Timer_l40 = 1'b0;
    case(io_apb_PADDR)
      8'h44 : begin
        if(busCtrl_doWrite) begin
          when_Timer_l40 = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    when_Timer_l44 = 1'b0;
    case(io_apb_PADDR)
      8'h48 : begin
        if(busCtrl_doWrite) begin
          when_Timer_l44 = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  assign timerA_io_clear = ((|(timerABridge_clearsEnable & timerA_io_full)) || timerABridge_busClearing);
  assign timerA_io_tick = (|(timerABridge_ticksEnable & {prescaler_1_io_overflow,1'b1}));
  always @(*) begin
    timerBBridge_busClearing = 1'b0;
    if(when_Timer_l40_1) begin
      timerBBridge_busClearing = 1'b1;
    end
    if(when_Timer_l44_1) begin
      timerBBridge_busClearing = 1'b1;
    end
  end

  always @(*) begin
    when_Timer_l40_1 = 1'b0;
    case(io_apb_PADDR)
      8'h54 : begin
        if(busCtrl_doWrite) begin
          when_Timer_l40_1 = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    when_Timer_l44_1 = 1'b0;
    case(io_apb_PADDR)
      8'h58 : begin
        if(busCtrl_doWrite) begin
          when_Timer_l44_1 = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  assign timerB_io_clear = ((|(timerBBridge_clearsEnable & timerB_io_full)) || timerBBridge_busClearing);
  assign timerB_io_tick = (|(timerBBridge_ticksEnable & {prescaler_1_io_overflow,1'b1}));
  always @(*) begin
    timerCBridge_busClearing = 1'b0;
    if(when_Timer_l40_2) begin
      timerCBridge_busClearing = 1'b1;
    end
    if(when_Timer_l44_2) begin
      timerCBridge_busClearing = 1'b1;
    end
  end

  always @(*) begin
    when_Timer_l40_2 = 1'b0;
    case(io_apb_PADDR)
      8'h64 : begin
        if(busCtrl_doWrite) begin
          when_Timer_l40_2 = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    when_Timer_l44_2 = 1'b0;
    case(io_apb_PADDR)
      8'h68 : begin
        if(busCtrl_doWrite) begin
          when_Timer_l44_2 = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  assign timerC_io_clear = ((|(timerCBridge_clearsEnable & timerC_io_full)) || timerCBridge_busClearing);
  assign timerC_io_tick = (|(timerCBridge_ticksEnable & {prescaler_1_io_overflow,1'b1}));
  always @(*) begin
    interruptCtrl_1_io_clears = 3'b000;
    case(io_apb_PADDR)
      8'h10 : begin
        if(busCtrl_doWrite) begin
          interruptCtrl_1_io_clears = io_apb_PWDATA[2 : 0];
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    interruptCtrl_1_io_inputs[0] = timerA_io_full;
    interruptCtrl_1_io_inputs[1] = timerB_io_full;
    interruptCtrl_1_io_inputs[2] = timerC_io_full;
  end

  assign io_interrupt = (|interruptCtrl_1_io_pendings);
  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      timerABridge_ticksEnable <= 2'b00;
      timerABridge_clearsEnable <= 1'b0;
      timerBBridge_ticksEnable <= 2'b00;
      timerBBridge_clearsEnable <= 1'b0;
      timerCBridge_ticksEnable <= 2'b00;
      timerCBridge_clearsEnable <= 1'b0;
      axi_timerCtrl_interruptCtrl_1_io_masks_driver <= 3'b000;
    end else begin
      case(io_apb_PADDR)
        8'h40 : begin
          if(busCtrl_doWrite) begin
            timerABridge_ticksEnable <= io_apb_PWDATA[1 : 0];
            timerABridge_clearsEnable <= io_apb_PWDATA[16 : 16];
          end
        end
        8'h50 : begin
          if(busCtrl_doWrite) begin
            timerBBridge_ticksEnable <= io_apb_PWDATA[1 : 0];
            timerBBridge_clearsEnable <= io_apb_PWDATA[16 : 16];
          end
        end
        8'h60 : begin
          if(busCtrl_doWrite) begin
            timerCBridge_ticksEnable <= io_apb_PWDATA[1 : 0];
            timerCBridge_clearsEnable <= io_apb_PWDATA[16 : 16];
          end
        end
        8'h14 : begin
          if(busCtrl_doWrite) begin
            axi_timerCtrl_interruptCtrl_1_io_masks_driver <= io_apb_PWDATA[2 : 0];
          end
        end
        default : begin
        end
      endcase
    end
  end

  always @(posedge clk) begin
    case(io_apb_PADDR)
      8'h0 : begin
        if(busCtrl_doWrite) begin
          _zz_io_limit <= io_apb_PWDATA[15 : 0];
        end
      end
      8'h44 : begin
        if(busCtrl_doWrite) begin
          axi_timerCtrl_timerA_io_limit_driver <= io_apb_PWDATA[31 : 0];
        end
      end
      8'h54 : begin
        if(busCtrl_doWrite) begin
          axi_timerCtrl_timerB_io_limit_driver <= io_apb_PWDATA[15 : 0];
        end
      end
      8'h64 : begin
        if(busCtrl_doWrite) begin
          axi_timerCtrl_timerC_io_limit_driver <= io_apb_PWDATA[15 : 0];
        end
      end
      default : begin
      end
    endcase
  end


endmodule

module Apb3SpiMasterCtrl (
  input  wire [7:0]    io_apb_PADDR,
  input  wire [0:0]    io_apb_PSEL,
  input  wire          io_apb_PENABLE,
  output wire          io_apb_PREADY,
  input  wire          io_apb_PWRITE,
  input  wire [31:0]   io_apb_PWDATA,
  output reg  [31:0]   io_apb_PRDATA,
  output wire [0:0]    io_spi_ss,
  output wire          io_spi_sclk,
  output wire          io_spi_mosi,
  input  wire          io_spi_miso,
  output wire          io_interrupt,
  input  wire          clk,
  input  wire          resetn
);
  localparam SpiMasterCtrlCmdMode_DATA = 1'd0;
  localparam SpiMasterCtrlCmdMode_SS = 1'd1;

  reg                 axi_spiCtrl_spiCtrl_io_rsp_queueWithOccupancy_io_pop_ready;
  wire                spiCtrl_io_cmd_ready;
  wire                spiCtrl_io_rsp_valid;
  wire       [7:0]    spiCtrl_io_rsp_payload;
  wire                spiCtrl_io_spi_sclk;
  wire                spiCtrl_io_spi_mosi;
  wire       [0:0]    spiCtrl_io_spi_ss;
  wire                bridge_cmdLogic_streamUnbuffered_queueWithAvailability_io_push_ready;
  wire                bridge_cmdLogic_streamUnbuffered_queueWithAvailability_io_pop_valid;
  wire       [0:0]    bridge_cmdLogic_streamUnbuffered_queueWithAvailability_io_pop_payload_mode;
  wire       [8:0]    bridge_cmdLogic_streamUnbuffered_queueWithAvailability_io_pop_payload_args;
  wire       [5:0]    bridge_cmdLogic_streamUnbuffered_queueWithAvailability_io_occupancy;
  wire       [5:0]    bridge_cmdLogic_streamUnbuffered_queueWithAvailability_io_availability;
  wire                axi_spiCtrl_spiCtrl_io_rsp_queueWithOccupancy_io_push_ready;
  wire                axi_spiCtrl_spiCtrl_io_rsp_queueWithOccupancy_io_pop_valid;
  wire       [7:0]    axi_spiCtrl_spiCtrl_io_rsp_queueWithOccupancy_io_pop_payload;
  wire       [5:0]    axi_spiCtrl_spiCtrl_io_rsp_queueWithOccupancy_io_occupancy;
  wire       [5:0]    axi_spiCtrl_spiCtrl_io_rsp_queueWithOccupancy_io_availability;
  wire       [0:0]    _zz_bridge_cmdLogic_streamUnbuffered_payload_args;
  wire                busCtrl_readErrorFlag;
  wire                busCtrl_writeErrorFlag;
  wire                busCtrl_askWrite;
  wire                busCtrl_askRead;
  wire                busCtrl_doWrite;
  wire                busCtrl_doRead;
  wire                bridge_cmdLogic_streamUnbuffered_valid;
  wire                bridge_cmdLogic_streamUnbuffered_ready;
  wire       [0:0]    bridge_cmdLogic_streamUnbuffered_payload_mode;
  reg        [8:0]    bridge_cmdLogic_streamUnbuffered_payload_args;
  reg                 _zz_bridge_cmdLogic_streamUnbuffered_valid;
  wire       [7:0]    bridge_cmdLogic_dataCmd_data;
  wire                bridge_cmdLogic_dataCmd_read;
  wire                axi_spiCtrl_spiCtrl_io_rsp_toStream_valid;
  wire                axi_spiCtrl_spiCtrl_io_rsp_toStream_ready;
  wire       [7:0]    axi_spiCtrl_spiCtrl_io_rsp_toStream_payload;
  reg                 bridge_interruptCtrl_cmdIntEnable;
  reg                 bridge_interruptCtrl_rspIntEnable;
  wire                bridge_interruptCtrl_cmdInt;
  wire                bridge_interruptCtrl_rspInt;
  wire                bridge_interruptCtrl_interrupt;
  reg                 _zz_io_config_kind_cpol;
  reg                 _zz_io_config_kind_cpha;
  reg        [31:0]   _zz_io_config_sclkToggle;
  reg        [0:0]    _zz_io_config_ss_activeHigh;
  reg        [31:0]   _zz_io_config_ss_setup;
  reg        [31:0]   _zz_io_config_ss_hold;
  reg        [31:0]   _zz_io_config_ss_disable;
  wire       [0:0]    _zz_bridge_cmdLogic_streamUnbuffered_payload_mode;
  wire       [1:0]    _zz_io_config_kind_cpol_1;
  `ifndef SYNTHESIS
  reg [31:0] bridge_cmdLogic_streamUnbuffered_payload_mode_string;
  reg [31:0] _zz_bridge_cmdLogic_streamUnbuffered_payload_mode_string;
  `endif


  assign _zz_bridge_cmdLogic_streamUnbuffered_payload_args = io_apb_PWDATA[24];
  SpiMasterCtrl spiCtrl (
    .io_config_kind_cpol     (_zz_io_config_kind_cpol                                                        ), //i
    .io_config_kind_cpha     (_zz_io_config_kind_cpha                                                        ), //i
    .io_config_sclkToggle    (_zz_io_config_sclkToggle[31:0]                                                 ), //i
    .io_config_ss_activeHigh (_zz_io_config_ss_activeHigh                                                    ), //i
    .io_config_ss_setup      (_zz_io_config_ss_setup[31:0]                                                   ), //i
    .io_config_ss_hold       (_zz_io_config_ss_hold[31:0]                                                    ), //i
    .io_config_ss_disable    (_zz_io_config_ss_disable[31:0]                                                 ), //i
    .io_cmd_valid            (bridge_cmdLogic_streamUnbuffered_queueWithAvailability_io_pop_valid            ), //i
    .io_cmd_ready            (spiCtrl_io_cmd_ready                                                           ), //o
    .io_cmd_payload_mode     (bridge_cmdLogic_streamUnbuffered_queueWithAvailability_io_pop_payload_mode     ), //i
    .io_cmd_payload_args     (bridge_cmdLogic_streamUnbuffered_queueWithAvailability_io_pop_payload_args[8:0]), //i
    .io_rsp_valid            (spiCtrl_io_rsp_valid                                                           ), //o
    .io_rsp_payload          (spiCtrl_io_rsp_payload[7:0]                                                    ), //o
    .io_spi_ss               (spiCtrl_io_spi_ss                                                              ), //o
    .io_spi_sclk             (spiCtrl_io_spi_sclk                                                            ), //o
    .io_spi_mosi             (spiCtrl_io_spi_mosi                                                            ), //o
    .io_spi_miso             (io_spi_miso                                                                    ), //i
    .clk                     (clk                                                                            ), //i
    .resetn                  (resetn                                                                         )  //i
  );
  StreamFifo bridge_cmdLogic_streamUnbuffered_queueWithAvailability (
    .io_push_valid        (bridge_cmdLogic_streamUnbuffered_valid                                         ), //i
    .io_push_ready        (bridge_cmdLogic_streamUnbuffered_queueWithAvailability_io_push_ready           ), //o
    .io_push_payload_mode (bridge_cmdLogic_streamUnbuffered_payload_mode                                  ), //i
    .io_push_payload_args (bridge_cmdLogic_streamUnbuffered_payload_args[8:0]                             ), //i
    .io_pop_valid         (bridge_cmdLogic_streamUnbuffered_queueWithAvailability_io_pop_valid            ), //o
    .io_pop_ready         (spiCtrl_io_cmd_ready                                                           ), //i
    .io_pop_payload_mode  (bridge_cmdLogic_streamUnbuffered_queueWithAvailability_io_pop_payload_mode     ), //o
    .io_pop_payload_args  (bridge_cmdLogic_streamUnbuffered_queueWithAvailability_io_pop_payload_args[8:0]), //o
    .io_flush             (1'b0                                                                           ), //i
    .io_occupancy         (bridge_cmdLogic_streamUnbuffered_queueWithAvailability_io_occupancy[5:0]       ), //o
    .io_availability      (bridge_cmdLogic_streamUnbuffered_queueWithAvailability_io_availability[5:0]    ), //o
    .clk                  (clk                                                                            ), //i
    .resetn               (resetn                                                                         )  //i
  );
  StreamFifo_1 axi_spiCtrl_spiCtrl_io_rsp_queueWithOccupancy (
    .io_push_valid   (axi_spiCtrl_spiCtrl_io_rsp_toStream_valid                         ), //i
    .io_push_ready   (axi_spiCtrl_spiCtrl_io_rsp_queueWithOccupancy_io_push_ready       ), //o
    .io_push_payload (axi_spiCtrl_spiCtrl_io_rsp_toStream_payload[7:0]                  ), //i
    .io_pop_valid    (axi_spiCtrl_spiCtrl_io_rsp_queueWithOccupancy_io_pop_valid        ), //o
    .io_pop_ready    (axi_spiCtrl_spiCtrl_io_rsp_queueWithOccupancy_io_pop_ready        ), //i
    .io_pop_payload  (axi_spiCtrl_spiCtrl_io_rsp_queueWithOccupancy_io_pop_payload[7:0] ), //o
    .io_flush        (1'b0                                                              ), //i
    .io_occupancy    (axi_spiCtrl_spiCtrl_io_rsp_queueWithOccupancy_io_occupancy[5:0]   ), //o
    .io_availability (axi_spiCtrl_spiCtrl_io_rsp_queueWithOccupancy_io_availability[5:0]), //o
    .clk             (clk                                                               ), //i
    .resetn          (resetn                                                            )  //i
  );
  `ifndef SYNTHESIS
  always @(*) begin
    case(bridge_cmdLogic_streamUnbuffered_payload_mode)
      SpiMasterCtrlCmdMode_DATA : bridge_cmdLogic_streamUnbuffered_payload_mode_string = "DATA";
      SpiMasterCtrlCmdMode_SS : bridge_cmdLogic_streamUnbuffered_payload_mode_string = "SS  ";
      default : bridge_cmdLogic_streamUnbuffered_payload_mode_string = "????";
    endcase
  end
  always @(*) begin
    case(_zz_bridge_cmdLogic_streamUnbuffered_payload_mode)
      SpiMasterCtrlCmdMode_DATA : _zz_bridge_cmdLogic_streamUnbuffered_payload_mode_string = "DATA";
      SpiMasterCtrlCmdMode_SS : _zz_bridge_cmdLogic_streamUnbuffered_payload_mode_string = "SS  ";
      default : _zz_bridge_cmdLogic_streamUnbuffered_payload_mode_string = "????";
    endcase
  end
  `endif

  assign io_spi_ss = spiCtrl_io_spi_ss;
  assign io_spi_sclk = spiCtrl_io_spi_sclk;
  assign io_spi_mosi = spiCtrl_io_spi_mosi;
  assign busCtrl_readErrorFlag = 1'b0;
  assign busCtrl_writeErrorFlag = 1'b0;
  assign io_apb_PREADY = 1'b1;
  always @(*) begin
    io_apb_PRDATA = 32'h0;
    case(io_apb_PADDR)
      8'h0 : begin
        io_apb_PRDATA[31 : 31] = (axi_spiCtrl_spiCtrl_io_rsp_queueWithOccupancy_io_pop_valid ^ 1'b0);
        io_apb_PRDATA[7 : 0] = axi_spiCtrl_spiCtrl_io_rsp_queueWithOccupancy_io_pop_payload;
        io_apb_PRDATA[21 : 16] = axi_spiCtrl_spiCtrl_io_rsp_queueWithOccupancy_io_occupancy;
      end
      8'h04 : begin
        io_apb_PRDATA[21 : 16] = bridge_cmdLogic_streamUnbuffered_queueWithAvailability_io_availability;
        io_apb_PRDATA[0 : 0] = bridge_interruptCtrl_cmdIntEnable;
        io_apb_PRDATA[1 : 1] = bridge_interruptCtrl_rspIntEnable;
        io_apb_PRDATA[8 : 8] = bridge_interruptCtrl_cmdInt;
        io_apb_PRDATA[9 : 9] = bridge_interruptCtrl_rspInt;
      end
      default : begin
      end
    endcase
  end

  assign busCtrl_askWrite = ((io_apb_PSEL[0] && io_apb_PENABLE) && io_apb_PWRITE);
  assign busCtrl_askRead = ((io_apb_PSEL[0] && io_apb_PENABLE) && (! io_apb_PWRITE));
  assign busCtrl_doWrite = (((io_apb_PSEL[0] && io_apb_PENABLE) && io_apb_PREADY) && io_apb_PWRITE);
  assign busCtrl_doRead = (((io_apb_PSEL[0] && io_apb_PENABLE) && io_apb_PREADY) && (! io_apb_PWRITE));
  always @(*) begin
    _zz_bridge_cmdLogic_streamUnbuffered_valid = 1'b0;
    case(io_apb_PADDR)
      8'h0 : begin
        if(busCtrl_doWrite) begin
          _zz_bridge_cmdLogic_streamUnbuffered_valid = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  assign bridge_cmdLogic_streamUnbuffered_valid = _zz_bridge_cmdLogic_streamUnbuffered_valid;
  always @(*) begin
    case(bridge_cmdLogic_streamUnbuffered_payload_mode)
      SpiMasterCtrlCmdMode_DATA : begin
        bridge_cmdLogic_streamUnbuffered_payload_args = {bridge_cmdLogic_dataCmd_read,bridge_cmdLogic_dataCmd_data};
      end
      default : begin
        bridge_cmdLogic_streamUnbuffered_payload_args = {8'd0, _zz_bridge_cmdLogic_streamUnbuffered_payload_args};
      end
    endcase
  end

  assign bridge_cmdLogic_streamUnbuffered_ready = bridge_cmdLogic_streamUnbuffered_queueWithAvailability_io_push_ready;
  assign axi_spiCtrl_spiCtrl_io_rsp_toStream_valid = spiCtrl_io_rsp_valid;
  assign axi_spiCtrl_spiCtrl_io_rsp_toStream_payload = spiCtrl_io_rsp_payload;
  assign axi_spiCtrl_spiCtrl_io_rsp_toStream_ready = axi_spiCtrl_spiCtrl_io_rsp_queueWithOccupancy_io_push_ready;
  always @(*) begin
    axi_spiCtrl_spiCtrl_io_rsp_queueWithOccupancy_io_pop_ready = 1'b0;
    case(io_apb_PADDR)
      8'h0 : begin
        if(busCtrl_doRead) begin
          axi_spiCtrl_spiCtrl_io_rsp_queueWithOccupancy_io_pop_ready = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  assign bridge_interruptCtrl_cmdInt = (bridge_interruptCtrl_cmdIntEnable && (! bridge_cmdLogic_streamUnbuffered_queueWithAvailability_io_pop_valid));
  assign bridge_interruptCtrl_rspInt = (bridge_interruptCtrl_rspIntEnable && axi_spiCtrl_spiCtrl_io_rsp_queueWithOccupancy_io_pop_valid);
  assign bridge_interruptCtrl_interrupt = (bridge_interruptCtrl_rspInt || bridge_interruptCtrl_cmdInt);
  assign io_interrupt = bridge_interruptCtrl_interrupt;
  assign bridge_cmdLogic_dataCmd_data = io_apb_PWDATA[7 : 0];
  assign bridge_cmdLogic_dataCmd_read = io_apb_PWDATA[24];
  assign _zz_bridge_cmdLogic_streamUnbuffered_payload_mode = io_apb_PWDATA[28 : 28];
  assign bridge_cmdLogic_streamUnbuffered_payload_mode = _zz_bridge_cmdLogic_streamUnbuffered_payload_mode;
  assign _zz_io_config_kind_cpol_1 = io_apb_PWDATA[1 : 0];
  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      bridge_interruptCtrl_cmdIntEnable <= 1'b0;
      bridge_interruptCtrl_rspIntEnable <= 1'b0;
      _zz_io_config_ss_activeHigh <= 1'b0;
    end else begin
      case(io_apb_PADDR)
        8'h04 : begin
          if(busCtrl_doWrite) begin
            bridge_interruptCtrl_cmdIntEnable <= io_apb_PWDATA[0];
            bridge_interruptCtrl_rspIntEnable <= io_apb_PWDATA[1];
          end
        end
        8'h08 : begin
          if(busCtrl_doWrite) begin
            _zz_io_config_ss_activeHigh <= io_apb_PWDATA[4 : 4];
          end
        end
        default : begin
        end
      endcase
    end
  end

  always @(posedge clk) begin
    case(io_apb_PADDR)
      8'h08 : begin
        if(busCtrl_doWrite) begin
          _zz_io_config_kind_cpol <= _zz_io_config_kind_cpol_1[0];
          _zz_io_config_kind_cpha <= _zz_io_config_kind_cpol_1[1];
        end
      end
      8'h0c : begin
        if(busCtrl_doWrite) begin
          _zz_io_config_sclkToggle <= io_apb_PWDATA[31 : 0];
        end
      end
      8'h10 : begin
        if(busCtrl_doWrite) begin
          _zz_io_config_ss_setup <= io_apb_PWDATA[31 : 0];
        end
      end
      8'h14 : begin
        if(busCtrl_doWrite) begin
          _zz_io_config_ss_hold <= io_apb_PWDATA[31 : 0];
        end
      end
      8'h18 : begin
        if(busCtrl_doWrite) begin
          _zz_io_config_ss_disable <= io_apb_PWDATA[31 : 0];
        end
      end
      default : begin
      end
    endcase
  end


endmodule

module Apb3I2cCtrl (
  input  wire [7:0]    io_apb_PADDR,
  input  wire [0:0]    io_apb_PSEL,
  input  wire          io_apb_PENABLE,
  output wire          io_apb_PREADY,
  input  wire          io_apb_PWRITE,
  input  wire [31:0]   io_apb_PWDATA,
  output reg  [31:0]   io_apb_PRDATA,
  output wire          io_i2c_sda_write,
  input  wire          io_i2c_sda_read,
  output wire          io_i2c_scl_write,
  input  wire          io_i2c_scl_read,
  output wire          io_interrupt,
  input  wire          clk,
  input  wire          resetn
);
  localparam I2cSlaveCmdMode_NONE = 3'd0;
  localparam I2cSlaveCmdMode_START = 3'd1;
  localparam I2cSlaveCmdMode_RESTART = 3'd2;
  localparam I2cSlaveCmdMode_STOP = 3'd3;
  localparam I2cSlaveCmdMode_DROP = 3'd4;
  localparam I2cSlaveCmdMode_DRIVE = 3'd5;
  localparam I2cSlaveCmdMode_READ = 3'd6;

  reg                 i2cCtrl_io_bus_rsp_valid;
  reg                 i2cCtrl_io_bus_rsp_enable;
  reg                 i2cCtrl_io_bus_rsp_data;
  wire                i2cCtrl_io_i2c_scl_write;
  wire                i2cCtrl_io_i2c_sda_write;
  wire       [2:0]    i2cCtrl_io_bus_cmd_kind;
  wire                i2cCtrl_io_bus_cmd_data;
  wire                i2cCtrl_io_timeout;
  wire                i2cCtrl_io_internals_inFrame;
  wire                i2cCtrl_io_internals_sdaRead;
  wire                i2cCtrl_io_internals_sclRead;
  wire       [2:0]    _zz_io_bus_rsp_data;
  wire       [2:0]    _zz_bridge_rxData_value;
  wire       [0:0]    _zz_bridge_interruptCtrl_start_flag;
  wire       [0:0]    _zz_bridge_interruptCtrl_restart_flag;
  wire       [0:0]    _zz_bridge_interruptCtrl_end_flag;
  wire       [0:0]    _zz_bridge_interruptCtrl_drop_flag;
  wire                busCtrl_readErrorFlag;
  wire                busCtrl_writeErrorFlag;
  wire                busCtrl_askWrite;
  wire                busCtrl_askRead;
  wire                busCtrl_doWrite;
  wire                busCtrl_doRead;
  wire                bridge_busCtrlWithOffset_readErrorFlag;
  wire                bridge_busCtrlWithOffset_writeErrorFlag;
  reg                 bridge_frameReset;
  reg                 bridge_i2cBuffer_sda_write;
  wire                bridge_i2cBuffer_sda_read;
  reg                 bridge_i2cBuffer_scl_write;
  wire                bridge_i2cBuffer_scl_read;
  reg                 bridge_rxData_event;
  reg                 bridge_rxData_listen;
  reg                 bridge_rxData_valid;
  reg        [7:0]    bridge_rxData_value;
  reg                 when_I2cCtrl_l224;
  reg                 bridge_rxAck_listen;
  reg                 bridge_rxAck_valid;
  reg                 bridge_rxAck_value;
  reg                 when_I2cCtrl_l237;
  reg                 bridge_txData_valid;
  reg                 bridge_txData_repeat;
  reg                 bridge_txData_enable;
  reg        [7:0]    bridge_txData_value;
  reg                 bridge_txData_forceDisable;
  reg                 bridge_txData_disableOnDataConflict;
  reg                 bridge_txAck_valid;
  reg                 bridge_txAck_repeat;
  reg                 bridge_txAck_enable;
  reg                 bridge_txAck_value;
  wire                bridge_txAck_forceAck;
  reg                 bridge_txAck_disableOnDataConflict;
  reg        [2:0]    bridge_dataCounter;
  reg                 bridge_inAckState;
  reg                 bridge_wasntAck;
  wire                when_I2cCtrl_l523;
  wire                bridge_isMasterMode;
  wire                when_I2cCtrl_l546;
  wire                when_I2cCtrl_l566;
  wire                when_I2cCtrl_l570;
  wire                when_I2cCtrl_l574;
  wire                when_I2cCtrl_l578;
  wire                when_I2cCtrl_l588;
  wire                when_I2cCtrl_l601;
  reg                 bridge_interruptCtrl_rxDataEnable;
  reg                 bridge_interruptCtrl_rxAckEnable;
  reg                 bridge_interruptCtrl_txDataEnable;
  reg                 bridge_interruptCtrl_txAckEnable;
  reg                 bridge_interruptCtrl_interrupt;
  wire                when_I2cCtrl_l634;
  reg                 bridge_interruptCtrl_start_enable;
  reg                 bridge_interruptCtrl_start_flag;
  wire                when_I2cCtrl_l634_1;
  reg                 when_BusSlaveFactory_l341;
  wire                when_BusSlaveFactory_l347;
  wire                when_I2cCtrl_l634_2;
  reg                 bridge_interruptCtrl_restart_enable;
  reg                 bridge_interruptCtrl_restart_flag;
  wire                when_I2cCtrl_l634_3;
  reg                 when_BusSlaveFactory_l341_1;
  wire                when_BusSlaveFactory_l347_1;
  wire                when_I2cCtrl_l634_4;
  reg                 bridge_interruptCtrl_end_enable;
  reg                 bridge_interruptCtrl_end_flag;
  wire                when_I2cCtrl_l634_5;
  reg                 when_BusSlaveFactory_l341_2;
  wire                when_BusSlaveFactory_l347_2;
  wire                when_I2cCtrl_l634_6;
  reg                 bridge_interruptCtrl_drop_enable;
  reg                 bridge_interruptCtrl_drop_flag;
  wire                when_I2cCtrl_l634_7;
  reg                 when_BusSlaveFactory_l341_3;
  wire                when_BusSlaveFactory_l347_3;
  reg        [9:0]    _zz_io_config_samplingClockDivider;
  reg        [19:0]   _zz_io_config_timeout;
  reg        [5:0]    _zz_io_config_tsuData;
  reg                 bridge_timeoutClear;
  reg                 bridge_slaveOverride_sda;
  reg                 bridge_slaveOverride_scl;
  wire                when_I2cCtrl_l673;
  wire                when_I2cCtrl_l674;
  reg                 bridge_i2cBuffer_scl_write_regNext;
  reg                 bridge_i2cBuffer_sda_write_regNext;

  assign _zz_io_bus_rsp_data = (3'b111 - bridge_dataCounter);
  assign _zz_bridge_rxData_value = (3'b111 - bridge_dataCounter);
  assign _zz_bridge_interruptCtrl_start_flag = 1'b0;
  assign _zz_bridge_interruptCtrl_restart_flag = 1'b0;
  assign _zz_bridge_interruptCtrl_end_flag = 1'b0;
  assign _zz_bridge_interruptCtrl_drop_flag = 1'b0;
  I2cSlave i2cCtrl (
    .io_i2c_sda_write               (i2cCtrl_io_i2c_sda_write               ), //o
    .io_i2c_sda_read                (bridge_i2cBuffer_sda_read              ), //i
    .io_i2c_scl_write               (i2cCtrl_io_i2c_scl_write               ), //o
    .io_i2c_scl_read                (bridge_i2cBuffer_scl_read              ), //i
    .io_config_samplingClockDivider (_zz_io_config_samplingClockDivider[9:0]), //i
    .io_config_timeout              (_zz_io_config_timeout[19:0]            ), //i
    .io_config_tsuData              (_zz_io_config_tsuData[5:0]             ), //i
    .io_config_timeoutClear         (bridge_timeoutClear                    ), //i
    .io_bus_cmd_kind                (i2cCtrl_io_bus_cmd_kind[2:0]           ), //o
    .io_bus_cmd_data                (i2cCtrl_io_bus_cmd_data                ), //o
    .io_bus_rsp_valid               (i2cCtrl_io_bus_rsp_valid               ), //i
    .io_bus_rsp_enable              (i2cCtrl_io_bus_rsp_enable              ), //i
    .io_bus_rsp_data                (i2cCtrl_io_bus_rsp_data                ), //i
    .io_timeout                     (i2cCtrl_io_timeout                     ), //o
    .io_internals_inFrame           (i2cCtrl_io_internals_inFrame           ), //o
    .io_internals_sdaRead           (i2cCtrl_io_internals_sdaRead           ), //o
    .io_internals_sclRead           (i2cCtrl_io_internals_sclRead           ), //o
    .clk                            (clk                                    ), //i
    .resetn                         (resetn                                 )  //i
  );
  initial begin
  `ifndef SYNTHESIS
    _zz_io_config_timeout = {$urandom};
    _zz_io_config_tsuData = {$urandom};
  `endif
  end

  assign busCtrl_readErrorFlag = 1'b0;
  assign busCtrl_writeErrorFlag = 1'b0;
  assign io_apb_PREADY = 1'b1;
  always @(*) begin
    io_apb_PRDATA = 32'h0;
    case(io_apb_PADDR)
      8'h08 : begin
        io_apb_PRDATA[8 : 8] = bridge_rxData_valid;
        io_apb_PRDATA[7 : 0] = bridge_rxData_value;
      end
      8'h0c : begin
        io_apb_PRDATA[8 : 8] = bridge_rxAck_valid;
        io_apb_PRDATA[0 : 0] = bridge_rxAck_value;
      end
      8'h0 : begin
        io_apb_PRDATA[8 : 8] = bridge_txData_valid;
        io_apb_PRDATA[9 : 9] = bridge_txData_enable;
      end
      8'h04 : begin
        io_apb_PRDATA[8 : 8] = bridge_txAck_valid;
        io_apb_PRDATA[9 : 9] = bridge_txAck_enable;
      end
      8'h20 : begin
        io_apb_PRDATA[0 : 0] = bridge_interruptCtrl_rxDataEnable;
        io_apb_PRDATA[1 : 1] = bridge_interruptCtrl_rxAckEnable;
        io_apb_PRDATA[2 : 2] = bridge_interruptCtrl_txDataEnable;
        io_apb_PRDATA[3 : 3] = bridge_interruptCtrl_txAckEnable;
        io_apb_PRDATA[4 : 4] = bridge_interruptCtrl_start_enable;
        io_apb_PRDATA[5 : 5] = bridge_interruptCtrl_restart_enable;
        io_apb_PRDATA[6 : 6] = bridge_interruptCtrl_end_enable;
        io_apb_PRDATA[7 : 7] = bridge_interruptCtrl_drop_enable;
      end
      8'h24 : begin
        io_apb_PRDATA[4 : 4] = bridge_interruptCtrl_start_flag;
        io_apb_PRDATA[5 : 5] = bridge_interruptCtrl_restart_flag;
        io_apb_PRDATA[6 : 6] = bridge_interruptCtrl_end_flag;
        io_apb_PRDATA[7 : 7] = bridge_interruptCtrl_drop_flag;
      end
      8'h44 : begin
        io_apb_PRDATA[0 : 0] = i2cCtrl_io_internals_inFrame;
        io_apb_PRDATA[1 : 1] = i2cCtrl_io_internals_sdaRead;
        io_apb_PRDATA[2 : 2] = i2cCtrl_io_internals_sclRead;
      end
      8'h48 : begin
        io_apb_PRDATA[1 : 1] = bridge_slaveOverride_sda;
        io_apb_PRDATA[2 : 2] = bridge_slaveOverride_scl;
      end
      default : begin
      end
    endcase
  end

  assign busCtrl_askWrite = ((io_apb_PSEL[0] && io_apb_PENABLE) && io_apb_PWRITE);
  assign busCtrl_askRead = ((io_apb_PSEL[0] && io_apb_PENABLE) && (! io_apb_PWRITE));
  assign busCtrl_doWrite = (((io_apb_PSEL[0] && io_apb_PENABLE) && io_apb_PREADY) && io_apb_PWRITE);
  assign busCtrl_doRead = (((io_apb_PSEL[0] && io_apb_PENABLE) && io_apb_PREADY) && (! io_apb_PWRITE));
  assign bridge_busCtrlWithOffset_readErrorFlag = 1'b0;
  assign bridge_busCtrlWithOffset_writeErrorFlag = 1'b0;
  always @(*) begin
    bridge_frameReset = 1'b0;
    case(i2cCtrl_io_bus_cmd_kind)
      I2cSlaveCmdMode_START : begin
        bridge_frameReset = 1'b1;
      end
      I2cSlaveCmdMode_RESTART : begin
        bridge_frameReset = 1'b1;
      end
      I2cSlaveCmdMode_STOP : begin
        bridge_frameReset = 1'b1;
      end
      I2cSlaveCmdMode_DROP : begin
        bridge_frameReset = 1'b1;
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    bridge_i2cBuffer_sda_write = i2cCtrl_io_i2c_sda_write;
    if(when_I2cCtrl_l673) begin
      bridge_i2cBuffer_sda_write = 1'b0;
    end
  end

  always @(*) begin
    bridge_i2cBuffer_scl_write = i2cCtrl_io_i2c_scl_write;
    if(when_I2cCtrl_l674) begin
      bridge_i2cBuffer_scl_write = 1'b0;
    end
  end

  always @(*) begin
    when_I2cCtrl_l224 = 1'b0;
    case(io_apb_PADDR)
      8'h08 : begin
        if(busCtrl_doRead) begin
          when_I2cCtrl_l224 = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    when_I2cCtrl_l237 = 1'b0;
    case(io_apb_PADDR)
      8'h0c : begin
        if(busCtrl_doRead) begin
          when_I2cCtrl_l237 = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    bridge_txData_forceDisable = 1'b0;
    if(when_I2cCtrl_l601) begin
      bridge_txData_forceDisable = 1'b0;
    end
  end

  assign bridge_txAck_forceAck = 1'b0;
  assign when_I2cCtrl_l523 = (! bridge_inAckState);
  always @(*) begin
    if(when_I2cCtrl_l523) begin
      i2cCtrl_io_bus_rsp_valid = ((bridge_txData_valid && (! (bridge_rxData_valid && bridge_rxData_listen))) && (i2cCtrl_io_bus_cmd_kind == I2cSlaveCmdMode_DRIVE));
      if(bridge_txData_forceDisable) begin
        i2cCtrl_io_bus_rsp_valid = 1'b1;
      end
    end else begin
      i2cCtrl_io_bus_rsp_valid = ((bridge_txAck_valid && (! (bridge_rxAck_valid && bridge_rxAck_listen))) && (i2cCtrl_io_bus_cmd_kind == I2cSlaveCmdMode_DRIVE));
      if(bridge_txAck_forceAck) begin
        i2cCtrl_io_bus_rsp_valid = 1'b1;
      end
    end
    if(when_I2cCtrl_l546) begin
      i2cCtrl_io_bus_rsp_valid = (i2cCtrl_io_bus_cmd_kind == I2cSlaveCmdMode_DRIVE);
    end
  end

  always @(*) begin
    if(when_I2cCtrl_l523) begin
      i2cCtrl_io_bus_rsp_enable = bridge_txData_enable;
      if(bridge_txData_forceDisable) begin
        i2cCtrl_io_bus_rsp_enable = 1'b0;
      end
    end else begin
      i2cCtrl_io_bus_rsp_enable = bridge_txAck_enable;
      if(bridge_txAck_forceAck) begin
        i2cCtrl_io_bus_rsp_enable = 1'b1;
      end
    end
    if(when_I2cCtrl_l546) begin
      i2cCtrl_io_bus_rsp_enable = 1'b0;
    end
  end

  always @(*) begin
    if(when_I2cCtrl_l523) begin
      i2cCtrl_io_bus_rsp_data = bridge_txData_value[_zz_io_bus_rsp_data];
    end else begin
      i2cCtrl_io_bus_rsp_data = bridge_txAck_value;
      if(bridge_txAck_forceAck) begin
        i2cCtrl_io_bus_rsp_data = 1'b0;
      end
    end
  end

  assign bridge_isMasterMode = 1'b0;
  assign when_I2cCtrl_l546 = (bridge_wasntAck && (! bridge_isMasterMode));
  assign when_I2cCtrl_l566 = (! bridge_inAckState);
  assign when_I2cCtrl_l570 = (i2cCtrl_io_bus_rsp_data != i2cCtrl_io_bus_cmd_data);
  assign when_I2cCtrl_l574 = (bridge_dataCounter == 3'b111);
  assign when_I2cCtrl_l578 = (bridge_txData_valid && (! bridge_txData_repeat));
  assign when_I2cCtrl_l588 = (bridge_txAck_valid && (! bridge_txAck_repeat));
  assign when_I2cCtrl_l601 = ((i2cCtrl_io_bus_cmd_kind == I2cSlaveCmdMode_STOP) || (i2cCtrl_io_bus_cmd_kind == I2cSlaveCmdMode_DROP));
  always @(*) begin
    bridge_interruptCtrl_interrupt = ((((bridge_interruptCtrl_rxDataEnable && bridge_rxData_valid) || (bridge_interruptCtrl_rxAckEnable && bridge_rxAck_valid)) || (bridge_interruptCtrl_txDataEnable && (! bridge_txData_valid))) || (bridge_interruptCtrl_txAckEnable && (! bridge_txAck_valid)));
    if(bridge_interruptCtrl_start_flag) begin
      bridge_interruptCtrl_interrupt = 1'b1;
    end
    if(bridge_interruptCtrl_restart_flag) begin
      bridge_interruptCtrl_interrupt = 1'b1;
    end
    if(bridge_interruptCtrl_end_flag) begin
      bridge_interruptCtrl_interrupt = 1'b1;
    end
    if(bridge_interruptCtrl_drop_flag) begin
      bridge_interruptCtrl_interrupt = 1'b1;
    end
  end

  assign when_I2cCtrl_l634 = (i2cCtrl_io_bus_cmd_kind == I2cSlaveCmdMode_START);
  assign when_I2cCtrl_l634_1 = (! bridge_interruptCtrl_start_enable);
  always @(*) begin
    when_BusSlaveFactory_l341 = 1'b0;
    case(io_apb_PADDR)
      8'h24 : begin
        if(busCtrl_doWrite) begin
          when_BusSlaveFactory_l341 = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  assign when_BusSlaveFactory_l347 = io_apb_PWDATA[4];
  assign when_I2cCtrl_l634_2 = (i2cCtrl_io_bus_cmd_kind == I2cSlaveCmdMode_RESTART);
  assign when_I2cCtrl_l634_3 = (! bridge_interruptCtrl_restart_enable);
  always @(*) begin
    when_BusSlaveFactory_l341_1 = 1'b0;
    case(io_apb_PADDR)
      8'h24 : begin
        if(busCtrl_doWrite) begin
          when_BusSlaveFactory_l341_1 = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  assign when_BusSlaveFactory_l347_1 = io_apb_PWDATA[5];
  assign when_I2cCtrl_l634_4 = (i2cCtrl_io_bus_cmd_kind == I2cSlaveCmdMode_STOP);
  assign when_I2cCtrl_l634_5 = (! bridge_interruptCtrl_end_enable);
  always @(*) begin
    when_BusSlaveFactory_l341_2 = 1'b0;
    case(io_apb_PADDR)
      8'h24 : begin
        if(busCtrl_doWrite) begin
          when_BusSlaveFactory_l341_2 = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  assign when_BusSlaveFactory_l347_2 = io_apb_PWDATA[6];
  assign when_I2cCtrl_l634_6 = ((i2cCtrl_io_bus_cmd_kind == I2cSlaveCmdMode_DROP) || 1'b0);
  assign when_I2cCtrl_l634_7 = (! bridge_interruptCtrl_drop_enable);
  always @(*) begin
    when_BusSlaveFactory_l341_3 = 1'b0;
    case(io_apb_PADDR)
      8'h24 : begin
        if(busCtrl_doWrite) begin
          when_BusSlaveFactory_l341_3 = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  assign when_BusSlaveFactory_l347_3 = io_apb_PWDATA[7];
  assign when_I2cCtrl_l673 = (! bridge_slaveOverride_sda);
  assign when_I2cCtrl_l674 = (! bridge_slaveOverride_scl);
  assign io_i2c_scl_write = bridge_i2cBuffer_scl_write_regNext;
  assign io_i2c_sda_write = bridge_i2cBuffer_sda_write_regNext;
  assign bridge_i2cBuffer_scl_read = io_i2c_scl_read;
  assign bridge_i2cBuffer_sda_read = io_i2c_sda_read;
  assign io_interrupt = bridge_interruptCtrl_interrupt;
  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      bridge_rxData_event <= 1'b0;
      bridge_rxData_listen <= 1'b0;
      bridge_rxData_valid <= 1'b0;
      bridge_rxAck_listen <= 1'b0;
      bridge_rxAck_valid <= 1'b0;
      bridge_txData_valid <= 1'b1;
      bridge_txData_repeat <= 1'b1;
      bridge_txData_enable <= 1'b0;
      bridge_txAck_valid <= 1'b1;
      bridge_txAck_repeat <= 1'b1;
      bridge_txAck_enable <= 1'b0;
      bridge_dataCounter <= 3'b000;
      bridge_inAckState <= 1'b0;
      bridge_wasntAck <= 1'b0;
      bridge_interruptCtrl_rxDataEnable <= 1'b0;
      bridge_interruptCtrl_rxAckEnable <= 1'b0;
      bridge_interruptCtrl_txDataEnable <= 1'b0;
      bridge_interruptCtrl_txAckEnable <= 1'b0;
      bridge_interruptCtrl_start_enable <= 1'b0;
      bridge_interruptCtrl_start_flag <= 1'b0;
      bridge_interruptCtrl_restart_enable <= 1'b0;
      bridge_interruptCtrl_restart_flag <= 1'b0;
      bridge_interruptCtrl_end_enable <= 1'b0;
      bridge_interruptCtrl_end_flag <= 1'b0;
      bridge_interruptCtrl_drop_enable <= 1'b0;
      bridge_interruptCtrl_drop_flag <= 1'b0;
      _zz_io_config_samplingClockDivider <= 10'h0;
      bridge_slaveOverride_sda <= 1'b1;
      bridge_slaveOverride_scl <= 1'b1;
      bridge_i2cBuffer_scl_write_regNext <= 1'b1;
      bridge_i2cBuffer_sda_write_regNext <= 1'b1;
    end else begin
      bridge_rxData_event <= 1'b0;
      if(when_I2cCtrl_l224) begin
        bridge_rxData_valid <= 1'b0;
      end
      if(when_I2cCtrl_l237) begin
        bridge_rxAck_valid <= 1'b0;
      end
      case(i2cCtrl_io_bus_cmd_kind)
        I2cSlaveCmdMode_READ : begin
          if(when_I2cCtrl_l566) begin
            bridge_dataCounter <= (bridge_dataCounter + 3'b001);
            if(when_I2cCtrl_l570) begin
              if(bridge_txData_disableOnDataConflict) begin
                bridge_txData_enable <= 1'b0;
              end
              if(bridge_txAck_disableOnDataConflict) begin
                bridge_txAck_enable <= 1'b0;
              end
            end
            if(when_I2cCtrl_l574) begin
              if(bridge_rxData_listen) begin
                bridge_rxData_valid <= 1'b1;
              end
              bridge_rxData_event <= 1'b1;
              bridge_inAckState <= 1'b1;
              if(when_I2cCtrl_l578) begin
                bridge_txData_valid <= 1'b0;
              end
            end
          end else begin
            if(bridge_rxAck_listen) begin
              bridge_rxAck_valid <= 1'b1;
            end
            bridge_inAckState <= 1'b0;
            bridge_wasntAck <= i2cCtrl_io_bus_cmd_data;
            if(when_I2cCtrl_l588) begin
              bridge_txAck_valid <= 1'b0;
            end
          end
        end
        default : begin
        end
      endcase
      if(bridge_frameReset) begin
        bridge_inAckState <= 1'b0;
        bridge_dataCounter <= 3'b000;
        bridge_wasntAck <= 1'b0;
      end
      if(when_I2cCtrl_l601) begin
        bridge_txData_valid <= 1'b1;
        bridge_txData_enable <= 1'b0;
        bridge_txData_repeat <= 1'b1;
        bridge_txAck_valid <= 1'b1;
        bridge_txAck_enable <= 1'b0;
        bridge_txAck_repeat <= 1'b1;
        bridge_rxData_listen <= 1'b0;
        bridge_rxAck_listen <= 1'b0;
      end
      if(when_I2cCtrl_l634) begin
        bridge_interruptCtrl_start_flag <= 1'b1;
      end
      if(when_I2cCtrl_l634_1) begin
        bridge_interruptCtrl_start_flag <= 1'b0;
      end
      if(when_BusSlaveFactory_l341) begin
        if(when_BusSlaveFactory_l347) begin
          bridge_interruptCtrl_start_flag <= _zz_bridge_interruptCtrl_start_flag[0];
        end
      end
      if(when_I2cCtrl_l634_2) begin
        bridge_interruptCtrl_restart_flag <= 1'b1;
      end
      if(when_I2cCtrl_l634_3) begin
        bridge_interruptCtrl_restart_flag <= 1'b0;
      end
      if(when_BusSlaveFactory_l341_1) begin
        if(when_BusSlaveFactory_l347_1) begin
          bridge_interruptCtrl_restart_flag <= _zz_bridge_interruptCtrl_restart_flag[0];
        end
      end
      if(when_I2cCtrl_l634_4) begin
        bridge_interruptCtrl_end_flag <= 1'b1;
      end
      if(when_I2cCtrl_l634_5) begin
        bridge_interruptCtrl_end_flag <= 1'b0;
      end
      if(when_BusSlaveFactory_l341_2) begin
        if(when_BusSlaveFactory_l347_2) begin
          bridge_interruptCtrl_end_flag <= _zz_bridge_interruptCtrl_end_flag[0];
        end
      end
      if(when_I2cCtrl_l634_6) begin
        bridge_interruptCtrl_drop_flag <= 1'b1;
      end
      if(when_I2cCtrl_l634_7) begin
        bridge_interruptCtrl_drop_flag <= 1'b0;
      end
      if(when_BusSlaveFactory_l341_3) begin
        if(when_BusSlaveFactory_l347_3) begin
          bridge_interruptCtrl_drop_flag <= _zz_bridge_interruptCtrl_drop_flag[0];
        end
      end
      bridge_i2cBuffer_scl_write_regNext <= bridge_i2cBuffer_scl_write;
      bridge_i2cBuffer_sda_write_regNext <= bridge_i2cBuffer_sda_write;
      case(io_apb_PADDR)
        8'h08 : begin
          if(busCtrl_doWrite) begin
            bridge_rxData_listen <= io_apb_PWDATA[9];
          end
        end
        8'h0c : begin
          if(busCtrl_doWrite) begin
            bridge_rxAck_listen <= io_apb_PWDATA[9];
          end
        end
        8'h0 : begin
          if(busCtrl_doWrite) begin
            bridge_txData_repeat <= io_apb_PWDATA[10];
            bridge_txData_valid <= io_apb_PWDATA[8];
            bridge_txData_enable <= io_apb_PWDATA[9];
          end
        end
        8'h04 : begin
          if(busCtrl_doWrite) begin
            bridge_txAck_repeat <= io_apb_PWDATA[10];
            bridge_txAck_valid <= io_apb_PWDATA[8];
            bridge_txAck_enable <= io_apb_PWDATA[9];
          end
        end
        8'h20 : begin
          if(busCtrl_doWrite) begin
            bridge_interruptCtrl_rxDataEnable <= io_apb_PWDATA[0];
            bridge_interruptCtrl_rxAckEnable <= io_apb_PWDATA[1];
            bridge_interruptCtrl_txDataEnable <= io_apb_PWDATA[2];
            bridge_interruptCtrl_txAckEnable <= io_apb_PWDATA[3];
            bridge_interruptCtrl_start_enable <= io_apb_PWDATA[4];
            bridge_interruptCtrl_restart_enable <= io_apb_PWDATA[5];
            bridge_interruptCtrl_end_enable <= io_apb_PWDATA[6];
            bridge_interruptCtrl_drop_enable <= io_apb_PWDATA[7];
          end
        end
        8'h28 : begin
          if(busCtrl_doWrite) begin
            _zz_io_config_samplingClockDivider <= io_apb_PWDATA[9 : 0];
          end
        end
        8'h48 : begin
          if(busCtrl_doWrite) begin
            bridge_slaveOverride_sda <= io_apb_PWDATA[1];
            bridge_slaveOverride_scl <= io_apb_PWDATA[2];
          end
        end
        default : begin
        end
      endcase
    end
  end

  always @(posedge clk) begin
    case(i2cCtrl_io_bus_cmd_kind)
      I2cSlaveCmdMode_READ : begin
        if(when_I2cCtrl_l566) begin
          bridge_rxData_value[_zz_bridge_rxData_value] <= i2cCtrl_io_bus_cmd_data;
        end else begin
          bridge_rxAck_value <= i2cCtrl_io_bus_cmd_data;
        end
      end
      default : begin
      end
    endcase
    if(when_I2cCtrl_l601) begin
      bridge_txData_disableOnDataConflict <= 1'b0;
      bridge_txAck_disableOnDataConflict <= 1'b0;
    end
    bridge_timeoutClear <= 1'b0;
    case(io_apb_PADDR)
      8'h0 : begin
        if(busCtrl_doWrite) begin
          bridge_txData_value <= io_apb_PWDATA[7 : 0];
          bridge_txData_disableOnDataConflict <= io_apb_PWDATA[11];
        end
      end
      8'h04 : begin
        if(busCtrl_doWrite) begin
          bridge_txAck_value <= io_apb_PWDATA[0];
          bridge_txAck_disableOnDataConflict <= io_apb_PWDATA[11];
        end
      end
      8'h2c : begin
        if(busCtrl_doWrite) begin
          _zz_io_config_timeout <= io_apb_PWDATA[19 : 0];
          bridge_timeoutClear <= 1'b1;
        end
      end
      8'h30 : begin
        if(busCtrl_doWrite) begin
          _zz_io_config_tsuData <= io_apb_PWDATA[5 : 0];
        end
      end
      default : begin
      end
    endcase
  end


endmodule

module Apb3UartCtrl (
  input  wire [4:0]    io_apb_PADDR,
  input  wire [0:0]    io_apb_PSEL,
  input  wire          io_apb_PENABLE,
  output wire          io_apb_PREADY,
  input  wire          io_apb_PWRITE,
  input  wire [31:0]   io_apb_PWDATA,
  output reg  [31:0]   io_apb_PRDATA,
  output wire          io_uart_txd,
  input  wire          io_uart_rxd,
  output wire          io_interrupt,
  input  wire          clk,
  input  wire          resetn
);
  localparam UartStopType_ONE = 1'd0;
  localparam UartStopType_TWO = 1'd1;
  localparam UartParityType_NONE = 2'd0;
  localparam UartParityType_EVEN = 2'd1;
  localparam UartParityType_ODD = 2'd2;

  reg                 axi_uartCtrl_uartCtrl_1_io_read_queueWithOccupancy_io_pop_ready;
  wire                uartCtrl_1_io_write_ready;
  wire                uartCtrl_1_io_read_valid;
  wire       [7:0]    uartCtrl_1_io_read_payload;
  wire                uartCtrl_1_io_uart_txd;
  wire                uartCtrl_1_io_readError;
  wire                uartCtrl_1_io_readBreak;
  wire                bridge_write_streamUnbuffered_queueWithOccupancy_io_push_ready;
  wire                bridge_write_streamUnbuffered_queueWithOccupancy_io_pop_valid;
  wire       [7:0]    bridge_write_streamUnbuffered_queueWithOccupancy_io_pop_payload;
  wire       [4:0]    bridge_write_streamUnbuffered_queueWithOccupancy_io_occupancy;
  wire       [4:0]    bridge_write_streamUnbuffered_queueWithOccupancy_io_availability;
  wire                axi_uartCtrl_uartCtrl_1_io_read_queueWithOccupancy_io_push_ready;
  wire                axi_uartCtrl_uartCtrl_1_io_read_queueWithOccupancy_io_pop_valid;
  wire       [7:0]    axi_uartCtrl_uartCtrl_1_io_read_queueWithOccupancy_io_pop_payload;
  wire       [4:0]    axi_uartCtrl_uartCtrl_1_io_read_queueWithOccupancy_io_occupancy;
  wire       [4:0]    axi_uartCtrl_uartCtrl_1_io_read_queueWithOccupancy_io_availability;
  wire       [0:0]    _zz_bridge_misc_readError;
  wire       [0:0]    _zz_bridge_misc_readOverflowError;
  wire       [0:0]    _zz_bridge_misc_breakDetected;
  wire       [0:0]    _zz_bridge_misc_doBreak;
  wire       [0:0]    _zz_bridge_misc_doBreak_1;
  wire       [4:0]    _zz_io_apb_PRDATA;
  wire                busCtrl_readErrorFlag;
  wire                busCtrl_writeErrorFlag;
  wire                busCtrl_askWrite;
  wire                busCtrl_askRead;
  wire                busCtrl_doWrite;
  wire                busCtrl_doRead;
  wire                bridge_busCtrlWrapped_readErrorFlag;
  wire                bridge_busCtrlWrapped_writeErrorFlag;
  reg        [2:0]    bridge_uartConfigReg_frame_dataLength;
  reg        [0:0]    bridge_uartConfigReg_frame_stop;
  reg        [1:0]    bridge_uartConfigReg_frame_parity;
  reg        [19:0]   bridge_uartConfigReg_clockDivider;
  reg                 _zz_bridge_write_streamUnbuffered_valid;
  wire                bridge_write_streamUnbuffered_valid;
  wire                bridge_write_streamUnbuffered_ready;
  wire       [7:0]    bridge_write_streamUnbuffered_payload;
  reg                 bridge_read_streamBreaked_valid;
  reg                 bridge_read_streamBreaked_ready;
  wire       [7:0]    bridge_read_streamBreaked_payload;
  reg                 bridge_interruptCtrl_writeIntEnable;
  reg                 bridge_interruptCtrl_readIntEnable;
  wire                bridge_interruptCtrl_readInt;
  wire                bridge_interruptCtrl_writeInt;
  wire                bridge_interruptCtrl_interrupt;
  reg                 bridge_misc_readError;
  reg                 when_BusSlaveFactory_l341;
  wire                when_BusSlaveFactory_l347;
  reg                 bridge_misc_readOverflowError;
  reg                 when_BusSlaveFactory_l341_1;
  wire                when_BusSlaveFactory_l347_1;
  wire                axi_uartCtrl_uartCtrl_1_io_read_isStall;
  reg                 bridge_misc_breakDetected;
  reg                 axi_uartCtrl_uartCtrl_1_io_readBreak_regNext;
  wire                when_UartCtrl_l155;
  reg                 when_BusSlaveFactory_l341_2;
  wire                when_BusSlaveFactory_l347_2;
  reg                 bridge_misc_doBreak;
  reg                 when_BusSlaveFactory_l377;
  wire                when_BusSlaveFactory_l379;
  reg                 when_BusSlaveFactory_l341_3;
  wire                when_BusSlaveFactory_l347_3;
  wire       [1:0]    _zz_bridge_uartConfigReg_frame_parity;
  wire       [0:0]    _zz_bridge_uartConfigReg_frame_stop;
  wire                when_Apb3SlaveFactory_l81;
  `ifndef SYNTHESIS
  reg [23:0] bridge_uartConfigReg_frame_stop_string;
  reg [31:0] bridge_uartConfigReg_frame_parity_string;
  reg [31:0] _zz_bridge_uartConfigReg_frame_parity_string;
  reg [23:0] _zz_bridge_uartConfigReg_frame_stop_string;
  `endif


  assign _zz_bridge_misc_readError = 1'b0;
  assign _zz_bridge_misc_readOverflowError = 1'b0;
  assign _zz_bridge_misc_breakDetected = 1'b0;
  assign _zz_bridge_misc_doBreak = 1'b1;
  assign _zz_bridge_misc_doBreak_1 = 1'b0;
  assign _zz_io_apb_PRDATA = (5'h10 - bridge_write_streamUnbuffered_queueWithOccupancy_io_occupancy);
  UartCtrl uartCtrl_1 (
    .io_config_frame_dataLength (bridge_uartConfigReg_frame_dataLength[2:0]                          ), //i
    .io_config_frame_stop       (bridge_uartConfigReg_frame_stop                                     ), //i
    .io_config_frame_parity     (bridge_uartConfigReg_frame_parity[1:0]                              ), //i
    .io_config_clockDivider     (bridge_uartConfigReg_clockDivider[19:0]                             ), //i
    .io_write_valid             (bridge_write_streamUnbuffered_queueWithOccupancy_io_pop_valid       ), //i
    .io_write_ready             (uartCtrl_1_io_write_ready                                           ), //o
    .io_write_payload           (bridge_write_streamUnbuffered_queueWithOccupancy_io_pop_payload[7:0]), //i
    .io_read_valid              (uartCtrl_1_io_read_valid                                            ), //o
    .io_read_ready              (axi_uartCtrl_uartCtrl_1_io_read_queueWithOccupancy_io_push_ready    ), //i
    .io_read_payload            (uartCtrl_1_io_read_payload[7:0]                                     ), //o
    .io_uart_txd                (uartCtrl_1_io_uart_txd                                              ), //o
    .io_uart_rxd                (io_uart_rxd                                                         ), //i
    .io_readError               (uartCtrl_1_io_readError                                             ), //o
    .io_writeBreak              (bridge_misc_doBreak                                                 ), //i
    .io_readBreak               (uartCtrl_1_io_readBreak                                             ), //o
    .clk                        (clk                                                                 ), //i
    .resetn                     (resetn                                                              )  //i
  );
  StreamFifo_2 bridge_write_streamUnbuffered_queueWithOccupancy (
    .io_push_valid   (bridge_write_streamUnbuffered_valid                                  ), //i
    .io_push_ready   (bridge_write_streamUnbuffered_queueWithOccupancy_io_push_ready       ), //o
    .io_push_payload (bridge_write_streamUnbuffered_payload[7:0]                           ), //i
    .io_pop_valid    (bridge_write_streamUnbuffered_queueWithOccupancy_io_pop_valid        ), //o
    .io_pop_ready    (uartCtrl_1_io_write_ready                                            ), //i
    .io_pop_payload  (bridge_write_streamUnbuffered_queueWithOccupancy_io_pop_payload[7:0] ), //o
    .io_flush        (1'b0                                                                 ), //i
    .io_occupancy    (bridge_write_streamUnbuffered_queueWithOccupancy_io_occupancy[4:0]   ), //o
    .io_availability (bridge_write_streamUnbuffered_queueWithOccupancy_io_availability[4:0]), //o
    .clk             (clk                                                                  ), //i
    .resetn          (resetn                                                               )  //i
  );
  StreamFifo_2 axi_uartCtrl_uartCtrl_1_io_read_queueWithOccupancy (
    .io_push_valid   (uartCtrl_1_io_read_valid                                               ), //i
    .io_push_ready   (axi_uartCtrl_uartCtrl_1_io_read_queueWithOccupancy_io_push_ready       ), //o
    .io_push_payload (uartCtrl_1_io_read_payload[7:0]                                        ), //i
    .io_pop_valid    (axi_uartCtrl_uartCtrl_1_io_read_queueWithOccupancy_io_pop_valid        ), //o
    .io_pop_ready    (axi_uartCtrl_uartCtrl_1_io_read_queueWithOccupancy_io_pop_ready        ), //i
    .io_pop_payload  (axi_uartCtrl_uartCtrl_1_io_read_queueWithOccupancy_io_pop_payload[7:0] ), //o
    .io_flush        (1'b0                                                                   ), //i
    .io_occupancy    (axi_uartCtrl_uartCtrl_1_io_read_queueWithOccupancy_io_occupancy[4:0]   ), //o
    .io_availability (axi_uartCtrl_uartCtrl_1_io_read_queueWithOccupancy_io_availability[4:0]), //o
    .clk             (clk                                                                    ), //i
    .resetn          (resetn                                                                 )  //i
  );
  `ifndef SYNTHESIS
  always @(*) begin
    case(bridge_uartConfigReg_frame_stop)
      UartStopType_ONE : bridge_uartConfigReg_frame_stop_string = "ONE";
      UartStopType_TWO : bridge_uartConfigReg_frame_stop_string = "TWO";
      default : bridge_uartConfigReg_frame_stop_string = "???";
    endcase
  end
  always @(*) begin
    case(bridge_uartConfigReg_frame_parity)
      UartParityType_NONE : bridge_uartConfigReg_frame_parity_string = "NONE";
      UartParityType_EVEN : bridge_uartConfigReg_frame_parity_string = "EVEN";
      UartParityType_ODD : bridge_uartConfigReg_frame_parity_string = "ODD ";
      default : bridge_uartConfigReg_frame_parity_string = "????";
    endcase
  end
  always @(*) begin
    case(_zz_bridge_uartConfigReg_frame_parity)
      UartParityType_NONE : _zz_bridge_uartConfigReg_frame_parity_string = "NONE";
      UartParityType_EVEN : _zz_bridge_uartConfigReg_frame_parity_string = "EVEN";
      UartParityType_ODD : _zz_bridge_uartConfigReg_frame_parity_string = "ODD ";
      default : _zz_bridge_uartConfigReg_frame_parity_string = "????";
    endcase
  end
  always @(*) begin
    case(_zz_bridge_uartConfigReg_frame_stop)
      UartStopType_ONE : _zz_bridge_uartConfigReg_frame_stop_string = "ONE";
      UartStopType_TWO : _zz_bridge_uartConfigReg_frame_stop_string = "TWO";
      default : _zz_bridge_uartConfigReg_frame_stop_string = "???";
    endcase
  end
  `endif

  assign io_uart_txd = uartCtrl_1_io_uart_txd;
  assign busCtrl_readErrorFlag = 1'b0;
  assign busCtrl_writeErrorFlag = 1'b0;
  assign io_apb_PREADY = 1'b1;
  always @(*) begin
    io_apb_PRDATA = 32'h0;
    case(io_apb_PADDR)
      5'h0 : begin
        io_apb_PRDATA[16 : 16] = (bridge_read_streamBreaked_valid ^ 1'b0);
        io_apb_PRDATA[7 : 0] = bridge_read_streamBreaked_payload;
      end
      5'h04 : begin
        io_apb_PRDATA[20 : 16] = _zz_io_apb_PRDATA;
        io_apb_PRDATA[15 : 15] = bridge_write_streamUnbuffered_queueWithOccupancy_io_pop_valid;
        io_apb_PRDATA[28 : 24] = axi_uartCtrl_uartCtrl_1_io_read_queueWithOccupancy_io_occupancy;
        io_apb_PRDATA[0 : 0] = bridge_interruptCtrl_writeIntEnable;
        io_apb_PRDATA[1 : 1] = bridge_interruptCtrl_readIntEnable;
        io_apb_PRDATA[8 : 8] = bridge_interruptCtrl_writeInt;
        io_apb_PRDATA[9 : 9] = bridge_interruptCtrl_readInt;
      end
      5'h10 : begin
        io_apb_PRDATA[0 : 0] = bridge_misc_readError;
        io_apb_PRDATA[1 : 1] = bridge_misc_readOverflowError;
        io_apb_PRDATA[8 : 8] = uartCtrl_1_io_readBreak;
        io_apb_PRDATA[9 : 9] = bridge_misc_breakDetected;
      end
      default : begin
      end
    endcase
  end

  assign busCtrl_askWrite = ((io_apb_PSEL[0] && io_apb_PENABLE) && io_apb_PWRITE);
  assign busCtrl_askRead = ((io_apb_PSEL[0] && io_apb_PENABLE) && (! io_apb_PWRITE));
  assign busCtrl_doWrite = (((io_apb_PSEL[0] && io_apb_PENABLE) && io_apb_PREADY) && io_apb_PWRITE);
  assign busCtrl_doRead = (((io_apb_PSEL[0] && io_apb_PENABLE) && io_apb_PREADY) && (! io_apb_PWRITE));
  assign bridge_busCtrlWrapped_readErrorFlag = 1'b0;
  assign bridge_busCtrlWrapped_writeErrorFlag = 1'b0;
  always @(*) begin
    _zz_bridge_write_streamUnbuffered_valid = 1'b0;
    case(io_apb_PADDR)
      5'h0 : begin
        if(busCtrl_doWrite) begin
          _zz_bridge_write_streamUnbuffered_valid = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  assign bridge_write_streamUnbuffered_valid = _zz_bridge_write_streamUnbuffered_valid;
  assign bridge_write_streamUnbuffered_payload = io_apb_PWDATA[7 : 0];
  assign bridge_write_streamUnbuffered_ready = bridge_write_streamUnbuffered_queueWithOccupancy_io_push_ready;
  always @(*) begin
    bridge_read_streamBreaked_valid = axi_uartCtrl_uartCtrl_1_io_read_queueWithOccupancy_io_pop_valid;
    if(uartCtrl_1_io_readBreak) begin
      bridge_read_streamBreaked_valid = 1'b0;
    end
  end

  always @(*) begin
    axi_uartCtrl_uartCtrl_1_io_read_queueWithOccupancy_io_pop_ready = bridge_read_streamBreaked_ready;
    if(uartCtrl_1_io_readBreak) begin
      axi_uartCtrl_uartCtrl_1_io_read_queueWithOccupancy_io_pop_ready = 1'b1;
    end
  end

  assign bridge_read_streamBreaked_payload = axi_uartCtrl_uartCtrl_1_io_read_queueWithOccupancy_io_pop_payload;
  always @(*) begin
    bridge_read_streamBreaked_ready = 1'b0;
    case(io_apb_PADDR)
      5'h0 : begin
        if(busCtrl_doRead) begin
          bridge_read_streamBreaked_ready = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  assign bridge_interruptCtrl_readInt = (bridge_interruptCtrl_readIntEnable && bridge_read_streamBreaked_valid);
  assign bridge_interruptCtrl_writeInt = (bridge_interruptCtrl_writeIntEnable && (! bridge_write_streamUnbuffered_queueWithOccupancy_io_pop_valid));
  assign bridge_interruptCtrl_interrupt = (bridge_interruptCtrl_readInt || bridge_interruptCtrl_writeInt);
  always @(*) begin
    when_BusSlaveFactory_l341 = 1'b0;
    case(io_apb_PADDR)
      5'h10 : begin
        if(busCtrl_doWrite) begin
          when_BusSlaveFactory_l341 = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  assign when_BusSlaveFactory_l347 = io_apb_PWDATA[0];
  always @(*) begin
    when_BusSlaveFactory_l341_1 = 1'b0;
    case(io_apb_PADDR)
      5'h10 : begin
        if(busCtrl_doWrite) begin
          when_BusSlaveFactory_l341_1 = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  assign when_BusSlaveFactory_l347_1 = io_apb_PWDATA[1];
  assign axi_uartCtrl_uartCtrl_1_io_read_isStall = (uartCtrl_1_io_read_valid && (! axi_uartCtrl_uartCtrl_1_io_read_queueWithOccupancy_io_push_ready));
  assign when_UartCtrl_l155 = (uartCtrl_1_io_readBreak && (! axi_uartCtrl_uartCtrl_1_io_readBreak_regNext));
  always @(*) begin
    when_BusSlaveFactory_l341_2 = 1'b0;
    case(io_apb_PADDR)
      5'h10 : begin
        if(busCtrl_doWrite) begin
          when_BusSlaveFactory_l341_2 = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  assign when_BusSlaveFactory_l347_2 = io_apb_PWDATA[9];
  always @(*) begin
    when_BusSlaveFactory_l377 = 1'b0;
    case(io_apb_PADDR)
      5'h10 : begin
        if(busCtrl_doWrite) begin
          when_BusSlaveFactory_l377 = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  assign when_BusSlaveFactory_l379 = io_apb_PWDATA[10];
  always @(*) begin
    when_BusSlaveFactory_l341_3 = 1'b0;
    case(io_apb_PADDR)
      5'h10 : begin
        if(busCtrl_doWrite) begin
          when_BusSlaveFactory_l341_3 = 1'b1;
        end
      end
      default : begin
      end
    endcase
  end

  assign when_BusSlaveFactory_l347_3 = io_apb_PWDATA[11];
  assign io_interrupt = bridge_interruptCtrl_interrupt;
  assign _zz_bridge_uartConfigReg_frame_parity = io_apb_PWDATA[9 : 8];
  assign _zz_bridge_uartConfigReg_frame_stop = io_apb_PWDATA[16 : 16];
  assign when_Apb3SlaveFactory_l81 = ((io_apb_PADDR & (~ 5'h03)) == 5'h08);
  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      bridge_uartConfigReg_clockDivider <= 20'h0;
      bridge_interruptCtrl_writeIntEnable <= 1'b0;
      bridge_interruptCtrl_readIntEnable <= 1'b0;
      bridge_misc_readError <= 1'b0;
      bridge_misc_readOverflowError <= 1'b0;
      bridge_misc_breakDetected <= 1'b0;
      bridge_misc_doBreak <= 1'b0;
    end else begin
      if(when_BusSlaveFactory_l341) begin
        if(when_BusSlaveFactory_l347) begin
          bridge_misc_readError <= _zz_bridge_misc_readError[0];
        end
      end
      if(uartCtrl_1_io_readError) begin
        bridge_misc_readError <= 1'b1;
      end
      if(when_BusSlaveFactory_l341_1) begin
        if(when_BusSlaveFactory_l347_1) begin
          bridge_misc_readOverflowError <= _zz_bridge_misc_readOverflowError[0];
        end
      end
      if(axi_uartCtrl_uartCtrl_1_io_read_isStall) begin
        bridge_misc_readOverflowError <= 1'b1;
      end
      if(when_UartCtrl_l155) begin
        bridge_misc_breakDetected <= 1'b1;
      end
      if(when_BusSlaveFactory_l341_2) begin
        if(when_BusSlaveFactory_l347_2) begin
          bridge_misc_breakDetected <= _zz_bridge_misc_breakDetected[0];
        end
      end
      if(when_BusSlaveFactory_l377) begin
        if(when_BusSlaveFactory_l379) begin
          bridge_misc_doBreak <= _zz_bridge_misc_doBreak[0];
        end
      end
      if(when_BusSlaveFactory_l341_3) begin
        if(when_BusSlaveFactory_l347_3) begin
          bridge_misc_doBreak <= _zz_bridge_misc_doBreak_1[0];
        end
      end
      case(io_apb_PADDR)
        5'h04 : begin
          if(busCtrl_doWrite) begin
            bridge_interruptCtrl_writeIntEnable <= io_apb_PWDATA[0];
            bridge_interruptCtrl_readIntEnable <= io_apb_PWDATA[1];
          end
        end
        default : begin
        end
      endcase
      if(when_Apb3SlaveFactory_l81) begin
        if(busCtrl_doWrite) begin
          bridge_uartConfigReg_clockDivider[19 : 0] <= io_apb_PWDATA[19 : 0];
        end
      end
    end
  end

  always @(posedge clk) begin
    axi_uartCtrl_uartCtrl_1_io_readBreak_regNext <= uartCtrl_1_io_readBreak;
    case(io_apb_PADDR)
      5'h0c : begin
        if(busCtrl_doWrite) begin
          bridge_uartConfigReg_frame_dataLength <= io_apb_PWDATA[2 : 0];
          bridge_uartConfigReg_frame_parity <= _zz_bridge_uartConfigReg_frame_parity;
          bridge_uartConfigReg_frame_stop <= _zz_bridge_uartConfigReg_frame_stop;
        end
      end
      default : begin
      end
    endcase
  end


endmodule

module Axi4WriteOnlyDecoder (
  input  wire          io_input_aw_valid,
  output wire          io_input_aw_ready,
  input  wire [31:0]   io_input_aw_payload_addr,
  input  wire [3:0]    io_input_aw_payload_id,
  input  wire [7:0]    io_input_aw_payload_len,
  input  wire [2:0]    io_input_aw_payload_size,
  input  wire [1:0]    io_input_aw_payload_burst,
  input  wire [0:0]    io_input_aw_payload_lock,
  input  wire [3:0]    io_input_aw_payload_cache,
  input  wire [2:0]    io_input_aw_payload_prot,
  input  wire          io_input_w_valid,
  output wire          io_input_w_ready,
  input  wire [31:0]   io_input_w_payload_data,
  input  wire [3:0]    io_input_w_payload_strb,
  input  wire          io_input_w_payload_last,
  output wire          io_input_b_valid,
  input  wire          io_input_b_ready,
  output reg  [3:0]    io_input_b_payload_id,
  output reg  [1:0]    io_input_b_payload_resp,
  output wire          io_outputs_0_aw_valid,
  input  wire          io_outputs_0_aw_ready,
  output wire [31:0]   io_outputs_0_aw_payload_addr,
  output wire [3:0]    io_outputs_0_aw_payload_id,
  output wire [7:0]    io_outputs_0_aw_payload_len,
  output wire [2:0]    io_outputs_0_aw_payload_size,
  output wire [1:0]    io_outputs_0_aw_payload_burst,
  output wire [0:0]    io_outputs_0_aw_payload_lock,
  output wire [3:0]    io_outputs_0_aw_payload_cache,
  output wire [2:0]    io_outputs_0_aw_payload_prot,
  output wire          io_outputs_0_w_valid,
  input  wire          io_outputs_0_w_ready,
  output wire [31:0]   io_outputs_0_w_payload_data,
  output wire [3:0]    io_outputs_0_w_payload_strb,
  output wire          io_outputs_0_w_payload_last,
  input  wire          io_outputs_0_b_valid,
  output wire          io_outputs_0_b_ready,
  input  wire [3:0]    io_outputs_0_b_payload_id,
  input  wire [1:0]    io_outputs_0_b_payload_resp,
  output wire          io_outputs_1_aw_valid,
  input  wire          io_outputs_1_aw_ready,
  output wire [31:0]   io_outputs_1_aw_payload_addr,
  output wire [3:0]    io_outputs_1_aw_payload_id,
  output wire [7:0]    io_outputs_1_aw_payload_len,
  output wire [2:0]    io_outputs_1_aw_payload_size,
  output wire [1:0]    io_outputs_1_aw_payload_burst,
  output wire [0:0]    io_outputs_1_aw_payload_lock,
  output wire [3:0]    io_outputs_1_aw_payload_cache,
  output wire [2:0]    io_outputs_1_aw_payload_prot,
  output wire          io_outputs_1_w_valid,
  input  wire          io_outputs_1_w_ready,
  output wire [31:0]   io_outputs_1_w_payload_data,
  output wire [3:0]    io_outputs_1_w_payload_strb,
  output wire          io_outputs_1_w_payload_last,
  input  wire          io_outputs_1_b_valid,
  output wire          io_outputs_1_b_ready,
  input  wire [3:0]    io_outputs_1_b_payload_id,
  input  wire [1:0]    io_outputs_1_b_payload_resp,
  output wire          io_outputs_2_aw_valid,
  input  wire          io_outputs_2_aw_ready,
  output wire [31:0]   io_outputs_2_aw_payload_addr,
  output wire [3:0]    io_outputs_2_aw_payload_id,
  output wire [7:0]    io_outputs_2_aw_payload_len,
  output wire [2:0]    io_outputs_2_aw_payload_size,
  output wire [1:0]    io_outputs_2_aw_payload_burst,
  output wire [0:0]    io_outputs_2_aw_payload_lock,
  output wire [3:0]    io_outputs_2_aw_payload_cache,
  output wire [2:0]    io_outputs_2_aw_payload_prot,
  output wire          io_outputs_2_w_valid,
  input  wire          io_outputs_2_w_ready,
  output wire [31:0]   io_outputs_2_w_payload_data,
  output wire [3:0]    io_outputs_2_w_payload_strb,
  output wire          io_outputs_2_w_payload_last,
  input  wire          io_outputs_2_b_valid,
  output wire          io_outputs_2_b_ready,
  input  wire [3:0]    io_outputs_2_b_payload_id,
  input  wire [1:0]    io_outputs_2_b_payload_resp,
  output wire          io_outputs_3_aw_valid,
  input  wire          io_outputs_3_aw_ready,
  output wire [31:0]   io_outputs_3_aw_payload_addr,
  output wire [3:0]    io_outputs_3_aw_payload_id,
  output wire [7:0]    io_outputs_3_aw_payload_len,
  output wire [2:0]    io_outputs_3_aw_payload_size,
  output wire [1:0]    io_outputs_3_aw_payload_burst,
  output wire [0:0]    io_outputs_3_aw_payload_lock,
  output wire [3:0]    io_outputs_3_aw_payload_cache,
  output wire [2:0]    io_outputs_3_aw_payload_prot,
  output wire          io_outputs_3_w_valid,
  input  wire          io_outputs_3_w_ready,
  output wire [31:0]   io_outputs_3_w_payload_data,
  output wire [3:0]    io_outputs_3_w_payload_strb,
  output wire          io_outputs_3_w_payload_last,
  input  wire          io_outputs_3_b_valid,
  output wire          io_outputs_3_b_ready,
  input  wire [3:0]    io_outputs_3_b_payload_id,
  input  wire [1:0]    io_outputs_3_b_payload_resp,
  output wire          io_outputs_4_aw_valid,
  input  wire          io_outputs_4_aw_ready,
  output wire [31:0]   io_outputs_4_aw_payload_addr,
  output wire [3:0]    io_outputs_4_aw_payload_id,
  output wire [7:0]    io_outputs_4_aw_payload_len,
  output wire [2:0]    io_outputs_4_aw_payload_size,
  output wire [1:0]    io_outputs_4_aw_payload_burst,
  output wire [0:0]    io_outputs_4_aw_payload_lock,
  output wire [3:0]    io_outputs_4_aw_payload_cache,
  output wire [2:0]    io_outputs_4_aw_payload_prot,
  output wire          io_outputs_4_w_valid,
  input  wire          io_outputs_4_w_ready,
  output wire [31:0]   io_outputs_4_w_payload_data,
  output wire [3:0]    io_outputs_4_w_payload_strb,
  output wire          io_outputs_4_w_payload_last,
  input  wire          io_outputs_4_b_valid,
  output wire          io_outputs_4_b_ready,
  input  wire [3:0]    io_outputs_4_b_payload_id,
  input  wire [1:0]    io_outputs_4_b_payload_resp,
  input  wire          clk,
  input  wire          resetn
);

  wire                errorSlave_io_axi_aw_valid;
  wire                errorSlave_io_axi_w_valid;
  wire                errorSlave_io_axi_aw_ready;
  wire                errorSlave_io_axi_w_ready;
  wire                errorSlave_io_axi_b_valid;
  wire       [3:0]    errorSlave_io_axi_b_payload_id;
  wire       [1:0]    errorSlave_io_axi_b_payload_resp;
  wire       [31:0]   _zz_decodedCmdSels;
  wire       [31:0]   _zz_decodedCmdSels_1;
  wire       [31:0]   _zz_decodedCmdSels_2;
  wire       [31:0]   _zz_decodedCmdSels_3;
  wire                _zz_decodedCmdSels_4;
  wire                _zz_decodedCmdSels_5;
  reg        [3:0]    _zz_io_input_b_payload_id;
  reg        [1:0]    _zz_io_input_b_payload_resp;
  wire                cmdAllowedStart;
  wire                io_input_aw_fire;
  wire                io_input_b_fire;
  reg                 pendingCmdCounter_incrementIt;
  reg                 pendingCmdCounter_decrementIt;
  wire       [2:0]    pendingCmdCounter_valueNext;
  reg        [2:0]    pendingCmdCounter_value;
  wire                pendingCmdCounter_mayOverflow;
  wire                pendingCmdCounter_willOverflowIfInc;
  wire                pendingCmdCounter_willOverflow;
  reg        [2:0]    pendingCmdCounter_finalIncrement;
  wire                when_Utils_l735;
  wire                when_Utils_l737;
  wire                io_input_w_fire;
  wire                when_Utils_l709;
  reg                 pendingDataCounter_incrementIt;
  reg                 pendingDataCounter_decrementIt;
  wire       [2:0]    pendingDataCounter_valueNext;
  reg        [2:0]    pendingDataCounter_value;
  wire                pendingDataCounter_mayOverflow;
  wire                pendingDataCounter_willOverflowIfInc;
  wire                pendingDataCounter_willOverflow;
  reg        [2:0]    pendingDataCounter_finalIncrement;
  wire                when_Utils_l735_1;
  wire                when_Utils_l737_1;
  wire       [4:0]    decodedCmdSels;
  wire                decodedCmdError;
  reg        [4:0]    pendingSels;
  reg                 pendingError;
  wire                allowCmd;
  wire                allowData;
  reg                 _zz_cmdAllowedStart;
  wire                _zz_io_outputs_1_w_valid;
  wire                _zz_io_outputs_2_w_valid;
  wire                _zz_io_outputs_3_w_valid;
  wire                _zz_io_outputs_4_w_valid;
  wire                _zz_writeRspIndex;
  wire                _zz_writeRspIndex_1;
  wire       [2:0]    writeRspIndex;

  assign _zz_decodedCmdSels = 32'h000fffff;
  assign _zz_decodedCmdSels_1 = (~ 32'h000fffff);
  assign _zz_decodedCmdSels_2 = (io_input_aw_payload_addr & (~ 32'h000fffff));
  assign _zz_decodedCmdSels_3 = 32'h1f100000;
  assign _zz_decodedCmdSels_4 = ((io_input_aw_payload_addr & (~ 32'h000fffff)) == 32'h1f000000);
  assign _zz_decodedCmdSels_5 = ((io_input_aw_payload_addr & (~ 32'h007fffff)) == 32'h1c000000);
  Axi4WriteOnlyErrorSlave errorSlave (
    .io_axi_aw_valid         (errorSlave_io_axi_aw_valid           ), //i
    .io_axi_aw_ready         (errorSlave_io_axi_aw_ready           ), //o
    .io_axi_aw_payload_addr  (io_input_aw_payload_addr[31:0]       ), //i
    .io_axi_aw_payload_id    (io_input_aw_payload_id[3:0]          ), //i
    .io_axi_aw_payload_len   (io_input_aw_payload_len[7:0]         ), //i
    .io_axi_aw_payload_size  (io_input_aw_payload_size[2:0]        ), //i
    .io_axi_aw_payload_burst (io_input_aw_payload_burst[1:0]       ), //i
    .io_axi_aw_payload_lock  (io_input_aw_payload_lock             ), //i
    .io_axi_aw_payload_cache (io_input_aw_payload_cache[3:0]       ), //i
    .io_axi_aw_payload_prot  (io_input_aw_payload_prot[2:0]        ), //i
    .io_axi_w_valid          (errorSlave_io_axi_w_valid            ), //i
    .io_axi_w_ready          (errorSlave_io_axi_w_ready            ), //o
    .io_axi_w_payload_data   (io_input_w_payload_data[31:0]        ), //i
    .io_axi_w_payload_strb   (io_input_w_payload_strb[3:0]         ), //i
    .io_axi_w_payload_last   (io_input_w_payload_last              ), //i
    .io_axi_b_valid          (errorSlave_io_axi_b_valid            ), //o
    .io_axi_b_ready          (io_input_b_ready                     ), //i
    .io_axi_b_payload_id     (errorSlave_io_axi_b_payload_id[3:0]  ), //o
    .io_axi_b_payload_resp   (errorSlave_io_axi_b_payload_resp[1:0]), //o
    .clk                     (clk                                  ), //i
    .resetn                  (resetn                               )  //i
  );
  always @(*) begin
    case(writeRspIndex)
      3'b000 : begin
        _zz_io_input_b_payload_id = io_outputs_0_b_payload_id;
        _zz_io_input_b_payload_resp = io_outputs_0_b_payload_resp;
      end
      3'b001 : begin
        _zz_io_input_b_payload_id = io_outputs_1_b_payload_id;
        _zz_io_input_b_payload_resp = io_outputs_1_b_payload_resp;
      end
      3'b010 : begin
        _zz_io_input_b_payload_id = io_outputs_2_b_payload_id;
        _zz_io_input_b_payload_resp = io_outputs_2_b_payload_resp;
      end
      3'b011 : begin
        _zz_io_input_b_payload_id = io_outputs_3_b_payload_id;
        _zz_io_input_b_payload_resp = io_outputs_3_b_payload_resp;
      end
      default : begin
        _zz_io_input_b_payload_id = io_outputs_4_b_payload_id;
        _zz_io_input_b_payload_resp = io_outputs_4_b_payload_resp;
      end
    endcase
  end

  assign io_input_aw_fire = (io_input_aw_valid && io_input_aw_ready);
  assign io_input_b_fire = (io_input_b_valid && io_input_b_ready);
  always @(*) begin
    pendingCmdCounter_incrementIt = 1'b0;
    if(io_input_aw_fire) begin
      pendingCmdCounter_incrementIt = 1'b1;
    end
  end

  always @(*) begin
    pendingCmdCounter_decrementIt = 1'b0;
    if(io_input_b_fire) begin
      pendingCmdCounter_decrementIt = 1'b1;
    end
  end

  assign pendingCmdCounter_mayOverflow = (pendingCmdCounter_value == 3'b111);
  assign pendingCmdCounter_willOverflowIfInc = (pendingCmdCounter_mayOverflow && (! pendingCmdCounter_decrementIt));
  assign pendingCmdCounter_willOverflow = (pendingCmdCounter_willOverflowIfInc && pendingCmdCounter_incrementIt);
  assign when_Utils_l735 = (pendingCmdCounter_incrementIt && (! pendingCmdCounter_decrementIt));
  always @(*) begin
    if(when_Utils_l735) begin
      pendingCmdCounter_finalIncrement = 3'b001;
    end else begin
      if(when_Utils_l737) begin
        pendingCmdCounter_finalIncrement = 3'b111;
      end else begin
        pendingCmdCounter_finalIncrement = 3'b000;
      end
    end
  end

  assign when_Utils_l737 = ((! pendingCmdCounter_incrementIt) && pendingCmdCounter_decrementIt);
  assign pendingCmdCounter_valueNext = (pendingCmdCounter_value + pendingCmdCounter_finalIncrement);
  assign io_input_w_fire = (io_input_w_valid && io_input_w_ready);
  assign when_Utils_l709 = (io_input_w_fire && io_input_w_payload_last);
  always @(*) begin
    pendingDataCounter_incrementIt = 1'b0;
    if(cmdAllowedStart) begin
      pendingDataCounter_incrementIt = 1'b1;
    end
  end

  always @(*) begin
    pendingDataCounter_decrementIt = 1'b0;
    if(when_Utils_l709) begin
      pendingDataCounter_decrementIt = 1'b1;
    end
  end

  assign pendingDataCounter_mayOverflow = (pendingDataCounter_value == 3'b111);
  assign pendingDataCounter_willOverflowIfInc = (pendingDataCounter_mayOverflow && (! pendingDataCounter_decrementIt));
  assign pendingDataCounter_willOverflow = (pendingDataCounter_willOverflowIfInc && pendingDataCounter_incrementIt);
  assign when_Utils_l735_1 = (pendingDataCounter_incrementIt && (! pendingDataCounter_decrementIt));
  always @(*) begin
    if(when_Utils_l735_1) begin
      pendingDataCounter_finalIncrement = 3'b001;
    end else begin
      if(when_Utils_l737_1) begin
        pendingDataCounter_finalIncrement = 3'b111;
      end else begin
        pendingDataCounter_finalIncrement = 3'b000;
      end
    end
  end

  assign when_Utils_l737_1 = ((! pendingDataCounter_incrementIt) && pendingDataCounter_decrementIt);
  assign pendingDataCounter_valueNext = (pendingDataCounter_value + pendingDataCounter_finalIncrement);
  assign decodedCmdSels = {(((io_input_aw_payload_addr & (~ _zz_decodedCmdSels)) == 32'h1f300000) && io_input_aw_valid),{(((io_input_aw_payload_addr & _zz_decodedCmdSels_1) == 32'h1f200000) && io_input_aw_valid),{((_zz_decodedCmdSels_2 == _zz_decodedCmdSels_3) && io_input_aw_valid),{(_zz_decodedCmdSels_4 && io_input_aw_valid),(_zz_decodedCmdSels_5 && io_input_aw_valid)}}}};
  assign decodedCmdError = (decodedCmdSels == 5'h0);
  assign allowCmd = ((pendingCmdCounter_value == 3'b000) || ((pendingCmdCounter_value != 3'b111) && (pendingSels == decodedCmdSels)));
  assign allowData = (pendingDataCounter_value != 3'b000);
  assign cmdAllowedStart = ((io_input_aw_valid && allowCmd) && _zz_cmdAllowedStart);
  assign io_input_aw_ready = (((|(decodedCmdSels & {io_outputs_4_aw_ready,{io_outputs_3_aw_ready,{io_outputs_2_aw_ready,{io_outputs_1_aw_ready,io_outputs_0_aw_ready}}}})) || (decodedCmdError && errorSlave_io_axi_aw_ready)) && allowCmd);
  assign errorSlave_io_axi_aw_valid = ((io_input_aw_valid && decodedCmdError) && allowCmd);
  assign io_outputs_0_aw_valid = ((io_input_aw_valid && decodedCmdSels[0]) && allowCmd);
  assign io_outputs_0_aw_payload_addr = io_input_aw_payload_addr;
  assign io_outputs_0_aw_payload_id = io_input_aw_payload_id;
  assign io_outputs_0_aw_payload_len = io_input_aw_payload_len;
  assign io_outputs_0_aw_payload_size = io_input_aw_payload_size;
  assign io_outputs_0_aw_payload_burst = io_input_aw_payload_burst;
  assign io_outputs_0_aw_payload_lock = io_input_aw_payload_lock;
  assign io_outputs_0_aw_payload_cache = io_input_aw_payload_cache;
  assign io_outputs_0_aw_payload_prot = io_input_aw_payload_prot;
  assign io_outputs_1_aw_valid = ((io_input_aw_valid && decodedCmdSels[1]) && allowCmd);
  assign io_outputs_1_aw_payload_addr = io_input_aw_payload_addr;
  assign io_outputs_1_aw_payload_id = io_input_aw_payload_id;
  assign io_outputs_1_aw_payload_len = io_input_aw_payload_len;
  assign io_outputs_1_aw_payload_size = io_input_aw_payload_size;
  assign io_outputs_1_aw_payload_burst = io_input_aw_payload_burst;
  assign io_outputs_1_aw_payload_lock = io_input_aw_payload_lock;
  assign io_outputs_1_aw_payload_cache = io_input_aw_payload_cache;
  assign io_outputs_1_aw_payload_prot = io_input_aw_payload_prot;
  assign io_outputs_2_aw_valid = ((io_input_aw_valid && decodedCmdSels[2]) && allowCmd);
  assign io_outputs_2_aw_payload_addr = io_input_aw_payload_addr;
  assign io_outputs_2_aw_payload_id = io_input_aw_payload_id;
  assign io_outputs_2_aw_payload_len = io_input_aw_payload_len;
  assign io_outputs_2_aw_payload_size = io_input_aw_payload_size;
  assign io_outputs_2_aw_payload_burst = io_input_aw_payload_burst;
  assign io_outputs_2_aw_payload_lock = io_input_aw_payload_lock;
  assign io_outputs_2_aw_payload_cache = io_input_aw_payload_cache;
  assign io_outputs_2_aw_payload_prot = io_input_aw_payload_prot;
  assign io_outputs_3_aw_valid = ((io_input_aw_valid && decodedCmdSels[3]) && allowCmd);
  assign io_outputs_3_aw_payload_addr = io_input_aw_payload_addr;
  assign io_outputs_3_aw_payload_id = io_input_aw_payload_id;
  assign io_outputs_3_aw_payload_len = io_input_aw_payload_len;
  assign io_outputs_3_aw_payload_size = io_input_aw_payload_size;
  assign io_outputs_3_aw_payload_burst = io_input_aw_payload_burst;
  assign io_outputs_3_aw_payload_lock = io_input_aw_payload_lock;
  assign io_outputs_3_aw_payload_cache = io_input_aw_payload_cache;
  assign io_outputs_3_aw_payload_prot = io_input_aw_payload_prot;
  assign io_outputs_4_aw_valid = ((io_input_aw_valid && decodedCmdSels[4]) && allowCmd);
  assign io_outputs_4_aw_payload_addr = io_input_aw_payload_addr;
  assign io_outputs_4_aw_payload_id = io_input_aw_payload_id;
  assign io_outputs_4_aw_payload_len = io_input_aw_payload_len;
  assign io_outputs_4_aw_payload_size = io_input_aw_payload_size;
  assign io_outputs_4_aw_payload_burst = io_input_aw_payload_burst;
  assign io_outputs_4_aw_payload_lock = io_input_aw_payload_lock;
  assign io_outputs_4_aw_payload_cache = io_input_aw_payload_cache;
  assign io_outputs_4_aw_payload_prot = io_input_aw_payload_prot;
  assign io_input_w_ready = (((|(pendingSels & {io_outputs_4_w_ready,{io_outputs_3_w_ready,{io_outputs_2_w_ready,{io_outputs_1_w_ready,io_outputs_0_w_ready}}}})) || (pendingError && errorSlave_io_axi_w_ready)) && allowData);
  assign errorSlave_io_axi_w_valid = ((io_input_w_valid && pendingError) && allowData);
  assign _zz_io_outputs_1_w_valid = pendingSels[1];
  assign _zz_io_outputs_2_w_valid = pendingSels[2];
  assign _zz_io_outputs_3_w_valid = pendingSels[3];
  assign _zz_io_outputs_4_w_valid = pendingSels[4];
  assign io_outputs_0_w_valid = ((io_input_w_valid && pendingSels[0]) && allowData);
  assign io_outputs_0_w_payload_data = io_input_w_payload_data;
  assign io_outputs_0_w_payload_strb = io_input_w_payload_strb;
  assign io_outputs_0_w_payload_last = io_input_w_payload_last;
  assign io_outputs_1_w_valid = ((io_input_w_valid && _zz_io_outputs_1_w_valid) && allowData);
  assign io_outputs_1_w_payload_data = io_input_w_payload_data;
  assign io_outputs_1_w_payload_strb = io_input_w_payload_strb;
  assign io_outputs_1_w_payload_last = io_input_w_payload_last;
  assign io_outputs_2_w_valid = ((io_input_w_valid && _zz_io_outputs_2_w_valid) && allowData);
  assign io_outputs_2_w_payload_data = io_input_w_payload_data;
  assign io_outputs_2_w_payload_strb = io_input_w_payload_strb;
  assign io_outputs_2_w_payload_last = io_input_w_payload_last;
  assign io_outputs_3_w_valid = ((io_input_w_valid && _zz_io_outputs_3_w_valid) && allowData);
  assign io_outputs_3_w_payload_data = io_input_w_payload_data;
  assign io_outputs_3_w_payload_strb = io_input_w_payload_strb;
  assign io_outputs_3_w_payload_last = io_input_w_payload_last;
  assign io_outputs_4_w_valid = ((io_input_w_valid && _zz_io_outputs_4_w_valid) && allowData);
  assign io_outputs_4_w_payload_data = io_input_w_payload_data;
  assign io_outputs_4_w_payload_strb = io_input_w_payload_strb;
  assign io_outputs_4_w_payload_last = io_input_w_payload_last;
  assign _zz_writeRspIndex = (_zz_io_outputs_1_w_valid || _zz_io_outputs_3_w_valid);
  assign _zz_writeRspIndex_1 = (_zz_io_outputs_2_w_valid || _zz_io_outputs_3_w_valid);
  assign writeRspIndex = {_zz_io_outputs_4_w_valid,{_zz_writeRspIndex_1,_zz_writeRspIndex}};
  assign io_input_b_valid = ((|{io_outputs_4_b_valid,{io_outputs_3_b_valid,{io_outputs_2_b_valid,{io_outputs_1_b_valid,io_outputs_0_b_valid}}}}) || errorSlave_io_axi_b_valid);
  always @(*) begin
    io_input_b_payload_id = _zz_io_input_b_payload_id;
    if(pendingError) begin
      io_input_b_payload_id = errorSlave_io_axi_b_payload_id;
    end
  end

  always @(*) begin
    io_input_b_payload_resp = _zz_io_input_b_payload_resp;
    if(pendingError) begin
      io_input_b_payload_resp = errorSlave_io_axi_b_payload_resp;
    end
  end

  assign io_outputs_0_b_ready = io_input_b_ready;
  assign io_outputs_1_b_ready = io_input_b_ready;
  assign io_outputs_2_b_ready = io_input_b_ready;
  assign io_outputs_3_b_ready = io_input_b_ready;
  assign io_outputs_4_b_ready = io_input_b_ready;
  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      pendingCmdCounter_value <= 3'b000;
      pendingDataCounter_value <= 3'b000;
      pendingSels <= 5'h0;
      pendingError <= 1'b0;
      _zz_cmdAllowedStart <= 1'b1;
    end else begin
      pendingCmdCounter_value <= pendingCmdCounter_valueNext;
      pendingDataCounter_value <= pendingDataCounter_valueNext;
      if(cmdAllowedStart) begin
        pendingSels <= decodedCmdSels;
      end
      if(cmdAllowedStart) begin
        pendingError <= decodedCmdError;
      end
      if(cmdAllowedStart) begin
        _zz_cmdAllowedStart <= 1'b0;
      end
      if(io_input_aw_ready) begin
        _zz_cmdAllowedStart <= 1'b1;
      end
    end
  end


endmodule

module Axi4ReadOnlyDecoder (
  input  wire          io_input_ar_valid,
  output wire          io_input_ar_ready,
  input  wire [31:0]   io_input_ar_payload_addr,
  input  wire [3:0]    io_input_ar_payload_id,
  input  wire [7:0]    io_input_ar_payload_len,
  input  wire [2:0]    io_input_ar_payload_size,
  input  wire [1:0]    io_input_ar_payload_burst,
  input  wire [0:0]    io_input_ar_payload_lock,
  input  wire [3:0]    io_input_ar_payload_cache,
  input  wire [2:0]    io_input_ar_payload_prot,
  output reg           io_input_r_valid,
  input  wire          io_input_r_ready,
  output wire [31:0]   io_input_r_payload_data,
  output reg  [3:0]    io_input_r_payload_id,
  output reg  [1:0]    io_input_r_payload_resp,
  output reg           io_input_r_payload_last,
  output wire          io_outputs_0_ar_valid,
  input  wire          io_outputs_0_ar_ready,
  output wire [31:0]   io_outputs_0_ar_payload_addr,
  output wire [3:0]    io_outputs_0_ar_payload_id,
  output wire [7:0]    io_outputs_0_ar_payload_len,
  output wire [2:0]    io_outputs_0_ar_payload_size,
  output wire [1:0]    io_outputs_0_ar_payload_burst,
  output wire [0:0]    io_outputs_0_ar_payload_lock,
  output wire [3:0]    io_outputs_0_ar_payload_cache,
  output wire [2:0]    io_outputs_0_ar_payload_prot,
  input  wire          io_outputs_0_r_valid,
  output wire          io_outputs_0_r_ready,
  input  wire [31:0]   io_outputs_0_r_payload_data,
  input  wire [3:0]    io_outputs_0_r_payload_id,
  input  wire [1:0]    io_outputs_0_r_payload_resp,
  input  wire          io_outputs_0_r_payload_last,
  output wire          io_outputs_1_ar_valid,
  input  wire          io_outputs_1_ar_ready,
  output wire [31:0]   io_outputs_1_ar_payload_addr,
  output wire [3:0]    io_outputs_1_ar_payload_id,
  output wire [7:0]    io_outputs_1_ar_payload_len,
  output wire [2:0]    io_outputs_1_ar_payload_size,
  output wire [1:0]    io_outputs_1_ar_payload_burst,
  output wire [0:0]    io_outputs_1_ar_payload_lock,
  output wire [3:0]    io_outputs_1_ar_payload_cache,
  output wire [2:0]    io_outputs_1_ar_payload_prot,
  input  wire          io_outputs_1_r_valid,
  output wire          io_outputs_1_r_ready,
  input  wire [31:0]   io_outputs_1_r_payload_data,
  input  wire [3:0]    io_outputs_1_r_payload_id,
  input  wire [1:0]    io_outputs_1_r_payload_resp,
  input  wire          io_outputs_1_r_payload_last,
  output wire          io_outputs_2_ar_valid,
  input  wire          io_outputs_2_ar_ready,
  output wire [31:0]   io_outputs_2_ar_payload_addr,
  output wire [3:0]    io_outputs_2_ar_payload_id,
  output wire [7:0]    io_outputs_2_ar_payload_len,
  output wire [2:0]    io_outputs_2_ar_payload_size,
  output wire [1:0]    io_outputs_2_ar_payload_burst,
  output wire [0:0]    io_outputs_2_ar_payload_lock,
  output wire [3:0]    io_outputs_2_ar_payload_cache,
  output wire [2:0]    io_outputs_2_ar_payload_prot,
  input  wire          io_outputs_2_r_valid,
  output wire          io_outputs_2_r_ready,
  input  wire [31:0]   io_outputs_2_r_payload_data,
  input  wire [3:0]    io_outputs_2_r_payload_id,
  input  wire [1:0]    io_outputs_2_r_payload_resp,
  input  wire          io_outputs_2_r_payload_last,
  output wire          io_outputs_3_ar_valid,
  input  wire          io_outputs_3_ar_ready,
  output wire [31:0]   io_outputs_3_ar_payload_addr,
  output wire [3:0]    io_outputs_3_ar_payload_id,
  output wire [7:0]    io_outputs_3_ar_payload_len,
  output wire [2:0]    io_outputs_3_ar_payload_size,
  output wire [1:0]    io_outputs_3_ar_payload_burst,
  output wire [0:0]    io_outputs_3_ar_payload_lock,
  output wire [3:0]    io_outputs_3_ar_payload_cache,
  output wire [2:0]    io_outputs_3_ar_payload_prot,
  input  wire          io_outputs_3_r_valid,
  output wire          io_outputs_3_r_ready,
  input  wire [31:0]   io_outputs_3_r_payload_data,
  input  wire [3:0]    io_outputs_3_r_payload_id,
  input  wire [1:0]    io_outputs_3_r_payload_resp,
  input  wire          io_outputs_3_r_payload_last,
  output wire          io_outputs_4_ar_valid,
  input  wire          io_outputs_4_ar_ready,
  output wire [31:0]   io_outputs_4_ar_payload_addr,
  output wire [3:0]    io_outputs_4_ar_payload_id,
  output wire [7:0]    io_outputs_4_ar_payload_len,
  output wire [2:0]    io_outputs_4_ar_payload_size,
  output wire [1:0]    io_outputs_4_ar_payload_burst,
  output wire [0:0]    io_outputs_4_ar_payload_lock,
  output wire [3:0]    io_outputs_4_ar_payload_cache,
  output wire [2:0]    io_outputs_4_ar_payload_prot,
  input  wire          io_outputs_4_r_valid,
  output wire          io_outputs_4_r_ready,
  input  wire [31:0]   io_outputs_4_r_payload_data,
  input  wire [3:0]    io_outputs_4_r_payload_id,
  input  wire [1:0]    io_outputs_4_r_payload_resp,
  input  wire          io_outputs_4_r_payload_last,
  input  wire          clk,
  input  wire          resetn
);

  wire                errorSlave_io_axi_ar_valid;
  wire                errorSlave_io_axi_ar_ready;
  wire                errorSlave_io_axi_r_valid;
  wire       [31:0]   errorSlave_io_axi_r_payload_data;
  wire       [3:0]    errorSlave_io_axi_r_payload_id;
  wire       [1:0]    errorSlave_io_axi_r_payload_resp;
  wire                errorSlave_io_axi_r_payload_last;
  wire       [31:0]   _zz_decodedCmdSels;
  wire       [31:0]   _zz_decodedCmdSels_1;
  wire       [31:0]   _zz_decodedCmdSels_2;
  wire       [31:0]   _zz_decodedCmdSels_3;
  wire                _zz_decodedCmdSels_4;
  wire                _zz_decodedCmdSels_5;
  reg        [31:0]   _zz_io_input_r_payload_data;
  reg        [3:0]    _zz_io_input_r_payload_id;
  reg        [1:0]    _zz_io_input_r_payload_resp;
  reg                 _zz_io_input_r_payload_last;
  wire                io_input_ar_fire;
  wire                io_input_r_fire;
  wire                when_Utils_l709;
  reg                 pendingCmdCounter_incrementIt;
  reg                 pendingCmdCounter_decrementIt;
  wire       [2:0]    pendingCmdCounter_valueNext;
  reg        [2:0]    pendingCmdCounter_value;
  wire                pendingCmdCounter_mayOverflow;
  wire                pendingCmdCounter_willOverflowIfInc;
  wire                pendingCmdCounter_willOverflow;
  reg        [2:0]    pendingCmdCounter_finalIncrement;
  wire                when_Utils_l735;
  wire                when_Utils_l737;
  wire       [4:0]    decodedCmdSels;
  wire                decodedCmdError;
  reg        [4:0]    pendingSels;
  reg                 pendingError;
  wire                allowCmd;
  wire                _zz_readRspIndex;
  wire                _zz_readRspIndex_1;
  wire                _zz_readRspIndex_2;
  wire                _zz_readRspIndex_3;
  wire       [2:0]    readRspIndex;

  assign _zz_decodedCmdSels = 32'h000fffff;
  assign _zz_decodedCmdSels_1 = (~ 32'h000fffff);
  assign _zz_decodedCmdSels_2 = (io_input_ar_payload_addr & (~ 32'h000fffff));
  assign _zz_decodedCmdSels_3 = 32'h1f100000;
  assign _zz_decodedCmdSels_4 = ((io_input_ar_payload_addr & (~ 32'h000fffff)) == 32'h1f000000);
  assign _zz_decodedCmdSels_5 = ((io_input_ar_payload_addr & (~ 32'h007fffff)) == 32'h1c000000);
  Axi4ReadOnlyErrorSlave errorSlave (
    .io_axi_ar_valid         (errorSlave_io_axi_ar_valid            ), //i
    .io_axi_ar_ready         (errorSlave_io_axi_ar_ready            ), //o
    .io_axi_ar_payload_addr  (io_input_ar_payload_addr[31:0]        ), //i
    .io_axi_ar_payload_id    (io_input_ar_payload_id[3:0]           ), //i
    .io_axi_ar_payload_len   (io_input_ar_payload_len[7:0]          ), //i
    .io_axi_ar_payload_size  (io_input_ar_payload_size[2:0]         ), //i
    .io_axi_ar_payload_burst (io_input_ar_payload_burst[1:0]        ), //i
    .io_axi_ar_payload_lock  (io_input_ar_payload_lock              ), //i
    .io_axi_ar_payload_cache (io_input_ar_payload_cache[3:0]        ), //i
    .io_axi_ar_payload_prot  (io_input_ar_payload_prot[2:0]         ), //i
    .io_axi_r_valid          (errorSlave_io_axi_r_valid             ), //o
    .io_axi_r_ready          (io_input_r_ready                      ), //i
    .io_axi_r_payload_data   (errorSlave_io_axi_r_payload_data[31:0]), //o
    .io_axi_r_payload_id     (errorSlave_io_axi_r_payload_id[3:0]   ), //o
    .io_axi_r_payload_resp   (errorSlave_io_axi_r_payload_resp[1:0] ), //o
    .io_axi_r_payload_last   (errorSlave_io_axi_r_payload_last      ), //o
    .clk                     (clk                                   ), //i
    .resetn                  (resetn                                )  //i
  );
  always @(*) begin
    case(readRspIndex)
      3'b000 : begin
        _zz_io_input_r_payload_data = io_outputs_0_r_payload_data;
        _zz_io_input_r_payload_id = io_outputs_0_r_payload_id;
        _zz_io_input_r_payload_resp = io_outputs_0_r_payload_resp;
        _zz_io_input_r_payload_last = io_outputs_0_r_payload_last;
      end
      3'b001 : begin
        _zz_io_input_r_payload_data = io_outputs_1_r_payload_data;
        _zz_io_input_r_payload_id = io_outputs_1_r_payload_id;
        _zz_io_input_r_payload_resp = io_outputs_1_r_payload_resp;
        _zz_io_input_r_payload_last = io_outputs_1_r_payload_last;
      end
      3'b010 : begin
        _zz_io_input_r_payload_data = io_outputs_2_r_payload_data;
        _zz_io_input_r_payload_id = io_outputs_2_r_payload_id;
        _zz_io_input_r_payload_resp = io_outputs_2_r_payload_resp;
        _zz_io_input_r_payload_last = io_outputs_2_r_payload_last;
      end
      3'b011 : begin
        _zz_io_input_r_payload_data = io_outputs_3_r_payload_data;
        _zz_io_input_r_payload_id = io_outputs_3_r_payload_id;
        _zz_io_input_r_payload_resp = io_outputs_3_r_payload_resp;
        _zz_io_input_r_payload_last = io_outputs_3_r_payload_last;
      end
      default : begin
        _zz_io_input_r_payload_data = io_outputs_4_r_payload_data;
        _zz_io_input_r_payload_id = io_outputs_4_r_payload_id;
        _zz_io_input_r_payload_resp = io_outputs_4_r_payload_resp;
        _zz_io_input_r_payload_last = io_outputs_4_r_payload_last;
      end
    endcase
  end

  assign io_input_ar_fire = (io_input_ar_valid && io_input_ar_ready);
  assign io_input_r_fire = (io_input_r_valid && io_input_r_ready);
  assign when_Utils_l709 = (io_input_r_fire && io_input_r_payload_last);
  always @(*) begin
    pendingCmdCounter_incrementIt = 1'b0;
    if(io_input_ar_fire) begin
      pendingCmdCounter_incrementIt = 1'b1;
    end
  end

  always @(*) begin
    pendingCmdCounter_decrementIt = 1'b0;
    if(when_Utils_l709) begin
      pendingCmdCounter_decrementIt = 1'b1;
    end
  end

  assign pendingCmdCounter_mayOverflow = (pendingCmdCounter_value == 3'b111);
  assign pendingCmdCounter_willOverflowIfInc = (pendingCmdCounter_mayOverflow && (! pendingCmdCounter_decrementIt));
  assign pendingCmdCounter_willOverflow = (pendingCmdCounter_willOverflowIfInc && pendingCmdCounter_incrementIt);
  assign when_Utils_l735 = (pendingCmdCounter_incrementIt && (! pendingCmdCounter_decrementIt));
  always @(*) begin
    if(when_Utils_l735) begin
      pendingCmdCounter_finalIncrement = 3'b001;
    end else begin
      if(when_Utils_l737) begin
        pendingCmdCounter_finalIncrement = 3'b111;
      end else begin
        pendingCmdCounter_finalIncrement = 3'b000;
      end
    end
  end

  assign when_Utils_l737 = ((! pendingCmdCounter_incrementIt) && pendingCmdCounter_decrementIt);
  assign pendingCmdCounter_valueNext = (pendingCmdCounter_value + pendingCmdCounter_finalIncrement);
  assign decodedCmdSels = {(((io_input_ar_payload_addr & (~ _zz_decodedCmdSels)) == 32'h1f300000) && io_input_ar_valid),{(((io_input_ar_payload_addr & _zz_decodedCmdSels_1) == 32'h1f200000) && io_input_ar_valid),{((_zz_decodedCmdSels_2 == _zz_decodedCmdSels_3) && io_input_ar_valid),{(_zz_decodedCmdSels_4 && io_input_ar_valid),(_zz_decodedCmdSels_5 && io_input_ar_valid)}}}};
  assign decodedCmdError = (decodedCmdSels == 5'h0);
  assign allowCmd = ((pendingCmdCounter_value == 3'b000) || ((pendingCmdCounter_value != 3'b111) && (pendingSels == decodedCmdSels)));
  assign io_input_ar_ready = (((|(decodedCmdSels & {io_outputs_4_ar_ready,{io_outputs_3_ar_ready,{io_outputs_2_ar_ready,{io_outputs_1_ar_ready,io_outputs_0_ar_ready}}}})) || (decodedCmdError && errorSlave_io_axi_ar_ready)) && allowCmd);
  assign errorSlave_io_axi_ar_valid = ((io_input_ar_valid && decodedCmdError) && allowCmd);
  assign io_outputs_0_ar_valid = ((io_input_ar_valid && decodedCmdSels[0]) && allowCmd);
  assign io_outputs_0_ar_payload_addr = io_input_ar_payload_addr;
  assign io_outputs_0_ar_payload_id = io_input_ar_payload_id;
  assign io_outputs_0_ar_payload_len = io_input_ar_payload_len;
  assign io_outputs_0_ar_payload_size = io_input_ar_payload_size;
  assign io_outputs_0_ar_payload_burst = io_input_ar_payload_burst;
  assign io_outputs_0_ar_payload_lock = io_input_ar_payload_lock;
  assign io_outputs_0_ar_payload_cache = io_input_ar_payload_cache;
  assign io_outputs_0_ar_payload_prot = io_input_ar_payload_prot;
  assign io_outputs_1_ar_valid = ((io_input_ar_valid && decodedCmdSels[1]) && allowCmd);
  assign io_outputs_1_ar_payload_addr = io_input_ar_payload_addr;
  assign io_outputs_1_ar_payload_id = io_input_ar_payload_id;
  assign io_outputs_1_ar_payload_len = io_input_ar_payload_len;
  assign io_outputs_1_ar_payload_size = io_input_ar_payload_size;
  assign io_outputs_1_ar_payload_burst = io_input_ar_payload_burst;
  assign io_outputs_1_ar_payload_lock = io_input_ar_payload_lock;
  assign io_outputs_1_ar_payload_cache = io_input_ar_payload_cache;
  assign io_outputs_1_ar_payload_prot = io_input_ar_payload_prot;
  assign io_outputs_2_ar_valid = ((io_input_ar_valid && decodedCmdSels[2]) && allowCmd);
  assign io_outputs_2_ar_payload_addr = io_input_ar_payload_addr;
  assign io_outputs_2_ar_payload_id = io_input_ar_payload_id;
  assign io_outputs_2_ar_payload_len = io_input_ar_payload_len;
  assign io_outputs_2_ar_payload_size = io_input_ar_payload_size;
  assign io_outputs_2_ar_payload_burst = io_input_ar_payload_burst;
  assign io_outputs_2_ar_payload_lock = io_input_ar_payload_lock;
  assign io_outputs_2_ar_payload_cache = io_input_ar_payload_cache;
  assign io_outputs_2_ar_payload_prot = io_input_ar_payload_prot;
  assign io_outputs_3_ar_valid = ((io_input_ar_valid && decodedCmdSels[3]) && allowCmd);
  assign io_outputs_3_ar_payload_addr = io_input_ar_payload_addr;
  assign io_outputs_3_ar_payload_id = io_input_ar_payload_id;
  assign io_outputs_3_ar_payload_len = io_input_ar_payload_len;
  assign io_outputs_3_ar_payload_size = io_input_ar_payload_size;
  assign io_outputs_3_ar_payload_burst = io_input_ar_payload_burst;
  assign io_outputs_3_ar_payload_lock = io_input_ar_payload_lock;
  assign io_outputs_3_ar_payload_cache = io_input_ar_payload_cache;
  assign io_outputs_3_ar_payload_prot = io_input_ar_payload_prot;
  assign io_outputs_4_ar_valid = ((io_input_ar_valid && decodedCmdSels[4]) && allowCmd);
  assign io_outputs_4_ar_payload_addr = io_input_ar_payload_addr;
  assign io_outputs_4_ar_payload_id = io_input_ar_payload_id;
  assign io_outputs_4_ar_payload_len = io_input_ar_payload_len;
  assign io_outputs_4_ar_payload_size = io_input_ar_payload_size;
  assign io_outputs_4_ar_payload_burst = io_input_ar_payload_burst;
  assign io_outputs_4_ar_payload_lock = io_input_ar_payload_lock;
  assign io_outputs_4_ar_payload_cache = io_input_ar_payload_cache;
  assign io_outputs_4_ar_payload_prot = io_input_ar_payload_prot;
  assign _zz_readRspIndex = pendingSels[3];
  assign _zz_readRspIndex_1 = pendingSels[4];
  assign _zz_readRspIndex_2 = (pendingSels[1] || _zz_readRspIndex);
  assign _zz_readRspIndex_3 = (pendingSels[2] || _zz_readRspIndex);
  assign readRspIndex = {_zz_readRspIndex_1,{_zz_readRspIndex_3,_zz_readRspIndex_2}};
  always @(*) begin
    io_input_r_valid = (|{io_outputs_4_r_valid,{io_outputs_3_r_valid,{io_outputs_2_r_valid,{io_outputs_1_r_valid,io_outputs_0_r_valid}}}});
    if(errorSlave_io_axi_r_valid) begin
      io_input_r_valid = 1'b1;
    end
  end

  assign io_input_r_payload_data = _zz_io_input_r_payload_data;
  always @(*) begin
    io_input_r_payload_id = _zz_io_input_r_payload_id;
    if(pendingError) begin
      io_input_r_payload_id = errorSlave_io_axi_r_payload_id;
    end
  end

  always @(*) begin
    io_input_r_payload_resp = _zz_io_input_r_payload_resp;
    if(pendingError) begin
      io_input_r_payload_resp = errorSlave_io_axi_r_payload_resp;
    end
  end

  always @(*) begin
    io_input_r_payload_last = _zz_io_input_r_payload_last;
    if(pendingError) begin
      io_input_r_payload_last = errorSlave_io_axi_r_payload_last;
    end
  end

  assign io_outputs_0_r_ready = io_input_r_ready;
  assign io_outputs_1_r_ready = io_input_r_ready;
  assign io_outputs_2_r_ready = io_input_r_ready;
  assign io_outputs_3_r_ready = io_input_r_ready;
  assign io_outputs_4_r_ready = io_input_r_ready;
  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      pendingCmdCounter_value <= 3'b000;
      pendingSels <= 5'h0;
      pendingError <= 1'b0;
    end else begin
      pendingCmdCounter_value <= pendingCmdCounter_valueNext;
      if(io_input_ar_ready) begin
        pendingSels <= decodedCmdSels;
      end
      if(io_input_ar_ready) begin
        pendingError <= decodedCmdError;
      end
    end
  end


endmodule

module Axi4ToApb3Bridge (
  input  wire          io_axi_aw_valid,
  output reg           io_axi_aw_ready,
  input  wire [19:0]   io_axi_aw_payload_addr,
  input  wire [3:0]    io_axi_aw_payload_id,
  input  wire [7:0]    io_axi_aw_payload_len,
  input  wire [2:0]    io_axi_aw_payload_size,
  input  wire [1:0]    io_axi_aw_payload_burst,
  input  wire [0:0]    io_axi_aw_payload_lock,
  input  wire [3:0]    io_axi_aw_payload_cache,
  input  wire [2:0]    io_axi_aw_payload_prot,
  input  wire          io_axi_w_valid,
  output reg           io_axi_w_ready,
  input  wire [31:0]   io_axi_w_payload_data,
  input  wire [3:0]    io_axi_w_payload_strb,
  input  wire          io_axi_w_payload_last,
  output reg           io_axi_b_valid,
  input  wire          io_axi_b_ready,
  output wire [3:0]    io_axi_b_payload_id,
  output wire [1:0]    io_axi_b_payload_resp,
  input  wire          io_axi_ar_valid,
  output reg           io_axi_ar_ready,
  input  wire [19:0]   io_axi_ar_payload_addr,
  input  wire [3:0]    io_axi_ar_payload_id,
  input  wire [7:0]    io_axi_ar_payload_len,
  input  wire [2:0]    io_axi_ar_payload_size,
  input  wire [1:0]    io_axi_ar_payload_burst,
  input  wire [0:0]    io_axi_ar_payload_lock,
  input  wire [3:0]    io_axi_ar_payload_cache,
  input  wire [2:0]    io_axi_ar_payload_prot,
  output reg           io_axi_r_valid,
  input  wire          io_axi_r_ready,
  output wire [31:0]   io_axi_r_payload_data,
  output wire [3:0]    io_axi_r_payload_id,
  output wire [1:0]    io_axi_r_payload_resp,
  output wire          io_axi_r_payload_last,
  output wire [19:0]   io_apb_PADDR,
  output reg  [0:0]    io_apb_PSEL,
  output reg           io_apb_PENABLE,
  input  wire          io_apb_PREADY,
  output wire          io_apb_PWRITE,
  output wire [31:0]   io_apb_PWDATA,
  input  wire [31:0]   io_apb_PRDATA,
  input  wire          io_apb_PSLVERROR,
  input  wire          clk,
  input  wire          resetn
);
  localparam Axi4ToApb3BridgePhase_SETUP = 2'd0;
  localparam Axi4ToApb3BridgePhase_ACCESS_1 = 2'd1;
  localparam Axi4ToApb3BridgePhase_RESPONSE = 2'd2;

  reg        [1:0]    phase;
  reg        [31:0]   readedData;
  reg        [19:0]   apbADDR;
  reg        [3:0]    wid;
  reg        [3:0]    rid;
  reg                 write;
  reg                 read;
  wire                when_Axi4ToApb3_l137;
  wire                when_Axi4ToApb3_l144;
  `ifndef SYNTHESIS
  reg [63:0] phase_string;
  `endif


  `ifndef SYNTHESIS
  always @(*) begin
    case(phase)
      Axi4ToApb3BridgePhase_SETUP : phase_string = "SETUP   ";
      Axi4ToApb3BridgePhase_ACCESS_1 : phase_string = "ACCESS_1";
      Axi4ToApb3BridgePhase_RESPONSE : phase_string = "RESPONSE";
      default : phase_string = "????????";
    endcase
  end
  `endif

  always @(*) begin
    io_axi_aw_ready = 1'b0;
    case(phase)
      Axi4ToApb3BridgePhase_SETUP : begin
        if(!read) begin
          if(when_Axi4ToApb3_l137) begin
            io_axi_aw_ready = 1'b1;
          end
        end
      end
      Axi4ToApb3BridgePhase_ACCESS_1 : begin
        if(io_apb_PREADY) begin
          if(write) begin
            io_axi_aw_ready = 1'b1;
          end else begin
            io_axi_aw_ready = 1'b0;
          end
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_axi_ar_ready = 1'b0;
    case(phase)
      Axi4ToApb3BridgePhase_SETUP : begin
      end
      Axi4ToApb3BridgePhase_ACCESS_1 : begin
        if(io_apb_PREADY) begin
          if(write) begin
            io_axi_ar_ready = 1'b0;
          end else begin
            io_axi_ar_ready = 1'b1;
          end
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_axi_w_ready = 1'b0;
    case(phase)
      Axi4ToApb3BridgePhase_SETUP : begin
        if(!read) begin
          if(when_Axi4ToApb3_l137) begin
            io_axi_w_ready = 1'b1;
          end
        end
      end
      Axi4ToApb3BridgePhase_ACCESS_1 : begin
        if(io_apb_PREADY) begin
          if(write) begin
            io_axi_w_ready = 1'b1;
          end else begin
            io_axi_w_ready = 1'b0;
          end
        end
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_axi_b_valid = 1'b0;
    case(phase)
      Axi4ToApb3BridgePhase_SETUP : begin
      end
      Axi4ToApb3BridgePhase_ACCESS_1 : begin
      end
      default : begin
        if(write) begin
          io_axi_b_valid = 1'b1;
        end
      end
    endcase
  end

  always @(*) begin
    io_axi_r_valid = 1'b0;
    case(phase)
      Axi4ToApb3BridgePhase_SETUP : begin
      end
      Axi4ToApb3BridgePhase_ACCESS_1 : begin
      end
      default : begin
        if(!write) begin
          io_axi_r_valid = 1'b1;
        end
      end
    endcase
  end

  always @(*) begin
    io_apb_PSEL[0] = 1'b0;
    case(phase)
      Axi4ToApb3BridgePhase_SETUP : begin
        if(read) begin
          if(io_axi_ar_valid) begin
            io_apb_PSEL[0] = 1'b1;
          end
        end else begin
          if(when_Axi4ToApb3_l137) begin
            io_apb_PSEL[0] = 1'b0;
          end
          if(when_Axi4ToApb3_l144) begin
            io_apb_PSEL[0] = 1'b1;
          end
        end
      end
      Axi4ToApb3BridgePhase_ACCESS_1 : begin
        io_apb_PSEL[0] = 1'b1;
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_apb_PENABLE = 1'b0;
    case(phase)
      Axi4ToApb3BridgePhase_SETUP : begin
      end
      Axi4ToApb3BridgePhase_ACCESS_1 : begin
        io_apb_PENABLE = 1'b1;
      end
      default : begin
      end
    endcase
  end

  assign when_Axi4ToApb3_l137 = (io_axi_w_payload_strb == 4'b0000);
  assign when_Axi4ToApb3_l144 = (io_axi_aw_valid && io_axi_w_valid);
  assign io_axi_r_payload_id = rid;
  assign io_axi_b_payload_id = wid;
  assign io_apb_PADDR = apbADDR;
  assign io_apb_PWDATA = io_axi_w_payload_data;
  assign io_apb_PWRITE = write;
  assign io_axi_r_payload_resp = {io_apb_PSLVERROR,1'b0};
  assign io_axi_b_payload_resp = {io_apb_PSLVERROR,1'b0};
  assign io_axi_r_payload_data = readedData;
  assign io_axi_r_payload_last = 1'b1;
  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      phase <= Axi4ToApb3BridgePhase_SETUP;
      readedData <= 32'h0;
      apbADDR <= 20'h0;
      write <= 1'b1;
      read <= 1'b0;
    end else begin
      case(phase)
        Axi4ToApb3BridgePhase_SETUP : begin
          if(read) begin
            if(io_axi_ar_valid) begin
              apbADDR <= io_axi_ar_payload_addr;
              phase <= Axi4ToApb3BridgePhase_ACCESS_1;
            end else begin
              phase <= Axi4ToApb3BridgePhase_SETUP;
              read <= 1'b0;
              write <= 1'b1;
            end
          end else begin
            if(when_Axi4ToApb3_l137) begin
              phase <= Axi4ToApb3BridgePhase_RESPONSE;
            end
            if(when_Axi4ToApb3_l144) begin
              apbADDR <= io_axi_aw_payload_addr;
              phase <= Axi4ToApb3BridgePhase_ACCESS_1;
            end else begin
              phase <= Axi4ToApb3BridgePhase_SETUP;
              read <= 1'b1;
              write <= 1'b0;
            end
          end
        end
        Axi4ToApb3BridgePhase_ACCESS_1 : begin
          if(io_apb_PREADY) begin
            phase <= Axi4ToApb3BridgePhase_RESPONSE;
            if(!write) begin
              readedData <= io_apb_PRDATA;
            end
          end else begin
            phase <= Axi4ToApb3BridgePhase_ACCESS_1;
          end
        end
        default : begin
          if(write) begin
            if(io_axi_b_ready) begin
              phase <= Axi4ToApb3BridgePhase_SETUP;
              read <= 1'b1;
              write <= 1'b0;
            end else begin
              phase <= phase;
            end
          end else begin
            if(io_axi_r_ready) begin
              phase <= Axi4ToApb3BridgePhase_SETUP;
              read <= 1'b0;
              write <= 1'b1;
            end else begin
              phase <= phase;
            end
          end
        end
      endcase
    end
  end

  always @(posedge clk) begin
    case(phase)
      Axi4ToApb3BridgePhase_SETUP : begin
        wid <= io_axi_aw_payload_id;
        rid <= io_axi_ar_payload_id;
      end
      Axi4ToApb3BridgePhase_ACCESS_1 : begin
      end
      default : begin
      end
    endcase
  end


endmodule

module InterruptCtrl (
  input  wire [2:0]    io_inputs,
  input  wire [2:0]    io_clears,
  input  wire [2:0]    io_masks,
  output wire [2:0]    io_pendings,
  input  wire          clk,
  input  wire          resetn
);

  reg        [2:0]    pendings;

  assign io_pendings = (pendings & io_masks);
  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      pendings <= 3'b000;
    end else begin
      pendings <= ((pendings & (~ io_clears)) | io_inputs);
    end
  end


endmodule

//Timer_2 replaced by Timer_1

module Timer_1 (
  input  wire          io_tick,
  input  wire          io_clear,
  input  wire [15:0]   io_limit,
  output wire          io_full,
  output wire [15:0]   io_value,
  input  wire          clk,
  input  wire          resetn
);

  wire       [15:0]   _zz_counter;
  wire       [0:0]    _zz_counter_1;
  reg        [15:0]   counter;
  wire                limitHit;
  reg                 inhibitFull;

  assign _zz_counter_1 = (! limitHit);
  assign _zz_counter = {15'd0, _zz_counter_1};
  assign limitHit = (counter == io_limit);
  assign io_full = ((limitHit && io_tick) && (! inhibitFull));
  assign io_value = counter;
  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      inhibitFull <= 1'b0;
    end else begin
      if(io_tick) begin
        inhibitFull <= limitHit;
      end
      if(io_clear) begin
        inhibitFull <= 1'b0;
      end
    end
  end

  always @(posedge clk) begin
    if(io_tick) begin
      counter <= (counter + _zz_counter);
    end
    if(io_clear) begin
      counter <= 16'h0;
    end
  end


endmodule

module Timer (
  input  wire          io_tick,
  input  wire          io_clear,
  input  wire [31:0]   io_limit,
  output wire          io_full,
  output wire [31:0]   io_value,
  input  wire          clk,
  input  wire          resetn
);

  wire       [31:0]   _zz_counter;
  wire       [0:0]    _zz_counter_1;
  reg        [31:0]   counter;
  wire                limitHit;
  reg                 inhibitFull;

  assign _zz_counter_1 = (! limitHit);
  assign _zz_counter = {31'd0, _zz_counter_1};
  assign limitHit = (counter == io_limit);
  assign io_full = ((limitHit && io_tick) && (! inhibitFull));
  assign io_value = counter;
  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      inhibitFull <= 1'b0;
    end else begin
      if(io_tick) begin
        inhibitFull <= limitHit;
      end
      if(io_clear) begin
        inhibitFull <= 1'b0;
      end
    end
  end

  always @(posedge clk) begin
    if(io_tick) begin
      counter <= (counter + _zz_counter);
    end
    if(io_clear) begin
      counter <= 32'h0;
    end
  end


endmodule

module Prescaler (
  input  wire          io_clear,
  input  wire [15:0]   io_limit,
  output wire          io_overflow,
  input  wire          clk,
  input  wire          resetn
);

  reg        [15:0]   counter;
  wire                when_Prescaler_l17;

  assign when_Prescaler_l17 = (io_clear || io_overflow);
  assign io_overflow = (counter == io_limit);
  always @(posedge clk) begin
    counter <= (counter + 16'h0001);
    if(when_Prescaler_l17) begin
      counter <= 16'h0;
    end
  end


endmodule

module StreamFifo_1 (
  input  wire          io_push_valid,
  output wire          io_push_ready,
  input  wire [7:0]    io_push_payload,
  output wire          io_pop_valid,
  input  wire          io_pop_ready,
  output wire [7:0]    io_pop_payload,
  input  wire          io_flush,
  output wire [5:0]    io_occupancy,
  output wire [5:0]    io_availability,
  input  wire          clk,
  input  wire          resetn
);

  reg        [7:0]    logic_ram_spinal_port1;
  reg                 _zz_1;
  wire                logic_ptr_doPush;
  wire                logic_ptr_doPop;
  wire                logic_ptr_full;
  wire                logic_ptr_empty;
  reg        [5:0]    logic_ptr_push;
  reg        [5:0]    logic_ptr_pop;
  wire       [5:0]    logic_ptr_occupancy;
  wire       [5:0]    logic_ptr_popOnIo;
  wire                when_Stream_l1248;
  reg                 logic_ptr_wentUp;
  wire                io_push_fire;
  wire                logic_push_onRam_write_valid;
  wire       [4:0]    logic_push_onRam_write_payload_address;
  wire       [7:0]    logic_push_onRam_write_payload_data;
  wire                logic_pop_addressGen_valid;
  reg                 logic_pop_addressGen_ready;
  wire       [4:0]    logic_pop_addressGen_payload;
  wire                logic_pop_addressGen_fire;
  wire                logic_pop_sync_readArbitation_valid;
  wire                logic_pop_sync_readArbitation_ready;
  wire       [4:0]    logic_pop_sync_readArbitation_payload;
  reg                 logic_pop_addressGen_rValid;
  reg        [4:0]    logic_pop_addressGen_rData;
  wire                when_Stream_l375;
  wire                logic_pop_sync_readPort_cmd_valid;
  wire       [4:0]    logic_pop_sync_readPort_cmd_payload;
  wire       [7:0]    logic_pop_sync_readPort_rsp;
  wire                logic_pop_sync_readArbitation_translated_valid;
  wire                logic_pop_sync_readArbitation_translated_ready;
  wire       [7:0]    logic_pop_sync_readArbitation_translated_payload;
  wire                logic_pop_sync_readArbitation_fire;
  reg        [5:0]    logic_pop_sync_popReg;
  reg [7:0] logic_ram [0:31];

  always @(posedge clk) begin
    if(_zz_1) begin
      logic_ram[logic_push_onRam_write_payload_address] <= logic_push_onRam_write_payload_data;
    end
  end

  always @(posedge clk) begin
    if(logic_pop_sync_readPort_cmd_valid) begin
      logic_ram_spinal_port1 <= logic_ram[logic_pop_sync_readPort_cmd_payload];
    end
  end

  always @(*) begin
    _zz_1 = 1'b0;
    if(logic_push_onRam_write_valid) begin
      _zz_1 = 1'b1;
    end
  end

  assign when_Stream_l1248 = (logic_ptr_doPush != logic_ptr_doPop);
  assign logic_ptr_full = (((logic_ptr_push ^ logic_ptr_popOnIo) ^ 6'h20) == 6'h0);
  assign logic_ptr_empty = (logic_ptr_push == logic_ptr_pop);
  assign logic_ptr_occupancy = (logic_ptr_push - logic_ptr_popOnIo);
  assign io_push_ready = (! logic_ptr_full);
  assign io_push_fire = (io_push_valid && io_push_ready);
  assign logic_ptr_doPush = io_push_fire;
  assign logic_push_onRam_write_valid = io_push_fire;
  assign logic_push_onRam_write_payload_address = logic_ptr_push[4:0];
  assign logic_push_onRam_write_payload_data = io_push_payload;
  assign logic_pop_addressGen_valid = (! logic_ptr_empty);
  assign logic_pop_addressGen_payload = logic_ptr_pop[4:0];
  assign logic_pop_addressGen_fire = (logic_pop_addressGen_valid && logic_pop_addressGen_ready);
  assign logic_ptr_doPop = logic_pop_addressGen_fire;
  always @(*) begin
    logic_pop_addressGen_ready = logic_pop_sync_readArbitation_ready;
    if(when_Stream_l375) begin
      logic_pop_addressGen_ready = 1'b1;
    end
  end

  assign when_Stream_l375 = (! logic_pop_sync_readArbitation_valid);
  assign logic_pop_sync_readArbitation_valid = logic_pop_addressGen_rValid;
  assign logic_pop_sync_readArbitation_payload = logic_pop_addressGen_rData;
  assign logic_pop_sync_readPort_rsp = logic_ram_spinal_port1;
  assign logic_pop_sync_readPort_cmd_valid = logic_pop_addressGen_fire;
  assign logic_pop_sync_readPort_cmd_payload = logic_pop_addressGen_payload;
  assign logic_pop_sync_readArbitation_translated_valid = logic_pop_sync_readArbitation_valid;
  assign logic_pop_sync_readArbitation_ready = logic_pop_sync_readArbitation_translated_ready;
  assign logic_pop_sync_readArbitation_translated_payload = logic_pop_sync_readPort_rsp;
  assign io_pop_valid = logic_pop_sync_readArbitation_translated_valid;
  assign logic_pop_sync_readArbitation_translated_ready = io_pop_ready;
  assign io_pop_payload = logic_pop_sync_readArbitation_translated_payload;
  assign logic_pop_sync_readArbitation_fire = (logic_pop_sync_readArbitation_valid && logic_pop_sync_readArbitation_ready);
  assign logic_ptr_popOnIo = logic_pop_sync_popReg;
  assign io_occupancy = logic_ptr_occupancy;
  assign io_availability = (6'h20 - logic_ptr_occupancy);
  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      logic_ptr_push <= 6'h0;
      logic_ptr_pop <= 6'h0;
      logic_ptr_wentUp <= 1'b0;
      logic_pop_addressGen_rValid <= 1'b0;
      logic_pop_sync_popReg <= 6'h0;
    end else begin
      if(when_Stream_l1248) begin
        logic_ptr_wentUp <= logic_ptr_doPush;
      end
      if(io_flush) begin
        logic_ptr_wentUp <= 1'b0;
      end
      if(logic_ptr_doPush) begin
        logic_ptr_push <= (logic_ptr_push + 6'h01);
      end
      if(logic_ptr_doPop) begin
        logic_ptr_pop <= (logic_ptr_pop + 6'h01);
      end
      if(io_flush) begin
        logic_ptr_push <= 6'h0;
        logic_ptr_pop <= 6'h0;
      end
      if(logic_pop_addressGen_ready) begin
        logic_pop_addressGen_rValid <= logic_pop_addressGen_valid;
      end
      if(io_flush) begin
        logic_pop_addressGen_rValid <= 1'b0;
      end
      if(logic_pop_sync_readArbitation_fire) begin
        logic_pop_sync_popReg <= logic_ptr_pop;
      end
      if(io_flush) begin
        logic_pop_sync_popReg <= 6'h0;
      end
    end
  end

  always @(posedge clk) begin
    if(logic_pop_addressGen_ready) begin
      logic_pop_addressGen_rData <= logic_pop_addressGen_payload;
    end
  end


endmodule

module StreamFifo (
  input  wire          io_push_valid,
  output wire          io_push_ready,
  input  wire [0:0]    io_push_payload_mode,
  input  wire [8:0]    io_push_payload_args,
  output wire          io_pop_valid,
  input  wire          io_pop_ready,
  output wire [0:0]    io_pop_payload_mode,
  output wire [8:0]    io_pop_payload_args,
  input  wire          io_flush,
  output wire [5:0]    io_occupancy,
  output wire [5:0]    io_availability,
  input  wire          clk,
  input  wire          resetn
);
  localparam SpiMasterCtrlCmdMode_DATA = 1'd0;
  localparam SpiMasterCtrlCmdMode_SS = 1'd1;

  reg        [9:0]    logic_ram_spinal_port1;
  wire       [9:0]    _zz_logic_ram_port;
  reg                 _zz_1;
  wire                logic_ptr_doPush;
  wire                logic_ptr_doPop;
  wire                logic_ptr_full;
  wire                logic_ptr_empty;
  reg        [5:0]    logic_ptr_push;
  reg        [5:0]    logic_ptr_pop;
  wire       [5:0]    logic_ptr_occupancy;
  wire       [5:0]    logic_ptr_popOnIo;
  wire                when_Stream_l1248;
  reg                 logic_ptr_wentUp;
  wire                io_push_fire;
  wire                logic_push_onRam_write_valid;
  wire       [4:0]    logic_push_onRam_write_payload_address;
  wire       [0:0]    logic_push_onRam_write_payload_data_mode;
  wire       [8:0]    logic_push_onRam_write_payload_data_args;
  wire                logic_pop_addressGen_valid;
  reg                 logic_pop_addressGen_ready;
  wire       [4:0]    logic_pop_addressGen_payload;
  wire                logic_pop_addressGen_fire;
  wire                logic_pop_sync_readArbitation_valid;
  wire                logic_pop_sync_readArbitation_ready;
  wire       [4:0]    logic_pop_sync_readArbitation_payload;
  reg                 logic_pop_addressGen_rValid;
  reg        [4:0]    logic_pop_addressGen_rData;
  wire                when_Stream_l375;
  wire                logic_pop_sync_readPort_cmd_valid;
  wire       [4:0]    logic_pop_sync_readPort_cmd_payload;
  wire       [0:0]    logic_pop_sync_readPort_rsp_mode;
  wire       [8:0]    logic_pop_sync_readPort_rsp_args;
  wire       [0:0]    _zz_logic_pop_sync_readPort_rsp_mode;
  wire       [9:0]    _zz_logic_pop_sync_readPort_rsp_args;
  wire       [0:0]    _zz_logic_pop_sync_readPort_rsp_mode_1;
  wire                logic_pop_sync_readArbitation_translated_valid;
  wire                logic_pop_sync_readArbitation_translated_ready;
  wire       [0:0]    logic_pop_sync_readArbitation_translated_payload_mode;
  wire       [8:0]    logic_pop_sync_readArbitation_translated_payload_args;
  wire                logic_pop_sync_readArbitation_fire;
  reg        [5:0]    logic_pop_sync_popReg;
  `ifndef SYNTHESIS
  reg [31:0] io_push_payload_mode_string;
  reg [31:0] io_pop_payload_mode_string;
  reg [31:0] logic_push_onRam_write_payload_data_mode_string;
  reg [31:0] logic_pop_sync_readPort_rsp_mode_string;
  reg [31:0] _zz_logic_pop_sync_readPort_rsp_mode_string;
  reg [31:0] _zz_logic_pop_sync_readPort_rsp_mode_1_string;
  reg [31:0] logic_pop_sync_readArbitation_translated_payload_mode_string;
  `endif

  reg [9:0] logic_ram [0:31];

  assign _zz_logic_ram_port = {logic_push_onRam_write_payload_data_args,logic_push_onRam_write_payload_data_mode};
  always @(posedge clk) begin
    if(_zz_1) begin
      logic_ram[logic_push_onRam_write_payload_address] <= _zz_logic_ram_port;
    end
  end

  always @(posedge clk) begin
    if(logic_pop_sync_readPort_cmd_valid) begin
      logic_ram_spinal_port1 <= logic_ram[logic_pop_sync_readPort_cmd_payload];
    end
  end

  `ifndef SYNTHESIS
  always @(*) begin
    case(io_push_payload_mode)
      SpiMasterCtrlCmdMode_DATA : io_push_payload_mode_string = "DATA";
      SpiMasterCtrlCmdMode_SS : io_push_payload_mode_string = "SS  ";
      default : io_push_payload_mode_string = "????";
    endcase
  end
  always @(*) begin
    case(io_pop_payload_mode)
      SpiMasterCtrlCmdMode_DATA : io_pop_payload_mode_string = "DATA";
      SpiMasterCtrlCmdMode_SS : io_pop_payload_mode_string = "SS  ";
      default : io_pop_payload_mode_string = "????";
    endcase
  end
  always @(*) begin
    case(logic_push_onRam_write_payload_data_mode)
      SpiMasterCtrlCmdMode_DATA : logic_push_onRam_write_payload_data_mode_string = "DATA";
      SpiMasterCtrlCmdMode_SS : logic_push_onRam_write_payload_data_mode_string = "SS  ";
      default : logic_push_onRam_write_payload_data_mode_string = "????";
    endcase
  end
  always @(*) begin
    case(logic_pop_sync_readPort_rsp_mode)
      SpiMasterCtrlCmdMode_DATA : logic_pop_sync_readPort_rsp_mode_string = "DATA";
      SpiMasterCtrlCmdMode_SS : logic_pop_sync_readPort_rsp_mode_string = "SS  ";
      default : logic_pop_sync_readPort_rsp_mode_string = "????";
    endcase
  end
  always @(*) begin
    case(_zz_logic_pop_sync_readPort_rsp_mode)
      SpiMasterCtrlCmdMode_DATA : _zz_logic_pop_sync_readPort_rsp_mode_string = "DATA";
      SpiMasterCtrlCmdMode_SS : _zz_logic_pop_sync_readPort_rsp_mode_string = "SS  ";
      default : _zz_logic_pop_sync_readPort_rsp_mode_string = "????";
    endcase
  end
  always @(*) begin
    case(_zz_logic_pop_sync_readPort_rsp_mode_1)
      SpiMasterCtrlCmdMode_DATA : _zz_logic_pop_sync_readPort_rsp_mode_1_string = "DATA";
      SpiMasterCtrlCmdMode_SS : _zz_logic_pop_sync_readPort_rsp_mode_1_string = "SS  ";
      default : _zz_logic_pop_sync_readPort_rsp_mode_1_string = "????";
    endcase
  end
  always @(*) begin
    case(logic_pop_sync_readArbitation_translated_payload_mode)
      SpiMasterCtrlCmdMode_DATA : logic_pop_sync_readArbitation_translated_payload_mode_string = "DATA";
      SpiMasterCtrlCmdMode_SS : logic_pop_sync_readArbitation_translated_payload_mode_string = "SS  ";
      default : logic_pop_sync_readArbitation_translated_payload_mode_string = "????";
    endcase
  end
  `endif

  always @(*) begin
    _zz_1 = 1'b0;
    if(logic_push_onRam_write_valid) begin
      _zz_1 = 1'b1;
    end
  end

  assign when_Stream_l1248 = (logic_ptr_doPush != logic_ptr_doPop);
  assign logic_ptr_full = (((logic_ptr_push ^ logic_ptr_popOnIo) ^ 6'h20) == 6'h0);
  assign logic_ptr_empty = (logic_ptr_push == logic_ptr_pop);
  assign logic_ptr_occupancy = (logic_ptr_push - logic_ptr_popOnIo);
  assign io_push_ready = (! logic_ptr_full);
  assign io_push_fire = (io_push_valid && io_push_ready);
  assign logic_ptr_doPush = io_push_fire;
  assign logic_push_onRam_write_valid = io_push_fire;
  assign logic_push_onRam_write_payload_address = logic_ptr_push[4:0];
  assign logic_push_onRam_write_payload_data_mode = io_push_payload_mode;
  assign logic_push_onRam_write_payload_data_args = io_push_payload_args;
  assign logic_pop_addressGen_valid = (! logic_ptr_empty);
  assign logic_pop_addressGen_payload = logic_ptr_pop[4:0];
  assign logic_pop_addressGen_fire = (logic_pop_addressGen_valid && logic_pop_addressGen_ready);
  assign logic_ptr_doPop = logic_pop_addressGen_fire;
  always @(*) begin
    logic_pop_addressGen_ready = logic_pop_sync_readArbitation_ready;
    if(when_Stream_l375) begin
      logic_pop_addressGen_ready = 1'b1;
    end
  end

  assign when_Stream_l375 = (! logic_pop_sync_readArbitation_valid);
  assign logic_pop_sync_readArbitation_valid = logic_pop_addressGen_rValid;
  assign logic_pop_sync_readArbitation_payload = logic_pop_addressGen_rData;
  assign _zz_logic_pop_sync_readPort_rsp_args = logic_ram_spinal_port1;
  assign _zz_logic_pop_sync_readPort_rsp_mode_1 = _zz_logic_pop_sync_readPort_rsp_args[0 : 0];
  assign _zz_logic_pop_sync_readPort_rsp_mode = _zz_logic_pop_sync_readPort_rsp_mode_1;
  assign logic_pop_sync_readPort_rsp_mode = _zz_logic_pop_sync_readPort_rsp_mode;
  assign logic_pop_sync_readPort_rsp_args = _zz_logic_pop_sync_readPort_rsp_args[9 : 1];
  assign logic_pop_sync_readPort_cmd_valid = logic_pop_addressGen_fire;
  assign logic_pop_sync_readPort_cmd_payload = logic_pop_addressGen_payload;
  assign logic_pop_sync_readArbitation_translated_valid = logic_pop_sync_readArbitation_valid;
  assign logic_pop_sync_readArbitation_ready = logic_pop_sync_readArbitation_translated_ready;
  assign logic_pop_sync_readArbitation_translated_payload_mode = logic_pop_sync_readPort_rsp_mode;
  assign logic_pop_sync_readArbitation_translated_payload_args = logic_pop_sync_readPort_rsp_args;
  assign io_pop_valid = logic_pop_sync_readArbitation_translated_valid;
  assign logic_pop_sync_readArbitation_translated_ready = io_pop_ready;
  assign io_pop_payload_mode = logic_pop_sync_readArbitation_translated_payload_mode;
  assign io_pop_payload_args = logic_pop_sync_readArbitation_translated_payload_args;
  assign logic_pop_sync_readArbitation_fire = (logic_pop_sync_readArbitation_valid && logic_pop_sync_readArbitation_ready);
  assign logic_ptr_popOnIo = logic_pop_sync_popReg;
  assign io_occupancy = logic_ptr_occupancy;
  assign io_availability = (6'h20 - logic_ptr_occupancy);
  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      logic_ptr_push <= 6'h0;
      logic_ptr_pop <= 6'h0;
      logic_ptr_wentUp <= 1'b0;
      logic_pop_addressGen_rValid <= 1'b0;
      logic_pop_sync_popReg <= 6'h0;
    end else begin
      if(when_Stream_l1248) begin
        logic_ptr_wentUp <= logic_ptr_doPush;
      end
      if(io_flush) begin
        logic_ptr_wentUp <= 1'b0;
      end
      if(logic_ptr_doPush) begin
        logic_ptr_push <= (logic_ptr_push + 6'h01);
      end
      if(logic_ptr_doPop) begin
        logic_ptr_pop <= (logic_ptr_pop + 6'h01);
      end
      if(io_flush) begin
        logic_ptr_push <= 6'h0;
        logic_ptr_pop <= 6'h0;
      end
      if(logic_pop_addressGen_ready) begin
        logic_pop_addressGen_rValid <= logic_pop_addressGen_valid;
      end
      if(io_flush) begin
        logic_pop_addressGen_rValid <= 1'b0;
      end
      if(logic_pop_sync_readArbitation_fire) begin
        logic_pop_sync_popReg <= logic_ptr_pop;
      end
      if(io_flush) begin
        logic_pop_sync_popReg <= 6'h0;
      end
    end
  end

  always @(posedge clk) begin
    if(logic_pop_addressGen_ready) begin
      logic_pop_addressGen_rData <= logic_pop_addressGen_payload;
    end
  end


endmodule

module SpiMasterCtrl (
  input  wire          io_config_kind_cpol,
  input  wire          io_config_kind_cpha,
  input  wire [31:0]   io_config_sclkToggle,
  input  wire [0:0]    io_config_ss_activeHigh,
  input  wire [31:0]   io_config_ss_setup,
  input  wire [31:0]   io_config_ss_hold,
  input  wire [31:0]   io_config_ss_disable,
  input  wire          io_cmd_valid,
  output reg           io_cmd_ready,
  input  wire [0:0]    io_cmd_payload_mode,
  input  wire [8:0]    io_cmd_payload_args,
  output wire          io_rsp_valid,
  output wire [7:0]    io_rsp_payload,
  output wire [0:0]    io_spi_ss,
  output wire          io_spi_sclk,
  output wire          io_spi_mosi,
  input  wire          io_spi_miso,
  input  wire          clk,
  input  wire          resetn
);
  localparam SpiMasterCtrlCmdMode_DATA = 1'd0;
  localparam SpiMasterCtrlCmdMode_SS = 1'd1;

  wire       [3:0]    _zz_fsm_counter_valueNext;
  wire       [0:0]    _zz_fsm_counter_valueNext_1;
  wire       [8:0]    _zz_fsm_buffer;
  wire                _zz_when;
  wire       [7:0]    _zz__zz_io_spi_mosi;
  wire       [2:0]    _zz__zz_io_spi_mosi_1;
  wire       [2:0]    _zz__zz_io_spi_mosi_2;
  reg        [31:0]   timer_counter;
  reg                 timer_reset;
  wire                timer_ss_setupHit;
  wire                timer_ss_holdHit;
  wire                timer_ss_disableHit;
  wire                timer_sclkToggleHit;
  reg                 fsm_counter_willIncrement;
  wire                fsm_counter_willClear;
  reg        [3:0]    fsm_counter_valueNext;
  reg        [3:0]    fsm_counter_value;
  wire                fsm_counter_willOverflowIfInc;
  wire                fsm_counter_willOverflow;
  reg        [7:0]    fsm_buffer;
  reg        [0:0]    fsm_ss;
  wire                when_SpiMasterCtrl_l194;
  wire                when_SpiMasterCtrl_l199;
  wire                when_SpiMasterCtrl_l211;
  wire                io_cmd_fire;
  reg                 _zz_io_rsp_valid;
  wire                when_SpiMasterCtrl_l232;
  reg                 _zz_io_spi_sclk;
  reg                 _zz_io_spi_mosi;
  `ifndef SYNTHESIS
  reg [31:0] io_cmd_payload_mode_string;
  `endif


  assign _zz_when = io_cmd_payload_args[0];
  assign _zz_fsm_counter_valueNext_1 = fsm_counter_willIncrement;
  assign _zz_fsm_counter_valueNext = {3'd0, _zz_fsm_counter_valueNext_1};
  assign _zz_fsm_buffer = {fsm_buffer,io_spi_miso};
  assign _zz__zz_io_spi_mosi = io_cmd_payload_args[7 : 0];
  assign _zz__zz_io_spi_mosi_1 = (3'b111 - _zz__zz_io_spi_mosi_2);
  assign _zz__zz_io_spi_mosi_2 = (fsm_counter_value >>> 1'd1);
  `ifndef SYNTHESIS
  always @(*) begin
    case(io_cmd_payload_mode)
      SpiMasterCtrlCmdMode_DATA : io_cmd_payload_mode_string = "DATA";
      SpiMasterCtrlCmdMode_SS : io_cmd_payload_mode_string = "SS  ";
      default : io_cmd_payload_mode_string = "????";
    endcase
  end
  `endif

  always @(*) begin
    timer_reset = 1'b0;
    if(io_cmd_valid) begin
      if(when_SpiMasterCtrl_l194) begin
        if(timer_sclkToggleHit) begin
          timer_reset = 1'b1;
        end
      end else begin
        if(!_zz_when) begin
          if(when_SpiMasterCtrl_l211) begin
            if(timer_ss_holdHit) begin
              timer_reset = 1'b1;
            end
          end
        end
      end
    end
    if(when_SpiMasterCtrl_l232) begin
      timer_reset = 1'b1;
    end
  end

  assign timer_ss_setupHit = (timer_counter == io_config_ss_setup);
  assign timer_ss_holdHit = (timer_counter == io_config_ss_hold);
  assign timer_ss_disableHit = (timer_counter == io_config_ss_disable);
  assign timer_sclkToggleHit = (timer_counter == io_config_sclkToggle);
  always @(*) begin
    fsm_counter_willIncrement = 1'b0;
    if(io_cmd_valid) begin
      if(when_SpiMasterCtrl_l194) begin
        if(timer_sclkToggleHit) begin
          fsm_counter_willIncrement = 1'b1;
        end
      end else begin
        if(!_zz_when) begin
          if(when_SpiMasterCtrl_l211) begin
            if(timer_ss_holdHit) begin
              fsm_counter_willIncrement = 1'b1;
            end
          end
        end
      end
    end
  end

  assign fsm_counter_willClear = 1'b0;
  assign fsm_counter_willOverflowIfInc = (fsm_counter_value == 4'b1111);
  assign fsm_counter_willOverflow = (fsm_counter_willOverflowIfInc && fsm_counter_willIncrement);
  always @(*) begin
    fsm_counter_valueNext = (fsm_counter_value + _zz_fsm_counter_valueNext);
    if(fsm_counter_willClear) begin
      fsm_counter_valueNext = 4'b0000;
    end
  end

  always @(*) begin
    io_cmd_ready = 1'b0;
    if(io_cmd_valid) begin
      if(when_SpiMasterCtrl_l194) begin
        if(timer_sclkToggleHit) begin
          io_cmd_ready = fsm_counter_willOverflowIfInc;
        end
      end else begin
        if(_zz_when) begin
          if(timer_ss_setupHit) begin
            io_cmd_ready = 1'b1;
          end
        end else begin
          if(!when_SpiMasterCtrl_l211) begin
            if(timer_ss_disableHit) begin
              io_cmd_ready = 1'b1;
            end
          end
        end
      end
    end
  end

  assign when_SpiMasterCtrl_l194 = (io_cmd_payload_mode == SpiMasterCtrlCmdMode_DATA);
  assign when_SpiMasterCtrl_l199 = fsm_counter_value[0];
  assign when_SpiMasterCtrl_l211 = (! fsm_counter_value[0]);
  assign io_cmd_fire = (io_cmd_valid && io_cmd_ready);
  assign io_rsp_valid = _zz_io_rsp_valid;
  assign io_rsp_payload = fsm_buffer;
  assign when_SpiMasterCtrl_l232 = ((! io_cmd_valid) || io_cmd_ready);
  assign io_spi_ss = (fsm_ss ^ io_config_ss_activeHigh);
  assign io_spi_sclk = _zz_io_spi_sclk;
  assign io_spi_mosi = _zz_io_spi_mosi;
  always @(posedge clk) begin
    timer_counter <= (timer_counter + 32'h00000001);
    if(timer_reset) begin
      timer_counter <= 32'h0;
    end
    if(io_cmd_valid) begin
      if(when_SpiMasterCtrl_l194) begin
        if(timer_sclkToggleHit) begin
          if(when_SpiMasterCtrl_l199) begin
            fsm_buffer <= _zz_fsm_buffer[7:0];
          end
        end
      end
    end
    _zz_io_spi_sclk <= (((io_cmd_valid && (io_cmd_payload_mode == SpiMasterCtrlCmdMode_DATA)) && (fsm_counter_value[0] ^ io_config_kind_cpha)) ^ io_config_kind_cpol);
    _zz_io_spi_mosi <= _zz__zz_io_spi_mosi[_zz__zz_io_spi_mosi_1];
  end

  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      fsm_counter_value <= 4'b0000;
      fsm_ss <= 1'b1;
      _zz_io_rsp_valid <= 1'b0;
    end else begin
      fsm_counter_value <= fsm_counter_valueNext;
      if(io_cmd_valid) begin
        if(!when_SpiMasterCtrl_l194) begin
          if(_zz_when) begin
            fsm_ss[0] <= 1'b0;
          end else begin
            if(!when_SpiMasterCtrl_l211) begin
              fsm_ss[0] <= 1'b1;
            end
          end
        end
      end
      _zz_io_rsp_valid <= ((io_cmd_fire && (io_cmd_payload_mode == SpiMasterCtrlCmdMode_DATA)) && io_cmd_payload_args[8]);
      if(when_SpiMasterCtrl_l232) begin
        fsm_counter_value <= 4'b0000;
      end
    end
  end


endmodule

module I2cSlave (
  output wire          io_i2c_sda_write,
  input  wire          io_i2c_sda_read,
  output wire          io_i2c_scl_write,
  input  wire          io_i2c_scl_read,
  input  wire [9:0]    io_config_samplingClockDivider,
  input  wire [19:0]   io_config_timeout,
  input  wire [5:0]    io_config_tsuData,
  input  wire          io_config_timeoutClear,
  output reg  [2:0]    io_bus_cmd_kind,
  output wire          io_bus_cmd_data,
  input  wire          io_bus_rsp_valid,
  input  wire          io_bus_rsp_enable,
  input  wire          io_bus_rsp_data,
  output wire          io_timeout,
  output wire          io_internals_inFrame,
  output wire          io_internals_sdaRead,
  output wire          io_internals_sclRead,
  input  wire          clk,
  input  wire          resetn
);
  localparam I2cSlaveCmdMode_NONE = 3'd0;
  localparam I2cSlaveCmdMode_START = 3'd1;
  localparam I2cSlaveCmdMode_RESTART = 3'd2;
  localparam I2cSlaveCmdMode_STOP = 3'd3;
  localparam I2cSlaveCmdMode_DROP = 3'd4;
  localparam I2cSlaveCmdMode_DRIVE = 3'd5;
  localparam I2cSlaveCmdMode_READ = 3'd6;

  wire                io_i2c_scl_read_buffercc_io_dataOut;
  wire                io_i2c_sda_read_buffercc_io_dataOut;
  reg        [9:0]    filter_timer_counter;
  wire                filter_timer_tick;
  wire                filter_sampler_sclSync;
  wire                filter_sampler_sdaSync;
  wire                filter_sampler_sclSamples_0;
  wire                filter_sampler_sclSamples_1;
  wire                filter_sampler_sclSamples_2;
  wire                _zz_filter_sampler_sclSamples_0;
  reg                 _zz_filter_sampler_sclSamples_1;
  reg                 _zz_filter_sampler_sclSamples_2;
  wire                filter_sampler_sdaSamples_0;
  wire                filter_sampler_sdaSamples_1;
  wire                filter_sampler_sdaSamples_2;
  wire                _zz_filter_sampler_sdaSamples_0;
  reg                 _zz_filter_sampler_sdaSamples_1;
  reg                 _zz_filter_sampler_sdaSamples_2;
  reg                 filter_sda;
  reg                 filter_scl;
  wire                when_Misc_l82;
  wire                when_Misc_l85;
  wire                sclEdge_rise;
  wire                sclEdge_fall;
  wire                sclEdge_toggle;
  reg                 filter_scl_regNext;
  wire                sdaEdge_rise;
  wire                sdaEdge_fall;
  wire                sdaEdge_toggle;
  reg                 filter_sda_regNext;
  wire                detector_start;
  wire                detector_stop;
  reg        [5:0]    tsuData_counter;
  wire                tsuData_done;
  reg                 tsuData_reset;
  wire                when_I2CSlave_l191;
  reg                 ctrl_inFrame;
  reg                 ctrl_inFrameData;
  reg                 ctrl_sdaWrite;
  reg                 ctrl_sclWrite;
  wire                ctrl_rspBufferIn_valid;
  reg                 ctrl_rspBufferIn_ready;
  wire                ctrl_rspBufferIn_payload_enable;
  wire                ctrl_rspBufferIn_payload_data;
  wire                ctrl_rspBuffer_valid;
  reg                 ctrl_rspBuffer_ready;
  wire                ctrl_rspBuffer_payload_enable;
  wire                ctrl_rspBuffer_payload_data;
  reg                 ctrl_rspBufferIn_rValid;
  reg                 ctrl_rspBufferIn_rData_enable;
  reg                 ctrl_rspBufferIn_rData_data;
  wire                when_Stream_l375;
  wire                ctrl_rspAhead_valid;
  wire                ctrl_rspAhead_payload_enable;
  wire                ctrl_rspAhead_payload_data;
  wire                when_I2CSlave_l241;
  wire                when_I2CSlave_l245;
  wire                when_I2CSlave_l251;
  wire       [2:0]    _zz_io_bus_cmd_kind;
  reg                 timeout_enabled;
  reg        [19:0]   timeout_counter;
  wire                timeout_tick;
  wire                when_I2CSlave_l270;
  wire                when_I2CSlave_l276;
  wire       [2:0]    _zz_io_bus_cmd_kind_1;
  `ifndef SYNTHESIS
  reg [55:0] io_bus_cmd_kind_string;
  reg [55:0] _zz_io_bus_cmd_kind_string;
  reg [55:0] _zz_io_bus_cmd_kind_1_string;
  `endif


  (* keep_hierarchy = "TRUE" *) BufferCC io_i2c_scl_read_buffercc (
    .io_dataIn  (io_i2c_scl_read                    ), //i
    .io_dataOut (io_i2c_scl_read_buffercc_io_dataOut), //o
    .clk        (clk                                ), //i
    .resetn     (resetn                             )  //i
  );
  (* keep_hierarchy = "TRUE" *) BufferCC io_i2c_sda_read_buffercc (
    .io_dataIn  (io_i2c_sda_read                    ), //i
    .io_dataOut (io_i2c_sda_read_buffercc_io_dataOut), //o
    .clk        (clk                                ), //i
    .resetn     (resetn                             )  //i
  );
  `ifndef SYNTHESIS
  always @(*) begin
    case(io_bus_cmd_kind)
      I2cSlaveCmdMode_NONE : io_bus_cmd_kind_string = "NONE   ";
      I2cSlaveCmdMode_START : io_bus_cmd_kind_string = "START  ";
      I2cSlaveCmdMode_RESTART : io_bus_cmd_kind_string = "RESTART";
      I2cSlaveCmdMode_STOP : io_bus_cmd_kind_string = "STOP   ";
      I2cSlaveCmdMode_DROP : io_bus_cmd_kind_string = "DROP   ";
      I2cSlaveCmdMode_DRIVE : io_bus_cmd_kind_string = "DRIVE  ";
      I2cSlaveCmdMode_READ : io_bus_cmd_kind_string = "READ   ";
      default : io_bus_cmd_kind_string = "???????";
    endcase
  end
  always @(*) begin
    case(_zz_io_bus_cmd_kind)
      I2cSlaveCmdMode_NONE : _zz_io_bus_cmd_kind_string = "NONE   ";
      I2cSlaveCmdMode_START : _zz_io_bus_cmd_kind_string = "START  ";
      I2cSlaveCmdMode_RESTART : _zz_io_bus_cmd_kind_string = "RESTART";
      I2cSlaveCmdMode_STOP : _zz_io_bus_cmd_kind_string = "STOP   ";
      I2cSlaveCmdMode_DROP : _zz_io_bus_cmd_kind_string = "DROP   ";
      I2cSlaveCmdMode_DRIVE : _zz_io_bus_cmd_kind_string = "DRIVE  ";
      I2cSlaveCmdMode_READ : _zz_io_bus_cmd_kind_string = "READ   ";
      default : _zz_io_bus_cmd_kind_string = "???????";
    endcase
  end
  always @(*) begin
    case(_zz_io_bus_cmd_kind_1)
      I2cSlaveCmdMode_NONE : _zz_io_bus_cmd_kind_1_string = "NONE   ";
      I2cSlaveCmdMode_START : _zz_io_bus_cmd_kind_1_string = "START  ";
      I2cSlaveCmdMode_RESTART : _zz_io_bus_cmd_kind_1_string = "RESTART";
      I2cSlaveCmdMode_STOP : _zz_io_bus_cmd_kind_1_string = "STOP   ";
      I2cSlaveCmdMode_DROP : _zz_io_bus_cmd_kind_1_string = "DROP   ";
      I2cSlaveCmdMode_DRIVE : _zz_io_bus_cmd_kind_1_string = "DRIVE  ";
      I2cSlaveCmdMode_READ : _zz_io_bus_cmd_kind_1_string = "READ   ";
      default : _zz_io_bus_cmd_kind_1_string = "???????";
    endcase
  end
  `endif

  assign filter_timer_tick = (filter_timer_counter == 10'h0);
  assign filter_sampler_sclSync = io_i2c_scl_read_buffercc_io_dataOut;
  assign filter_sampler_sdaSync = io_i2c_sda_read_buffercc_io_dataOut;
  assign _zz_filter_sampler_sclSamples_0 = filter_sampler_sclSync;
  assign filter_sampler_sclSamples_0 = _zz_filter_sampler_sclSamples_0;
  assign filter_sampler_sclSamples_1 = _zz_filter_sampler_sclSamples_1;
  assign filter_sampler_sclSamples_2 = _zz_filter_sampler_sclSamples_2;
  assign _zz_filter_sampler_sdaSamples_0 = filter_sampler_sdaSync;
  assign filter_sampler_sdaSamples_0 = _zz_filter_sampler_sdaSamples_0;
  assign filter_sampler_sdaSamples_1 = _zz_filter_sampler_sdaSamples_1;
  assign filter_sampler_sdaSamples_2 = _zz_filter_sampler_sdaSamples_2;
  assign when_Misc_l82 = (&{(filter_sampler_sdaSamples_2 != filter_sda),{(filter_sampler_sdaSamples_1 != filter_sda),(filter_sampler_sdaSamples_0 != filter_sda)}});
  assign when_Misc_l85 = (&{(filter_sampler_sclSamples_2 != filter_scl),{(filter_sampler_sclSamples_1 != filter_scl),(filter_sampler_sclSamples_0 != filter_scl)}});
  assign sclEdge_rise = ((! filter_scl_regNext) && filter_scl);
  assign sclEdge_fall = (filter_scl_regNext && (! filter_scl));
  assign sclEdge_toggle = (filter_scl_regNext != filter_scl);
  assign sdaEdge_rise = ((! filter_sda_regNext) && filter_sda);
  assign sdaEdge_fall = (filter_sda_regNext && (! filter_sda));
  assign sdaEdge_toggle = (filter_sda_regNext != filter_sda);
  assign detector_start = (filter_scl && sdaEdge_fall);
  assign detector_stop = (filter_scl && sdaEdge_rise);
  assign tsuData_done = (tsuData_counter == 6'h0);
  always @(*) begin
    tsuData_reset = 1'b0;
    if(ctrl_inFrameData) begin
      tsuData_reset = (! ctrl_rspAhead_valid);
    end
  end

  assign when_I2CSlave_l191 = (! tsuData_done);
  always @(*) begin
    ctrl_sdaWrite = 1'b1;
    if(ctrl_inFrameData) begin
      if(when_I2CSlave_l251) begin
        ctrl_sdaWrite = ctrl_rspAhead_payload_data;
      end
    end
  end

  always @(*) begin
    ctrl_sclWrite = 1'b1;
    if(ctrl_inFrameData) begin
      if(when_I2CSlave_l245) begin
        ctrl_sclWrite = 1'b0;
      end
    end
  end

  always @(*) begin
    ctrl_rspBufferIn_ready = ctrl_rspBuffer_ready;
    if(when_Stream_l375) begin
      ctrl_rspBufferIn_ready = 1'b1;
    end
  end

  assign when_Stream_l375 = (! ctrl_rspBuffer_valid);
  assign ctrl_rspBuffer_valid = ctrl_rspBufferIn_rValid;
  assign ctrl_rspBuffer_payload_enable = ctrl_rspBufferIn_rData_enable;
  assign ctrl_rspBuffer_payload_data = ctrl_rspBufferIn_rData_data;
  assign ctrl_rspAhead_valid = (ctrl_rspBuffer_valid ? ctrl_rspBuffer_valid : ctrl_rspBufferIn_valid);
  assign ctrl_rspAhead_payload_enable = (ctrl_rspBuffer_valid ? ctrl_rspBuffer_payload_enable : ctrl_rspBufferIn_payload_enable);
  assign ctrl_rspAhead_payload_data = (ctrl_rspBuffer_valid ? ctrl_rspBuffer_payload_data : ctrl_rspBufferIn_payload_data);
  assign ctrl_rspBufferIn_valid = io_bus_rsp_valid;
  assign ctrl_rspBufferIn_payload_enable = io_bus_rsp_enable;
  assign ctrl_rspBufferIn_payload_data = io_bus_rsp_data;
  always @(*) begin
    ctrl_rspBuffer_ready = 1'b0;
    if(ctrl_inFrame) begin
      if(sclEdge_fall) begin
        ctrl_rspBuffer_ready = 1'b1;
      end
    end
  end

  always @(*) begin
    io_bus_cmd_kind = I2cSlaveCmdMode_NONE;
    if(ctrl_inFrame) begin
      if(sclEdge_rise) begin
        io_bus_cmd_kind = I2cSlaveCmdMode_READ;
      end
    end
    if(ctrl_inFrameData) begin
      if(when_I2CSlave_l241) begin
        io_bus_cmd_kind = I2cSlaveCmdMode_DRIVE;
      end
    end
    if(detector_start) begin
      io_bus_cmd_kind = _zz_io_bus_cmd_kind;
    end
    if(when_I2CSlave_l276) begin
      if(ctrl_inFrame) begin
        io_bus_cmd_kind = _zz_io_bus_cmd_kind_1;
      end
    end
  end

  assign io_bus_cmd_data = filter_sda;
  assign when_I2CSlave_l241 = ((! ctrl_rspBuffer_valid) || ctrl_rspBuffer_ready);
  assign when_I2CSlave_l245 = ((! ctrl_rspAhead_valid) || (ctrl_rspAhead_payload_enable && (! tsuData_done)));
  assign when_I2CSlave_l251 = (ctrl_rspAhead_valid && ctrl_rspAhead_payload_enable);
  assign _zz_io_bus_cmd_kind = (ctrl_inFrame ? I2cSlaveCmdMode_RESTART : I2cSlaveCmdMode_START);
  assign timeout_tick = (timeout_enabled && (timeout_counter == 20'h0));
  assign when_I2CSlave_l270 = (((timeout_tick || sclEdge_toggle) || (((! ctrl_inFrame) && filter_scl) && filter_sda)) || io_config_timeoutClear);
  assign io_timeout = timeout_tick;
  assign when_I2CSlave_l276 = (detector_stop || timeout_tick);
  assign _zz_io_bus_cmd_kind_1 = (timeout_tick ? I2cSlaveCmdMode_DROP : I2cSlaveCmdMode_STOP);
  assign io_internals_inFrame = ctrl_inFrame;
  assign io_internals_sdaRead = filter_sda;
  assign io_internals_sclRead = filter_scl;
  assign io_i2c_scl_write = ctrl_sclWrite;
  assign io_i2c_sda_write = ctrl_sdaWrite;
  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      filter_timer_counter <= 10'h0;
      _zz_filter_sampler_sclSamples_1 <= 1'b1;
      _zz_filter_sampler_sclSamples_2 <= 1'b1;
      _zz_filter_sampler_sdaSamples_1 <= 1'b1;
      _zz_filter_sampler_sdaSamples_2 <= 1'b1;
      filter_sda <= 1'b1;
      filter_scl <= 1'b1;
      filter_scl_regNext <= 1'b1;
      filter_sda_regNext <= 1'b1;
      tsuData_counter <= 6'h0;
      ctrl_inFrame <= 1'b0;
      ctrl_inFrameData <= 1'b0;
      ctrl_rspBufferIn_rValid <= 1'b0;
      timeout_counter <= 20'h0;
    end else begin
      filter_timer_counter <= (filter_timer_counter - 10'h001);
      if(filter_timer_tick) begin
        filter_timer_counter <= io_config_samplingClockDivider;
      end
      if(filter_timer_tick) begin
        _zz_filter_sampler_sclSamples_1 <= _zz_filter_sampler_sclSamples_0;
      end
      if(filter_timer_tick) begin
        _zz_filter_sampler_sclSamples_2 <= _zz_filter_sampler_sclSamples_1;
      end
      if(filter_timer_tick) begin
        _zz_filter_sampler_sdaSamples_1 <= _zz_filter_sampler_sdaSamples_0;
      end
      if(filter_timer_tick) begin
        _zz_filter_sampler_sdaSamples_2 <= _zz_filter_sampler_sdaSamples_1;
      end
      if(filter_timer_tick) begin
        if(when_Misc_l82) begin
          filter_sda <= filter_sampler_sdaSamples_2;
        end
        if(when_Misc_l85) begin
          filter_scl <= filter_sampler_sclSamples_2;
        end
      end
      filter_scl_regNext <= filter_scl;
      filter_sda_regNext <= filter_sda;
      if(when_I2CSlave_l191) begin
        tsuData_counter <= (tsuData_counter - 6'h01);
      end
      if(tsuData_reset) begin
        tsuData_counter <= io_config_tsuData;
      end
      if(ctrl_rspBufferIn_ready) begin
        ctrl_rspBufferIn_rValid <= ctrl_rspBufferIn_valid;
      end
      if(ctrl_inFrame) begin
        if(sclEdge_fall) begin
          ctrl_inFrameData <= 1'b1;
        end
      end
      if(detector_start) begin
        ctrl_inFrame <= 1'b1;
        ctrl_inFrameData <= 1'b0;
      end
      timeout_counter <= (timeout_counter - 20'h00001);
      if(when_I2CSlave_l270) begin
        timeout_counter <= io_config_timeout;
      end
      if(when_I2CSlave_l276) begin
        ctrl_inFrame <= 1'b0;
        ctrl_inFrameData <= 1'b0;
      end
    end
  end

  always @(posedge clk) begin
    if(ctrl_rspBufferIn_ready) begin
      ctrl_rspBufferIn_rData_enable <= ctrl_rspBufferIn_payload_enable;
      ctrl_rspBufferIn_rData_data <= ctrl_rspBufferIn_payload_data;
    end
    timeout_enabled <= (io_config_timeout != 20'h0);
  end


endmodule

//StreamFifo_3 replaced by StreamFifo_2

module StreamFifo_2 (
  input  wire          io_push_valid,
  output wire          io_push_ready,
  input  wire [7:0]    io_push_payload,
  output wire          io_pop_valid,
  input  wire          io_pop_ready,
  output wire [7:0]    io_pop_payload,
  input  wire          io_flush,
  output wire [4:0]    io_occupancy,
  output wire [4:0]    io_availability,
  input  wire          clk,
  input  wire          resetn
);

  reg        [7:0]    logic_ram_spinal_port1;
  reg                 _zz_1;
  wire                logic_ptr_doPush;
  wire                logic_ptr_doPop;
  wire                logic_ptr_full;
  wire                logic_ptr_empty;
  reg        [4:0]    logic_ptr_push;
  reg        [4:0]    logic_ptr_pop;
  wire       [4:0]    logic_ptr_occupancy;
  wire       [4:0]    logic_ptr_popOnIo;
  wire                when_Stream_l1248;
  reg                 logic_ptr_wentUp;
  wire                io_push_fire;
  wire                logic_push_onRam_write_valid;
  wire       [3:0]    logic_push_onRam_write_payload_address;
  wire       [7:0]    logic_push_onRam_write_payload_data;
  wire                logic_pop_addressGen_valid;
  reg                 logic_pop_addressGen_ready;
  wire       [3:0]    logic_pop_addressGen_payload;
  wire                logic_pop_addressGen_fire;
  wire                logic_pop_sync_readArbitation_valid;
  wire                logic_pop_sync_readArbitation_ready;
  wire       [3:0]    logic_pop_sync_readArbitation_payload;
  reg                 logic_pop_addressGen_rValid;
  reg        [3:0]    logic_pop_addressGen_rData;
  wire                when_Stream_l375;
  wire                logic_pop_sync_readPort_cmd_valid;
  wire       [3:0]    logic_pop_sync_readPort_cmd_payload;
  wire       [7:0]    logic_pop_sync_readPort_rsp;
  wire                logic_pop_sync_readArbitation_translated_valid;
  wire                logic_pop_sync_readArbitation_translated_ready;
  wire       [7:0]    logic_pop_sync_readArbitation_translated_payload;
  wire                logic_pop_sync_readArbitation_fire;
  reg        [4:0]    logic_pop_sync_popReg;
  reg [7:0] logic_ram [0:15];

  always @(posedge clk) begin
    if(_zz_1) begin
      logic_ram[logic_push_onRam_write_payload_address] <= logic_push_onRam_write_payload_data;
    end
  end

  always @(posedge clk) begin
    if(logic_pop_sync_readPort_cmd_valid) begin
      logic_ram_spinal_port1 <= logic_ram[logic_pop_sync_readPort_cmd_payload];
    end
  end

  always @(*) begin
    _zz_1 = 1'b0;
    if(logic_push_onRam_write_valid) begin
      _zz_1 = 1'b1;
    end
  end

  assign when_Stream_l1248 = (logic_ptr_doPush != logic_ptr_doPop);
  assign logic_ptr_full = (((logic_ptr_push ^ logic_ptr_popOnIo) ^ 5'h10) == 5'h0);
  assign logic_ptr_empty = (logic_ptr_push == logic_ptr_pop);
  assign logic_ptr_occupancy = (logic_ptr_push - logic_ptr_popOnIo);
  assign io_push_ready = (! logic_ptr_full);
  assign io_push_fire = (io_push_valid && io_push_ready);
  assign logic_ptr_doPush = io_push_fire;
  assign logic_push_onRam_write_valid = io_push_fire;
  assign logic_push_onRam_write_payload_address = logic_ptr_push[3:0];
  assign logic_push_onRam_write_payload_data = io_push_payload;
  assign logic_pop_addressGen_valid = (! logic_ptr_empty);
  assign logic_pop_addressGen_payload = logic_ptr_pop[3:0];
  assign logic_pop_addressGen_fire = (logic_pop_addressGen_valid && logic_pop_addressGen_ready);
  assign logic_ptr_doPop = logic_pop_addressGen_fire;
  always @(*) begin
    logic_pop_addressGen_ready = logic_pop_sync_readArbitation_ready;
    if(when_Stream_l375) begin
      logic_pop_addressGen_ready = 1'b1;
    end
  end

  assign when_Stream_l375 = (! logic_pop_sync_readArbitation_valid);
  assign logic_pop_sync_readArbitation_valid = logic_pop_addressGen_rValid;
  assign logic_pop_sync_readArbitation_payload = logic_pop_addressGen_rData;
  assign logic_pop_sync_readPort_rsp = logic_ram_spinal_port1;
  assign logic_pop_sync_readPort_cmd_valid = logic_pop_addressGen_fire;
  assign logic_pop_sync_readPort_cmd_payload = logic_pop_addressGen_payload;
  assign logic_pop_sync_readArbitation_translated_valid = logic_pop_sync_readArbitation_valid;
  assign logic_pop_sync_readArbitation_ready = logic_pop_sync_readArbitation_translated_ready;
  assign logic_pop_sync_readArbitation_translated_payload = logic_pop_sync_readPort_rsp;
  assign io_pop_valid = logic_pop_sync_readArbitation_translated_valid;
  assign logic_pop_sync_readArbitation_translated_ready = io_pop_ready;
  assign io_pop_payload = logic_pop_sync_readArbitation_translated_payload;
  assign logic_pop_sync_readArbitation_fire = (logic_pop_sync_readArbitation_valid && logic_pop_sync_readArbitation_ready);
  assign logic_ptr_popOnIo = logic_pop_sync_popReg;
  assign io_occupancy = logic_ptr_occupancy;
  assign io_availability = (5'h10 - logic_ptr_occupancy);
  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      logic_ptr_push <= 5'h0;
      logic_ptr_pop <= 5'h0;
      logic_ptr_wentUp <= 1'b0;
      logic_pop_addressGen_rValid <= 1'b0;
      logic_pop_sync_popReg <= 5'h0;
    end else begin
      if(when_Stream_l1248) begin
        logic_ptr_wentUp <= logic_ptr_doPush;
      end
      if(io_flush) begin
        logic_ptr_wentUp <= 1'b0;
      end
      if(logic_ptr_doPush) begin
        logic_ptr_push <= (logic_ptr_push + 5'h01);
      end
      if(logic_ptr_doPop) begin
        logic_ptr_pop <= (logic_ptr_pop + 5'h01);
      end
      if(io_flush) begin
        logic_ptr_push <= 5'h0;
        logic_ptr_pop <= 5'h0;
      end
      if(logic_pop_addressGen_ready) begin
        logic_pop_addressGen_rValid <= logic_pop_addressGen_valid;
      end
      if(io_flush) begin
        logic_pop_addressGen_rValid <= 1'b0;
      end
      if(logic_pop_sync_readArbitation_fire) begin
        logic_pop_sync_popReg <= logic_ptr_pop;
      end
      if(io_flush) begin
        logic_pop_sync_popReg <= 5'h0;
      end
    end
  end

  always @(posedge clk) begin
    if(logic_pop_addressGen_ready) begin
      logic_pop_addressGen_rData <= logic_pop_addressGen_payload;
    end
  end


endmodule

module UartCtrl (
  input  wire [2:0]    io_config_frame_dataLength,
  input  wire [0:0]    io_config_frame_stop,
  input  wire [1:0]    io_config_frame_parity,
  input  wire [19:0]   io_config_clockDivider,
  input  wire          io_write_valid,
  output reg           io_write_ready,
  input  wire [7:0]    io_write_payload,
  output wire          io_read_valid,
  input  wire          io_read_ready,
  output wire [7:0]    io_read_payload,
  output wire          io_uart_txd,
  input  wire          io_uart_rxd,
  output wire          io_readError,
  input  wire          io_writeBreak,
  output wire          io_readBreak,
  input  wire          clk,
  input  wire          resetn
);
  localparam UartStopType_ONE = 1'd0;
  localparam UartStopType_TWO = 1'd1;
  localparam UartParityType_NONE = 2'd0;
  localparam UartParityType_EVEN = 2'd1;
  localparam UartParityType_ODD = 2'd2;

  wire                tx_io_write_ready;
  wire                tx_io_txd;
  wire                rx_io_read_valid;
  wire       [7:0]    rx_io_read_payload;
  wire                rx_io_rts;
  wire                rx_io_error;
  wire                rx_io_break;
  reg        [19:0]   clockDivider_counter;
  wire                clockDivider_tick;
  reg                 clockDivider_tickReg;
  reg                 io_write_thrown_valid;
  wire                io_write_thrown_ready;
  wire       [7:0]    io_write_thrown_payload;
  `ifndef SYNTHESIS
  reg [23:0] io_config_frame_stop_string;
  reg [31:0] io_config_frame_parity_string;
  `endif


  UartCtrlTx tx (
    .io_configFrame_dataLength (io_config_frame_dataLength[2:0]), //i
    .io_configFrame_stop       (io_config_frame_stop           ), //i
    .io_configFrame_parity     (io_config_frame_parity[1:0]    ), //i
    .io_samplingTick           (clockDivider_tickReg           ), //i
    .io_write_valid            (io_write_thrown_valid          ), //i
    .io_write_ready            (tx_io_write_ready              ), //o
    .io_write_payload          (io_write_thrown_payload[7:0]   ), //i
    .io_cts                    (1'b0                           ), //i
    .io_txd                    (tx_io_txd                      ), //o
    .io_break                  (io_writeBreak                  ), //i
    .clk                       (clk                            ), //i
    .resetn                    (resetn                         )  //i
  );
  UartCtrlRx rx (
    .io_configFrame_dataLength (io_config_frame_dataLength[2:0]), //i
    .io_configFrame_stop       (io_config_frame_stop           ), //i
    .io_configFrame_parity     (io_config_frame_parity[1:0]    ), //i
    .io_samplingTick           (clockDivider_tickReg           ), //i
    .io_read_valid             (rx_io_read_valid               ), //o
    .io_read_ready             (io_read_ready                  ), //i
    .io_read_payload           (rx_io_read_payload[7:0]        ), //o
    .io_rxd                    (io_uart_rxd                    ), //i
    .io_rts                    (rx_io_rts                      ), //o
    .io_error                  (rx_io_error                    ), //o
    .io_break                  (rx_io_break                    ), //o
    .clk                       (clk                            ), //i
    .resetn                    (resetn                         )  //i
  );
  `ifndef SYNTHESIS
  always @(*) begin
    case(io_config_frame_stop)
      UartStopType_ONE : io_config_frame_stop_string = "ONE";
      UartStopType_TWO : io_config_frame_stop_string = "TWO";
      default : io_config_frame_stop_string = "???";
    endcase
  end
  always @(*) begin
    case(io_config_frame_parity)
      UartParityType_NONE : io_config_frame_parity_string = "NONE";
      UartParityType_EVEN : io_config_frame_parity_string = "EVEN";
      UartParityType_ODD : io_config_frame_parity_string = "ODD ";
      default : io_config_frame_parity_string = "????";
    endcase
  end
  `endif

  assign clockDivider_tick = (clockDivider_counter == 20'h0);
  always @(*) begin
    io_write_thrown_valid = io_write_valid;
    if(rx_io_break) begin
      io_write_thrown_valid = 1'b0;
    end
  end

  always @(*) begin
    io_write_ready = io_write_thrown_ready;
    if(rx_io_break) begin
      io_write_ready = 1'b1;
    end
  end

  assign io_write_thrown_payload = io_write_payload;
  assign io_write_thrown_ready = tx_io_write_ready;
  assign io_read_valid = rx_io_read_valid;
  assign io_read_payload = rx_io_read_payload;
  assign io_uart_txd = tx_io_txd;
  assign io_readError = rx_io_error;
  assign io_readBreak = rx_io_break;
  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      clockDivider_counter <= 20'h0;
      clockDivider_tickReg <= 1'b0;
    end else begin
      clockDivider_tickReg <= clockDivider_tick;
      clockDivider_counter <= (clockDivider_counter - 20'h00001);
      if(clockDivider_tick) begin
        clockDivider_counter <= io_config_clockDivider;
      end
    end
  end


endmodule

module Axi4WriteOnlyErrorSlave (
  input  wire          io_axi_aw_valid,
  output wire          io_axi_aw_ready,
  input  wire [31:0]   io_axi_aw_payload_addr,
  input  wire [3:0]    io_axi_aw_payload_id,
  input  wire [7:0]    io_axi_aw_payload_len,
  input  wire [2:0]    io_axi_aw_payload_size,
  input  wire [1:0]    io_axi_aw_payload_burst,
  input  wire [0:0]    io_axi_aw_payload_lock,
  input  wire [3:0]    io_axi_aw_payload_cache,
  input  wire [2:0]    io_axi_aw_payload_prot,
  input  wire          io_axi_w_valid,
  output wire          io_axi_w_ready,
  input  wire [31:0]   io_axi_w_payload_data,
  input  wire [3:0]    io_axi_w_payload_strb,
  input  wire          io_axi_w_payload_last,
  output wire          io_axi_b_valid,
  input  wire          io_axi_b_ready,
  output wire [3:0]    io_axi_b_payload_id,
  output wire [1:0]    io_axi_b_payload_resp,
  input  wire          clk,
  input  wire          resetn
);

  reg                 consumeData;
  reg                 sendRsp;
  reg        [3:0]    id;
  wire                io_axi_aw_fire;
  wire                io_axi_w_fire;
  wire                when_Axi4ErrorSlave_l24;
  wire                io_axi_b_fire;

  assign io_axi_aw_ready = (! (consumeData || sendRsp));
  assign io_axi_aw_fire = (io_axi_aw_valid && io_axi_aw_ready);
  assign io_axi_w_ready = consumeData;
  assign io_axi_w_fire = (io_axi_w_valid && io_axi_w_ready);
  assign when_Axi4ErrorSlave_l24 = (io_axi_w_fire && io_axi_w_payload_last);
  assign io_axi_b_valid = sendRsp;
  assign io_axi_b_payload_resp = 2'b11;
  assign io_axi_b_payload_id = id;
  assign io_axi_b_fire = (io_axi_b_valid && io_axi_b_ready);
  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      consumeData <= 1'b0;
      sendRsp <= 1'b0;
    end else begin
      if(io_axi_aw_fire) begin
        consumeData <= 1'b1;
      end
      if(when_Axi4ErrorSlave_l24) begin
        consumeData <= 1'b0;
        sendRsp <= 1'b1;
      end
      if(io_axi_b_fire) begin
        sendRsp <= 1'b0;
      end
    end
  end

  always @(posedge clk) begin
    if(io_axi_aw_fire) begin
      id <= io_axi_aw_payload_id;
    end
  end


endmodule

module Axi4ReadOnlyErrorSlave (
  input  wire          io_axi_ar_valid,
  output wire          io_axi_ar_ready,
  input  wire [31:0]   io_axi_ar_payload_addr,
  input  wire [3:0]    io_axi_ar_payload_id,
  input  wire [7:0]    io_axi_ar_payload_len,
  input  wire [2:0]    io_axi_ar_payload_size,
  input  wire [1:0]    io_axi_ar_payload_burst,
  input  wire [0:0]    io_axi_ar_payload_lock,
  input  wire [3:0]    io_axi_ar_payload_cache,
  input  wire [2:0]    io_axi_ar_payload_prot,
  output wire          io_axi_r_valid,
  input  wire          io_axi_r_ready,
  output wire [31:0]   io_axi_r_payload_data,
  output wire [3:0]    io_axi_r_payload_id,
  output wire [1:0]    io_axi_r_payload_resp,
  output wire          io_axi_r_payload_last,
  input  wire          clk,
  input  wire          resetn
);

  reg                 sendRsp;
  reg        [3:0]    id;
  reg        [7:0]    remaining;
  wire                remainingZero;
  wire                io_axi_ar_fire;

  assign remainingZero = (remaining == 8'h0);
  assign io_axi_ar_ready = (! sendRsp);
  assign io_axi_ar_fire = (io_axi_ar_valid && io_axi_ar_ready);
  assign io_axi_r_valid = sendRsp;
  assign io_axi_r_payload_id = id;
  assign io_axi_r_payload_resp = 2'b11;
  assign io_axi_r_payload_last = remainingZero;
  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      sendRsp <= 1'b0;
    end else begin
      if(io_axi_ar_fire) begin
        sendRsp <= 1'b1;
      end
      if(sendRsp) begin
        if(io_axi_r_ready) begin
          if(remainingZero) begin
            sendRsp <= 1'b0;
          end
        end
      end
    end
  end

  always @(posedge clk) begin
    if(io_axi_ar_fire) begin
      remaining <= io_axi_ar_payload_len;
      id <= io_axi_ar_payload_id;
    end
    if(sendRsp) begin
      if(io_axi_r_ready) begin
        remaining <= (remaining - 8'h01);
      end
    end
  end


endmodule

//BufferCC_1 replaced by BufferCC

module BufferCC (
  input  wire          io_dataIn,
  output wire          io_dataOut,
  input  wire          clk,
  input  wire          resetn
);

  (* async_reg = "true" *) reg                 buffers_0;
  (* async_reg = "true" *) reg                 buffers_1;

  assign io_dataOut = buffers_1;
  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      buffers_0 <= 1'b1;
      buffers_1 <= 1'b1;
    end else begin
      buffers_0 <= io_dataIn;
      buffers_1 <= buffers_0;
    end
  end


endmodule

module UartCtrlRx (
  input  wire [2:0]    io_configFrame_dataLength,
  input  wire [0:0]    io_configFrame_stop,
  input  wire [1:0]    io_configFrame_parity,
  input  wire          io_samplingTick,
  output wire          io_read_valid,
  input  wire          io_read_ready,
  output wire [7:0]    io_read_payload,
  input  wire          io_rxd,
  output wire          io_rts,
  output reg           io_error,
  output wire          io_break,
  input  wire          clk,
  input  wire          resetn
);
  localparam UartStopType_ONE = 1'd0;
  localparam UartStopType_TWO = 1'd1;
  localparam UartParityType_NONE = 2'd0;
  localparam UartParityType_EVEN = 2'd1;
  localparam UartParityType_ODD = 2'd2;
  localparam UartCtrlRxState_IDLE = 3'd0;
  localparam UartCtrlRxState_START = 3'd1;
  localparam UartCtrlRxState_DATA = 3'd2;
  localparam UartCtrlRxState_PARITY = 3'd3;
  localparam UartCtrlRxState_STOP = 3'd4;

  wire                io_rxd_buffercc_io_dataOut;
  wire                _zz_sampler_value;
  wire                _zz_sampler_value_1;
  wire                _zz_sampler_value_2;
  wire                _zz_sampler_value_3;
  wire                _zz_sampler_value_4;
  wire                _zz_sampler_value_5;
  wire                _zz_sampler_value_6;
  wire       [2:0]    _zz_when_UartCtrlRx_l139;
  wire       [0:0]    _zz_when_UartCtrlRx_l139_1;
  reg                 _zz_io_rts;
  wire                sampler_synchroniser;
  wire                sampler_samples_0;
  reg                 sampler_samples_1;
  reg                 sampler_samples_2;
  reg                 sampler_samples_3;
  reg                 sampler_samples_4;
  reg                 sampler_value;
  reg                 sampler_tick;
  reg        [2:0]    bitTimer_counter;
  reg                 bitTimer_tick;
  wire                when_UartCtrlRx_l43;
  reg        [2:0]    bitCounter_value;
  reg        [6:0]    break_counter;
  wire                break_valid;
  wire                when_UartCtrlRx_l69;
  reg        [2:0]    stateMachine_state;
  reg                 stateMachine_parity;
  reg        [7:0]    stateMachine_shifter;
  reg                 stateMachine_validReg;
  wire                when_UartCtrlRx_l93;
  wire                when_UartCtrlRx_l103;
  wire                when_UartCtrlRx_l111;
  wire                when_UartCtrlRx_l113;
  wire                when_UartCtrlRx_l125;
  wire                when_UartCtrlRx_l136;
  wire                when_UartCtrlRx_l139;
  `ifndef SYNTHESIS
  reg [23:0] io_configFrame_stop_string;
  reg [31:0] io_configFrame_parity_string;
  reg [47:0] stateMachine_state_string;
  `endif


  assign _zz_when_UartCtrlRx_l139_1 = ((io_configFrame_stop == UartStopType_ONE) ? 1'b0 : 1'b1);
  assign _zz_when_UartCtrlRx_l139 = {2'd0, _zz_when_UartCtrlRx_l139_1};
  assign _zz_sampler_value = ((((1'b0 || ((_zz_sampler_value_1 && sampler_samples_1) && sampler_samples_2)) || (((_zz_sampler_value_2 && sampler_samples_0) && sampler_samples_1) && sampler_samples_3)) || (((1'b1 && sampler_samples_0) && sampler_samples_2) && sampler_samples_3)) || (((1'b1 && sampler_samples_1) && sampler_samples_2) && sampler_samples_3));
  assign _zz_sampler_value_3 = (((1'b1 && sampler_samples_0) && sampler_samples_1) && sampler_samples_4);
  assign _zz_sampler_value_4 = ((1'b1 && sampler_samples_0) && sampler_samples_2);
  assign _zz_sampler_value_5 = (1'b1 && sampler_samples_1);
  assign _zz_sampler_value_6 = 1'b1;
  assign _zz_sampler_value_1 = (1'b1 && sampler_samples_0);
  assign _zz_sampler_value_2 = 1'b1;
  (* keep_hierarchy = "TRUE" *) BufferCC_2 io_rxd_buffercc (
    .io_dataIn  (io_rxd                    ), //i
    .io_dataOut (io_rxd_buffercc_io_dataOut), //o
    .clk        (clk                       ), //i
    .resetn     (resetn                    )  //i
  );
  `ifndef SYNTHESIS
  always @(*) begin
    case(io_configFrame_stop)
      UartStopType_ONE : io_configFrame_stop_string = "ONE";
      UartStopType_TWO : io_configFrame_stop_string = "TWO";
      default : io_configFrame_stop_string = "???";
    endcase
  end
  always @(*) begin
    case(io_configFrame_parity)
      UartParityType_NONE : io_configFrame_parity_string = "NONE";
      UartParityType_EVEN : io_configFrame_parity_string = "EVEN";
      UartParityType_ODD : io_configFrame_parity_string = "ODD ";
      default : io_configFrame_parity_string = "????";
    endcase
  end
  always @(*) begin
    case(stateMachine_state)
      UartCtrlRxState_IDLE : stateMachine_state_string = "IDLE  ";
      UartCtrlRxState_START : stateMachine_state_string = "START ";
      UartCtrlRxState_DATA : stateMachine_state_string = "DATA  ";
      UartCtrlRxState_PARITY : stateMachine_state_string = "PARITY";
      UartCtrlRxState_STOP : stateMachine_state_string = "STOP  ";
      default : stateMachine_state_string = "??????";
    endcase
  end
  `endif

  always @(*) begin
    io_error = 1'b0;
    case(stateMachine_state)
      UartCtrlRxState_IDLE : begin
      end
      UartCtrlRxState_START : begin
      end
      UartCtrlRxState_DATA : begin
      end
      UartCtrlRxState_PARITY : begin
        if(bitTimer_tick) begin
          if(!when_UartCtrlRx_l125) begin
            io_error = 1'b1;
          end
        end
      end
      default : begin
        if(bitTimer_tick) begin
          if(when_UartCtrlRx_l136) begin
            io_error = 1'b1;
          end
        end
      end
    endcase
  end

  assign io_rts = _zz_io_rts;
  assign sampler_synchroniser = io_rxd_buffercc_io_dataOut;
  assign sampler_samples_0 = sampler_synchroniser;
  always @(*) begin
    bitTimer_tick = 1'b0;
    if(sampler_tick) begin
      if(when_UartCtrlRx_l43) begin
        bitTimer_tick = 1'b1;
      end
    end
  end

  assign when_UartCtrlRx_l43 = (bitTimer_counter == 3'b000);
  assign break_valid = (break_counter == 7'h68);
  assign when_UartCtrlRx_l69 = (io_samplingTick && (! break_valid));
  assign io_break = break_valid;
  assign io_read_valid = stateMachine_validReg;
  assign when_UartCtrlRx_l93 = ((sampler_tick && (! sampler_value)) && (! break_valid));
  assign when_UartCtrlRx_l103 = (sampler_value == 1'b1);
  assign when_UartCtrlRx_l111 = (bitCounter_value == io_configFrame_dataLength);
  assign when_UartCtrlRx_l113 = (io_configFrame_parity == UartParityType_NONE);
  assign when_UartCtrlRx_l125 = (stateMachine_parity == sampler_value);
  assign when_UartCtrlRx_l136 = (! sampler_value);
  assign when_UartCtrlRx_l139 = (bitCounter_value == _zz_when_UartCtrlRx_l139);
  assign io_read_payload = stateMachine_shifter;
  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      _zz_io_rts <= 1'b0;
      sampler_samples_1 <= 1'b1;
      sampler_samples_2 <= 1'b1;
      sampler_samples_3 <= 1'b1;
      sampler_samples_4 <= 1'b1;
      sampler_value <= 1'b1;
      sampler_tick <= 1'b0;
      break_counter <= 7'h0;
      stateMachine_state <= UartCtrlRxState_IDLE;
      stateMachine_validReg <= 1'b0;
    end else begin
      _zz_io_rts <= (! io_read_ready);
      if(io_samplingTick) begin
        sampler_samples_1 <= sampler_samples_0;
      end
      if(io_samplingTick) begin
        sampler_samples_2 <= sampler_samples_1;
      end
      if(io_samplingTick) begin
        sampler_samples_3 <= sampler_samples_2;
      end
      if(io_samplingTick) begin
        sampler_samples_4 <= sampler_samples_3;
      end
      sampler_value <= ((((((_zz_sampler_value || _zz_sampler_value_3) || (_zz_sampler_value_4 && sampler_samples_4)) || ((_zz_sampler_value_5 && sampler_samples_2) && sampler_samples_4)) || (((_zz_sampler_value_6 && sampler_samples_0) && sampler_samples_3) && sampler_samples_4)) || (((1'b1 && sampler_samples_1) && sampler_samples_3) && sampler_samples_4)) || (((1'b1 && sampler_samples_2) && sampler_samples_3) && sampler_samples_4));
      sampler_tick <= io_samplingTick;
      if(sampler_value) begin
        break_counter <= 7'h0;
      end else begin
        if(when_UartCtrlRx_l69) begin
          break_counter <= (break_counter + 7'h01);
        end
      end
      stateMachine_validReg <= 1'b0;
      case(stateMachine_state)
        UartCtrlRxState_IDLE : begin
          if(when_UartCtrlRx_l93) begin
            stateMachine_state <= UartCtrlRxState_START;
          end
        end
        UartCtrlRxState_START : begin
          if(bitTimer_tick) begin
            stateMachine_state <= UartCtrlRxState_DATA;
            if(when_UartCtrlRx_l103) begin
              stateMachine_state <= UartCtrlRxState_IDLE;
            end
          end
        end
        UartCtrlRxState_DATA : begin
          if(bitTimer_tick) begin
            if(when_UartCtrlRx_l111) begin
              if(when_UartCtrlRx_l113) begin
                stateMachine_state <= UartCtrlRxState_STOP;
                stateMachine_validReg <= 1'b1;
              end else begin
                stateMachine_state <= UartCtrlRxState_PARITY;
              end
            end
          end
        end
        UartCtrlRxState_PARITY : begin
          if(bitTimer_tick) begin
            if(when_UartCtrlRx_l125) begin
              stateMachine_state <= UartCtrlRxState_STOP;
              stateMachine_validReg <= 1'b1;
            end else begin
              stateMachine_state <= UartCtrlRxState_IDLE;
            end
          end
        end
        default : begin
          if(bitTimer_tick) begin
            if(when_UartCtrlRx_l136) begin
              stateMachine_state <= UartCtrlRxState_IDLE;
            end else begin
              if(when_UartCtrlRx_l139) begin
                stateMachine_state <= UartCtrlRxState_IDLE;
              end
            end
          end
        end
      endcase
    end
  end

  always @(posedge clk) begin
    if(sampler_tick) begin
      bitTimer_counter <= (bitTimer_counter - 3'b001);
    end
    if(bitTimer_tick) begin
      bitCounter_value <= (bitCounter_value + 3'b001);
    end
    if(bitTimer_tick) begin
      stateMachine_parity <= (stateMachine_parity ^ sampler_value);
    end
    case(stateMachine_state)
      UartCtrlRxState_IDLE : begin
        if(when_UartCtrlRx_l93) begin
          bitTimer_counter <= 3'b010;
        end
      end
      UartCtrlRxState_START : begin
        if(bitTimer_tick) begin
          bitCounter_value <= 3'b000;
          stateMachine_parity <= (io_configFrame_parity == UartParityType_ODD);
        end
      end
      UartCtrlRxState_DATA : begin
        if(bitTimer_tick) begin
          stateMachine_shifter[bitCounter_value] <= sampler_value;
          if(when_UartCtrlRx_l111) begin
            bitCounter_value <= 3'b000;
          end
        end
      end
      UartCtrlRxState_PARITY : begin
        if(bitTimer_tick) begin
          bitCounter_value <= 3'b000;
        end
      end
      default : begin
      end
    endcase
  end


endmodule

module UartCtrlTx (
  input  wire [2:0]    io_configFrame_dataLength,
  input  wire [0:0]    io_configFrame_stop,
  input  wire [1:0]    io_configFrame_parity,
  input  wire          io_samplingTick,
  input  wire          io_write_valid,
  output reg           io_write_ready,
  input  wire [7:0]    io_write_payload,
  input  wire          io_cts,
  output wire          io_txd,
  input  wire          io_break,
  input  wire          clk,
  input  wire          resetn
);
  localparam UartStopType_ONE = 1'd0;
  localparam UartStopType_TWO = 1'd1;
  localparam UartParityType_NONE = 2'd0;
  localparam UartParityType_EVEN = 2'd1;
  localparam UartParityType_ODD = 2'd2;
  localparam UartCtrlTxState_IDLE = 3'd0;
  localparam UartCtrlTxState_START = 3'd1;
  localparam UartCtrlTxState_DATA = 3'd2;
  localparam UartCtrlTxState_PARITY = 3'd3;
  localparam UartCtrlTxState_STOP = 3'd4;

  wire       [2:0]    _zz_clockDivider_counter_valueNext;
  wire       [0:0]    _zz_clockDivider_counter_valueNext_1;
  wire       [2:0]    _zz_when_UartCtrlTx_l93;
  wire       [0:0]    _zz_when_UartCtrlTx_l93_1;
  reg                 clockDivider_counter_willIncrement;
  wire                clockDivider_counter_willClear;
  reg        [2:0]    clockDivider_counter_valueNext;
  reg        [2:0]    clockDivider_counter_value;
  wire                clockDivider_counter_willOverflowIfInc;
  wire                clockDivider_counter_willOverflow;
  reg        [2:0]    tickCounter_value;
  reg        [2:0]    stateMachine_state;
  reg                 stateMachine_parity;
  reg                 stateMachine_txd;
  wire                when_UartCtrlTx_l58;
  wire                when_UartCtrlTx_l73;
  wire                when_UartCtrlTx_l76;
  wire                when_UartCtrlTx_l93;
  wire       [2:0]    _zz_stateMachine_state;
  reg                 _zz_io_txd;
  `ifndef SYNTHESIS
  reg [23:0] io_configFrame_stop_string;
  reg [31:0] io_configFrame_parity_string;
  reg [47:0] stateMachine_state_string;
  reg [47:0] _zz_stateMachine_state_string;
  `endif


  assign _zz_clockDivider_counter_valueNext_1 = clockDivider_counter_willIncrement;
  assign _zz_clockDivider_counter_valueNext = {2'd0, _zz_clockDivider_counter_valueNext_1};
  assign _zz_when_UartCtrlTx_l93_1 = ((io_configFrame_stop == UartStopType_ONE) ? 1'b0 : 1'b1);
  assign _zz_when_UartCtrlTx_l93 = {2'd0, _zz_when_UartCtrlTx_l93_1};
  `ifndef SYNTHESIS
  always @(*) begin
    case(io_configFrame_stop)
      UartStopType_ONE : io_configFrame_stop_string = "ONE";
      UartStopType_TWO : io_configFrame_stop_string = "TWO";
      default : io_configFrame_stop_string = "???";
    endcase
  end
  always @(*) begin
    case(io_configFrame_parity)
      UartParityType_NONE : io_configFrame_parity_string = "NONE";
      UartParityType_EVEN : io_configFrame_parity_string = "EVEN";
      UartParityType_ODD : io_configFrame_parity_string = "ODD ";
      default : io_configFrame_parity_string = "????";
    endcase
  end
  always @(*) begin
    case(stateMachine_state)
      UartCtrlTxState_IDLE : stateMachine_state_string = "IDLE  ";
      UartCtrlTxState_START : stateMachine_state_string = "START ";
      UartCtrlTxState_DATA : stateMachine_state_string = "DATA  ";
      UartCtrlTxState_PARITY : stateMachine_state_string = "PARITY";
      UartCtrlTxState_STOP : stateMachine_state_string = "STOP  ";
      default : stateMachine_state_string = "??????";
    endcase
  end
  always @(*) begin
    case(_zz_stateMachine_state)
      UartCtrlTxState_IDLE : _zz_stateMachine_state_string = "IDLE  ";
      UartCtrlTxState_START : _zz_stateMachine_state_string = "START ";
      UartCtrlTxState_DATA : _zz_stateMachine_state_string = "DATA  ";
      UartCtrlTxState_PARITY : _zz_stateMachine_state_string = "PARITY";
      UartCtrlTxState_STOP : _zz_stateMachine_state_string = "STOP  ";
      default : _zz_stateMachine_state_string = "??????";
    endcase
  end
  `endif

  always @(*) begin
    clockDivider_counter_willIncrement = 1'b0;
    if(io_samplingTick) begin
      clockDivider_counter_willIncrement = 1'b1;
    end
  end

  assign clockDivider_counter_willClear = 1'b0;
  assign clockDivider_counter_willOverflowIfInc = (clockDivider_counter_value == 3'b111);
  assign clockDivider_counter_willOverflow = (clockDivider_counter_willOverflowIfInc && clockDivider_counter_willIncrement);
  always @(*) begin
    clockDivider_counter_valueNext = (clockDivider_counter_value + _zz_clockDivider_counter_valueNext);
    if(clockDivider_counter_willClear) begin
      clockDivider_counter_valueNext = 3'b000;
    end
  end

  always @(*) begin
    stateMachine_txd = 1'b1;
    case(stateMachine_state)
      UartCtrlTxState_IDLE : begin
      end
      UartCtrlTxState_START : begin
        stateMachine_txd = 1'b0;
      end
      UartCtrlTxState_DATA : begin
        stateMachine_txd = io_write_payload[tickCounter_value];
      end
      UartCtrlTxState_PARITY : begin
        stateMachine_txd = stateMachine_parity;
      end
      default : begin
      end
    endcase
  end

  always @(*) begin
    io_write_ready = io_break;
    case(stateMachine_state)
      UartCtrlTxState_IDLE : begin
      end
      UartCtrlTxState_START : begin
      end
      UartCtrlTxState_DATA : begin
        if(clockDivider_counter_willOverflow) begin
          if(when_UartCtrlTx_l73) begin
            io_write_ready = 1'b1;
          end
        end
      end
      UartCtrlTxState_PARITY : begin
      end
      default : begin
      end
    endcase
  end

  assign when_UartCtrlTx_l58 = ((io_write_valid && (! io_cts)) && clockDivider_counter_willOverflow);
  assign when_UartCtrlTx_l73 = (tickCounter_value == io_configFrame_dataLength);
  assign when_UartCtrlTx_l76 = (io_configFrame_parity == UartParityType_NONE);
  assign when_UartCtrlTx_l93 = (tickCounter_value == _zz_when_UartCtrlTx_l93);
  assign _zz_stateMachine_state = (io_write_valid ? UartCtrlTxState_START : UartCtrlTxState_IDLE);
  assign io_txd = _zz_io_txd;
  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      clockDivider_counter_value <= 3'b000;
      stateMachine_state <= UartCtrlTxState_IDLE;
      _zz_io_txd <= 1'b1;
    end else begin
      clockDivider_counter_value <= clockDivider_counter_valueNext;
      case(stateMachine_state)
        UartCtrlTxState_IDLE : begin
          if(when_UartCtrlTx_l58) begin
            stateMachine_state <= UartCtrlTxState_START;
          end
        end
        UartCtrlTxState_START : begin
          if(clockDivider_counter_willOverflow) begin
            stateMachine_state <= UartCtrlTxState_DATA;
          end
        end
        UartCtrlTxState_DATA : begin
          if(clockDivider_counter_willOverflow) begin
            if(when_UartCtrlTx_l73) begin
              if(when_UartCtrlTx_l76) begin
                stateMachine_state <= UartCtrlTxState_STOP;
              end else begin
                stateMachine_state <= UartCtrlTxState_PARITY;
              end
            end
          end
        end
        UartCtrlTxState_PARITY : begin
          if(clockDivider_counter_willOverflow) begin
            stateMachine_state <= UartCtrlTxState_STOP;
          end
        end
        default : begin
          if(clockDivider_counter_willOverflow) begin
            if(when_UartCtrlTx_l93) begin
              stateMachine_state <= _zz_stateMachine_state;
            end
          end
        end
      endcase
      _zz_io_txd <= (stateMachine_txd && (! io_break));
    end
  end

  always @(posedge clk) begin
    if(clockDivider_counter_willOverflow) begin
      tickCounter_value <= (tickCounter_value + 3'b001);
    end
    if(clockDivider_counter_willOverflow) begin
      stateMachine_parity <= (stateMachine_parity ^ stateMachine_txd);
    end
    case(stateMachine_state)
      UartCtrlTxState_IDLE : begin
      end
      UartCtrlTxState_START : begin
        if(clockDivider_counter_willOverflow) begin
          stateMachine_parity <= (io_configFrame_parity == UartParityType_ODD);
          tickCounter_value <= 3'b000;
        end
      end
      UartCtrlTxState_DATA : begin
        if(clockDivider_counter_willOverflow) begin
          if(when_UartCtrlTx_l73) begin
            tickCounter_value <= 3'b000;
          end
        end
      end
      UartCtrlTxState_PARITY : begin
        if(clockDivider_counter_willOverflow) begin
          tickCounter_value <= 3'b000;
        end
      end
      default : begin
      end
    endcase
  end


endmodule

module BufferCC_2 (
  input  wire          io_dataIn,
  output wire          io_dataOut,
  input  wire          clk,
  input  wire          resetn
);

  (* async_reg = "true" *) reg                 buffers_0;
  (* async_reg = "true" *) reg                 buffers_1;

  assign io_dataOut = buffers_1;
  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      buffers_0 <= 1'b0;
      buffers_1 <= 1'b0;
    end else begin
      buffers_0 <= io_dataIn;
      buffers_1 <= buffers_0;
    end
  end


endmodule
