-- Copyright 1986-2016 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2016.4_sdx (lin64) Build 1802596 Tue Mar  7 19:29:40 MST 2017
-- Date        : Thu Mar  9 13:14:34 2017
-- Host        : xsjl24856 running 64-bit Red Hat Enterprise Linux Workstation release 6.8 (Santiago)
-- Command     : write_vhdl -force -mode funcsim -rename_top zybo_acp_axcache_0xE_0 -prefix
--               zybo_acp_axcache_0xE_0_ zybo_acp_axcache_0xE_0_sim_netlist.vhdl
-- Design      : zybo_acp_axcache_0xE_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg400-2
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity zybo_acp_axcache_0xE_0 is
  port (
    dout : out STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of zybo_acp_axcache_0xE_0 : entity is true;
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of zybo_acp_axcache_0xE_0 : entity is "yes";
end zybo_acp_axcache_0xE_0;

architecture STRUCTURE of zybo_acp_axcache_0xE_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \<const1>\ : STD_LOGIC;
begin
  dout(3) <= \<const1>\;
  dout(2) <= \<const1>\;
  dout(1) <= \<const1>\;
  dout(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
VCC: unisim.vcomponents.VCC
     port map (
      P => \<const1>\
    );
end STRUCTURE;
