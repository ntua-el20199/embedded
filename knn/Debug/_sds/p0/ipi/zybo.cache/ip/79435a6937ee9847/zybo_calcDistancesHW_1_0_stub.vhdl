-- Copyright 1986-2016 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2016.4_sdx (lin64) Build 1806307 Thu Mar  9 15:24:27 MST 2017
-- Date        : Thu Nov 27 01:34:31 2025
-- Host        : harris-PC running 64-bit Manjaro Linux
-- Command     : write_vhdl -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ zybo_calcDistancesHW_1_0_stub.vhdl
-- Design      : zybo_calcDistancesHW_1_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z010clg400-2
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  Port ( 
    ap_clk : in STD_LOGIC;
    ap_rst_n : in STD_LOGIC;
    ap_start : in STD_LOGIC;
    ap_done : out STD_LOGIC;
    ap_idle : out STD_LOGIC;
    ap_ready : out STD_LOGIC;
    data_hw_dout : in STD_LOGIC_VECTOR ( 31 downto 0 );
    data_hw_empty_n : in STD_LOGIC;
    data_hw_read : out STD_LOGIC;
    dists_hw_din : out STD_LOGIC_VECTOR ( 31 downto 0 );
    dists_hw_full_n : in STD_LOGIC;
    dists_hw_write : out STD_LOGIC
  );

end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture stub of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "ap_clk,ap_rst_n,ap_start,ap_done,ap_idle,ap_ready,data_hw_dout[31:0],data_hw_empty_n,data_hw_read,dists_hw_din[31:0],dists_hw_full_n,dists_hw_write";
attribute X_CORE_INFO : string;
attribute X_CORE_INFO of stub : architecture is "calcDistancesHW,Vivado 2016.4_sdx";
begin
end;
