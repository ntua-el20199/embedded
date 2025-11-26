// Copyright 1986-2016 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2016.4_sdx (lin64) Build 1806307 Thu Mar  9 15:24:27 MST 2017
// Date        : Thu Nov 27 01:34:31 2025
// Host        : harris-PC running 64-bit Manjaro Linux
// Command     : write_verilog -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ zybo_calcDistancesHW_1_0_stub.v
// Design      : zybo_calcDistancesHW_1_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z010clg400-2
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "calcDistancesHW,Vivado 2016.4_sdx" *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix(ap_clk, ap_rst_n, ap_start, ap_done, ap_idle, 
  ap_ready, data_hw_dout, data_hw_empty_n, data_hw_read, dists_hw_din, dists_hw_full_n, 
  dists_hw_write)
/* synthesis syn_black_box black_box_pad_pin="ap_clk,ap_rst_n,ap_start,ap_done,ap_idle,ap_ready,data_hw_dout[31:0],data_hw_empty_n,data_hw_read,dists_hw_din[31:0],dists_hw_full_n,dists_hw_write" */;
  input ap_clk;
  input ap_rst_n;
  input ap_start;
  output ap_done;
  output ap_idle;
  output ap_ready;
  input [31:0]data_hw_dout;
  input data_hw_empty_n;
  output data_hw_read;
  output [31:0]dists_hw_din;
  input dists_hw_full_n;
  output dists_hw_write;
endmodule
