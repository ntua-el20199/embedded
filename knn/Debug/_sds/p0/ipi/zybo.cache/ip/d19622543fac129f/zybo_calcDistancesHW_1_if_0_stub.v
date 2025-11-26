// Copyright 1986-2016 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2016.4_sdx (lin64) Build 1806307 Thu Mar  9 15:24:27 MST 2017
// Date        : Thu Nov 27 01:33:44 2025
// Host        : harris-PC running 64-bit Manjaro Linux
// Command     : write_verilog -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ zybo_calcDistancesHW_1_if_0_stub.v
// Design      : zybo_calcDistancesHW_1_if_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z010clg400-2
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "top,Vivado 2016.4_sdx" *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix(s_axi_aclk, s_axi_aresetn, S_AXI_AWADDR, 
  S_AXI_AWPROT, S_AXI_AWVALID, S_AXI_AWREADY, S_AXI_WDATA, S_AXI_WSTRB, S_AXI_WVALID, 
  S_AXI_WREADY, S_AXI_BRESP, S_AXI_BVALID, S_AXI_BREADY, S_AXI_ARADDR, S_AXI_ARPROT, 
  S_AXI_ARVALID, S_AXI_ARREADY, S_AXI_RDATA, S_AXI_RRESP, S_AXI_RVALID, S_AXI_RREADY, aclk, 
  resetn, aresetn, ap_start, ap_idle, ap_done, ap_ready, ap_continue, ap_clk, s_axis_fifo_0_tlast, 
  s_axis_fifo_0_tvalid, s_axis_fifo_0_tkeep, s_axis_fifo_0_tstrb, s_axis_fifo_0_tdata, 
  s_axis_fifo_0_tready, ap_fifo_iarg_0_empty_n, ap_fifo_iarg_0_dout, ap_fifo_iarg_0_read, 
  m_axis_fifo_0_tlast, m_axis_fifo_0_tvalid, m_axis_fifo_0_tkeep, m_axis_fifo_0_tstrb, 
  m_axis_fifo_0_tdata, m_axis_fifo_0_tready, ap_fifo_oarg_0_full_n, ap_fifo_oarg_0_din, 
  ap_fifo_oarg_0_write)
/* synthesis syn_black_box black_box_pad_pin="s_axi_aclk,s_axi_aresetn,S_AXI_AWADDR[31:0],S_AXI_AWPROT[2:0],S_AXI_AWVALID,S_AXI_AWREADY,S_AXI_WDATA[31:0],S_AXI_WSTRB[3:0],S_AXI_WVALID,S_AXI_WREADY,S_AXI_BRESP[1:0],S_AXI_BVALID,S_AXI_BREADY,S_AXI_ARADDR[31:0],S_AXI_ARPROT[2:0],S_AXI_ARVALID,S_AXI_ARREADY,S_AXI_RDATA[31:0],S_AXI_RRESP[1:0],S_AXI_RVALID,S_AXI_RREADY,aclk,resetn,aresetn,ap_start,ap_idle,ap_done,ap_ready,ap_continue,ap_clk,s_axis_fifo_0_tlast,s_axis_fifo_0_tvalid,s_axis_fifo_0_tkeep[7:0],s_axis_fifo_0_tstrb[7:0],s_axis_fifo_0_tdata[63:0],s_axis_fifo_0_tready,ap_fifo_iarg_0_empty_n,ap_fifo_iarg_0_dout[31:0],ap_fifo_iarg_0_read,m_axis_fifo_0_tlast,m_axis_fifo_0_tvalid,m_axis_fifo_0_tkeep[7:0],m_axis_fifo_0_tstrb[7:0],m_axis_fifo_0_tdata[63:0],m_axis_fifo_0_tready,ap_fifo_oarg_0_full_n,ap_fifo_oarg_0_din[31:0],ap_fifo_oarg_0_write" */;
  input s_axi_aclk;
  input s_axi_aresetn;
  input [31:0]S_AXI_AWADDR;
  input [2:0]S_AXI_AWPROT;
  input S_AXI_AWVALID;
  output S_AXI_AWREADY;
  input [31:0]S_AXI_WDATA;
  input [3:0]S_AXI_WSTRB;
  input S_AXI_WVALID;
  output S_AXI_WREADY;
  output [1:0]S_AXI_BRESP;
  output S_AXI_BVALID;
  input S_AXI_BREADY;
  input [31:0]S_AXI_ARADDR;
  input [2:0]S_AXI_ARPROT;
  input S_AXI_ARVALID;
  output S_AXI_ARREADY;
  output [31:0]S_AXI_RDATA;
  output [1:0]S_AXI_RRESP;
  output S_AXI_RVALID;
  input S_AXI_RREADY;
  input aclk;
  input resetn;
  output aresetn;
  output ap_start;
  input ap_idle;
  input ap_done;
  input ap_ready;
  output ap_continue;
  output ap_clk;
  input s_axis_fifo_0_tlast;
  input s_axis_fifo_0_tvalid;
  input [7:0]s_axis_fifo_0_tkeep;
  input [7:0]s_axis_fifo_0_tstrb;
  input [63:0]s_axis_fifo_0_tdata;
  output s_axis_fifo_0_tready;
  output ap_fifo_iarg_0_empty_n;
  output [31:0]ap_fifo_iarg_0_dout;
  input ap_fifo_iarg_0_read;
  output m_axis_fifo_0_tlast;
  output m_axis_fifo_0_tvalid;
  output [7:0]m_axis_fifo_0_tkeep;
  output [7:0]m_axis_fifo_0_tstrb;
  output [63:0]m_axis_fifo_0_tdata;
  input m_axis_fifo_0_tready;
  output ap_fifo_oarg_0_full_n;
  input [31:0]ap_fifo_oarg_0_din;
  input ap_fifo_oarg_0_write;
endmodule
