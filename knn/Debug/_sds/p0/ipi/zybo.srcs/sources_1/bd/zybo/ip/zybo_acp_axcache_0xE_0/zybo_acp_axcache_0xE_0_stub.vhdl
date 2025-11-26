-- Copyright 1986-2016 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2016.4_sdx (lin64) Build 1802596 Tue Mar  7 19:29:40 MST 2017
-- Date        : Thu Mar  9 13:14:34 2017
-- Host        : xsjl24856 running 64-bit Red Hat Enterprise Linux Workstation release 6.8 (Santiago)
-- Command     : write_vhdl -force -mode synth_stub -rename_top zybo_acp_axcache_0xE_0 -prefix
--               zybo_acp_axcache_0xE_0_ zybo_acp_axcache_0xE_0_stub.vhdl
-- Design      : zybo_acp_axcache_0xE_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z010clg400-2
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity zybo_acp_axcache_0xE_0 is
  Port ( 
    dout : out STD_LOGIC_VECTOR ( 3 downto 0 )
  );

end zybo_acp_axcache_0xE_0;

architecture stub of zybo_acp_axcache_0xE_0 is
attribute syn_black_box : boolean;
attribute black_box_pad_pin : string;
attribute syn_black_box of stub : architecture is true;
attribute black_box_pad_pin of stub : architecture is "dout[3:0]";
begin
end;
