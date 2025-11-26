// Copyright 1986-2016 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2016.4_sdx (lin64) Build 1802596 Tue Mar  7 19:29:40 MST 2017
// Date        : Thu Mar  9 13:14:34 2017
// Host        : xsjl24856 running 64-bit Red Hat Enterprise Linux Workstation release 6.8 (Santiago)
// Command     : write_verilog -force -mode synth_stub -rename_top zybo_acp_axcache_0xE_0 -prefix
//               zybo_acp_axcache_0xE_0_ zybo_acp_axcache_0xE_0_stub.v
// Design      : zybo_acp_axcache_0xE_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z010clg400-2
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
module zybo_acp_axcache_0xE_0(dout)
/* synthesis syn_black_box black_box_pad_pin="dout[3:0]" */;
  output [3:0]dout;
endmodule
