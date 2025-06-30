// Generator : SpinalHDL v1.10.2a    git head : a348a60b7e8b6a455c72e1536ec3d74a2ea16935
// Component : Axi4sysbus
// Git hash  : fd2d7842981b34af51d4a62dc984acd67c07bd31

`timescale 1ns/1ps

module Axi4sysbus (
  input  wire          resetn,
  input  wire          clk,
  input  wire          io_vgarstn,
  input  wire          vgaclk,
  output wire          videoclk,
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
  output wire          io_vga_vSync,
  output wire          io_vga_hSync,
  output wire          io_vga_colorEn,
  output wire [2:0]    io_vga_color_r,
  output wire [2:0]    io_vga_color_g,
  output wire [1:0]    io_vga_color_b
);

  wire       [19:0]   axi_apbBridge_io_axi_aw_payload_addr;
  wire       [4:0]    axi_apbBridge_io_axi_aw_payload_id;
  wire       [19:0]   axi_apbBridge_io_axi_ar_payload_addr;
  wire       [4:0]    axi_apbBridge_io_axi_ar_payload_id;
  wire                axi_vgaCtrl_io_axi_ar_ready;
  wire       [7:0]    axi_vgaCtrl_io_apb_PADDR;
  wire       [3:0]    axiIn_readOnly_decoder_io_outputs_1_r_payload_id;
  wire       [3:0]    axiIn_readOnly_decoder_io_outputs_2_r_payload_id;
  wire       [3:0]    axiIn_readOnly_decoder_io_outputs_3_r_payload_id;
  wire       [3:0]    axiIn_readOnly_decoder_io_outputs_4_r_payload_id;
  wire       [3:0]    axiIn_writeOnly_decoder_io_outputs_0_b_payload_id;
  wire       [3:0]    axiIn_writeOnly_decoder_io_outputs_1_b_payload_id;
  wire       [3:0]    axiIn_writeOnly_decoder_io_outputs_2_b_payload_id;
  wire       [3:0]    axiIn_writeOnly_decoder_io_outputs_3_b_payload_id;
  wire       [3:0]    axiIn_writeOnly_decoder_io_outputs_4_b_payload_id;
  wire                axi4ReadOnlyArbiter_1_io_output_ar_ready;
  wire                axi_apbBridge_io_axi_ar_ready;
  wire                axi_apbBridge_io_axi_aw_ready;
  wire                axi_apbBridge_io_axi_w_ready;
  wire                axi_apbBridge_io_axi_r_valid;
  wire       [31:0]   axi_apbBridge_io_axi_r_payload_data;
  wire       [4:0]    axi_apbBridge_io_axi_r_payload_id;
  wire       [1:0]    axi_apbBridge_io_axi_r_payload_resp;
  wire                axi_apbBridge_io_axi_r_payload_last;
  wire                axi_apbBridge_io_axi_b_valid;
  wire       [4:0]    axi_apbBridge_io_axi_b_payload_id;
  wire       [1:0]    axi_apbBridge_io_axi_b_payload_resp;
  wire       [19:0]   axi_apbBridge_io_apb_PADDR;
  wire       [0:0]    axi_apbBridge_io_apb_PSEL;
  wire                axi_apbBridge_io_apb_PENABLE;
  wire                axi_apbBridge_io_apb_PWRITE;
  wire       [31:0]   axi_apbBridge_io_apb_PWDATA;
  wire                axi_vgaCtrl_io_axi_ar_valid;
  wire       [31:0]   axi_vgaCtrl_io_axi_ar_payload_addr;
  wire       [7:0]    axi_vgaCtrl_io_axi_ar_payload_len;
  wire       [2:0]    axi_vgaCtrl_io_axi_ar_payload_size;
  wire       [3:0]    axi_vgaCtrl_io_axi_ar_payload_cache;
  wire       [2:0]    axi_vgaCtrl_io_axi_ar_payload_prot;
  wire                axi_vgaCtrl_io_axi_r_ready;
  wire                axi_vgaCtrl_io_apb_PREADY;
  wire       [31:0]   axi_vgaCtrl_io_apb_PRDATA;
  wire                axi_vgaCtrl_io_vga_vSync;
  wire                axi_vgaCtrl_io_vga_hSync;
  wire                axi_vgaCtrl_io_vga_colorEn;
  wire       [2:0]    axi_vgaCtrl_io_vga_color_r;
  wire       [2:0]    axi_vgaCtrl_io_vga_color_g;
  wire       [1:0]    axi_vgaCtrl_io_vga_color_b;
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
  wire                axi_vgaCtrl_io_axi_decoder_io_input_ar_ready;
  wire                axi_vgaCtrl_io_axi_decoder_io_input_r_valid;
  wire       [31:0]   axi_vgaCtrl_io_axi_decoder_io_input_r_payload_data;
  wire                axi_vgaCtrl_io_axi_decoder_io_input_r_payload_last;
  wire                axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_valid;
  wire       [31:0]   axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_payload_addr;
  wire       [7:0]    axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_payload_len;
  wire       [2:0]    axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_payload_size;
  wire       [3:0]    axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_payload_cache;
  wire       [2:0]    axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_payload_prot;
  wire                axi_vgaCtrl_io_axi_decoder_io_outputs_0_r_ready;
  wire                axi4ReadOnlyArbiter_1_io_inputs_0_ar_ready;
  wire                axi4ReadOnlyArbiter_1_io_inputs_0_r_valid;
  wire       [31:0]   axi4ReadOnlyArbiter_1_io_inputs_0_r_payload_data;
  wire       [3:0]    axi4ReadOnlyArbiter_1_io_inputs_0_r_payload_id;
  wire       [1:0]    axi4ReadOnlyArbiter_1_io_inputs_0_r_payload_resp;
  wire                axi4ReadOnlyArbiter_1_io_inputs_0_r_payload_last;
  wire                axi4ReadOnlyArbiter_1_io_inputs_1_ar_ready;
  wire                axi4ReadOnlyArbiter_1_io_inputs_1_r_valid;
  wire       [31:0]   axi4ReadOnlyArbiter_1_io_inputs_1_r_payload_data;
  wire       [3:0]    axi4ReadOnlyArbiter_1_io_inputs_1_r_payload_id;
  wire       [1:0]    axi4ReadOnlyArbiter_1_io_inputs_1_r_payload_resp;
  wire                axi4ReadOnlyArbiter_1_io_inputs_1_r_payload_last;
  wire                axi4ReadOnlyArbiter_1_io_output_ar_valid;
  wire       [31:0]   axi4ReadOnlyArbiter_1_io_output_ar_payload_addr;
  wire       [4:0]    axi4ReadOnlyArbiter_1_io_output_ar_payload_id;
  wire       [7:0]    axi4ReadOnlyArbiter_1_io_output_ar_payload_len;
  wire       [2:0]    axi4ReadOnlyArbiter_1_io_output_ar_payload_size;
  wire       [1:0]    axi4ReadOnlyArbiter_1_io_output_ar_payload_burst;
  wire       [0:0]    axi4ReadOnlyArbiter_1_io_output_ar_payload_lock;
  wire       [3:0]    axi4ReadOnlyArbiter_1_io_output_ar_payload_cache;
  wire       [2:0]    axi4ReadOnlyArbiter_1_io_output_ar_payload_prot;
  wire                axi4ReadOnlyArbiter_1_io_output_r_ready;
  wire                io_apb_decoder_io_input_PREADY;
  wire       [31:0]   io_apb_decoder_io_input_PRDATA;
  wire                io_apb_decoder_io_input_PSLVERROR;
  wire       [19:0]   io_apb_decoder_io_output_PADDR;
  wire       [0:0]    io_apb_decoder_io_output_PSEL;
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
  wire                toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_validPipe_valid;
  wire                toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_validPipe_ready;
  wire       [31:0]   toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_validPipe_payload_addr;
  wire       [7:0]    toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_validPipe_payload_len;
  wire       [2:0]    toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_validPipe_payload_size;
  wire       [3:0]    toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_validPipe_payload_cache;
  wire       [2:0]    toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_validPipe_payload_prot;
  reg                 toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_rValid;
  wire                toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_validPipe_fire;
  wire                toplevel_axi_vgaCtrl_io_axi_ar_halfPipe_valid;
  wire                toplevel_axi_vgaCtrl_io_axi_ar_halfPipe_ready;
  wire       [31:0]   toplevel_axi_vgaCtrl_io_axi_ar_halfPipe_payload_addr;
  wire       [7:0]    toplevel_axi_vgaCtrl_io_axi_ar_halfPipe_payload_len;
  wire       [2:0]    toplevel_axi_vgaCtrl_io_axi_ar_halfPipe_payload_size;
  wire       [3:0]    toplevel_axi_vgaCtrl_io_axi_ar_halfPipe_payload_cache;
  wire       [2:0]    toplevel_axi_vgaCtrl_io_axi_ar_halfPipe_payload_prot;
  reg                 toplevel_axi_vgaCtrl_io_axi_ar_rValid;
  wire                toplevel_axi_vgaCtrl_io_axi_ar_halfPipe_fire;
  reg        [31:0]   toplevel_axi_vgaCtrl_io_axi_ar_rData_addr;
  reg        [7:0]    toplevel_axi_vgaCtrl_io_axi_ar_rData_len;
  reg        [2:0]    toplevel_axi_vgaCtrl_io_axi_ar_rData_size;
  reg        [3:0]    toplevel_axi_vgaCtrl_io_axi_ar_rData_cache;
  reg        [2:0]    toplevel_axi_vgaCtrl_io_axi_ar_rData_prot;
  wire       [3:0]    _zz_io_inputs_1_ar_payload_id;
  wire                toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_valid;
  wire                toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_ready;
  wire       [31:0]   toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_payload_addr;
  wire       [4:0]    toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_payload_id;
  wire       [7:0]    toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_payload_len;
  wire       [2:0]    toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_payload_size;
  wire       [1:0]    toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_payload_burst;
  wire       [0:0]    toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_payload_lock;
  wire       [3:0]    toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_payload_cache;
  wire       [2:0]    toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_payload_prot;
  reg                 toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rValid;
  wire                toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_fire;
  reg        [31:0]   toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rData_addr;
  reg        [4:0]    toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rData_id;
  reg        [7:0]    toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rData_len;
  reg        [2:0]    toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rData_size;
  reg        [1:0]    toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rData_burst;
  reg        [0:0]    toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rData_lock;
  reg        [3:0]    toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rData_cache;
  reg        [2:0]    toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rData_prot;

  Axi4ToApb3Bridge axi_apbBridge (
    .io_axi_aw_valid         (toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_valid             ), //i
    .io_axi_aw_ready         (axi_apbBridge_io_axi_aw_ready                                                ), //o
    .io_axi_aw_payload_addr  (axi_apbBridge_io_axi_aw_payload_addr[19:0]                                   ), //i
    .io_axi_aw_payload_id    (axi_apbBridge_io_axi_aw_payload_id[4:0]                                      ), //i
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
    .io_axi_b_payload_id     (axi_apbBridge_io_axi_b_payload_id[4:0]                                       ), //o
    .io_axi_b_payload_resp   (axi_apbBridge_io_axi_b_payload_resp[1:0]                                     ), //o
    .io_axi_ar_valid         (toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_valid              ), //i
    .io_axi_ar_ready         (axi_apbBridge_io_axi_ar_ready                                                ), //o
    .io_axi_ar_payload_addr  (axi_apbBridge_io_axi_ar_payload_addr[19:0]                                   ), //i
    .io_axi_ar_payload_id    (axi_apbBridge_io_axi_ar_payload_id[4:0]                                      ), //i
    .io_axi_ar_payload_len   (toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_len[7:0]   ), //i
    .io_axi_ar_payload_size  (toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_size[2:0]  ), //i
    .io_axi_ar_payload_burst (toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_burst[1:0] ), //i
    .io_axi_ar_payload_lock  (toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_lock       ), //i
    .io_axi_ar_payload_cache (toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_cache[3:0] ), //i
    .io_axi_ar_payload_prot  (toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_prot[2:0]  ), //i
    .io_axi_r_valid          (axi_apbBridge_io_axi_r_valid                                                 ), //o
    .io_axi_r_ready          (axiIn_readOnly_decoder_io_outputs_4_r_ready                                  ), //i
    .io_axi_r_payload_data   (axi_apbBridge_io_axi_r_payload_data[31:0]                                    ), //o
    .io_axi_r_payload_id     (axi_apbBridge_io_axi_r_payload_id[4:0]                                       ), //o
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
  Axi4VgaCtrl axi_vgaCtrl (
    .io_axi_ar_valid         (axi_vgaCtrl_io_axi_ar_valid                             ), //o
    .io_axi_ar_ready         (axi_vgaCtrl_io_axi_ar_ready                             ), //i
    .io_axi_ar_payload_addr  (axi_vgaCtrl_io_axi_ar_payload_addr[31:0]                ), //o
    .io_axi_ar_payload_len   (axi_vgaCtrl_io_axi_ar_payload_len[7:0]                  ), //o
    .io_axi_ar_payload_size  (axi_vgaCtrl_io_axi_ar_payload_size[2:0]                 ), //o
    .io_axi_ar_payload_cache (axi_vgaCtrl_io_axi_ar_payload_cache[3:0]                ), //o
    .io_axi_ar_payload_prot  (axi_vgaCtrl_io_axi_ar_payload_prot[2:0]                 ), //o
    .io_axi_r_valid          (axi_vgaCtrl_io_axi_decoder_io_input_r_valid             ), //i
    .io_axi_r_ready          (axi_vgaCtrl_io_axi_r_ready                              ), //o
    .io_axi_r_payload_data   (axi_vgaCtrl_io_axi_decoder_io_input_r_payload_data[31:0]), //i
    .io_axi_r_payload_last   (axi_vgaCtrl_io_axi_decoder_io_input_r_payload_last      ), //i
    .io_apb_PADDR            (axi_vgaCtrl_io_apb_PADDR[7:0]                           ), //i
    .io_apb_PSEL             (apb3Router_1_io_outputs_0_PSEL                          ), //i
    .io_apb_PENABLE          (apb3Router_1_io_outputs_0_PENABLE                       ), //i
    .io_apb_PREADY           (axi_vgaCtrl_io_apb_PREADY                               ), //o
    .io_apb_PWRITE           (apb3Router_1_io_outputs_0_PWRITE                        ), //i
    .io_apb_PWDATA           (apb3Router_1_io_outputs_0_PWDATA[31:0]                  ), //i
    .io_apb_PRDATA           (axi_vgaCtrl_io_apb_PRDATA[31:0]                         ), //o
    .io_vga_vSync            (axi_vgaCtrl_io_vga_vSync                                ), //o
    .io_vga_hSync            (axi_vgaCtrl_io_vga_hSync                                ), //o
    .io_vga_colorEn          (axi_vgaCtrl_io_vga_colorEn                              ), //o
    .io_vga_color_r          (axi_vgaCtrl_io_vga_color_r[2:0]                         ), //o
    .io_vga_color_g          (axi_vgaCtrl_io_vga_color_g[2:0]                         ), //o
    .io_vga_color_b          (axi_vgaCtrl_io_vga_color_b[1:0]                         ), //o
    .clk                     (clk                                                     ), //i
    .resetn                  (resetn                                                  ), //i
    .vgaclk                  (vgaclk                                                  ), //i
    .io_vgarstn              (io_vgarstn                                              )  //i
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
    .io_outputs_0_r_valid          (axi4ReadOnlyArbiter_1_io_inputs_0_r_valid                     ), //i
    .io_outputs_0_r_ready          (axiIn_readOnly_decoder_io_outputs_0_r_ready                   ), //o
    .io_outputs_0_r_payload_data   (axi4ReadOnlyArbiter_1_io_inputs_0_r_payload_data[31:0]        ), //i
    .io_outputs_0_r_payload_id     (axi4ReadOnlyArbiter_1_io_inputs_0_r_payload_id[3:0]           ), //i
    .io_outputs_0_r_payload_resp   (axi4ReadOnlyArbiter_1_io_inputs_0_r_payload_resp[1:0]         ), //i
    .io_outputs_0_r_payload_last   (axi4ReadOnlyArbiter_1_io_inputs_0_r_payload_last              ), //i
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
    .io_outputs_4_r_payload_id     (axiIn_readOnly_decoder_io_outputs_4_r_payload_id[3:0]         ), //i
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
    .io_outputs_4_b_payload_id     (axiIn_writeOnly_decoder_io_outputs_4_b_payload_id[3:0]         ), //i
    .io_outputs_4_b_payload_resp   (axi_apbBridge_io_axi_b_payload_resp[1:0]                       ), //i
    .clk                           (clk                                                            ), //i
    .resetn                        (resetn                                                         )  //i
  );
  Axi4ReadOnlyDecoder_1 axi_vgaCtrl_io_axi_decoder (
    .io_input_ar_valid             (toplevel_axi_vgaCtrl_io_axi_ar_halfPipe_valid                     ), //i
    .io_input_ar_ready             (axi_vgaCtrl_io_axi_decoder_io_input_ar_ready                      ), //o
    .io_input_ar_payload_addr      (toplevel_axi_vgaCtrl_io_axi_ar_halfPipe_payload_addr[31:0]        ), //i
    .io_input_ar_payload_len       (toplevel_axi_vgaCtrl_io_axi_ar_halfPipe_payload_len[7:0]          ), //i
    .io_input_ar_payload_size      (toplevel_axi_vgaCtrl_io_axi_ar_halfPipe_payload_size[2:0]         ), //i
    .io_input_ar_payload_cache     (toplevel_axi_vgaCtrl_io_axi_ar_halfPipe_payload_cache[3:0]        ), //i
    .io_input_ar_payload_prot      (toplevel_axi_vgaCtrl_io_axi_ar_halfPipe_payload_prot[2:0]         ), //i
    .io_input_r_valid              (axi_vgaCtrl_io_axi_decoder_io_input_r_valid                       ), //o
    .io_input_r_ready              (axi_vgaCtrl_io_axi_r_ready                                        ), //i
    .io_input_r_payload_data       (axi_vgaCtrl_io_axi_decoder_io_input_r_payload_data[31:0]          ), //o
    .io_input_r_payload_last       (axi_vgaCtrl_io_axi_decoder_io_input_r_payload_last                ), //o
    .io_outputs_0_ar_valid         (axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_valid                  ), //o
    .io_outputs_0_ar_ready         (toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_validPipe_fire), //i
    .io_outputs_0_ar_payload_addr  (axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_payload_addr[31:0]     ), //o
    .io_outputs_0_ar_payload_len   (axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_payload_len[7:0]       ), //o
    .io_outputs_0_ar_payload_size  (axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_payload_size[2:0]      ), //o
    .io_outputs_0_ar_payload_cache (axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_payload_cache[3:0]     ), //o
    .io_outputs_0_ar_payload_prot  (axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_payload_prot[2:0]      ), //o
    .io_outputs_0_r_valid          (axi4ReadOnlyArbiter_1_io_inputs_1_r_valid                         ), //i
    .io_outputs_0_r_ready          (axi_vgaCtrl_io_axi_decoder_io_outputs_0_r_ready                   ), //o
    .io_outputs_0_r_payload_data   (axi4ReadOnlyArbiter_1_io_inputs_1_r_payload_data[31:0]            ), //i
    .io_outputs_0_r_payload_last   (axi4ReadOnlyArbiter_1_io_inputs_1_r_payload_last                  ), //i
    .clk                           (clk                                                               ), //i
    .resetn                        (resetn                                                            )  //i
  );
  Axi4ReadOnlyArbiter axi4ReadOnlyArbiter_1 (
    .io_inputs_0_ar_valid         (toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_valid                 ), //i
    .io_inputs_0_ar_ready         (axi4ReadOnlyArbiter_1_io_inputs_0_ar_ready                                      ), //o
    .io_inputs_0_ar_payload_addr  (toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_addr[31:0]    ), //i
    .io_inputs_0_ar_payload_id    (toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_id[3:0]       ), //i
    .io_inputs_0_ar_payload_len   (toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_len[7:0]      ), //i
    .io_inputs_0_ar_payload_size  (toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_size[2:0]     ), //i
    .io_inputs_0_ar_payload_burst (toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_burst[1:0]    ), //i
    .io_inputs_0_ar_payload_lock  (toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_lock          ), //i
    .io_inputs_0_ar_payload_cache (toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_cache[3:0]    ), //i
    .io_inputs_0_ar_payload_prot  (toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_payload_prot[2:0]     ), //i
    .io_inputs_0_r_valid          (axi4ReadOnlyArbiter_1_io_inputs_0_r_valid                                       ), //o
    .io_inputs_0_r_ready          (axiIn_readOnly_decoder_io_outputs_0_r_ready                                     ), //i
    .io_inputs_0_r_payload_data   (axi4ReadOnlyArbiter_1_io_inputs_0_r_payload_data[31:0]                          ), //o
    .io_inputs_0_r_payload_id     (axi4ReadOnlyArbiter_1_io_inputs_0_r_payload_id[3:0]                             ), //o
    .io_inputs_0_r_payload_resp   (axi4ReadOnlyArbiter_1_io_inputs_0_r_payload_resp[1:0]                           ), //o
    .io_inputs_0_r_payload_last   (axi4ReadOnlyArbiter_1_io_inputs_0_r_payload_last                                ), //o
    .io_inputs_1_ar_valid         (toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_validPipe_valid             ), //i
    .io_inputs_1_ar_ready         (axi4ReadOnlyArbiter_1_io_inputs_1_ar_ready                                      ), //o
    .io_inputs_1_ar_payload_addr  (toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_validPipe_payload_addr[31:0]), //i
    .io_inputs_1_ar_payload_id    (_zz_io_inputs_1_ar_payload_id[3:0]                                              ), //i
    .io_inputs_1_ar_payload_len   (toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_validPipe_payload_len[7:0]  ), //i
    .io_inputs_1_ar_payload_size  (toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_validPipe_payload_size[2:0] ), //i
    .io_inputs_1_ar_payload_burst (2'b01                                                                           ), //i
    .io_inputs_1_ar_payload_lock  (1'b0                                                                            ), //i
    .io_inputs_1_ar_payload_cache (toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_validPipe_payload_cache[3:0]), //i
    .io_inputs_1_ar_payload_prot  (toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_validPipe_payload_prot[2:0] ), //i
    .io_inputs_1_r_valid          (axi4ReadOnlyArbiter_1_io_inputs_1_r_valid                                       ), //o
    .io_inputs_1_r_ready          (axi_vgaCtrl_io_axi_decoder_io_outputs_0_r_ready                                 ), //i
    .io_inputs_1_r_payload_data   (axi4ReadOnlyArbiter_1_io_inputs_1_r_payload_data[31:0]                          ), //o
    .io_inputs_1_r_payload_id     (axi4ReadOnlyArbiter_1_io_inputs_1_r_payload_id[3:0]                             ), //o
    .io_inputs_1_r_payload_resp   (axi4ReadOnlyArbiter_1_io_inputs_1_r_payload_resp[1:0]                           ), //o
    .io_inputs_1_r_payload_last   (axi4ReadOnlyArbiter_1_io_inputs_1_r_payload_last                                ), //o
    .io_output_ar_valid           (axi4ReadOnlyArbiter_1_io_output_ar_valid                                        ), //o
    .io_output_ar_ready           (axi4ReadOnlyArbiter_1_io_output_ar_ready                                        ), //i
    .io_output_ar_payload_addr    (axi4ReadOnlyArbiter_1_io_output_ar_payload_addr[31:0]                           ), //o
    .io_output_ar_payload_id      (axi4ReadOnlyArbiter_1_io_output_ar_payload_id[4:0]                              ), //o
    .io_output_ar_payload_len     (axi4ReadOnlyArbiter_1_io_output_ar_payload_len[7:0]                             ), //o
    .io_output_ar_payload_size    (axi4ReadOnlyArbiter_1_io_output_ar_payload_size[2:0]                            ), //o
    .io_output_ar_payload_burst   (axi4ReadOnlyArbiter_1_io_output_ar_payload_burst[1:0]                           ), //o
    .io_output_ar_payload_lock    (axi4ReadOnlyArbiter_1_io_output_ar_payload_lock                                 ), //o
    .io_output_ar_payload_cache   (axi4ReadOnlyArbiter_1_io_output_ar_payload_cache[3:0]                           ), //o
    .io_output_ar_payload_prot    (axi4ReadOnlyArbiter_1_io_output_ar_payload_prot[2:0]                            ), //o
    .io_output_r_valid            (axiOut_0_rvalid                                                                 ), //i
    .io_output_r_ready            (axi4ReadOnlyArbiter_1_io_output_r_ready                                         ), //o
    .io_output_r_payload_data     (axiOut_0_rdata[31:0]                                                            ), //i
    .io_output_r_payload_id       (axiOut_0_rid[4:0]                                                               ), //i
    .io_output_r_payload_resp     (axiOut_0_rresp[1:0]                                                             ), //i
    .io_output_r_payload_last     (axiOut_0_rlast                                                                  ), //i
    .clk                          (clk                                                                             ), //i
    .resetn                       (resetn                                                                          )  //i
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
    .io_output_PSEL      (io_apb_decoder_io_output_PSEL        ), //o
    .io_output_PENABLE   (io_apb_decoder_io_output_PENABLE     ), //o
    .io_output_PREADY    (apb3Router_1_io_input_PREADY         ), //i
    .io_output_PWRITE    (io_apb_decoder_io_output_PWRITE      ), //o
    .io_output_PWDATA    (io_apb_decoder_io_output_PWDATA[31:0]), //o
    .io_output_PRDATA    (apb3Router_1_io_input_PRDATA[31:0]   ), //i
    .io_output_PSLVERROR (apb3Router_1_io_input_PSLVERROR      )  //i
  );
  Apb3Router apb3Router_1 (
    .io_input_PADDR         (io_apb_decoder_io_output_PADDR[19:0]  ), //i
    .io_input_PSEL          (io_apb_decoder_io_output_PSEL         ), //i
    .io_input_PENABLE       (io_apb_decoder_io_output_PENABLE      ), //i
    .io_input_PREADY        (apb3Router_1_io_input_PREADY          ), //o
    .io_input_PWRITE        (io_apb_decoder_io_output_PWRITE       ), //i
    .io_input_PWDATA        (io_apb_decoder_io_output_PWDATA[31:0] ), //i
    .io_input_PRDATA        (apb3Router_1_io_input_PRDATA[31:0]    ), //o
    .io_input_PSLVERROR     (apb3Router_1_io_input_PSLVERROR       ), //o
    .io_outputs_0_PADDR     (apb3Router_1_io_outputs_0_PADDR[19:0] ), //o
    .io_outputs_0_PSEL      (apb3Router_1_io_outputs_0_PSEL        ), //o
    .io_outputs_0_PENABLE   (apb3Router_1_io_outputs_0_PENABLE     ), //o
    .io_outputs_0_PREADY    (axi_vgaCtrl_io_apb_PREADY             ), //i
    .io_outputs_0_PWRITE    (apb3Router_1_io_outputs_0_PWRITE      ), //o
    .io_outputs_0_PWDATA    (apb3Router_1_io_outputs_0_PWDATA[31:0]), //o
    .io_outputs_0_PRDATA    (axi_vgaCtrl_io_apb_PRDATA[31:0]       ), //i
    .io_outputs_0_PSLVERROR (1'b0                                  ), //i
    .clk                    (clk                                   ), //i
    .resetn                 (resetn                                )  //i
  );
  assign videoclk = (! vgaclk);
  assign axiOut_0_arvalid = toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_valid;
  assign axiOut_0_araddr = toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_payload_addr;
  assign axiOut_0_arid = toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_payload_id;
  assign axiOut_0_arlen = toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_payload_len;
  assign axiOut_0_arsize = toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_payload_size;
  assign axiOut_0_arburst = toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_payload_burst;
  assign axiOut_0_arlock = toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_payload_lock;
  assign axiOut_0_arcache = toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_payload_cache;
  assign axiOut_0_arprot = toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_payload_prot;
  assign axiOut_0_rready = axi4ReadOnlyArbiter_1_io_output_r_ready;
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
  assign axi_apbBridge_io_axi_ar_payload_id = {1'd0, toplevel_axiIn_readOnly_decoder_io_outputs_4_ar_validPipe_payload_id};
  assign axi_apbBridge_io_axi_aw_payload_addr = toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_payload_addr[19:0];
  assign axi_apbBridge_io_axi_aw_payload_id = {1'd0, toplevel_axiIn_writeOnly_decoder_io_outputs_4_aw_validPipe_payload_id};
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
  assign toplevel_axiIn_readOnly_decoder_io_outputs_0_ar_validPipe_ready = axi4ReadOnlyArbiter_1_io_inputs_0_ar_ready;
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
  assign axiIn_readOnly_decoder_io_outputs_4_r_payload_id = axi_apbBridge_io_axi_r_payload_id[3:0];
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
  assign axiIn_writeOnly_decoder_io_outputs_4_b_payload_id = axi_apbBridge_io_axi_b_payload_id[3:0];
  assign axiIn_writeOnly_aw_ready = axiIn_writeOnly_decoder_io_input_aw_ready;
  assign axiIn_writeOnly_w_ready = axiIn_writeOnly_decoder_io_input_w_ready;
  assign axiIn_writeOnly_b_valid = axiIn_writeOnly_decoder_io_input_b_valid;
  assign axiIn_writeOnly_b_payload_id = axiIn_writeOnly_decoder_io_input_b_payload_id;
  assign axiIn_writeOnly_b_payload_resp = axiIn_writeOnly_decoder_io_input_b_payload_resp;
  assign toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_validPipe_fire = (toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_validPipe_valid && toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_validPipe_ready);
  assign toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_validPipe_valid = toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_rValid;
  assign toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_validPipe_payload_addr = axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_payload_addr;
  assign toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_validPipe_payload_len = axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_payload_len;
  assign toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_validPipe_payload_size = axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_payload_size;
  assign toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_validPipe_payload_cache = axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_payload_cache;
  assign toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_validPipe_payload_prot = axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_payload_prot;
  assign toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_validPipe_ready = axi4ReadOnlyArbiter_1_io_inputs_1_ar_ready;
  assign toplevel_axi_vgaCtrl_io_axi_ar_halfPipe_fire = (toplevel_axi_vgaCtrl_io_axi_ar_halfPipe_valid && toplevel_axi_vgaCtrl_io_axi_ar_halfPipe_ready);
  assign axi_vgaCtrl_io_axi_ar_ready = (! toplevel_axi_vgaCtrl_io_axi_ar_rValid);
  assign toplevel_axi_vgaCtrl_io_axi_ar_halfPipe_valid = toplevel_axi_vgaCtrl_io_axi_ar_rValid;
  assign toplevel_axi_vgaCtrl_io_axi_ar_halfPipe_payload_addr = toplevel_axi_vgaCtrl_io_axi_ar_rData_addr;
  assign toplevel_axi_vgaCtrl_io_axi_ar_halfPipe_payload_len = toplevel_axi_vgaCtrl_io_axi_ar_rData_len;
  assign toplevel_axi_vgaCtrl_io_axi_ar_halfPipe_payload_size = toplevel_axi_vgaCtrl_io_axi_ar_rData_size;
  assign toplevel_axi_vgaCtrl_io_axi_ar_halfPipe_payload_cache = toplevel_axi_vgaCtrl_io_axi_ar_rData_cache;
  assign toplevel_axi_vgaCtrl_io_axi_ar_halfPipe_payload_prot = toplevel_axi_vgaCtrl_io_axi_ar_rData_prot;
  assign toplevel_axi_vgaCtrl_io_axi_ar_halfPipe_ready = axi_vgaCtrl_io_axi_decoder_io_input_ar_ready;
  assign _zz_io_inputs_1_ar_payload_id[3 : 0] = 4'b0000;
  assign toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_fire = (toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_valid && toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_ready);
  assign axi4ReadOnlyArbiter_1_io_output_ar_ready = (! toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rValid);
  assign toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_valid = toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rValid;
  assign toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_payload_addr = toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rData_addr;
  assign toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_payload_id = toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rData_id;
  assign toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_payload_len = toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rData_len;
  assign toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_payload_size = toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rData_size;
  assign toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_payload_burst = toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rData_burst;
  assign toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_payload_lock = toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rData_lock;
  assign toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_payload_cache = toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rData_cache;
  assign toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_payload_prot = toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rData_prot;
  assign toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_ready = axiOut_0_arready;
  assign axi_vgaCtrl_io_apb_PADDR = apb3Router_1_io_outputs_0_PADDR[7:0];
  assign io_vga_vSync = axi_vgaCtrl_io_vga_vSync;
  assign io_vga_hSync = axi_vgaCtrl_io_vga_hSync;
  assign io_vga_colorEn = axi_vgaCtrl_io_vga_colorEn;
  assign io_vga_color_r = axi_vgaCtrl_io_vga_color_r;
  assign io_vga_color_g = axi_vgaCtrl_io_vga_color_g;
  assign io_vga_color_b = axi_vgaCtrl_io_vga_color_b;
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
      toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_rValid <= 1'b0;
      toplevel_axi_vgaCtrl_io_axi_ar_rValid <= 1'b0;
      toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rValid <= 1'b0;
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
      if(axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_valid) begin
        toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_rValid <= 1'b1;
      end
      if(toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_validPipe_fire) begin
        toplevel_axi_vgaCtrl_io_axi_decoder_io_outputs_0_ar_rValid <= 1'b0;
      end
      if(axi_vgaCtrl_io_axi_ar_valid) begin
        toplevel_axi_vgaCtrl_io_axi_ar_rValid <= 1'b1;
      end
      if(toplevel_axi_vgaCtrl_io_axi_ar_halfPipe_fire) begin
        toplevel_axi_vgaCtrl_io_axi_ar_rValid <= 1'b0;
      end
      if(axi4ReadOnlyArbiter_1_io_output_ar_valid) begin
        toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rValid <= 1'b1;
      end
      if(toplevel_axi4ReadOnlyArbiter_1_io_output_ar_halfPipe_fire) begin
        toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rValid <= 1'b0;
      end
    end
  end

  always @(posedge clk) begin
    if(axi_vgaCtrl_io_axi_ar_ready) begin
      toplevel_axi_vgaCtrl_io_axi_ar_rData_addr <= axi_vgaCtrl_io_axi_ar_payload_addr;
      toplevel_axi_vgaCtrl_io_axi_ar_rData_len <= axi_vgaCtrl_io_axi_ar_payload_len;
      toplevel_axi_vgaCtrl_io_axi_ar_rData_size <= axi_vgaCtrl_io_axi_ar_payload_size;
      toplevel_axi_vgaCtrl_io_axi_ar_rData_cache <= axi_vgaCtrl_io_axi_ar_payload_cache;
      toplevel_axi_vgaCtrl_io_axi_ar_rData_prot <= axi_vgaCtrl_io_axi_ar_payload_prot;
    end
    if(axi4ReadOnlyArbiter_1_io_output_ar_ready) begin
      toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rData_addr <= axi4ReadOnlyArbiter_1_io_output_ar_payload_addr;
      toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rData_id <= axi4ReadOnlyArbiter_1_io_output_ar_payload_id;
      toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rData_len <= axi4ReadOnlyArbiter_1_io_output_ar_payload_len;
      toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rData_size <= axi4ReadOnlyArbiter_1_io_output_ar_payload_size;
      toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rData_burst <= axi4ReadOnlyArbiter_1_io_output_ar_payload_burst;
      toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rData_lock <= axi4ReadOnlyArbiter_1_io_output_ar_payload_lock;
      toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rData_cache <= axi4ReadOnlyArbiter_1_io_output_ar_payload_cache;
      toplevel_axi4ReadOnlyArbiter_1_io_output_ar_rData_prot <= axi4ReadOnlyArbiter_1_io_output_ar_payload_prot;
    end
  end


endmodule

module Apb3Router (
  input  wire [19:0]   io_input_PADDR,
  input  wire [0:0]    io_input_PSEL,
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
  input  wire          clk,
  input  wire          resetn
);


  assign io_outputs_0_PADDR = io_input_PADDR;
  assign io_outputs_0_PENABLE = io_input_PENABLE;
  assign io_outputs_0_PSEL[0] = io_input_PSEL[0];
  assign io_outputs_0_PWRITE = io_input_PWRITE;
  assign io_outputs_0_PWDATA = io_input_PWDATA;
  assign io_input_PREADY = io_outputs_0_PREADY;
  assign io_input_PRDATA = io_outputs_0_PRDATA;
  assign io_input_PSLVERROR = io_outputs_0_PSLVERROR;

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
  output wire [0:0]    io_output_PSEL,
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
  assign io_output_PSEL[0] = (((io_input_PADDR & (~ 20'h00fff)) == 20'h10000) && io_input_PSEL[0]);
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

  assign when_Apb3Decoder_l88 = (io_input_PSEL[0] && (io_output_PSEL == 1'b0));

endmodule

module Axi4ReadOnlyArbiter (
  input  wire          io_inputs_0_ar_valid,
  output wire          io_inputs_0_ar_ready,
  input  wire [31:0]   io_inputs_0_ar_payload_addr,
  input  wire [3:0]    io_inputs_0_ar_payload_id,
  input  wire [7:0]    io_inputs_0_ar_payload_len,
  input  wire [2:0]    io_inputs_0_ar_payload_size,
  input  wire [1:0]    io_inputs_0_ar_payload_burst,
  input  wire [0:0]    io_inputs_0_ar_payload_lock,
  input  wire [3:0]    io_inputs_0_ar_payload_cache,
  input  wire [2:0]    io_inputs_0_ar_payload_prot,
  output wire          io_inputs_0_r_valid,
  input  wire          io_inputs_0_r_ready,
  output wire [31:0]   io_inputs_0_r_payload_data,
  output wire [3:0]    io_inputs_0_r_payload_id,
  output wire [1:0]    io_inputs_0_r_payload_resp,
  output wire          io_inputs_0_r_payload_last,
  input  wire          io_inputs_1_ar_valid,
  output wire          io_inputs_1_ar_ready,
  input  wire [31:0]   io_inputs_1_ar_payload_addr,
  input  wire [3:0]    io_inputs_1_ar_payload_id,
  input  wire [7:0]    io_inputs_1_ar_payload_len,
  input  wire [2:0]    io_inputs_1_ar_payload_size,
  input  wire [1:0]    io_inputs_1_ar_payload_burst,
  input  wire [0:0]    io_inputs_1_ar_payload_lock,
  input  wire [3:0]    io_inputs_1_ar_payload_cache,
  input  wire [2:0]    io_inputs_1_ar_payload_prot,
  output wire          io_inputs_1_r_valid,
  input  wire          io_inputs_1_r_ready,
  output wire [31:0]   io_inputs_1_r_payload_data,
  output wire [3:0]    io_inputs_1_r_payload_id,
  output wire [1:0]    io_inputs_1_r_payload_resp,
  output wire          io_inputs_1_r_payload_last,
  output wire          io_output_ar_valid,
  input  wire          io_output_ar_ready,
  output wire [31:0]   io_output_ar_payload_addr,
  output wire [4:0]    io_output_ar_payload_id,
  output wire [7:0]    io_output_ar_payload_len,
  output wire [2:0]    io_output_ar_payload_size,
  output wire [1:0]    io_output_ar_payload_burst,
  output wire [0:0]    io_output_ar_payload_lock,
  output wire [3:0]    io_output_ar_payload_cache,
  output wire [2:0]    io_output_ar_payload_prot,
  input  wire          io_output_r_valid,
  output wire          io_output_r_ready,
  input  wire [31:0]   io_output_r_payload_data,
  input  wire [4:0]    io_output_r_payload_id,
  input  wire [1:0]    io_output_r_payload_resp,
  input  wire          io_output_r_payload_last,
  input  wire          clk,
  input  wire          resetn
);

  wire                cmdArbiter_io_inputs_0_ready;
  wire                cmdArbiter_io_inputs_1_ready;
  wire                cmdArbiter_io_output_valid;
  wire       [31:0]   cmdArbiter_io_output_payload_addr;
  wire       [3:0]    cmdArbiter_io_output_payload_id;
  wire       [7:0]    cmdArbiter_io_output_payload_len;
  wire       [2:0]    cmdArbiter_io_output_payload_size;
  wire       [1:0]    cmdArbiter_io_output_payload_burst;
  wire       [0:0]    cmdArbiter_io_output_payload_lock;
  wire       [3:0]    cmdArbiter_io_output_payload_cache;
  wire       [2:0]    cmdArbiter_io_output_payload_prot;
  wire       [0:0]    cmdArbiter_io_chosen;
  wire       [1:0]    cmdArbiter_io_chosenOH;
  reg                 _zz_io_output_r_ready;
  wire       [0:0]    readRspIndex;
  wire                readRspSels_0;
  wire                readRspSels_1;

  StreamArbiter cmdArbiter (
    .io_inputs_0_valid         (io_inputs_0_ar_valid                   ), //i
    .io_inputs_0_ready         (cmdArbiter_io_inputs_0_ready           ), //o
    .io_inputs_0_payload_addr  (io_inputs_0_ar_payload_addr[31:0]      ), //i
    .io_inputs_0_payload_id    (io_inputs_0_ar_payload_id[3:0]         ), //i
    .io_inputs_0_payload_len   (io_inputs_0_ar_payload_len[7:0]        ), //i
    .io_inputs_0_payload_size  (io_inputs_0_ar_payload_size[2:0]       ), //i
    .io_inputs_0_payload_burst (io_inputs_0_ar_payload_burst[1:0]      ), //i
    .io_inputs_0_payload_lock  (io_inputs_0_ar_payload_lock            ), //i
    .io_inputs_0_payload_cache (io_inputs_0_ar_payload_cache[3:0]      ), //i
    .io_inputs_0_payload_prot  (io_inputs_0_ar_payload_prot[2:0]       ), //i
    .io_inputs_1_valid         (io_inputs_1_ar_valid                   ), //i
    .io_inputs_1_ready         (cmdArbiter_io_inputs_1_ready           ), //o
    .io_inputs_1_payload_addr  (io_inputs_1_ar_payload_addr[31:0]      ), //i
    .io_inputs_1_payload_id    (io_inputs_1_ar_payload_id[3:0]         ), //i
    .io_inputs_1_payload_len   (io_inputs_1_ar_payload_len[7:0]        ), //i
    .io_inputs_1_payload_size  (io_inputs_1_ar_payload_size[2:0]       ), //i
    .io_inputs_1_payload_burst (io_inputs_1_ar_payload_burst[1:0]      ), //i
    .io_inputs_1_payload_lock  (io_inputs_1_ar_payload_lock            ), //i
    .io_inputs_1_payload_cache (io_inputs_1_ar_payload_cache[3:0]      ), //i
    .io_inputs_1_payload_prot  (io_inputs_1_ar_payload_prot[2:0]       ), //i
    .io_output_valid           (cmdArbiter_io_output_valid             ), //o
    .io_output_ready           (io_output_ar_ready                     ), //i
    .io_output_payload_addr    (cmdArbiter_io_output_payload_addr[31:0]), //o
    .io_output_payload_id      (cmdArbiter_io_output_payload_id[3:0]   ), //o
    .io_output_payload_len     (cmdArbiter_io_output_payload_len[7:0]  ), //o
    .io_output_payload_size    (cmdArbiter_io_output_payload_size[2:0] ), //o
    .io_output_payload_burst   (cmdArbiter_io_output_payload_burst[1:0]), //o
    .io_output_payload_lock    (cmdArbiter_io_output_payload_lock      ), //o
    .io_output_payload_cache   (cmdArbiter_io_output_payload_cache[3:0]), //o
    .io_output_payload_prot    (cmdArbiter_io_output_payload_prot[2:0] ), //o
    .io_chosen                 (cmdArbiter_io_chosen                   ), //o
    .io_chosenOH               (cmdArbiter_io_chosenOH[1:0]            ), //o
    .clk                       (clk                                    ), //i
    .resetn                    (resetn                                 )  //i
  );
  always @(*) begin
    case(readRspIndex)
      1'b0 : _zz_io_output_r_ready = io_inputs_0_r_ready;
      default : _zz_io_output_r_ready = io_inputs_1_r_ready;
    endcase
  end

  assign io_inputs_0_ar_ready = cmdArbiter_io_inputs_0_ready;
  assign io_inputs_1_ar_ready = cmdArbiter_io_inputs_1_ready;
  assign io_output_ar_valid = cmdArbiter_io_output_valid;
  assign io_output_ar_payload_addr = cmdArbiter_io_output_payload_addr;
  assign io_output_ar_payload_len = cmdArbiter_io_output_payload_len;
  assign io_output_ar_payload_size = cmdArbiter_io_output_payload_size;
  assign io_output_ar_payload_burst = cmdArbiter_io_output_payload_burst;
  assign io_output_ar_payload_lock = cmdArbiter_io_output_payload_lock;
  assign io_output_ar_payload_cache = cmdArbiter_io_output_payload_cache;
  assign io_output_ar_payload_prot = cmdArbiter_io_output_payload_prot;
  assign io_output_ar_payload_id = {cmdArbiter_io_chosen,cmdArbiter_io_output_payload_id};
  assign readRspIndex = io_output_r_payload_id[4 : 4];
  assign readRspSels_0 = (readRspIndex == 1'b0);
  assign readRspSels_1 = (readRspIndex == 1'b1);
  assign io_inputs_0_r_valid = (io_output_r_valid && readRspSels_0);
  assign io_inputs_0_r_payload_data = io_output_r_payload_data;
  assign io_inputs_0_r_payload_resp = io_output_r_payload_resp;
  assign io_inputs_0_r_payload_last = io_output_r_payload_last;
  assign io_inputs_0_r_payload_id = io_output_r_payload_id[3 : 0];
  assign io_inputs_1_r_valid = (io_output_r_valid && readRspSels_1);
  assign io_inputs_1_r_payload_data = io_output_r_payload_data;
  assign io_inputs_1_r_payload_resp = io_output_r_payload_resp;
  assign io_inputs_1_r_payload_last = io_output_r_payload_last;
  assign io_inputs_1_r_payload_id = io_output_r_payload_id[3 : 0];
  assign io_output_r_ready = _zz_io_output_r_ready;

endmodule

module Axi4ReadOnlyDecoder_1 (
  input  wire          io_input_ar_valid,
  output wire          io_input_ar_ready,
  input  wire [31:0]   io_input_ar_payload_addr,
  input  wire [7:0]    io_input_ar_payload_len,
  input  wire [2:0]    io_input_ar_payload_size,
  input  wire [3:0]    io_input_ar_payload_cache,
  input  wire [2:0]    io_input_ar_payload_prot,
  output reg           io_input_r_valid,
  input  wire          io_input_r_ready,
  output wire [31:0]   io_input_r_payload_data,
  output reg           io_input_r_payload_last,
  output wire          io_outputs_0_ar_valid,
  input  wire          io_outputs_0_ar_ready,
  output wire [31:0]   io_outputs_0_ar_payload_addr,
  output wire [7:0]    io_outputs_0_ar_payload_len,
  output wire [2:0]    io_outputs_0_ar_payload_size,
  output wire [3:0]    io_outputs_0_ar_payload_cache,
  output wire [2:0]    io_outputs_0_ar_payload_prot,
  input  wire          io_outputs_0_r_valid,
  output wire          io_outputs_0_r_ready,
  input  wire [31:0]   io_outputs_0_r_payload_data,
  input  wire          io_outputs_0_r_payload_last,
  input  wire          clk,
  input  wire          resetn
);

  wire                errorSlave_io_axi_ar_valid;
  wire                errorSlave_io_axi_ar_ready;
  wire                errorSlave_io_axi_r_valid;
  wire       [31:0]   errorSlave_io_axi_r_payload_data;
  wire                errorSlave_io_axi_r_payload_last;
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
  wire       [0:0]    decodedCmdSels;
  wire                decodedCmdError;
  reg        [0:0]    pendingSels;
  reg                 pendingError;
  wire                allowCmd;

  Axi4ReadOnlyErrorSlave errorSlave (
    .io_axi_ar_valid         (errorSlave_io_axi_ar_valid            ), //i
    .io_axi_ar_ready         (errorSlave_io_axi_ar_ready            ), //o
    .io_axi_ar_payload_addr  (io_input_ar_payload_addr[31:0]        ), //i
    .io_axi_ar_payload_len   (io_input_ar_payload_len[7:0]          ), //i
    .io_axi_ar_payload_size  (io_input_ar_payload_size[2:0]         ), //i
    .io_axi_ar_payload_cache (io_input_ar_payload_cache[3:0]        ), //i
    .io_axi_ar_payload_prot  (io_input_ar_payload_prot[2:0]         ), //i
    .io_axi_r_valid          (errorSlave_io_axi_r_valid             ), //o
    .io_axi_r_ready          (io_input_r_ready                      ), //i
    .io_axi_r_payload_data   (errorSlave_io_axi_r_payload_data[31:0]), //o
    .io_axi_r_payload_last   (errorSlave_io_axi_r_payload_last      ), //o
    .clk                     (clk                                   ), //i
    .resetn                  (resetn                                )  //i
  );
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
  assign decodedCmdSels = (((io_input_ar_payload_addr & (~ 32'h007fffff)) == 32'h1c000000) && io_input_ar_valid);
  assign decodedCmdError = (decodedCmdSels == 1'b0);
  assign allowCmd = ((pendingCmdCounter_value == 3'b000) || ((pendingCmdCounter_value != 3'b111) && (pendingSels == decodedCmdSels)));
  assign io_input_ar_ready = (((|(decodedCmdSels & io_outputs_0_ar_ready)) || (decodedCmdError && errorSlave_io_axi_ar_ready)) && allowCmd);
  assign errorSlave_io_axi_ar_valid = ((io_input_ar_valid && decodedCmdError) && allowCmd);
  assign io_outputs_0_ar_valid = ((io_input_ar_valid && decodedCmdSels[0]) && allowCmd);
  assign io_outputs_0_ar_payload_addr = io_input_ar_payload_addr;
  assign io_outputs_0_ar_payload_len = io_input_ar_payload_len;
  assign io_outputs_0_ar_payload_size = io_input_ar_payload_size;
  assign io_outputs_0_ar_payload_cache = io_input_ar_payload_cache;
  assign io_outputs_0_ar_payload_prot = io_input_ar_payload_prot;
  always @(*) begin
    io_input_r_valid = (|io_outputs_0_r_valid);
    if(errorSlave_io_axi_r_valid) begin
      io_input_r_valid = 1'b1;
    end
  end

  assign io_input_r_payload_data = io_outputs_0_r_payload_data;
  always @(*) begin
    io_input_r_payload_last = io_outputs_0_r_payload_last;
    if(pendingError) begin
      io_input_r_payload_last = errorSlave_io_axi_r_payload_last;
    end
  end

  assign io_outputs_0_r_ready = io_input_r_ready;
  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      pendingCmdCounter_value <= 3'b000;
      pendingSels <= 1'b0;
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
  Axi4ReadOnlyErrorSlave_1 errorSlave (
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

module Axi4VgaCtrl (
  output wire          io_axi_ar_valid,
  input  wire          io_axi_ar_ready,
  output wire [31:0]   io_axi_ar_payload_addr,
  output wire [7:0]    io_axi_ar_payload_len,
  output wire [2:0]    io_axi_ar_payload_size,
  output wire [3:0]    io_axi_ar_payload_cache,
  output wire [2:0]    io_axi_ar_payload_prot,
  input  wire          io_axi_r_valid,
  output wire          io_axi_r_ready,
  input  wire [31:0]   io_axi_r_payload_data,
  input  wire          io_axi_r_payload_last,
  input  wire [7:0]    io_apb_PADDR,
  input  wire [0:0]    io_apb_PSEL,
  input  wire          io_apb_PENABLE,
  output wire          io_apb_PREADY,
  input  wire          io_apb_PWRITE,
  input  wire [31:0]   io_apb_PWDATA,
  output reg  [31:0]   io_apb_PRDATA,
  output wire          io_vga_vSync,
  output wire          io_vga_hSync,
  output wire          io_vga_colorEn,
  output wire [2:0]    io_vga_color_r,
  output wire [2:0]    io_vga_color_g,
  output wire [1:0]    io_vga_color_b,
  input  wire          clk,
  input  wire          resetn,
  input  wire          vgaclk,
  input  wire          io_vgarstn
);

  wire                dma_io_start;
  reg                 dma_io_frame_ready;
  wire                vga_ctrl_io_softReset;
  wire                vga_ctrl_io_pixels_valid;
  wire                dma_io_busy;
  wire                dma_io_mem_cmd_valid;
  wire       [26:0]   dma_io_mem_cmd_payload;
  wire                dma_io_frame_valid;
  wire                dma_io_frame_payload_last;
  wire       [2:0]    dma_io_frame_payload_fragment_r;
  wire       [2:0]    dma_io_frame_payload_fragment_g;
  wire       [1:0]    dma_io_frame_payload_fragment_b;
  wire                run_buffercc_io_dataOut;
  wire                vga_ctrl_io_frameStart;
  wire                vga_ctrl_io_pixels_ready;
  wire                vga_ctrl_io_vga_vSync;
  wire                vga_ctrl_io_vga_hSync;
  wire                vga_ctrl_io_vga_colorEn;
  wire       [2:0]    vga_ctrl_io_vga_color_r;
  wire       [2:0]    vga_ctrl_io_vga_color_g;
  wire       [1:0]    vga_ctrl_io_vga_color_b;
  wire                vga_ctrl_io_error;
  wire                pulseCCByToggle_1_io_pulseOut;
  wire                apbCtrl_readErrorFlag;
  wire                apbCtrl_writeErrorFlag;
  wire                apbCtrl_askWrite;
  wire                apbCtrl_askRead;
  wire                apbCtrl_doWrite;
  wire                apbCtrl_doRead;
  reg                 run;
  reg        [16:0]   _zz_io_size;
  reg        [26:0]   _zz_io_base;
  wire                vga_run;
  reg                 vga_run_regNext;
  reg                 when_Stream_l445;
  reg                 _zz_when_VgaCtrl_l229;
  reg                 _zz_when_VgaCtrl_l230;
  wire                axi_vgaCtrl_dma_io_frame_fire;
  reg                 axi_vgaCtrl_dma_io_frame_payload_first;
  wire                when_VgaCtrl_l218;
  wire                axi_vgaCtrl_dma_io_frame_translated_valid;
  reg                 axi_vgaCtrl_dma_io_frame_translated_ready;
  wire       [2:0]    axi_vgaCtrl_dma_io_frame_translated_payload_r;
  wire       [2:0]    axi_vgaCtrl_dma_io_frame_translated_payload_g;
  wire       [1:0]    axi_vgaCtrl_dma_io_frame_translated_payload_b;
  reg                 axi_vgaCtrl_dma_io_frame_translated_thrown_valid;
  wire                axi_vgaCtrl_dma_io_frame_translated_thrown_ready;
  wire       [2:0]    axi_vgaCtrl_dma_io_frame_translated_thrown_payload_r;
  wire       [2:0]    axi_vgaCtrl_dma_io_frame_translated_thrown_payload_g;
  wire       [1:0]    axi_vgaCtrl_dma_io_frame_translated_thrown_payload_b;
  wire                _zz_axi_vgaCtrl_dma_io_frame_translated_thrown_ready;
  wire                when_VgaCtrl_l225;
  wire                when_VgaCtrl_l229;
  wire                when_VgaCtrl_l230;
  wire                when_Axi4VgaCtrl_l69;
  reg        [11:0]   _zz_io_timings_h_syncStart;
  reg        [11:0]   _zz_io_timings_h_syncEnd;
  reg        [11:0]   _zz_io_timings_h_colorStart;
  reg        [11:0]   _zz_io_timings_h_colorEnd;
  reg        [11:0]   _zz_io_timings_v_syncStart;
  reg        [11:0]   _zz_io_timings_v_syncEnd;
  reg        [11:0]   _zz_io_timings_v_colorStart;
  reg        [11:0]   _zz_io_timings_v_colorEnd;
  reg                 _zz_io_timings_h_polarity;
  reg                 _zz_io_timings_v_polarity;

  VideoDma dma (
    .io_start                    (dma_io_start                        ), //i
    .io_busy                     (dma_io_busy                         ), //o
    .io_base                     (_zz_io_base[26:0]                   ), //i
    .io_size                     (_zz_io_size[16:0]                   ), //i
    .io_mem_cmd_valid            (dma_io_mem_cmd_valid                ), //o
    .io_mem_cmd_ready            (io_axi_ar_ready                     ), //i
    .io_mem_cmd_payload          (dma_io_mem_cmd_payload[26:0]        ), //o
    .io_mem_rsp_valid            (io_axi_r_valid                      ), //i
    .io_mem_rsp_payload_last     (io_axi_r_payload_last               ), //i
    .io_mem_rsp_payload_fragment (io_axi_r_payload_data[31:0]         ), //i
    .io_frame_valid              (dma_io_frame_valid                  ), //o
    .io_frame_ready              (dma_io_frame_ready                  ), //i
    .io_frame_payload_last       (dma_io_frame_payload_last           ), //o
    .io_frame_payload_fragment_r (dma_io_frame_payload_fragment_r[2:0]), //o
    .io_frame_payload_fragment_g (dma_io_frame_payload_fragment_g[2:0]), //o
    .io_frame_payload_fragment_b (dma_io_frame_payload_fragment_b[1:0]), //o
    .clk                         (clk                                 ), //i
    .resetn                      (resetn                              ), //i
    .vgaclk                      (vgaclk                              ), //i
    .io_vgarstn                  (io_vgarstn                          )  //i
  );
  (* keep_hierarchy = "TRUE" *) BufferCC_ run_buffercc (
    .io_dataIn  (run                    ), //i
    .io_dataOut (run_buffercc_io_dataOut), //o
    .vgaclk     (vgaclk                 ), //i
    .io_vgarstn (io_vgarstn             )  //i
  );
  VgaCtrl vga_ctrl (
    .io_softReset            (vga_ctrl_io_softReset                                    ), //i
    .io_timings_h_syncStart  (_zz_io_timings_h_syncStart[11:0]                         ), //i
    .io_timings_h_syncEnd    (_zz_io_timings_h_syncEnd[11:0]                           ), //i
    .io_timings_h_colorStart (_zz_io_timings_h_colorStart[11:0]                        ), //i
    .io_timings_h_colorEnd   (_zz_io_timings_h_colorEnd[11:0]                          ), //i
    .io_timings_h_polarity   (_zz_io_timings_h_polarity                                ), //i
    .io_timings_v_syncStart  (_zz_io_timings_v_syncStart[11:0]                         ), //i
    .io_timings_v_syncEnd    (_zz_io_timings_v_syncEnd[11:0]                           ), //i
    .io_timings_v_colorStart (_zz_io_timings_v_colorStart[11:0]                        ), //i
    .io_timings_v_colorEnd   (_zz_io_timings_v_colorEnd[11:0]                          ), //i
    .io_timings_v_polarity   (_zz_io_timings_v_polarity                                ), //i
    .io_frameStart           (vga_ctrl_io_frameStart                                   ), //o
    .io_pixels_valid         (vga_ctrl_io_pixels_valid                                 ), //i
    .io_pixels_ready         (vga_ctrl_io_pixels_ready                                 ), //o
    .io_pixels_payload_r     (axi_vgaCtrl_dma_io_frame_translated_thrown_payload_r[2:0]), //i
    .io_pixels_payload_g     (axi_vgaCtrl_dma_io_frame_translated_thrown_payload_g[2:0]), //i
    .io_pixels_payload_b     (axi_vgaCtrl_dma_io_frame_translated_thrown_payload_b[1:0]), //i
    .io_vga_vSync            (vga_ctrl_io_vga_vSync                                    ), //o
    .io_vga_hSync            (vga_ctrl_io_vga_hSync                                    ), //o
    .io_vga_colorEn          (vga_ctrl_io_vga_colorEn                                  ), //o
    .io_vga_color_r          (vga_ctrl_io_vga_color_r[2:0]                             ), //o
    .io_vga_color_g          (vga_ctrl_io_vga_color_g[2:0]                             ), //o
    .io_vga_color_b          (vga_ctrl_io_vga_color_b[1:0]                             ), //o
    .io_error                (vga_ctrl_io_error                                        ), //o
    .vgaclk                  (vgaclk                                                   ), //i
    .io_vgarstn              (io_vgarstn                                               )  //i
  );
  PulseCCByToggle pulseCCByToggle_1 (
    .io_pulseIn  (vga_ctrl_io_frameStart       ), //i
    .io_pulseOut (pulseCCByToggle_1_io_pulseOut), //o
    .vgaclk      (vgaclk                       ), //i
    .io_vgarstn  (io_vgarstn                   ), //i
    .clk         (clk                          )  //i
  );
  assign apbCtrl_readErrorFlag = 1'b0;
  assign apbCtrl_writeErrorFlag = 1'b0;
  assign io_apb_PREADY = 1'b1;
  always @(*) begin
    io_apb_PRDATA = 32'h0;
    case(io_apb_PADDR)
      8'h0 : begin
        io_apb_PRDATA[0 : 0] = run;
        io_apb_PRDATA[1 : 1] = dma_io_busy;
      end
      default : begin
      end
    endcase
  end

  assign apbCtrl_askWrite = ((io_apb_PSEL[0] && io_apb_PENABLE) && io_apb_PWRITE);
  assign apbCtrl_askRead = ((io_apb_PSEL[0] && io_apb_PENABLE) && (! io_apb_PWRITE));
  assign apbCtrl_doWrite = (((io_apb_PSEL[0] && io_apb_PENABLE) && io_apb_PREADY) && io_apb_PWRITE);
  assign apbCtrl_doRead = (((io_apb_PSEL[0] && io_apb_PENABLE) && io_apb_PREADY) && (! io_apb_PWRITE));
  assign io_axi_ar_valid = dma_io_mem_cmd_valid;
  assign io_axi_ar_payload_addr = ({5'd0,dma_io_mem_cmd_payload} <<< 3'd5);
  assign io_axi_ar_payload_len = 8'h07;
  assign io_axi_ar_payload_size = 3'b010;
  assign io_axi_ar_payload_cache = 4'b1111;
  assign io_axi_ar_payload_prot = 3'b010;
  assign io_axi_r_ready = 1'b1;
  assign vga_run = run_buffercc_io_dataOut;
  assign axi_vgaCtrl_dma_io_frame_fire = (dma_io_frame_valid && dma_io_frame_ready);
  assign when_VgaCtrl_l218 = (axi_vgaCtrl_dma_io_frame_fire && axi_vgaCtrl_dma_io_frame_payload_first);
  assign axi_vgaCtrl_dma_io_frame_translated_valid = dma_io_frame_valid;
  always @(*) begin
    dma_io_frame_ready = axi_vgaCtrl_dma_io_frame_translated_ready;
    if(when_Axi4VgaCtrl_l69) begin
      dma_io_frame_ready = 1'b1;
    end
  end

  assign axi_vgaCtrl_dma_io_frame_translated_payload_r = dma_io_frame_payload_fragment_r;
  assign axi_vgaCtrl_dma_io_frame_translated_payload_g = dma_io_frame_payload_fragment_g;
  assign axi_vgaCtrl_dma_io_frame_translated_payload_b = dma_io_frame_payload_fragment_b;
  always @(*) begin
    axi_vgaCtrl_dma_io_frame_translated_thrown_valid = axi_vgaCtrl_dma_io_frame_translated_valid;
    if(when_Stream_l445) begin
      axi_vgaCtrl_dma_io_frame_translated_thrown_valid = 1'b0;
    end
  end

  always @(*) begin
    axi_vgaCtrl_dma_io_frame_translated_ready = axi_vgaCtrl_dma_io_frame_translated_thrown_ready;
    if(when_Stream_l445) begin
      axi_vgaCtrl_dma_io_frame_translated_ready = 1'b1;
    end
  end

  assign axi_vgaCtrl_dma_io_frame_translated_thrown_payload_r = axi_vgaCtrl_dma_io_frame_translated_payload_r;
  assign axi_vgaCtrl_dma_io_frame_translated_thrown_payload_g = axi_vgaCtrl_dma_io_frame_translated_payload_g;
  assign axi_vgaCtrl_dma_io_frame_translated_thrown_payload_b = axi_vgaCtrl_dma_io_frame_translated_payload_b;
  assign _zz_axi_vgaCtrl_dma_io_frame_translated_thrown_ready = (! _zz_when_VgaCtrl_l229);
  assign axi_vgaCtrl_dma_io_frame_translated_thrown_ready = (vga_ctrl_io_pixels_ready && _zz_axi_vgaCtrl_dma_io_frame_translated_thrown_ready);
  assign vga_ctrl_io_pixels_valid = (axi_vgaCtrl_dma_io_frame_translated_thrown_valid && _zz_axi_vgaCtrl_dma_io_frame_translated_thrown_ready);
  assign when_VgaCtrl_l225 = (axi_vgaCtrl_dma_io_frame_fire && dma_io_frame_payload_last);
  assign when_VgaCtrl_l229 = ((! _zz_when_VgaCtrl_l229) && (! when_Stream_l445));
  assign when_VgaCtrl_l230 = ((vga_ctrl_io_error || (vga_run && (! vga_run_regNext))) || ((_zz_when_VgaCtrl_l230 && dma_io_frame_valid) && (! axi_vgaCtrl_dma_io_frame_payload_first)));
  assign when_Axi4VgaCtrl_l69 = (! vga_run);
  assign vga_ctrl_io_softReset = (! vga_run);
  assign io_vga_vSync = vga_ctrl_io_vga_vSync;
  assign io_vga_hSync = vga_ctrl_io_vga_hSync;
  assign io_vga_colorEn = vga_ctrl_io_vga_colorEn;
  assign io_vga_color_r = vga_ctrl_io_vga_color_r;
  assign io_vga_color_g = vga_ctrl_io_vga_color_g;
  assign io_vga_color_b = vga_ctrl_io_vga_color_b;
  assign dma_io_start = (pulseCCByToggle_1_io_pulseOut && run);
  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      run <= 1'b0;
      _zz_io_timings_h_polarity <= 1'b0;
      _zz_io_timings_v_polarity <= 1'b0;
    end else begin
      case(io_apb_PADDR)
        8'h0 : begin
          if(apbCtrl_doWrite) begin
            run <= io_apb_PWDATA[0];
          end
        end
        8'h60 : begin
          if(apbCtrl_doWrite) begin
            _zz_io_timings_h_polarity <= io_apb_PWDATA[0];
            _zz_io_timings_v_polarity <= io_apb_PWDATA[1];
          end
        end
        default : begin
        end
      endcase
    end
  end

  always @(posedge vgaclk) begin
    vga_run_regNext <= vga_run;
    if(vga_ctrl_io_frameStart) begin
      _zz_when_VgaCtrl_l230 <= 1'b1;
    end
    if(when_VgaCtrl_l218) begin
      _zz_when_VgaCtrl_l230 <= 1'b0;
    end
  end

  always @(posedge vgaclk or negedge io_vgarstn) begin
    if(!io_vgarstn) begin
      when_Stream_l445 <= 1'b0;
      _zz_when_VgaCtrl_l229 <= 1'b0;
      axi_vgaCtrl_dma_io_frame_payload_first <= 1'b1;
    end else begin
      if(axi_vgaCtrl_dma_io_frame_fire) begin
        axi_vgaCtrl_dma_io_frame_payload_first <= dma_io_frame_payload_last;
      end
      if(vga_ctrl_io_frameStart) begin
        _zz_when_VgaCtrl_l229 <= 1'b0;
      end
      if(when_VgaCtrl_l225) begin
        when_Stream_l445 <= 1'b0;
        _zz_when_VgaCtrl_l229 <= when_Stream_l445;
      end
      if(when_VgaCtrl_l229) begin
        if(when_VgaCtrl_l230) begin
          when_Stream_l445 <= 1'b1;
        end
      end
    end
  end

  always @(posedge clk) begin
    case(io_apb_PADDR)
      8'h04 : begin
        if(apbCtrl_doWrite) begin
          _zz_io_size <= io_apb_PWDATA[21 : 5];
        end
      end
      8'h08 : begin
        if(apbCtrl_doWrite) begin
          _zz_io_base <= io_apb_PWDATA[31 : 5];
        end
      end
      8'h40 : begin
        if(apbCtrl_doWrite) begin
          _zz_io_timings_h_syncStart <= io_apb_PWDATA[11 : 0];
        end
      end
      8'h44 : begin
        if(apbCtrl_doWrite) begin
          _zz_io_timings_h_syncEnd <= io_apb_PWDATA[11 : 0];
        end
      end
      8'h48 : begin
        if(apbCtrl_doWrite) begin
          _zz_io_timings_h_colorStart <= io_apb_PWDATA[11 : 0];
        end
      end
      8'h4c : begin
        if(apbCtrl_doWrite) begin
          _zz_io_timings_h_colorEnd <= io_apb_PWDATA[11 : 0];
        end
      end
      8'h50 : begin
        if(apbCtrl_doWrite) begin
          _zz_io_timings_v_syncStart <= io_apb_PWDATA[11 : 0];
        end
      end
      8'h54 : begin
        if(apbCtrl_doWrite) begin
          _zz_io_timings_v_syncEnd <= io_apb_PWDATA[11 : 0];
        end
      end
      8'h58 : begin
        if(apbCtrl_doWrite) begin
          _zz_io_timings_v_colorStart <= io_apb_PWDATA[11 : 0];
        end
      end
      8'h5c : begin
        if(apbCtrl_doWrite) begin
          _zz_io_timings_v_colorEnd <= io_apb_PWDATA[11 : 0];
        end
      end
      default : begin
      end
    endcase
  end


endmodule

module Axi4ToApb3Bridge (
  input  wire          io_axi_aw_valid,
  output reg           io_axi_aw_ready,
  input  wire [19:0]   io_axi_aw_payload_addr,
  input  wire [4:0]    io_axi_aw_payload_id,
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
  output wire [4:0]    io_axi_b_payload_id,
  output wire [1:0]    io_axi_b_payload_resp,
  input  wire          io_axi_ar_valid,
  output reg           io_axi_ar_ready,
  input  wire [19:0]   io_axi_ar_payload_addr,
  input  wire [4:0]    io_axi_ar_payload_id,
  input  wire [7:0]    io_axi_ar_payload_len,
  input  wire [2:0]    io_axi_ar_payload_size,
  input  wire [1:0]    io_axi_ar_payload_burst,
  input  wire [0:0]    io_axi_ar_payload_lock,
  input  wire [3:0]    io_axi_ar_payload_cache,
  input  wire [2:0]    io_axi_ar_payload_prot,
  output reg           io_axi_r_valid,
  input  wire          io_axi_r_ready,
  output wire [31:0]   io_axi_r_payload_data,
  output wire [4:0]    io_axi_r_payload_id,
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
  reg        [4:0]    wid;
  reg        [4:0]    rid;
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

module StreamArbiter (
  input  wire          io_inputs_0_valid,
  output wire          io_inputs_0_ready,
  input  wire [31:0]   io_inputs_0_payload_addr,
  input  wire [3:0]    io_inputs_0_payload_id,
  input  wire [7:0]    io_inputs_0_payload_len,
  input  wire [2:0]    io_inputs_0_payload_size,
  input  wire [1:0]    io_inputs_0_payload_burst,
  input  wire [0:0]    io_inputs_0_payload_lock,
  input  wire [3:0]    io_inputs_0_payload_cache,
  input  wire [2:0]    io_inputs_0_payload_prot,
  input  wire          io_inputs_1_valid,
  output wire          io_inputs_1_ready,
  input  wire [31:0]   io_inputs_1_payload_addr,
  input  wire [3:0]    io_inputs_1_payload_id,
  input  wire [7:0]    io_inputs_1_payload_len,
  input  wire [2:0]    io_inputs_1_payload_size,
  input  wire [1:0]    io_inputs_1_payload_burst,
  input  wire [0:0]    io_inputs_1_payload_lock,
  input  wire [3:0]    io_inputs_1_payload_cache,
  input  wire [2:0]    io_inputs_1_payload_prot,
  output wire          io_output_valid,
  input  wire          io_output_ready,
  output wire [31:0]   io_output_payload_addr,
  output wire [3:0]    io_output_payload_id,
  output wire [7:0]    io_output_payload_len,
  output wire [2:0]    io_output_payload_size,
  output wire [1:0]    io_output_payload_burst,
  output wire [0:0]    io_output_payload_lock,
  output wire [3:0]    io_output_payload_cache,
  output wire [2:0]    io_output_payload_prot,
  output wire [0:0]    io_chosen,
  output wire [1:0]    io_chosenOH,
  input  wire          clk,
  input  wire          resetn
);

  wire       [3:0]    _zz__zz_maskProposal_0_2;
  wire       [3:0]    _zz__zz_maskProposal_0_2_1;
  wire       [1:0]    _zz__zz_maskProposal_0_2_2;
  reg                 locked;
  wire                maskProposal_0;
  wire                maskProposal_1;
  reg                 maskLocked_0;
  reg                 maskLocked_1;
  wire                maskRouted_0;
  wire                maskRouted_1;
  wire       [1:0]    _zz_maskProposal_0;
  wire       [3:0]    _zz_maskProposal_0_1;
  wire       [3:0]    _zz_maskProposal_0_2;
  wire       [1:0]    _zz_maskProposal_0_3;
  wire                io_output_fire;
  wire                _zz_io_chosen;

  assign _zz__zz_maskProposal_0_2 = (_zz_maskProposal_0_1 - _zz__zz_maskProposal_0_2_1);
  assign _zz__zz_maskProposal_0_2_2 = {maskLocked_0,maskLocked_1};
  assign _zz__zz_maskProposal_0_2_1 = {2'd0, _zz__zz_maskProposal_0_2_2};
  assign maskRouted_0 = (locked ? maskLocked_0 : maskProposal_0);
  assign maskRouted_1 = (locked ? maskLocked_1 : maskProposal_1);
  assign _zz_maskProposal_0 = {io_inputs_1_valid,io_inputs_0_valid};
  assign _zz_maskProposal_0_1 = {_zz_maskProposal_0,_zz_maskProposal_0};
  assign _zz_maskProposal_0_2 = (_zz_maskProposal_0_1 & (~ _zz__zz_maskProposal_0_2));
  assign _zz_maskProposal_0_3 = (_zz_maskProposal_0_2[3 : 2] | _zz_maskProposal_0_2[1 : 0]);
  assign maskProposal_0 = _zz_maskProposal_0_3[0];
  assign maskProposal_1 = _zz_maskProposal_0_3[1];
  assign io_output_fire = (io_output_valid && io_output_ready);
  assign io_output_valid = ((io_inputs_0_valid && maskRouted_0) || (io_inputs_1_valid && maskRouted_1));
  assign io_output_payload_addr = (maskRouted_0 ? io_inputs_0_payload_addr : io_inputs_1_payload_addr);
  assign io_output_payload_id = (maskRouted_0 ? io_inputs_0_payload_id : io_inputs_1_payload_id);
  assign io_output_payload_len = (maskRouted_0 ? io_inputs_0_payload_len : io_inputs_1_payload_len);
  assign io_output_payload_size = (maskRouted_0 ? io_inputs_0_payload_size : io_inputs_1_payload_size);
  assign io_output_payload_burst = (maskRouted_0 ? io_inputs_0_payload_burst : io_inputs_1_payload_burst);
  assign io_output_payload_lock = (maskRouted_0 ? io_inputs_0_payload_lock : io_inputs_1_payload_lock);
  assign io_output_payload_cache = (maskRouted_0 ? io_inputs_0_payload_cache : io_inputs_1_payload_cache);
  assign io_output_payload_prot = (maskRouted_0 ? io_inputs_0_payload_prot : io_inputs_1_payload_prot);
  assign io_inputs_0_ready = (maskRouted_0 && io_output_ready);
  assign io_inputs_1_ready = (maskRouted_1 && io_output_ready);
  assign io_chosenOH = {maskRouted_1,maskRouted_0};
  assign _zz_io_chosen = io_chosenOH[1];
  assign io_chosen = _zz_io_chosen;
  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      locked <= 1'b0;
      maskLocked_0 <= 1'b0;
      maskLocked_1 <= 1'b1;
    end else begin
      if(io_output_valid) begin
        maskLocked_0 <= maskRouted_0;
        maskLocked_1 <= maskRouted_1;
      end
      if(io_output_valid) begin
        locked <= 1'b1;
      end
      if(io_output_fire) begin
        locked <= 1'b0;
      end
    end
  end


endmodule

module Axi4ReadOnlyErrorSlave (
  input  wire          io_axi_ar_valid,
  output wire          io_axi_ar_ready,
  input  wire [31:0]   io_axi_ar_payload_addr,
  input  wire [7:0]    io_axi_ar_payload_len,
  input  wire [2:0]    io_axi_ar_payload_size,
  input  wire [3:0]    io_axi_ar_payload_cache,
  input  wire [2:0]    io_axi_ar_payload_prot,
  output wire          io_axi_r_valid,
  input  wire          io_axi_r_ready,
  output wire [31:0]   io_axi_r_payload_data,
  output wire          io_axi_r_payload_last,
  input  wire          clk,
  input  wire          resetn
);

  reg                 sendRsp;
  reg        [7:0]    remaining;
  wire                remainingZero;
  wire                io_axi_ar_fire;

  assign remainingZero = (remaining == 8'h0);
  assign io_axi_ar_ready = (! sendRsp);
  assign io_axi_ar_fire = (io_axi_ar_valid && io_axi_ar_ready);
  assign io_axi_r_valid = sendRsp;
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
    end
    if(sendRsp) begin
      if(io_axi_r_ready) begin
        remaining <= (remaining - 8'h01);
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

module Axi4ReadOnlyErrorSlave_1 (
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

module PulseCCByToggle (
  input  wire          io_pulseIn,
  output wire          io_pulseOut,
  input  wire          vgaclk,
  input  wire          io_vgarstn,
  input  wire          clk
);

  wire                bufferCC_7_io_dataIn;
  wire                bufferCC_7_io_dataOut;
  wire                inArea_target_buffercc_io_dataOut;
  reg                 inArea_target;
  wire                pulseCCByToggle_1_axi_vgaCtrl_toplevel_io_vgarstn_synchronized;
  wire                outArea_target;
  reg                 outArea_target_regNext;

  (* keep_hierarchy = "TRUE" *) BufferCC__1 bufferCC_7 (
    .io_dataIn  (bufferCC_7_io_dataIn ), //i
    .io_dataOut (bufferCC_7_io_dataOut), //o
    .clk        (clk                  ), //i
    .io_vgarstn (io_vgarstn           )  //i
  );
  (* keep_hierarchy = "TRUE" *) BufferCC__2 inArea_target_buffercc (
    .io_dataIn                                                      (inArea_target                                                 ), //i
    .io_dataOut                                                     (inArea_target_buffercc_io_dataOut                             ), //o
    .clk                                                            (clk                                                           ), //i
    .pulseCCByToggle_1_axi_vgaCtrl_toplevel_io_vgarstn_synchronized (pulseCCByToggle_1_axi_vgaCtrl_toplevel_io_vgarstn_synchronized)  //i
  );
  assign bufferCC_7_io_dataIn = (1'b1 ^ 1'b0);
  assign pulseCCByToggle_1_axi_vgaCtrl_toplevel_io_vgarstn_synchronized = bufferCC_7_io_dataOut;
  assign outArea_target = inArea_target_buffercc_io_dataOut;
  assign io_pulseOut = (outArea_target ^ outArea_target_regNext);
  always @(posedge vgaclk or negedge io_vgarstn) begin
    if(!io_vgarstn) begin
      inArea_target <= 1'b0;
    end else begin
      if(io_pulseIn) begin
        inArea_target <= (! inArea_target);
      end
    end
  end

  always @(posedge clk or negedge pulseCCByToggle_1_axi_vgaCtrl_toplevel_io_vgarstn_synchronized) begin
    if(!pulseCCByToggle_1_axi_vgaCtrl_toplevel_io_vgarstn_synchronized) begin
      outArea_target_regNext <= 1'b0;
    end else begin
      outArea_target_regNext <= outArea_target;
    end
  end


endmodule

module VgaCtrl (
  input  wire          io_softReset,
  input  wire [11:0]   io_timings_h_syncStart,
  input  wire [11:0]   io_timings_h_syncEnd,
  input  wire [11:0]   io_timings_h_colorStart,
  input  wire [11:0]   io_timings_h_colorEnd,
  input  wire          io_timings_h_polarity,
  input  wire [11:0]   io_timings_v_syncStart,
  input  wire [11:0]   io_timings_v_syncEnd,
  input  wire [11:0]   io_timings_v_colorStart,
  input  wire [11:0]   io_timings_v_colorEnd,
  input  wire          io_timings_v_polarity,
  output wire          io_frameStart,
  input  wire          io_pixels_valid,
  output wire          io_pixels_ready,
  input  wire [2:0]    io_pixels_payload_r,
  input  wire [2:0]    io_pixels_payload_g,
  input  wire [1:0]    io_pixels_payload_b,
  output wire          io_vga_vSync,
  output wire          io_vga_hSync,
  output wire          io_vga_colorEn,
  output wire [2:0]    io_vga_color_r,
  output wire [2:0]    io_vga_color_g,
  output wire [1:0]    io_vga_color_b,
  output wire          io_error,
  input  wire          vgaclk,
  input  wire          io_vgarstn
);

  wire                when_VgaCtrl_l183;
  reg        [11:0]   h_counter;
  wire                h_syncStart;
  wire                h_syncEnd;
  wire                h_colorStart;
  wire                h_colorEnd;
  reg                 h_sync;
  reg                 h_colorEn;
  reg        [11:0]   v_counter;
  wire                v_syncStart;
  wire                v_syncEnd;
  wire                v_colorStart;
  wire                v_colorEnd;
  reg                 v_sync;
  reg                 v_colorEn;
  wire                colorEn;

  assign when_VgaCtrl_l183 = 1'b1;
  assign h_syncStart = (h_counter == io_timings_h_syncStart);
  assign h_syncEnd = (h_counter == io_timings_h_syncEnd);
  assign h_colorStart = (h_counter == io_timings_h_colorStart);
  assign h_colorEnd = (h_counter == io_timings_h_colorEnd);
  assign v_syncStart = (v_counter == io_timings_v_syncStart);
  assign v_syncEnd = (v_counter == io_timings_v_syncEnd);
  assign v_colorStart = (v_counter == io_timings_v_colorStart);
  assign v_colorEnd = (v_counter == io_timings_v_colorEnd);
  assign colorEn = (h_colorEn && v_colorEn);
  assign io_pixels_ready = colorEn;
  assign io_error = (colorEn && (! io_pixels_valid));
  assign io_frameStart = (v_syncStart && h_syncStart);
  assign io_vga_hSync = (h_sync ^ io_timings_h_polarity);
  assign io_vga_vSync = (v_sync ^ io_timings_v_polarity);
  assign io_vga_colorEn = colorEn;
  assign io_vga_color_r = io_pixels_payload_r;
  assign io_vga_color_g = io_pixels_payload_g;
  assign io_vga_color_b = io_pixels_payload_b;
  always @(posedge vgaclk or negedge io_vgarstn) begin
    if(!io_vgarstn) begin
      h_counter <= 12'h0;
      h_sync <= 1'b0;
      h_colorEn <= 1'b0;
      v_counter <= 12'h0;
      v_sync <= 1'b0;
      v_colorEn <= 1'b0;
    end else begin
      if(when_VgaCtrl_l183) begin
        h_counter <= (h_counter + 12'h001);
        if(h_syncEnd) begin
          h_counter <= 12'h0;
        end
      end
      if(h_syncStart) begin
        h_sync <= 1'b1;
      end
      if(h_syncEnd) begin
        h_sync <= 1'b0;
      end
      if(h_colorStart) begin
        h_colorEn <= 1'b1;
      end
      if(h_colorEnd) begin
        h_colorEn <= 1'b0;
      end
      if(io_softReset) begin
        h_counter <= 12'h0;
        h_sync <= 1'b0;
        h_colorEn <= 1'b0;
      end
      if(h_syncEnd) begin
        v_counter <= (v_counter + 12'h001);
        if(v_syncEnd) begin
          v_counter <= 12'h0;
        end
      end
      if(v_syncStart) begin
        v_sync <= 1'b1;
      end
      if(v_syncEnd) begin
        v_sync <= 1'b0;
      end
      if(v_colorStart) begin
        v_colorEn <= 1'b1;
      end
      if(v_colorEnd) begin
        v_colorEn <= 1'b0;
      end
      if(io_softReset) begin
        v_counter <= 12'h0;
        v_sync <= 1'b0;
        v_colorEn <= 1'b0;
      end
    end
  end


endmodule

module BufferCC_ (
  input  wire          io_dataIn,
  output wire          io_dataOut,
  input  wire          vgaclk,
  input  wire          io_vgarstn
);

  (* async_reg = "true" *) reg                 buffers_0;
  (* async_reg = "true" *) reg                 buffers_1;

  assign io_dataOut = buffers_1;
  always @(posedge vgaclk) begin
    buffers_0 <= io_dataIn;
    buffers_1 <= buffers_0;
  end


endmodule

module VideoDma (
  input  wire          io_start,
  output wire          io_busy,
  input  wire [26:0]   io_base,
  input  wire [16:0]   io_size,
  output reg           io_mem_cmd_valid,
  input  wire          io_mem_cmd_ready,
  output wire [26:0]   io_mem_cmd_payload,
  input  wire          io_mem_rsp_valid,
  input  wire          io_mem_rsp_payload_last,
  input  wire [31:0]   io_mem_rsp_payload_fragment,
  output wire          io_frame_valid,
  input  wire          io_frame_ready,
  output wire          io_frame_payload_last,
  output wire [2:0]    io_frame_payload_fragment_r,
  output wire [2:0]    io_frame_payload_fragment_g,
  output wire [1:0]    io_frame_payload_fragment_b,
  input  wire          clk,
  input  wire          resetn,
  input  wire          vgaclk,
  input  wire          io_vgarstn
);

  wire                rspArea_fifo_io_push_ready;
  wire                rspArea_fifo_io_pop_valid;
  wire                rspArea_fifo_io_pop_payload_last;
  wire       [31:0]   rspArea_fifo_io_pop_payload_fragment;
  wire       [10:0]   rspArea_fifo_io_pushOccupancy;
  wire       [10:0]   rspArea_fifo_io_popOccupancy;
  wire       [7:0]    rspArea_frameClockArea_popCmdGray_buffercc_io_dataOut;
  wire       [26:0]   _zz_io_mem_cmd_payload;
  wire       [2:0]    _zz_rspArea_frameClockArea_popBeatCounter_valueNext;
  wire       [0:0]    _zz_rspArea_frameClockArea_popBeatCounter_valueNext_1;
  wire       [1:0]    _zz_fifoPop_widthAdapter_counter_valueNext;
  wire       [0:0]    _zz_fifoPop_widthAdapter_counter_valueNext_1;
  reg        [7:0]    _zz__zz_io_frame_payload_fragment_r_1;
  reg        [5:0]    _zz_pendingMemRsp;
  reg        [5:0]    _zz_pendingMemRsp_1;
  wire                io_mem_cmd_fire;
  wire                when_Utils_l709;
  reg                 pendingMemCmd_incrementIt;
  reg                 pendingMemCmd_decrementIt;
  wire       [2:0]    pendingMemCmd_valueNext;
  reg        [2:0]    pendingMemCmd_value;
  wire                pendingMemCmd_mayOverflow;
  wire                pendingMemCmd_willOverflowIfInc;
  wire                pendingMemCmd_willOverflow;
  reg        [2:0]    pendingMemCmd_finalIncrement;
  wire                when_Utils_l735;
  wire                when_Utils_l737;
  reg        [5:0]    pendingMemRsp;
  wire       [5:0]    _zz_pendingMemRsp_2;
  wire                toManyPendingCmd;
  wire                toManyPendingRsp;
  reg                 isActive;
  reg                 cmdActive;
  reg        [16:0]   memCmdCounter;
  wire                memCmdLast;
  wire                when_VideoDma_l94;
  wire                when_VideoDma_l102;
  wire                when_VideoDma_l104;
  wire                when_VideoDma_l108;
  wire                memRsp_valid;
  wire                memRsp_payload_last;
  wire       [31:0]   memRsp_payload_fragment;
  wire                fifoPop_valid;
  wire                fifoPop_ready;
  wire                fifoPop_payload_last;
  wire       [31:0]   fifoPop_payload_fragment;
  wire                memRsp_toStream_valid;
  wire                memRsp_toStream_ready;
  wire                memRsp_toStream_payload_last;
  wire       [31:0]   memRsp_toStream_payload_fragment;
  reg                 rspArea_frameClockArea_popBeatCounter_willIncrement;
  wire                rspArea_frameClockArea_popBeatCounter_willClear;
  reg        [2:0]    rspArea_frameClockArea_popBeatCounter_valueNext;
  reg        [2:0]    rspArea_frameClockArea_popBeatCounter_value;
  wire                rspArea_frameClockArea_popBeatCounter_willOverflowIfInc;
  wire                rspArea_frameClockArea_popBeatCounter_willOverflow;
  wire                dma_rspArea_fifo_io_pop_fire;
  reg        [7:0]    rspArea_frameClockArea_popCmdGray;
  reg                 _zz_when_Utils_l446;
  wire       [7:0]    _zz_when_Utils_l446_1;
  reg                 _zz_when_Utils_l446_2;
  reg                 _zz_when_Utils_l446_3;
  reg                 _zz_when_Utils_l446_4;
  reg                 _zz_when_Utils_l446_5;
  reg                 _zz_when_Utils_l446_6;
  reg                 _zz_when_Utils_l446_7;
  reg                 _zz_when_Utils_l446_8;
  wire                when_Utils_l446;
  wire                when_Utils_l446_1;
  wire                when_Utils_l446_2;
  wire                when_Utils_l446_3;
  wire                when_Utils_l446_4;
  wire                when_Utils_l446_5;
  wire                when_Utils_l446_6;
  wire                when_Utils_l446_7;
  wire       [7:0]    rspArea_popCmdGray;
  reg        [7:0]    rspArea_pushCmdGray;
  reg                 _zz_when_Utils_l446_9;
  wire       [7:0]    _zz_when_Utils_l446_10;
  reg                 _zz_when_Utils_l446_11;
  reg                 _zz_when_Utils_l446_12;
  reg                 _zz_when_Utils_l446_13;
  reg                 _zz_when_Utils_l446_14;
  reg                 _zz_when_Utils_l446_15;
  reg                 _zz_when_Utils_l446_16;
  reg                 _zz_when_Utils_l446_17;
  wire                when_Utils_l446_8;
  wire                when_Utils_l446_9;
  wire                when_Utils_l446_10;
  wire                when_Utils_l446_11;
  wire                when_Utils_l446_12;
  wire                when_Utils_l446_13;
  wire                when_Utils_l446_14;
  wire                when_Utils_l446_15;
  wire                io_frame_fire;
  reg                 fifoPop_widthAdapter_counter_willIncrement;
  wire                fifoPop_widthAdapter_counter_willClear;
  reg        [1:0]    fifoPop_widthAdapter_counter_valueNext;
  reg        [1:0]    fifoPop_widthAdapter_counter_value;
  wire                fifoPop_widthAdapter_counter_willOverflowIfInc;
  wire                fifoPop_widthAdapter_counter_willOverflow;
  wire       [31:0]   _zz_io_frame_payload_fragment_r;
  wire       [7:0]    _zz_io_frame_payload_fragment_r_1;

  assign _zz_io_mem_cmd_payload = {10'd0, memCmdCounter};
  assign _zz_rspArea_frameClockArea_popBeatCounter_valueNext_1 = rspArea_frameClockArea_popBeatCounter_willIncrement;
  assign _zz_rspArea_frameClockArea_popBeatCounter_valueNext = {2'd0, _zz_rspArea_frameClockArea_popBeatCounter_valueNext_1};
  assign _zz_fifoPop_widthAdapter_counter_valueNext_1 = fifoPop_widthAdapter_counter_willIncrement;
  assign _zz_fifoPop_widthAdapter_counter_valueNext = {1'd0, _zz_fifoPop_widthAdapter_counter_valueNext_1};
  StreamFifoCC_ rspArea_fifo (
    .io_push_valid            (memRsp_toStream_valid                     ), //i
    .io_push_ready            (rspArea_fifo_io_push_ready                ), //o
    .io_push_payload_last     (memRsp_toStream_payload_last              ), //i
    .io_push_payload_fragment (memRsp_toStream_payload_fragment[31:0]    ), //i
    .io_pop_valid             (rspArea_fifo_io_pop_valid                 ), //o
    .io_pop_ready             (fifoPop_ready                             ), //i
    .io_pop_payload_last      (rspArea_fifo_io_pop_payload_last          ), //o
    .io_pop_payload_fragment  (rspArea_fifo_io_pop_payload_fragment[31:0]), //o
    .io_pushOccupancy         (rspArea_fifo_io_pushOccupancy[10:0]       ), //o
    .io_popOccupancy          (rspArea_fifo_io_popOccupancy[10:0]        ), //o
    .clk                      (clk                                       ), //i
    .resetn                   (resetn                                    ), //i
    .vgaclk                   (vgaclk                                    )  //i
  );
  (* keep_hierarchy = "TRUE" *) BufferCC__3 rspArea_frameClockArea_popCmdGray_buffercc (
    .io_dataIn  (rspArea_frameClockArea_popCmdGray[7:0]                    ), //i
    .io_dataOut (rspArea_frameClockArea_popCmdGray_buffercc_io_dataOut[7:0]), //o
    .clk        (clk                                                       ), //i
    .resetn     (resetn                                                    )  //i
  );
  always @(*) begin
    case(fifoPop_widthAdapter_counter_value)
      2'b00 : _zz__zz_io_frame_payload_fragment_r_1 = _zz_io_frame_payload_fragment_r[7 : 0];
      2'b01 : _zz__zz_io_frame_payload_fragment_r_1 = _zz_io_frame_payload_fragment_r[15 : 8];
      2'b10 : _zz__zz_io_frame_payload_fragment_r_1 = _zz_io_frame_payload_fragment_r[23 : 16];
      default : _zz__zz_io_frame_payload_fragment_r_1 = _zz_io_frame_payload_fragment_r[31 : 24];
    endcase
  end

  always @(*) begin
    _zz_pendingMemRsp = _zz_pendingMemRsp_1;
    if(io_mem_rsp_valid) begin
      _zz_pendingMemRsp = (_zz_pendingMemRsp_1 - 6'h01);
    end
  end

  always @(*) begin
    _zz_pendingMemRsp_1 = _zz_pendingMemRsp_2;
    if(io_mem_cmd_fire) begin
      _zz_pendingMemRsp_1 = (_zz_pendingMemRsp_2 + 6'h08);
    end
  end

  assign io_mem_cmd_fire = (io_mem_cmd_valid && io_mem_cmd_ready);
  assign when_Utils_l709 = (io_mem_rsp_valid && io_mem_rsp_payload_last);
  always @(*) begin
    pendingMemCmd_incrementIt = 1'b0;
    if(io_mem_cmd_fire) begin
      pendingMemCmd_incrementIt = 1'b1;
    end
  end

  always @(*) begin
    pendingMemCmd_decrementIt = 1'b0;
    if(when_Utils_l709) begin
      pendingMemCmd_decrementIt = 1'b1;
    end
  end

  assign pendingMemCmd_mayOverflow = (pendingMemCmd_value == 3'b111);
  assign pendingMemCmd_willOverflowIfInc = (pendingMemCmd_mayOverflow && (! pendingMemCmd_decrementIt));
  assign pendingMemCmd_willOverflow = (pendingMemCmd_willOverflowIfInc && pendingMemCmd_incrementIt);
  assign when_Utils_l735 = (pendingMemCmd_incrementIt && (! pendingMemCmd_decrementIt));
  always @(*) begin
    if(when_Utils_l735) begin
      pendingMemCmd_finalIncrement = 3'b001;
    end else begin
      if(when_Utils_l737) begin
        pendingMemCmd_finalIncrement = 3'b111;
      end else begin
        pendingMemCmd_finalIncrement = 3'b000;
      end
    end
  end

  assign when_Utils_l737 = ((! pendingMemCmd_incrementIt) && pendingMemCmd_decrementIt);
  assign pendingMemCmd_valueNext = (pendingMemCmd_value + pendingMemCmd_finalIncrement);
  assign _zz_pendingMemRsp_2 = pendingMemRsp;
  assign toManyPendingCmd = (3'b110 < pendingMemCmd_value);
  assign io_busy = isActive;
  assign memCmdLast = (memCmdCounter == io_size);
  always @(*) begin
    io_mem_cmd_valid = 1'b0;
    if(!when_VideoDma_l94) begin
      if(cmdActive) begin
        if(when_VideoDma_l102) begin
          io_mem_cmd_valid = 1'b1;
        end
      end
    end
  end

  assign io_mem_cmd_payload = (io_base + _zz_io_mem_cmd_payload);
  assign when_VideoDma_l94 = (! isActive);
  assign when_VideoDma_l102 = ((! toManyPendingCmd) && (! toManyPendingRsp));
  assign when_VideoDma_l104 = (memCmdLast && io_mem_cmd_ready);
  assign when_VideoDma_l108 = (pendingMemRsp == 6'h0);
  assign memRsp_valid = io_mem_rsp_valid;
  assign memRsp_payload_last = ((! cmdActive) && (pendingMemRsp == 6'h01));
  assign memRsp_payload_fragment = io_mem_rsp_payload_fragment;
  assign memRsp_toStream_valid = memRsp_valid;
  assign memRsp_toStream_payload_last = memRsp_payload_last;
  assign memRsp_toStream_payload_fragment = memRsp_payload_fragment;
  assign memRsp_toStream_ready = rspArea_fifo_io_push_ready;
  assign fifoPop_valid = rspArea_fifo_io_pop_valid;
  assign fifoPop_payload_last = rspArea_fifo_io_pop_payload_last;
  assign fifoPop_payload_fragment = rspArea_fifo_io_pop_payload_fragment;
  always @(*) begin
    rspArea_frameClockArea_popBeatCounter_willIncrement = 1'b0;
    if(dma_rspArea_fifo_io_pop_fire) begin
      rspArea_frameClockArea_popBeatCounter_willIncrement = 1'b1;
    end
  end

  assign rspArea_frameClockArea_popBeatCounter_willClear = 1'b0;
  assign rspArea_frameClockArea_popBeatCounter_willOverflowIfInc = (rspArea_frameClockArea_popBeatCounter_value == 3'b111);
  assign rspArea_frameClockArea_popBeatCounter_willOverflow = (rspArea_frameClockArea_popBeatCounter_willOverflowIfInc && rspArea_frameClockArea_popBeatCounter_willIncrement);
  always @(*) begin
    rspArea_frameClockArea_popBeatCounter_valueNext = (rspArea_frameClockArea_popBeatCounter_value + _zz_rspArea_frameClockArea_popBeatCounter_valueNext);
    if(rspArea_frameClockArea_popBeatCounter_willClear) begin
      rspArea_frameClockArea_popBeatCounter_valueNext = 3'b000;
    end
  end

  assign dma_rspArea_fifo_io_pop_fire = (rspArea_fifo_io_pop_valid && fifoPop_ready);
  assign _zz_when_Utils_l446_1 = {1'b1,{rspArea_frameClockArea_popCmdGray[5 : 0],_zz_when_Utils_l446}};
  always @(*) begin
    _zz_when_Utils_l446_2 = _zz_when_Utils_l446_3;
    if(when_Utils_l446_6) begin
      _zz_when_Utils_l446_2 = 1'b1;
    end
  end

  always @(*) begin
    _zz_when_Utils_l446_3 = _zz_when_Utils_l446_4;
    if(when_Utils_l446_5) begin
      _zz_when_Utils_l446_3 = 1'b1;
    end
  end

  always @(*) begin
    _zz_when_Utils_l446_4 = _zz_when_Utils_l446_5;
    if(when_Utils_l446_4) begin
      _zz_when_Utils_l446_4 = 1'b1;
    end
  end

  always @(*) begin
    _zz_when_Utils_l446_5 = _zz_when_Utils_l446_6;
    if(when_Utils_l446_3) begin
      _zz_when_Utils_l446_5 = 1'b1;
    end
  end

  always @(*) begin
    _zz_when_Utils_l446_6 = _zz_when_Utils_l446_7;
    if(when_Utils_l446_2) begin
      _zz_when_Utils_l446_6 = 1'b1;
    end
  end

  always @(*) begin
    _zz_when_Utils_l446_7 = _zz_when_Utils_l446_8;
    if(when_Utils_l446_1) begin
      _zz_when_Utils_l446_7 = 1'b1;
    end
  end

  always @(*) begin
    _zz_when_Utils_l446_8 = 1'b0;
    if(when_Utils_l446) begin
      _zz_when_Utils_l446_8 = 1'b1;
    end
  end

  assign when_Utils_l446 = (_zz_when_Utils_l446_1[0] && (! 1'b0));
  assign when_Utils_l446_1 = (_zz_when_Utils_l446_1[1] && (! _zz_when_Utils_l446_8));
  assign when_Utils_l446_2 = (_zz_when_Utils_l446_1[2] && (! _zz_when_Utils_l446_7));
  assign when_Utils_l446_3 = (_zz_when_Utils_l446_1[3] && (! _zz_when_Utils_l446_6));
  assign when_Utils_l446_4 = (_zz_when_Utils_l446_1[4] && (! _zz_when_Utils_l446_5));
  assign when_Utils_l446_5 = (_zz_when_Utils_l446_1[5] && (! _zz_when_Utils_l446_4));
  assign when_Utils_l446_6 = (_zz_when_Utils_l446_1[6] && (! _zz_when_Utils_l446_3));
  assign when_Utils_l446_7 = (_zz_when_Utils_l446_1[7] && (! _zz_when_Utils_l446_2));
  assign rspArea_popCmdGray = rspArea_frameClockArea_popCmdGray_buffercc_io_dataOut;
  assign _zz_when_Utils_l446_10 = {1'b1,{rspArea_pushCmdGray[5 : 0],_zz_when_Utils_l446_9}};
  always @(*) begin
    _zz_when_Utils_l446_11 = _zz_when_Utils_l446_12;
    if(when_Utils_l446_14) begin
      _zz_when_Utils_l446_11 = 1'b1;
    end
  end

  always @(*) begin
    _zz_when_Utils_l446_12 = _zz_when_Utils_l446_13;
    if(when_Utils_l446_13) begin
      _zz_when_Utils_l446_12 = 1'b1;
    end
  end

  always @(*) begin
    _zz_when_Utils_l446_13 = _zz_when_Utils_l446_14;
    if(when_Utils_l446_12) begin
      _zz_when_Utils_l446_13 = 1'b1;
    end
  end

  always @(*) begin
    _zz_when_Utils_l446_14 = _zz_when_Utils_l446_15;
    if(when_Utils_l446_11) begin
      _zz_when_Utils_l446_14 = 1'b1;
    end
  end

  always @(*) begin
    _zz_when_Utils_l446_15 = _zz_when_Utils_l446_16;
    if(when_Utils_l446_10) begin
      _zz_when_Utils_l446_15 = 1'b1;
    end
  end

  always @(*) begin
    _zz_when_Utils_l446_16 = _zz_when_Utils_l446_17;
    if(when_Utils_l446_9) begin
      _zz_when_Utils_l446_16 = 1'b1;
    end
  end

  always @(*) begin
    _zz_when_Utils_l446_17 = 1'b0;
    if(when_Utils_l446_8) begin
      _zz_when_Utils_l446_17 = 1'b1;
    end
  end

  assign when_Utils_l446_8 = (_zz_when_Utils_l446_10[0] && (! 1'b0));
  assign when_Utils_l446_9 = (_zz_when_Utils_l446_10[1] && (! _zz_when_Utils_l446_17));
  assign when_Utils_l446_10 = (_zz_when_Utils_l446_10[2] && (! _zz_when_Utils_l446_16));
  assign when_Utils_l446_11 = (_zz_when_Utils_l446_10[3] && (! _zz_when_Utils_l446_15));
  assign when_Utils_l446_12 = (_zz_when_Utils_l446_10[4] && (! _zz_when_Utils_l446_14));
  assign when_Utils_l446_13 = (_zz_when_Utils_l446_10[5] && (! _zz_when_Utils_l446_13));
  assign when_Utils_l446_14 = (_zz_when_Utils_l446_10[6] && (! _zz_when_Utils_l446_12));
  assign when_Utils_l446_15 = (_zz_when_Utils_l446_10[7] && (! _zz_when_Utils_l446_11));
  assign toManyPendingRsp = ((rspArea_pushCmdGray[7 : 6] == (~ rspArea_popCmdGray[7 : 6])) && (rspArea_pushCmdGray[5 : 0] == rspArea_popCmdGray[5 : 0]));
  assign io_frame_fire = (io_frame_valid && io_frame_ready);
  always @(*) begin
    fifoPop_widthAdapter_counter_willIncrement = 1'b0;
    if(io_frame_fire) begin
      fifoPop_widthAdapter_counter_willIncrement = 1'b1;
    end
  end

  assign fifoPop_widthAdapter_counter_willClear = 1'b0;
  assign fifoPop_widthAdapter_counter_willOverflowIfInc = (fifoPop_widthAdapter_counter_value == 2'b11);
  assign fifoPop_widthAdapter_counter_willOverflow = (fifoPop_widthAdapter_counter_willOverflowIfInc && fifoPop_widthAdapter_counter_willIncrement);
  always @(*) begin
    fifoPop_widthAdapter_counter_valueNext = (fifoPop_widthAdapter_counter_value + _zz_fifoPop_widthAdapter_counter_valueNext);
    if(fifoPop_widthAdapter_counter_willClear) begin
      fifoPop_widthAdapter_counter_valueNext = 2'b00;
    end
  end

  assign io_frame_valid = fifoPop_valid;
  assign _zz_io_frame_payload_fragment_r = fifoPop_payload_fragment;
  assign _zz_io_frame_payload_fragment_r_1 = _zz__zz_io_frame_payload_fragment_r_1;
  assign io_frame_payload_fragment_r = _zz_io_frame_payload_fragment_r_1[2 : 0];
  assign io_frame_payload_fragment_g = _zz_io_frame_payload_fragment_r_1[5 : 3];
  assign io_frame_payload_fragment_b = _zz_io_frame_payload_fragment_r_1[7 : 6];
  assign io_frame_payload_last = (fifoPop_payload_last && fifoPop_widthAdapter_counter_willOverflowIfInc);
  assign fifoPop_ready = (io_frame_ready && fifoPop_widthAdapter_counter_willOverflowIfInc);
  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      pendingMemCmd_value <= 3'b000;
      pendingMemRsp <= 6'h0;
      isActive <= 1'b0;
      cmdActive <= 1'b0;
      rspArea_pushCmdGray <= 8'h0;
      _zz_when_Utils_l446_9 <= 1'b1;
    end else begin
      pendingMemCmd_value <= pendingMemCmd_valueNext;
      pendingMemRsp <= _zz_pendingMemRsp;
      if(when_VideoDma_l94) begin
        if(io_start) begin
          isActive <= 1'b1;
          cmdActive <= 1'b1;
        end
      end else begin
        if(cmdActive) begin
          if(when_VideoDma_l102) begin
            if(when_VideoDma_l104) begin
              cmdActive <= 1'b0;
            end
          end
        end else begin
          if(when_VideoDma_l108) begin
            isActive <= 1'b0;
          end
        end
      end
      if(io_mem_cmd_fire) begin
        if(when_Utils_l446_8) begin
          rspArea_pushCmdGray[0] <= (! rspArea_pushCmdGray[0]);
        end
        if(when_Utils_l446_9) begin
          rspArea_pushCmdGray[1] <= (! rspArea_pushCmdGray[1]);
        end
        if(when_Utils_l446_10) begin
          rspArea_pushCmdGray[2] <= (! rspArea_pushCmdGray[2]);
        end
        if(when_Utils_l446_11) begin
          rspArea_pushCmdGray[3] <= (! rspArea_pushCmdGray[3]);
        end
        if(when_Utils_l446_12) begin
          rspArea_pushCmdGray[4] <= (! rspArea_pushCmdGray[4]);
        end
        if(when_Utils_l446_13) begin
          rspArea_pushCmdGray[5] <= (! rspArea_pushCmdGray[5]);
        end
        if(when_Utils_l446_14) begin
          rspArea_pushCmdGray[6] <= (! rspArea_pushCmdGray[6]);
        end
        if(when_Utils_l446_15) begin
          rspArea_pushCmdGray[7] <= (! rspArea_pushCmdGray[7]);
        end
        _zz_when_Utils_l446_9 <= (! _zz_when_Utils_l446_9);
      end
    end
  end

  always @(posedge clk) begin
    if(when_VideoDma_l94) begin
      if(io_start) begin
        memCmdCounter <= 17'h0;
      end
    end
    if(io_mem_cmd_fire) begin
      memCmdCounter <= (memCmdCounter + 17'h00001);
    end
  end

  always @(posedge vgaclk or negedge io_vgarstn) begin
    if(!io_vgarstn) begin
      rspArea_frameClockArea_popBeatCounter_value <= 3'b000;
      rspArea_frameClockArea_popCmdGray <= 8'h0;
      _zz_when_Utils_l446 <= 1'b1;
      fifoPop_widthAdapter_counter_value <= 2'b00;
    end else begin
      rspArea_frameClockArea_popBeatCounter_value <= rspArea_frameClockArea_popBeatCounter_valueNext;
      if(rspArea_frameClockArea_popBeatCounter_willOverflow) begin
        if(when_Utils_l446) begin
          rspArea_frameClockArea_popCmdGray[0] <= (! rspArea_frameClockArea_popCmdGray[0]);
        end
        if(when_Utils_l446_1) begin
          rspArea_frameClockArea_popCmdGray[1] <= (! rspArea_frameClockArea_popCmdGray[1]);
        end
        if(when_Utils_l446_2) begin
          rspArea_frameClockArea_popCmdGray[2] <= (! rspArea_frameClockArea_popCmdGray[2]);
        end
        if(when_Utils_l446_3) begin
          rspArea_frameClockArea_popCmdGray[3] <= (! rspArea_frameClockArea_popCmdGray[3]);
        end
        if(when_Utils_l446_4) begin
          rspArea_frameClockArea_popCmdGray[4] <= (! rspArea_frameClockArea_popCmdGray[4]);
        end
        if(when_Utils_l446_5) begin
          rspArea_frameClockArea_popCmdGray[5] <= (! rspArea_frameClockArea_popCmdGray[5]);
        end
        if(when_Utils_l446_6) begin
          rspArea_frameClockArea_popCmdGray[6] <= (! rspArea_frameClockArea_popCmdGray[6]);
        end
        if(when_Utils_l446_7) begin
          rspArea_frameClockArea_popCmdGray[7] <= (! rspArea_frameClockArea_popCmdGray[7]);
        end
        _zz_when_Utils_l446 <= (! _zz_when_Utils_l446);
      end
      fifoPop_widthAdapter_counter_value <= fifoPop_widthAdapter_counter_valueNext;
    end
  end


endmodule

module BufferCC__2 (
  input  wire          io_dataIn,
  output wire          io_dataOut,
  input  wire          clk,
  input  wire          pulseCCByToggle_1_axi_vgaCtrl_toplevel_io_vgarstn_synchronized
);

  (* async_reg = "true" *) reg                 buffers_0;
  (* async_reg = "true" *) reg                 buffers_1;

  assign io_dataOut = buffers_1;
  always @(posedge clk or negedge pulseCCByToggle_1_axi_vgaCtrl_toplevel_io_vgarstn_synchronized) begin
    if(!pulseCCByToggle_1_axi_vgaCtrl_toplevel_io_vgarstn_synchronized) begin
      buffers_0 <= 1'b0;
      buffers_1 <= 1'b0;
    end else begin
      buffers_0 <= io_dataIn;
      buffers_1 <= buffers_0;
    end
  end


endmodule

module BufferCC__1 (
  input  wire          io_dataIn,
  output wire          io_dataOut,
  input  wire          clk,
  input  wire          io_vgarstn
);

  (* async_reg = "true" *) reg                 buffers_0;
  (* async_reg = "true" *) reg                 buffers_1;

  assign io_dataOut = buffers_1;
  always @(posedge clk or negedge io_vgarstn) begin
    if(!io_vgarstn) begin
      buffers_0 <= 1'b0;
      buffers_1 <= 1'b0;
    end else begin
      buffers_0 <= io_dataIn;
      buffers_1 <= buffers_0;
    end
  end


endmodule

module BufferCC__3 (
  input  wire [7:0]    io_dataIn,
  output wire [7:0]    io_dataOut,
  input  wire          clk,
  input  wire          resetn
);

  (* async_reg = "true" *) reg        [7:0]    buffers_0;
  (* async_reg = "true" *) reg        [7:0]    buffers_1;

  assign io_dataOut = buffers_1;
  always @(posedge clk) begin
    buffers_0 <= io_dataIn;
    buffers_1 <= buffers_0;
  end


endmodule

module StreamFifoCC_ (
  input  wire          io_push_valid,
  output wire          io_push_ready,
  input  wire          io_push_payload_last,
  input  wire [31:0]   io_push_payload_fragment,
  output wire          io_pop_valid,
  input  wire          io_pop_ready,
  output wire          io_pop_payload_last,
  output wire [31:0]   io_pop_payload_fragment,
  output wire [10:0]   io_pushOccupancy,
  output wire [10:0]   io_popOccupancy,
  input  wire          clk,
  input  wire          resetn,
  input  wire          vgaclk
);

  wire                bufferCC_7_io_dataIn;
  reg        [32:0]   ram_spinal_port1;
  wire       [10:0]   popToPushGray_buffercc_io_dataOut;
  wire                bufferCC_7_io_dataOut;
  wire       [10:0]   pushToPopGray_buffercc_io_dataOut;
  wire       [10:0]   _zz_pushCC_pushPtrGray;
  wire       [9:0]    _zz_ram_port;
  wire       [32:0]   _zz_ram_port_1;
  wire       [0:0]    _zz_io_pushOccupancy_10;
  wire       [0:0]    _zz_io_pushOccupancy_11;
  wire       [10:0]   _zz_popCC_popPtrGray;
  wire       [0:0]    _zz_io_popOccupancy_10;
  wire       [0:0]    _zz_io_popOccupancy_11;
  reg                 _zz_1;
  wire       [10:0]   popToPushGray;
  wire       [10:0]   pushToPopGray;
  reg        [10:0]   pushCC_pushPtr;
  wire       [10:0]   pushCC_pushPtrPlus;
  wire                io_push_fire;
  reg        [10:0]   pushCC_pushPtrGray;
  wire       [10:0]   pushCC_popPtrGray;
  wire                pushCC_full;
  wire                _zz_io_pushOccupancy;
  wire                _zz_io_pushOccupancy_1;
  wire                _zz_io_pushOccupancy_2;
  wire                _zz_io_pushOccupancy_3;
  wire                _zz_io_pushOccupancy_4;
  wire                _zz_io_pushOccupancy_5;
  wire                _zz_io_pushOccupancy_6;
  wire                _zz_io_pushOccupancy_7;
  wire                _zz_io_pushOccupancy_8;
  wire                _zz_io_pushOccupancy_9;
  wire                rspArea_fifo_dma_axi_vgaCtrl_toplevel_resetn_synchronized;
  reg        [10:0]   popCC_popPtr;
  (* keep , syn_keep *) wire       [10:0]   popCC_popPtrPlus /* synthesis syn_keep = 1 */ ;
  wire       [10:0]   popCC_popPtrGray;
  wire       [10:0]   popCC_pushPtrGray;
  wire                popCC_addressGen_valid;
  reg                 popCC_addressGen_ready;
  wire       [9:0]    popCC_addressGen_payload;
  wire                popCC_empty;
  wire                popCC_addressGen_fire;
  wire                popCC_readArbitation_valid;
  wire                popCC_readArbitation_ready;
  wire       [9:0]    popCC_readArbitation_payload;
  reg                 popCC_addressGen_rValid;
  reg        [9:0]    popCC_addressGen_rData;
  wire                when_Stream_l375;
  wire                popCC_readPort_cmd_valid;
  wire       [9:0]    popCC_readPort_cmd_payload;
  wire                popCC_readPort_rsp_last;
  wire       [31:0]   popCC_readPort_rsp_fragment;
  wire       [32:0]   _zz_popCC_readPort_rsp_last;
  wire                popCC_readArbitation_translated_valid;
  wire                popCC_readArbitation_translated_ready;
  wire                popCC_readArbitation_translated_payload_last;
  wire       [31:0]   popCC_readArbitation_translated_payload_fragment;
  wire                popCC_readArbitation_fire;
  reg        [10:0]   popCC_ptrToPush;
  reg        [10:0]   popCC_ptrToOccupancy;
  wire                _zz_io_popOccupancy;
  wire                _zz_io_popOccupancy_1;
  wire                _zz_io_popOccupancy_2;
  wire                _zz_io_popOccupancy_3;
  wire                _zz_io_popOccupancy_4;
  wire                _zz_io_popOccupancy_5;
  wire                _zz_io_popOccupancy_6;
  wire                _zz_io_popOccupancy_7;
  wire                _zz_io_popOccupancy_8;
  wire                _zz_io_popOccupancy_9;
  reg [32:0] ram [0:1023];

  assign _zz_pushCC_pushPtrGray = (pushCC_pushPtrPlus >>> 1'b1);
  assign _zz_ram_port = pushCC_pushPtr[9:0];
  assign _zz_popCC_popPtrGray = (popCC_popPtr >>> 1'b1);
  assign _zz_ram_port_1 = {io_push_payload_fragment,io_push_payload_last};
  assign _zz_io_pushOccupancy_10 = _zz_io_pushOccupancy;
  assign _zz_io_pushOccupancy_11 = (pushCC_popPtrGray[0] ^ _zz_io_pushOccupancy);
  assign _zz_io_popOccupancy_10 = _zz_io_popOccupancy;
  assign _zz_io_popOccupancy_11 = (popCC_pushPtrGray[0] ^ _zz_io_popOccupancy);
  always @(posedge clk) begin
    if(_zz_1) begin
      ram[_zz_ram_port] <= _zz_ram_port_1;
    end
  end

  always @(posedge vgaclk) begin
    if(popCC_readPort_cmd_valid) begin
      ram_spinal_port1 <= ram[popCC_readPort_cmd_payload];
    end
  end

  (* keep_hierarchy = "TRUE" *) BufferCC__4 popToPushGray_buffercc (
    .io_dataIn  (popToPushGray[10:0]                    ), //i
    .io_dataOut (popToPushGray_buffercc_io_dataOut[10:0]), //o
    .clk        (clk                                    ), //i
    .resetn     (resetn                                 )  //i
  );
  (* keep_hierarchy = "TRUE" *) BufferCC__5 bufferCC_7 (
    .io_dataIn  (bufferCC_7_io_dataIn ), //i
    .io_dataOut (bufferCC_7_io_dataOut), //o
    .vgaclk     (vgaclk               ), //i
    .resetn     (resetn               )  //i
  );
  (* keep_hierarchy = "TRUE" *) BufferCC__6 pushToPopGray_buffercc (
    .io_dataIn                                                 (pushToPopGray[10:0]                                      ), //i
    .io_dataOut                                                (pushToPopGray_buffercc_io_dataOut[10:0]                  ), //o
    .vgaclk                                                    (vgaclk                                                   ), //i
    .rspArea_fifo_dma_axi_vgaCtrl_toplevel_resetn_synchronized (rspArea_fifo_dma_axi_vgaCtrl_toplevel_resetn_synchronized)  //i
  );
  always @(*) begin
    _zz_1 = 1'b0;
    if(io_push_fire) begin
      _zz_1 = 1'b1;
    end
  end

  assign pushCC_pushPtrPlus = (pushCC_pushPtr + 11'h001);
  assign io_push_fire = (io_push_valid && io_push_ready);
  assign pushCC_popPtrGray = popToPushGray_buffercc_io_dataOut;
  assign pushCC_full = ((pushCC_pushPtrGray[10 : 9] == (~ pushCC_popPtrGray[10 : 9])) && (pushCC_pushPtrGray[8 : 0] == pushCC_popPtrGray[8 : 0]));
  assign io_push_ready = (! pushCC_full);
  assign _zz_io_pushOccupancy = (pushCC_popPtrGray[1] ^ _zz_io_pushOccupancy_1);
  assign _zz_io_pushOccupancy_1 = (pushCC_popPtrGray[2] ^ _zz_io_pushOccupancy_2);
  assign _zz_io_pushOccupancy_2 = (pushCC_popPtrGray[3] ^ _zz_io_pushOccupancy_3);
  assign _zz_io_pushOccupancy_3 = (pushCC_popPtrGray[4] ^ _zz_io_pushOccupancy_4);
  assign _zz_io_pushOccupancy_4 = (pushCC_popPtrGray[5] ^ _zz_io_pushOccupancy_5);
  assign _zz_io_pushOccupancy_5 = (pushCC_popPtrGray[6] ^ _zz_io_pushOccupancy_6);
  assign _zz_io_pushOccupancy_6 = (pushCC_popPtrGray[7] ^ _zz_io_pushOccupancy_7);
  assign _zz_io_pushOccupancy_7 = (pushCC_popPtrGray[8] ^ _zz_io_pushOccupancy_8);
  assign _zz_io_pushOccupancy_8 = (pushCC_popPtrGray[9] ^ _zz_io_pushOccupancy_9);
  assign _zz_io_pushOccupancy_9 = pushCC_popPtrGray[10];
  assign io_pushOccupancy = (pushCC_pushPtr - {_zz_io_pushOccupancy_9,{_zz_io_pushOccupancy_8,{_zz_io_pushOccupancy_7,{_zz_io_pushOccupancy_6,{_zz_io_pushOccupancy_5,{_zz_io_pushOccupancy_4,{_zz_io_pushOccupancy_3,{_zz_io_pushOccupancy_2,{_zz_io_pushOccupancy_1,{_zz_io_pushOccupancy_10,_zz_io_pushOccupancy_11}}}}}}}}}});
  assign bufferCC_7_io_dataIn = (1'b1 ^ 1'b0);
  assign rspArea_fifo_dma_axi_vgaCtrl_toplevel_resetn_synchronized = bufferCC_7_io_dataOut;
  assign popCC_popPtrPlus = (popCC_popPtr + 11'h001);
  assign popCC_popPtrGray = (_zz_popCC_popPtrGray ^ popCC_popPtr);
  assign popCC_pushPtrGray = pushToPopGray_buffercc_io_dataOut;
  assign popCC_empty = (popCC_popPtrGray == popCC_pushPtrGray);
  assign popCC_addressGen_valid = (! popCC_empty);
  assign popCC_addressGen_payload = popCC_popPtr[9:0];
  assign popCC_addressGen_fire = (popCC_addressGen_valid && popCC_addressGen_ready);
  always @(*) begin
    popCC_addressGen_ready = popCC_readArbitation_ready;
    if(when_Stream_l375) begin
      popCC_addressGen_ready = 1'b1;
    end
  end

  assign when_Stream_l375 = (! popCC_readArbitation_valid);
  assign popCC_readArbitation_valid = popCC_addressGen_rValid;
  assign popCC_readArbitation_payload = popCC_addressGen_rData;
  assign _zz_popCC_readPort_rsp_last = ram_spinal_port1;
  assign popCC_readPort_rsp_last = _zz_popCC_readPort_rsp_last[0];
  assign popCC_readPort_rsp_fragment = _zz_popCC_readPort_rsp_last[32 : 1];
  assign popCC_readPort_cmd_valid = popCC_addressGen_fire;
  assign popCC_readPort_cmd_payload = popCC_addressGen_payload;
  assign popCC_readArbitation_translated_valid = popCC_readArbitation_valid;
  assign popCC_readArbitation_ready = popCC_readArbitation_translated_ready;
  assign popCC_readArbitation_translated_payload_last = popCC_readPort_rsp_last;
  assign popCC_readArbitation_translated_payload_fragment = popCC_readPort_rsp_fragment;
  assign io_pop_valid = popCC_readArbitation_translated_valid;
  assign popCC_readArbitation_translated_ready = io_pop_ready;
  assign io_pop_payload_last = popCC_readArbitation_translated_payload_last;
  assign io_pop_payload_fragment = popCC_readArbitation_translated_payload_fragment;
  assign popCC_readArbitation_fire = (popCC_readArbitation_valid && popCC_readArbitation_ready);
  assign _zz_io_popOccupancy = (popCC_pushPtrGray[1] ^ _zz_io_popOccupancy_1);
  assign _zz_io_popOccupancy_1 = (popCC_pushPtrGray[2] ^ _zz_io_popOccupancy_2);
  assign _zz_io_popOccupancy_2 = (popCC_pushPtrGray[3] ^ _zz_io_popOccupancy_3);
  assign _zz_io_popOccupancy_3 = (popCC_pushPtrGray[4] ^ _zz_io_popOccupancy_4);
  assign _zz_io_popOccupancy_4 = (popCC_pushPtrGray[5] ^ _zz_io_popOccupancy_5);
  assign _zz_io_popOccupancy_5 = (popCC_pushPtrGray[6] ^ _zz_io_popOccupancy_6);
  assign _zz_io_popOccupancy_6 = (popCC_pushPtrGray[7] ^ _zz_io_popOccupancy_7);
  assign _zz_io_popOccupancy_7 = (popCC_pushPtrGray[8] ^ _zz_io_popOccupancy_8);
  assign _zz_io_popOccupancy_8 = (popCC_pushPtrGray[9] ^ _zz_io_popOccupancy_9);
  assign _zz_io_popOccupancy_9 = popCC_pushPtrGray[10];
  assign io_popOccupancy = ({_zz_io_popOccupancy_9,{_zz_io_popOccupancy_8,{_zz_io_popOccupancy_7,{_zz_io_popOccupancy_6,{_zz_io_popOccupancy_5,{_zz_io_popOccupancy_4,{_zz_io_popOccupancy_3,{_zz_io_popOccupancy_2,{_zz_io_popOccupancy_1,{_zz_io_popOccupancy_10,_zz_io_popOccupancy_11}}}}}}}}}} - popCC_ptrToOccupancy);
  assign pushToPopGray = pushCC_pushPtrGray;
  assign popToPushGray = popCC_ptrToPush;
  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      pushCC_pushPtr <= 11'h0;
      pushCC_pushPtrGray <= 11'h0;
    end else begin
      if(io_push_fire) begin
        pushCC_pushPtrGray <= (_zz_pushCC_pushPtrGray ^ pushCC_pushPtrPlus);
      end
      if(io_push_fire) begin
        pushCC_pushPtr <= pushCC_pushPtrPlus;
      end
    end
  end

  always @(posedge vgaclk or negedge rspArea_fifo_dma_axi_vgaCtrl_toplevel_resetn_synchronized) begin
    if(!rspArea_fifo_dma_axi_vgaCtrl_toplevel_resetn_synchronized) begin
      popCC_popPtr <= 11'h0;
      popCC_addressGen_rValid <= 1'b0;
      popCC_ptrToPush <= 11'h0;
      popCC_ptrToOccupancy <= 11'h0;
    end else begin
      if(popCC_addressGen_fire) begin
        popCC_popPtr <= popCC_popPtrPlus;
      end
      if(popCC_addressGen_ready) begin
        popCC_addressGen_rValid <= popCC_addressGen_valid;
      end
      if(popCC_readArbitation_fire) begin
        popCC_ptrToPush <= popCC_popPtrGray;
      end
      if(popCC_readArbitation_fire) begin
        popCC_ptrToOccupancy <= popCC_popPtr;
      end
    end
  end

  always @(posedge vgaclk) begin
    if(popCC_addressGen_ready) begin
      popCC_addressGen_rData <= popCC_addressGen_payload;
    end
  end


endmodule

module BufferCC__6 (
  input  wire [10:0]   io_dataIn,
  output wire [10:0]   io_dataOut,
  input  wire          vgaclk,
  input  wire          rspArea_fifo_dma_axi_vgaCtrl_toplevel_resetn_synchronized
);

  (* async_reg = "true" *) reg        [10:0]   buffers_0;
  (* async_reg = "true" *) reg        [10:0]   buffers_1;

  assign io_dataOut = buffers_1;
  always @(posedge vgaclk or negedge rspArea_fifo_dma_axi_vgaCtrl_toplevel_resetn_synchronized) begin
    if(!rspArea_fifo_dma_axi_vgaCtrl_toplevel_resetn_synchronized) begin
      buffers_0 <= 11'h0;
      buffers_1 <= 11'h0;
    end else begin
      buffers_0 <= io_dataIn;
      buffers_1 <= buffers_0;
    end
  end


endmodule

module BufferCC__5 (
  input  wire          io_dataIn,
  output wire          io_dataOut,
  input  wire          vgaclk,
  input  wire          resetn
);

  (* async_reg = "true" *) reg                 buffers_0;
  (* async_reg = "true" *) reg                 buffers_1;

  assign io_dataOut = buffers_1;
  always @(posedge vgaclk or negedge resetn) begin
    if(!resetn) begin
      buffers_0 <= 1'b0;
      buffers_1 <= 1'b0;
    end else begin
      buffers_0 <= io_dataIn;
      buffers_1 <= buffers_0;
    end
  end


endmodule

module BufferCC__4 (
  input  wire [10:0]   io_dataIn,
  output wire [10:0]   io_dataOut,
  input  wire          clk,
  input  wire          resetn
);

  (* async_reg = "true" *) reg        [10:0]   buffers_0;
  (* async_reg = "true" *) reg        [10:0]   buffers_1;

  assign io_dataOut = buffers_1;
  always @(posedge clk or negedge resetn) begin
    if(!resetn) begin
      buffers_0 <= 11'h0;
      buffers_1 <= 11'h0;
    end else begin
      buffers_0 <= io_dataIn;
      buffers_1 <= buffers_0;
    end
  end


endmodule
