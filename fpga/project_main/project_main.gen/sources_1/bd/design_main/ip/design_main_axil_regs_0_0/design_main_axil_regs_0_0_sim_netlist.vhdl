-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2024.2.2 (lin64) Build 6060944 Thu Mar 06 19:10:09 MST 2025
-- Date        : Tue Dec  1 01:23:42 2026
-- Host        : kb311-27 running 64-bit unknown
-- Command     : write_vhdl -force -mode funcsim
--               /local/wileyj6/CSCI497I_Base_Cora/fpga/project_main/project_main.gen/sources_1/bd/design_main/ip/design_main_axil_regs_0_0/design_main_axil_regs_0_0_sim_netlist.vhdl
-- Design      : design_main_axil_regs_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z007sclg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_main_axil_regs_0_0_axil_regs is
  port (
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    regs_out : out STD_LOGIC_VECTOR ( 255 downto 0 );
    s_axi_awvalid_0 : out STD_LOGIC;
    s_axi_bvalid : out STD_LOGIC;
    s_axi_rvalid : out STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    regs_in : in STD_LOGIC_VECTOR ( 255 downto 0 );
    aclk : in STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_wvalid : in STD_LOGIC;
    s_axi_arvalid : in STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axi_bready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_main_axil_regs_0_0_axil_regs : entity is "axil_regs";
end design_main_axil_regs_0_0_axil_regs;

architecture STRUCTURE of design_main_axil_regs_0_0_axil_regs is
  signal \^e\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal p_0_in : STD_LOGIC;
  signal p_1_in : STD_LOGIC_VECTOR ( 31 downto 7 );
  signal \regs[1][15]_i_1_n_0\ : STD_LOGIC;
  signal \regs[1][23]_i_1_n_0\ : STD_LOGIC;
  signal \regs[1][31]_i_1_n_0\ : STD_LOGIC;
  signal \regs[1][7]_i_1_n_0\ : STD_LOGIC;
  signal \regs[2][15]_i_1_n_0\ : STD_LOGIC;
  signal \regs[2][23]_i_1_n_0\ : STD_LOGIC;
  signal \regs[2][31]_i_1_n_0\ : STD_LOGIC;
  signal \regs[2][7]_i_1_n_0\ : STD_LOGIC;
  signal \regs[3][15]_i_1_n_0\ : STD_LOGIC;
  signal \regs[3][23]_i_1_n_0\ : STD_LOGIC;
  signal \regs[3][31]_i_1_n_0\ : STD_LOGIC;
  signal \regs[3][7]_i_1_n_0\ : STD_LOGIC;
  signal \regs[4][15]_i_1_n_0\ : STD_LOGIC;
  signal \regs[4][23]_i_1_n_0\ : STD_LOGIC;
  signal \regs[4][31]_i_1_n_0\ : STD_LOGIC;
  signal \regs[4][7]_i_1_n_0\ : STD_LOGIC;
  signal \regs[5][15]_i_1_n_0\ : STD_LOGIC;
  signal \regs[5][23]_i_1_n_0\ : STD_LOGIC;
  signal \regs[5][31]_i_1_n_0\ : STD_LOGIC;
  signal \regs[5][7]_i_1_n_0\ : STD_LOGIC;
  signal \regs[6][15]_i_1_n_0\ : STD_LOGIC;
  signal \regs[6][23]_i_1_n_0\ : STD_LOGIC;
  signal \regs[6][31]_i_1_n_0\ : STD_LOGIC;
  signal \regs[6][7]_i_1_n_0\ : STD_LOGIC;
  signal \regs[7][15]_i_1_n_0\ : STD_LOGIC;
  signal \regs[7][23]_i_1_n_0\ : STD_LOGIC;
  signal \regs[7][31]_i_1_n_0\ : STD_LOGIC;
  signal \regs[7][7]_i_1_n_0\ : STD_LOGIC;
  signal \^s_axi_awvalid_0\ : STD_LOGIC;
  signal \^s_axi_bvalid\ : STD_LOGIC;
  signal s_axi_bvalid_i_1_n_0 : STD_LOGIC;
  signal \s_axi_rdata[0]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[0]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[10]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[10]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[11]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[11]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[12]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[12]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[13]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[13]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[14]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[14]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[15]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[15]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[16]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[16]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[17]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[17]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[18]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[18]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[19]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[19]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[1]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[1]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[20]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[20]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[21]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[21]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[22]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[22]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[23]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[23]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[24]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[24]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[25]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[25]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[26]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[26]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[27]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[27]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[28]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[28]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[29]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[29]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[2]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[2]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[30]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[30]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[31]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[31]_i_4_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[3]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[3]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[4]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[4]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[5]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[5]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[6]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[6]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[7]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[7]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[8]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[8]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[9]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata[9]_i_3_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[0]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[10]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[11]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[13]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[14]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[15]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[17]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[18]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[19]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[1]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[21]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[22]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[23]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[24]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[25]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[26]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[27]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[28]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[29]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[2]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[30]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[31]_i_2_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[5]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[6]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \s_axi_rdata_reg[9]_i_1_n_0\ : STD_LOGIC;
  signal \^s_axi_rvalid\ : STD_LOGIC;
  signal s_axi_rvalid_i_1_n_0 : STD_LOGIC;
begin
  E(0) <= \^e\(0);
  s_axi_awvalid_0 <= \^s_axi_awvalid_0\;
  s_axi_bvalid <= \^s_axi_bvalid\;
  s_axi_rvalid <= \^s_axi_rvalid\;
\regs[0][15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00020000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(2),
      I2 => s_axi_awaddr(0),
      I3 => s_axi_awaddr(1),
      I4 => s_axi_wstrb(1),
      O => p_1_in(15)
    );
\regs[0][23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00020000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(2),
      I2 => s_axi_awaddr(0),
      I3 => s_axi_awaddr(1),
      I4 => s_axi_wstrb(2),
      O => p_1_in(23)
    );
\regs[0][31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00020000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(2),
      I2 => s_axi_awaddr(0),
      I3 => s_axi_awaddr(1),
      I4 => s_axi_wstrb(3),
      O => p_1_in(31)
    );
\regs[0][7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00020000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(2),
      I2 => s_axi_awaddr(0),
      I3 => s_axi_awaddr(1),
      I4 => s_axi_wstrb(0),
      O => p_1_in(7)
    );
\regs[1][15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00080000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(0),
      I2 => s_axi_awaddr(2),
      I3 => s_axi_awaddr(1),
      I4 => s_axi_wstrb(1),
      O => \regs[1][15]_i_1_n_0\
    );
\regs[1][23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00080000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(0),
      I2 => s_axi_awaddr(2),
      I3 => s_axi_awaddr(1),
      I4 => s_axi_wstrb(2),
      O => \regs[1][23]_i_1_n_0\
    );
\regs[1][31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00080000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(0),
      I2 => s_axi_awaddr(2),
      I3 => s_axi_awaddr(1),
      I4 => s_axi_wstrb(3),
      O => \regs[1][31]_i_1_n_0\
    );
\regs[1][7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00080000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(0),
      I2 => s_axi_awaddr(2),
      I3 => s_axi_awaddr(1),
      I4 => s_axi_wstrb(0),
      O => \regs[1][7]_i_1_n_0\
    );
\regs[2][15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00080000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(1),
      I2 => s_axi_awaddr(2),
      I3 => s_axi_awaddr(0),
      I4 => s_axi_wstrb(1),
      O => \regs[2][15]_i_1_n_0\
    );
\regs[2][23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00080000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(1),
      I2 => s_axi_awaddr(2),
      I3 => s_axi_awaddr(0),
      I4 => s_axi_wstrb(2),
      O => \regs[2][23]_i_1_n_0\
    );
\regs[2][31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00080000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(1),
      I2 => s_axi_awaddr(2),
      I3 => s_axi_awaddr(0),
      I4 => s_axi_wstrb(3),
      O => \regs[2][31]_i_1_n_0\
    );
\regs[2][7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00080000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(1),
      I2 => s_axi_awaddr(2),
      I3 => s_axi_awaddr(0),
      I4 => s_axi_wstrb(0),
      O => \regs[2][7]_i_1_n_0\
    );
\regs[3][15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(2),
      I2 => s_axi_awaddr(0),
      I3 => s_axi_awaddr(1),
      I4 => s_axi_wstrb(1),
      O => \regs[3][15]_i_1_n_0\
    );
\regs[3][23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(2),
      I2 => s_axi_awaddr(0),
      I3 => s_axi_awaddr(1),
      I4 => s_axi_wstrb(2),
      O => \regs[3][23]_i_1_n_0\
    );
\regs[3][31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(2),
      I2 => s_axi_awaddr(0),
      I3 => s_axi_awaddr(1),
      I4 => s_axi_wstrb(3),
      O => \regs[3][31]_i_1_n_0\
    );
\regs[3][7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(2),
      I2 => s_axi_awaddr(0),
      I3 => s_axi_awaddr(1),
      I4 => s_axi_wstrb(0),
      O => \regs[3][7]_i_1_n_0\
    );
\regs[4][15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00080000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(2),
      I2 => s_axi_awaddr(0),
      I3 => s_axi_awaddr(1),
      I4 => s_axi_wstrb(1),
      O => \regs[4][15]_i_1_n_0\
    );
\regs[4][23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00080000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(2),
      I2 => s_axi_awaddr(0),
      I3 => s_axi_awaddr(1),
      I4 => s_axi_wstrb(2),
      O => \regs[4][23]_i_1_n_0\
    );
\regs[4][31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00080000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(2),
      I2 => s_axi_awaddr(0),
      I3 => s_axi_awaddr(1),
      I4 => s_axi_wstrb(3),
      O => \regs[4][31]_i_1_n_0\
    );
\regs[4][7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00080000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(2),
      I2 => s_axi_awaddr(0),
      I3 => s_axi_awaddr(1),
      I4 => s_axi_wstrb(0),
      O => \regs[4][7]_i_1_n_0\
    );
\regs[5][15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00800000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(0),
      I2 => s_axi_awaddr(2),
      I3 => s_axi_awaddr(1),
      I4 => s_axi_wstrb(1),
      O => \regs[5][15]_i_1_n_0\
    );
\regs[5][23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00800000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(0),
      I2 => s_axi_awaddr(2),
      I3 => s_axi_awaddr(1),
      I4 => s_axi_wstrb(2),
      O => \regs[5][23]_i_1_n_0\
    );
\regs[5][31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00800000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(0),
      I2 => s_axi_awaddr(2),
      I3 => s_axi_awaddr(1),
      I4 => s_axi_wstrb(3),
      O => \regs[5][31]_i_1_n_0\
    );
\regs[5][7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00800000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(0),
      I2 => s_axi_awaddr(2),
      I3 => s_axi_awaddr(1),
      I4 => s_axi_wstrb(0),
      O => \regs[5][7]_i_1_n_0\
    );
\regs[6][15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(0),
      I2 => s_axi_awaddr(2),
      I3 => s_axi_awaddr(1),
      I4 => s_axi_wstrb(1),
      O => \regs[6][15]_i_1_n_0\
    );
\regs[6][23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(0),
      I2 => s_axi_awaddr(2),
      I3 => s_axi_awaddr(1),
      I4 => s_axi_wstrb(2),
      O => \regs[6][23]_i_1_n_0\
    );
\regs[6][31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(0),
      I2 => s_axi_awaddr(2),
      I3 => s_axi_awaddr(1),
      I4 => s_axi_wstrb(3),
      O => \regs[6][31]_i_1_n_0\
    );
\regs[6][7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"20000000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(0),
      I2 => s_axi_awaddr(2),
      I3 => s_axi_awaddr(1),
      I4 => s_axi_wstrb(0),
      O => \regs[6][7]_i_1_n_0\
    );
\regs[7][15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(1),
      I2 => s_axi_awaddr(0),
      I3 => s_axi_awaddr(2),
      I4 => s_axi_wstrb(1),
      O => \regs[7][15]_i_1_n_0\
    );
\regs[7][23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(1),
      I2 => s_axi_awaddr(0),
      I3 => s_axi_awaddr(2),
      I4 => s_axi_wstrb(2),
      O => \regs[7][23]_i_1_n_0\
    );
\regs[7][31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(1),
      I2 => s_axi_awaddr(0),
      I3 => s_axi_awaddr(2),
      I4 => s_axi_wstrb(3),
      O => \regs[7][31]_i_1_n_0\
    );
\regs[7][7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => \^s_axi_awvalid_0\,
      I1 => s_axi_awaddr(1),
      I2 => s_axi_awaddr(0),
      I3 => s_axi_awaddr(2),
      I4 => s_axi_wstrb(0),
      O => \regs[7][7]_i_1_n_0\
    );
\regs_reg[0][0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(7),
      D => s_axi_wdata(0),
      Q => regs_out(0),
      R => p_0_in
    );
\regs_reg[0][10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(15),
      D => s_axi_wdata(10),
      Q => regs_out(10),
      R => p_0_in
    );
\regs_reg[0][11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(15),
      D => s_axi_wdata(11),
      Q => regs_out(11),
      R => p_0_in
    );
\regs_reg[0][12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(15),
      D => s_axi_wdata(12),
      Q => regs_out(12),
      R => p_0_in
    );
\regs_reg[0][13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(15),
      D => s_axi_wdata(13),
      Q => regs_out(13),
      R => p_0_in
    );
\regs_reg[0][14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(15),
      D => s_axi_wdata(14),
      Q => regs_out(14),
      R => p_0_in
    );
\regs_reg[0][15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(15),
      D => s_axi_wdata(15),
      Q => regs_out(15),
      R => p_0_in
    );
\regs_reg[0][16]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(23),
      D => s_axi_wdata(16),
      Q => regs_out(16),
      R => p_0_in
    );
\regs_reg[0][17]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(23),
      D => s_axi_wdata(17),
      Q => regs_out(17),
      R => p_0_in
    );
\regs_reg[0][18]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(23),
      D => s_axi_wdata(18),
      Q => regs_out(18),
      R => p_0_in
    );
\regs_reg[0][19]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(23),
      D => s_axi_wdata(19),
      Q => regs_out(19),
      R => p_0_in
    );
\regs_reg[0][1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(7),
      D => s_axi_wdata(1),
      Q => regs_out(1),
      R => p_0_in
    );
\regs_reg[0][20]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(23),
      D => s_axi_wdata(20),
      Q => regs_out(20),
      R => p_0_in
    );
\regs_reg[0][21]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(23),
      D => s_axi_wdata(21),
      Q => regs_out(21),
      R => p_0_in
    );
\regs_reg[0][22]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(23),
      D => s_axi_wdata(22),
      Q => regs_out(22),
      R => p_0_in
    );
\regs_reg[0][23]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(23),
      D => s_axi_wdata(23),
      Q => regs_out(23),
      R => p_0_in
    );
\regs_reg[0][24]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(31),
      D => s_axi_wdata(24),
      Q => regs_out(24),
      R => p_0_in
    );
\regs_reg[0][25]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(31),
      D => s_axi_wdata(25),
      Q => regs_out(25),
      R => p_0_in
    );
\regs_reg[0][26]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(31),
      D => s_axi_wdata(26),
      Q => regs_out(26),
      R => p_0_in
    );
\regs_reg[0][27]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(31),
      D => s_axi_wdata(27),
      Q => regs_out(27),
      R => p_0_in
    );
\regs_reg[0][28]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(31),
      D => s_axi_wdata(28),
      Q => regs_out(28),
      R => p_0_in
    );
\regs_reg[0][29]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(31),
      D => s_axi_wdata(29),
      Q => regs_out(29),
      R => p_0_in
    );
\regs_reg[0][2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(7),
      D => s_axi_wdata(2),
      Q => regs_out(2),
      R => p_0_in
    );
\regs_reg[0][30]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(31),
      D => s_axi_wdata(30),
      Q => regs_out(30),
      R => p_0_in
    );
\regs_reg[0][31]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(31),
      D => s_axi_wdata(31),
      Q => regs_out(31),
      R => p_0_in
    );
\regs_reg[0][3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(7),
      D => s_axi_wdata(3),
      Q => regs_out(3),
      R => p_0_in
    );
\regs_reg[0][4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(7),
      D => s_axi_wdata(4),
      Q => regs_out(4),
      R => p_0_in
    );
\regs_reg[0][5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(7),
      D => s_axi_wdata(5),
      Q => regs_out(5),
      R => p_0_in
    );
\regs_reg[0][6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(7),
      D => s_axi_wdata(6),
      Q => regs_out(6),
      R => p_0_in
    );
\regs_reg[0][7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(7),
      D => s_axi_wdata(7),
      Q => regs_out(7),
      R => p_0_in
    );
\regs_reg[0][8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(15),
      D => s_axi_wdata(8),
      Q => regs_out(8),
      R => p_0_in
    );
\regs_reg[0][9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => p_1_in(15),
      D => s_axi_wdata(9),
      Q => regs_out(9),
      R => p_0_in
    );
\regs_reg[1][0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][7]_i_1_n_0\,
      D => s_axi_wdata(0),
      Q => regs_out(32),
      R => p_0_in
    );
\regs_reg[1][10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][15]_i_1_n_0\,
      D => s_axi_wdata(10),
      Q => regs_out(42),
      R => p_0_in
    );
\regs_reg[1][11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][15]_i_1_n_0\,
      D => s_axi_wdata(11),
      Q => regs_out(43),
      R => p_0_in
    );
\regs_reg[1][12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][15]_i_1_n_0\,
      D => s_axi_wdata(12),
      Q => regs_out(44),
      R => p_0_in
    );
\regs_reg[1][13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][15]_i_1_n_0\,
      D => s_axi_wdata(13),
      Q => regs_out(45),
      R => p_0_in
    );
\regs_reg[1][14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][15]_i_1_n_0\,
      D => s_axi_wdata(14),
      Q => regs_out(46),
      R => p_0_in
    );
\regs_reg[1][15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][15]_i_1_n_0\,
      D => s_axi_wdata(15),
      Q => regs_out(47),
      R => p_0_in
    );
\regs_reg[1][16]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][23]_i_1_n_0\,
      D => s_axi_wdata(16),
      Q => regs_out(48),
      R => p_0_in
    );
\regs_reg[1][17]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][23]_i_1_n_0\,
      D => s_axi_wdata(17),
      Q => regs_out(49),
      R => p_0_in
    );
\regs_reg[1][18]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][23]_i_1_n_0\,
      D => s_axi_wdata(18),
      Q => regs_out(50),
      R => p_0_in
    );
\regs_reg[1][19]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][23]_i_1_n_0\,
      D => s_axi_wdata(19),
      Q => regs_out(51),
      R => p_0_in
    );
\regs_reg[1][1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][7]_i_1_n_0\,
      D => s_axi_wdata(1),
      Q => regs_out(33),
      R => p_0_in
    );
\regs_reg[1][20]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][23]_i_1_n_0\,
      D => s_axi_wdata(20),
      Q => regs_out(52),
      R => p_0_in
    );
\regs_reg[1][21]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][23]_i_1_n_0\,
      D => s_axi_wdata(21),
      Q => regs_out(53),
      R => p_0_in
    );
\regs_reg[1][22]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][23]_i_1_n_0\,
      D => s_axi_wdata(22),
      Q => regs_out(54),
      R => p_0_in
    );
\regs_reg[1][23]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][23]_i_1_n_0\,
      D => s_axi_wdata(23),
      Q => regs_out(55),
      R => p_0_in
    );
\regs_reg[1][24]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][31]_i_1_n_0\,
      D => s_axi_wdata(24),
      Q => regs_out(56),
      R => p_0_in
    );
\regs_reg[1][25]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][31]_i_1_n_0\,
      D => s_axi_wdata(25),
      Q => regs_out(57),
      R => p_0_in
    );
\regs_reg[1][26]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][31]_i_1_n_0\,
      D => s_axi_wdata(26),
      Q => regs_out(58),
      R => p_0_in
    );
\regs_reg[1][27]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][31]_i_1_n_0\,
      D => s_axi_wdata(27),
      Q => regs_out(59),
      R => p_0_in
    );
\regs_reg[1][28]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][31]_i_1_n_0\,
      D => s_axi_wdata(28),
      Q => regs_out(60),
      R => p_0_in
    );
\regs_reg[1][29]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][31]_i_1_n_0\,
      D => s_axi_wdata(29),
      Q => regs_out(61),
      R => p_0_in
    );
\regs_reg[1][2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][7]_i_1_n_0\,
      D => s_axi_wdata(2),
      Q => regs_out(34),
      R => p_0_in
    );
\regs_reg[1][30]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][31]_i_1_n_0\,
      D => s_axi_wdata(30),
      Q => regs_out(62),
      R => p_0_in
    );
\regs_reg[1][31]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][31]_i_1_n_0\,
      D => s_axi_wdata(31),
      Q => regs_out(63),
      R => p_0_in
    );
\regs_reg[1][3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][7]_i_1_n_0\,
      D => s_axi_wdata(3),
      Q => regs_out(35),
      R => p_0_in
    );
\regs_reg[1][4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][7]_i_1_n_0\,
      D => s_axi_wdata(4),
      Q => regs_out(36),
      R => p_0_in
    );
\regs_reg[1][5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][7]_i_1_n_0\,
      D => s_axi_wdata(5),
      Q => regs_out(37),
      R => p_0_in
    );
\regs_reg[1][6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][7]_i_1_n_0\,
      D => s_axi_wdata(6),
      Q => regs_out(38),
      R => p_0_in
    );
\regs_reg[1][7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][7]_i_1_n_0\,
      D => s_axi_wdata(7),
      Q => regs_out(39),
      R => p_0_in
    );
\regs_reg[1][8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][15]_i_1_n_0\,
      D => s_axi_wdata(8),
      Q => regs_out(40),
      R => p_0_in
    );
\regs_reg[1][9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[1][15]_i_1_n_0\,
      D => s_axi_wdata(9),
      Q => regs_out(41),
      R => p_0_in
    );
\regs_reg[2][0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][7]_i_1_n_0\,
      D => s_axi_wdata(0),
      Q => regs_out(64),
      R => p_0_in
    );
\regs_reg[2][10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][15]_i_1_n_0\,
      D => s_axi_wdata(10),
      Q => regs_out(74),
      R => p_0_in
    );
\regs_reg[2][11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][15]_i_1_n_0\,
      D => s_axi_wdata(11),
      Q => regs_out(75),
      R => p_0_in
    );
\regs_reg[2][12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][15]_i_1_n_0\,
      D => s_axi_wdata(12),
      Q => regs_out(76),
      R => p_0_in
    );
\regs_reg[2][13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][15]_i_1_n_0\,
      D => s_axi_wdata(13),
      Q => regs_out(77),
      R => p_0_in
    );
\regs_reg[2][14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][15]_i_1_n_0\,
      D => s_axi_wdata(14),
      Q => regs_out(78),
      R => p_0_in
    );
\regs_reg[2][15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][15]_i_1_n_0\,
      D => s_axi_wdata(15),
      Q => regs_out(79),
      R => p_0_in
    );
\regs_reg[2][16]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][23]_i_1_n_0\,
      D => s_axi_wdata(16),
      Q => regs_out(80),
      R => p_0_in
    );
\regs_reg[2][17]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][23]_i_1_n_0\,
      D => s_axi_wdata(17),
      Q => regs_out(81),
      R => p_0_in
    );
\regs_reg[2][18]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][23]_i_1_n_0\,
      D => s_axi_wdata(18),
      Q => regs_out(82),
      R => p_0_in
    );
\regs_reg[2][19]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][23]_i_1_n_0\,
      D => s_axi_wdata(19),
      Q => regs_out(83),
      R => p_0_in
    );
\regs_reg[2][1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][7]_i_1_n_0\,
      D => s_axi_wdata(1),
      Q => regs_out(65),
      R => p_0_in
    );
\regs_reg[2][20]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][23]_i_1_n_0\,
      D => s_axi_wdata(20),
      Q => regs_out(84),
      R => p_0_in
    );
\regs_reg[2][21]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][23]_i_1_n_0\,
      D => s_axi_wdata(21),
      Q => regs_out(85),
      R => p_0_in
    );
\regs_reg[2][22]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][23]_i_1_n_0\,
      D => s_axi_wdata(22),
      Q => regs_out(86),
      R => p_0_in
    );
\regs_reg[2][23]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][23]_i_1_n_0\,
      D => s_axi_wdata(23),
      Q => regs_out(87),
      R => p_0_in
    );
\regs_reg[2][24]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][31]_i_1_n_0\,
      D => s_axi_wdata(24),
      Q => regs_out(88),
      R => p_0_in
    );
\regs_reg[2][25]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][31]_i_1_n_0\,
      D => s_axi_wdata(25),
      Q => regs_out(89),
      R => p_0_in
    );
\regs_reg[2][26]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][31]_i_1_n_0\,
      D => s_axi_wdata(26),
      Q => regs_out(90),
      R => p_0_in
    );
\regs_reg[2][27]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][31]_i_1_n_0\,
      D => s_axi_wdata(27),
      Q => regs_out(91),
      R => p_0_in
    );
\regs_reg[2][28]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][31]_i_1_n_0\,
      D => s_axi_wdata(28),
      Q => regs_out(92),
      R => p_0_in
    );
\regs_reg[2][29]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][31]_i_1_n_0\,
      D => s_axi_wdata(29),
      Q => regs_out(93),
      R => p_0_in
    );
\regs_reg[2][2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][7]_i_1_n_0\,
      D => s_axi_wdata(2),
      Q => regs_out(66),
      R => p_0_in
    );
\regs_reg[2][30]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][31]_i_1_n_0\,
      D => s_axi_wdata(30),
      Q => regs_out(94),
      R => p_0_in
    );
\regs_reg[2][31]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][31]_i_1_n_0\,
      D => s_axi_wdata(31),
      Q => regs_out(95),
      R => p_0_in
    );
\regs_reg[2][3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][7]_i_1_n_0\,
      D => s_axi_wdata(3),
      Q => regs_out(67),
      R => p_0_in
    );
\regs_reg[2][4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][7]_i_1_n_0\,
      D => s_axi_wdata(4),
      Q => regs_out(68),
      R => p_0_in
    );
\regs_reg[2][5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][7]_i_1_n_0\,
      D => s_axi_wdata(5),
      Q => regs_out(69),
      R => p_0_in
    );
\regs_reg[2][6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][7]_i_1_n_0\,
      D => s_axi_wdata(6),
      Q => regs_out(70),
      R => p_0_in
    );
\regs_reg[2][7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][7]_i_1_n_0\,
      D => s_axi_wdata(7),
      Q => regs_out(71),
      R => p_0_in
    );
\regs_reg[2][8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][15]_i_1_n_0\,
      D => s_axi_wdata(8),
      Q => regs_out(72),
      R => p_0_in
    );
\regs_reg[2][9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[2][15]_i_1_n_0\,
      D => s_axi_wdata(9),
      Q => regs_out(73),
      R => p_0_in
    );
\regs_reg[3][0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][7]_i_1_n_0\,
      D => s_axi_wdata(0),
      Q => regs_out(96),
      R => p_0_in
    );
\regs_reg[3][10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][15]_i_1_n_0\,
      D => s_axi_wdata(10),
      Q => regs_out(106),
      R => p_0_in
    );
\regs_reg[3][11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][15]_i_1_n_0\,
      D => s_axi_wdata(11),
      Q => regs_out(107),
      R => p_0_in
    );
\regs_reg[3][12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][15]_i_1_n_0\,
      D => s_axi_wdata(12),
      Q => regs_out(108),
      R => p_0_in
    );
\regs_reg[3][13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][15]_i_1_n_0\,
      D => s_axi_wdata(13),
      Q => regs_out(109),
      R => p_0_in
    );
\regs_reg[3][14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][15]_i_1_n_0\,
      D => s_axi_wdata(14),
      Q => regs_out(110),
      R => p_0_in
    );
\regs_reg[3][15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][15]_i_1_n_0\,
      D => s_axi_wdata(15),
      Q => regs_out(111),
      R => p_0_in
    );
\regs_reg[3][16]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][23]_i_1_n_0\,
      D => s_axi_wdata(16),
      Q => regs_out(112),
      R => p_0_in
    );
\regs_reg[3][17]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][23]_i_1_n_0\,
      D => s_axi_wdata(17),
      Q => regs_out(113),
      R => p_0_in
    );
\regs_reg[3][18]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][23]_i_1_n_0\,
      D => s_axi_wdata(18),
      Q => regs_out(114),
      R => p_0_in
    );
\regs_reg[3][19]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][23]_i_1_n_0\,
      D => s_axi_wdata(19),
      Q => regs_out(115),
      R => p_0_in
    );
\regs_reg[3][1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][7]_i_1_n_0\,
      D => s_axi_wdata(1),
      Q => regs_out(97),
      R => p_0_in
    );
\regs_reg[3][20]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][23]_i_1_n_0\,
      D => s_axi_wdata(20),
      Q => regs_out(116),
      R => p_0_in
    );
\regs_reg[3][21]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][23]_i_1_n_0\,
      D => s_axi_wdata(21),
      Q => regs_out(117),
      R => p_0_in
    );
\regs_reg[3][22]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][23]_i_1_n_0\,
      D => s_axi_wdata(22),
      Q => regs_out(118),
      R => p_0_in
    );
\regs_reg[3][23]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][23]_i_1_n_0\,
      D => s_axi_wdata(23),
      Q => regs_out(119),
      R => p_0_in
    );
\regs_reg[3][24]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][31]_i_1_n_0\,
      D => s_axi_wdata(24),
      Q => regs_out(120),
      R => p_0_in
    );
\regs_reg[3][25]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][31]_i_1_n_0\,
      D => s_axi_wdata(25),
      Q => regs_out(121),
      R => p_0_in
    );
\regs_reg[3][26]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][31]_i_1_n_0\,
      D => s_axi_wdata(26),
      Q => regs_out(122),
      R => p_0_in
    );
\regs_reg[3][27]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][31]_i_1_n_0\,
      D => s_axi_wdata(27),
      Q => regs_out(123),
      R => p_0_in
    );
\regs_reg[3][28]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][31]_i_1_n_0\,
      D => s_axi_wdata(28),
      Q => regs_out(124),
      R => p_0_in
    );
\regs_reg[3][29]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][31]_i_1_n_0\,
      D => s_axi_wdata(29),
      Q => regs_out(125),
      R => p_0_in
    );
\regs_reg[3][2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][7]_i_1_n_0\,
      D => s_axi_wdata(2),
      Q => regs_out(98),
      R => p_0_in
    );
\regs_reg[3][30]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][31]_i_1_n_0\,
      D => s_axi_wdata(30),
      Q => regs_out(126),
      R => p_0_in
    );
\regs_reg[3][31]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][31]_i_1_n_0\,
      D => s_axi_wdata(31),
      Q => regs_out(127),
      R => p_0_in
    );
\regs_reg[3][3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][7]_i_1_n_0\,
      D => s_axi_wdata(3),
      Q => regs_out(99),
      R => p_0_in
    );
\regs_reg[3][4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][7]_i_1_n_0\,
      D => s_axi_wdata(4),
      Q => regs_out(100),
      R => p_0_in
    );
\regs_reg[3][5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][7]_i_1_n_0\,
      D => s_axi_wdata(5),
      Q => regs_out(101),
      R => p_0_in
    );
\regs_reg[3][6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][7]_i_1_n_0\,
      D => s_axi_wdata(6),
      Q => regs_out(102),
      R => p_0_in
    );
\regs_reg[3][7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][7]_i_1_n_0\,
      D => s_axi_wdata(7),
      Q => regs_out(103),
      R => p_0_in
    );
\regs_reg[3][8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][15]_i_1_n_0\,
      D => s_axi_wdata(8),
      Q => regs_out(104),
      R => p_0_in
    );
\regs_reg[3][9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[3][15]_i_1_n_0\,
      D => s_axi_wdata(9),
      Q => regs_out(105),
      R => p_0_in
    );
\regs_reg[4][0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][7]_i_1_n_0\,
      D => s_axi_wdata(0),
      Q => regs_out(128),
      R => p_0_in
    );
\regs_reg[4][10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][15]_i_1_n_0\,
      D => s_axi_wdata(10),
      Q => regs_out(138),
      R => p_0_in
    );
\regs_reg[4][11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][15]_i_1_n_0\,
      D => s_axi_wdata(11),
      Q => regs_out(139),
      R => p_0_in
    );
\regs_reg[4][12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][15]_i_1_n_0\,
      D => s_axi_wdata(12),
      Q => regs_out(140),
      R => p_0_in
    );
\regs_reg[4][13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][15]_i_1_n_0\,
      D => s_axi_wdata(13),
      Q => regs_out(141),
      R => p_0_in
    );
\regs_reg[4][14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][15]_i_1_n_0\,
      D => s_axi_wdata(14),
      Q => regs_out(142),
      R => p_0_in
    );
\regs_reg[4][15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][15]_i_1_n_0\,
      D => s_axi_wdata(15),
      Q => regs_out(143),
      R => p_0_in
    );
\regs_reg[4][16]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][23]_i_1_n_0\,
      D => s_axi_wdata(16),
      Q => regs_out(144),
      R => p_0_in
    );
\regs_reg[4][17]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][23]_i_1_n_0\,
      D => s_axi_wdata(17),
      Q => regs_out(145),
      R => p_0_in
    );
\regs_reg[4][18]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][23]_i_1_n_0\,
      D => s_axi_wdata(18),
      Q => regs_out(146),
      R => p_0_in
    );
\regs_reg[4][19]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][23]_i_1_n_0\,
      D => s_axi_wdata(19),
      Q => regs_out(147),
      R => p_0_in
    );
\regs_reg[4][1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][7]_i_1_n_0\,
      D => s_axi_wdata(1),
      Q => regs_out(129),
      R => p_0_in
    );
\regs_reg[4][20]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][23]_i_1_n_0\,
      D => s_axi_wdata(20),
      Q => regs_out(148),
      R => p_0_in
    );
\regs_reg[4][21]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][23]_i_1_n_0\,
      D => s_axi_wdata(21),
      Q => regs_out(149),
      R => p_0_in
    );
\regs_reg[4][22]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][23]_i_1_n_0\,
      D => s_axi_wdata(22),
      Q => regs_out(150),
      R => p_0_in
    );
\regs_reg[4][23]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][23]_i_1_n_0\,
      D => s_axi_wdata(23),
      Q => regs_out(151),
      R => p_0_in
    );
\regs_reg[4][24]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][31]_i_1_n_0\,
      D => s_axi_wdata(24),
      Q => regs_out(152),
      R => p_0_in
    );
\regs_reg[4][25]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][31]_i_1_n_0\,
      D => s_axi_wdata(25),
      Q => regs_out(153),
      R => p_0_in
    );
\regs_reg[4][26]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][31]_i_1_n_0\,
      D => s_axi_wdata(26),
      Q => regs_out(154),
      R => p_0_in
    );
\regs_reg[4][27]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][31]_i_1_n_0\,
      D => s_axi_wdata(27),
      Q => regs_out(155),
      R => p_0_in
    );
\regs_reg[4][28]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][31]_i_1_n_0\,
      D => s_axi_wdata(28),
      Q => regs_out(156),
      R => p_0_in
    );
\regs_reg[4][29]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][31]_i_1_n_0\,
      D => s_axi_wdata(29),
      Q => regs_out(157),
      R => p_0_in
    );
\regs_reg[4][2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][7]_i_1_n_0\,
      D => s_axi_wdata(2),
      Q => regs_out(130),
      R => p_0_in
    );
\regs_reg[4][30]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][31]_i_1_n_0\,
      D => s_axi_wdata(30),
      Q => regs_out(158),
      R => p_0_in
    );
\regs_reg[4][31]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][31]_i_1_n_0\,
      D => s_axi_wdata(31),
      Q => regs_out(159),
      R => p_0_in
    );
\regs_reg[4][3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][7]_i_1_n_0\,
      D => s_axi_wdata(3),
      Q => regs_out(131),
      R => p_0_in
    );
\regs_reg[4][4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][7]_i_1_n_0\,
      D => s_axi_wdata(4),
      Q => regs_out(132),
      R => p_0_in
    );
\regs_reg[4][5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][7]_i_1_n_0\,
      D => s_axi_wdata(5),
      Q => regs_out(133),
      R => p_0_in
    );
\regs_reg[4][6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][7]_i_1_n_0\,
      D => s_axi_wdata(6),
      Q => regs_out(134),
      R => p_0_in
    );
\regs_reg[4][7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][7]_i_1_n_0\,
      D => s_axi_wdata(7),
      Q => regs_out(135),
      R => p_0_in
    );
\regs_reg[4][8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][15]_i_1_n_0\,
      D => s_axi_wdata(8),
      Q => regs_out(136),
      R => p_0_in
    );
\regs_reg[4][9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[4][15]_i_1_n_0\,
      D => s_axi_wdata(9),
      Q => regs_out(137),
      R => p_0_in
    );
\regs_reg[5][0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][7]_i_1_n_0\,
      D => s_axi_wdata(0),
      Q => regs_out(160),
      R => p_0_in
    );
\regs_reg[5][10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][15]_i_1_n_0\,
      D => s_axi_wdata(10),
      Q => regs_out(170),
      R => p_0_in
    );
\regs_reg[5][11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][15]_i_1_n_0\,
      D => s_axi_wdata(11),
      Q => regs_out(171),
      R => p_0_in
    );
\regs_reg[5][12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][15]_i_1_n_0\,
      D => s_axi_wdata(12),
      Q => regs_out(172),
      R => p_0_in
    );
\regs_reg[5][13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][15]_i_1_n_0\,
      D => s_axi_wdata(13),
      Q => regs_out(173),
      R => p_0_in
    );
\regs_reg[5][14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][15]_i_1_n_0\,
      D => s_axi_wdata(14),
      Q => regs_out(174),
      R => p_0_in
    );
\regs_reg[5][15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][15]_i_1_n_0\,
      D => s_axi_wdata(15),
      Q => regs_out(175),
      R => p_0_in
    );
\regs_reg[5][16]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][23]_i_1_n_0\,
      D => s_axi_wdata(16),
      Q => regs_out(176),
      R => p_0_in
    );
\regs_reg[5][17]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][23]_i_1_n_0\,
      D => s_axi_wdata(17),
      Q => regs_out(177),
      R => p_0_in
    );
\regs_reg[5][18]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][23]_i_1_n_0\,
      D => s_axi_wdata(18),
      Q => regs_out(178),
      R => p_0_in
    );
\regs_reg[5][19]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][23]_i_1_n_0\,
      D => s_axi_wdata(19),
      Q => regs_out(179),
      R => p_0_in
    );
\regs_reg[5][1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][7]_i_1_n_0\,
      D => s_axi_wdata(1),
      Q => regs_out(161),
      R => p_0_in
    );
\regs_reg[5][20]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][23]_i_1_n_0\,
      D => s_axi_wdata(20),
      Q => regs_out(180),
      R => p_0_in
    );
\regs_reg[5][21]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][23]_i_1_n_0\,
      D => s_axi_wdata(21),
      Q => regs_out(181),
      R => p_0_in
    );
\regs_reg[5][22]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][23]_i_1_n_0\,
      D => s_axi_wdata(22),
      Q => regs_out(182),
      R => p_0_in
    );
\regs_reg[5][23]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][23]_i_1_n_0\,
      D => s_axi_wdata(23),
      Q => regs_out(183),
      R => p_0_in
    );
\regs_reg[5][24]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][31]_i_1_n_0\,
      D => s_axi_wdata(24),
      Q => regs_out(184),
      R => p_0_in
    );
\regs_reg[5][25]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][31]_i_1_n_0\,
      D => s_axi_wdata(25),
      Q => regs_out(185),
      R => p_0_in
    );
\regs_reg[5][26]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][31]_i_1_n_0\,
      D => s_axi_wdata(26),
      Q => regs_out(186),
      R => p_0_in
    );
\regs_reg[5][27]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][31]_i_1_n_0\,
      D => s_axi_wdata(27),
      Q => regs_out(187),
      R => p_0_in
    );
\regs_reg[5][28]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][31]_i_1_n_0\,
      D => s_axi_wdata(28),
      Q => regs_out(188),
      R => p_0_in
    );
\regs_reg[5][29]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][31]_i_1_n_0\,
      D => s_axi_wdata(29),
      Q => regs_out(189),
      R => p_0_in
    );
\regs_reg[5][2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][7]_i_1_n_0\,
      D => s_axi_wdata(2),
      Q => regs_out(162),
      R => p_0_in
    );
\regs_reg[5][30]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][31]_i_1_n_0\,
      D => s_axi_wdata(30),
      Q => regs_out(190),
      R => p_0_in
    );
\regs_reg[5][31]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][31]_i_1_n_0\,
      D => s_axi_wdata(31),
      Q => regs_out(191),
      R => p_0_in
    );
\regs_reg[5][3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][7]_i_1_n_0\,
      D => s_axi_wdata(3),
      Q => regs_out(163),
      R => p_0_in
    );
\regs_reg[5][4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][7]_i_1_n_0\,
      D => s_axi_wdata(4),
      Q => regs_out(164),
      R => p_0_in
    );
\regs_reg[5][5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][7]_i_1_n_0\,
      D => s_axi_wdata(5),
      Q => regs_out(165),
      R => p_0_in
    );
\regs_reg[5][6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][7]_i_1_n_0\,
      D => s_axi_wdata(6),
      Q => regs_out(166),
      R => p_0_in
    );
\regs_reg[5][7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][7]_i_1_n_0\,
      D => s_axi_wdata(7),
      Q => regs_out(167),
      R => p_0_in
    );
\regs_reg[5][8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][15]_i_1_n_0\,
      D => s_axi_wdata(8),
      Q => regs_out(168),
      R => p_0_in
    );
\regs_reg[5][9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[5][15]_i_1_n_0\,
      D => s_axi_wdata(9),
      Q => regs_out(169),
      R => p_0_in
    );
\regs_reg[6][0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][7]_i_1_n_0\,
      D => s_axi_wdata(0),
      Q => regs_out(192),
      R => p_0_in
    );
\regs_reg[6][10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][15]_i_1_n_0\,
      D => s_axi_wdata(10),
      Q => regs_out(202),
      R => p_0_in
    );
\regs_reg[6][11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][15]_i_1_n_0\,
      D => s_axi_wdata(11),
      Q => regs_out(203),
      R => p_0_in
    );
\regs_reg[6][12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][15]_i_1_n_0\,
      D => s_axi_wdata(12),
      Q => regs_out(204),
      R => p_0_in
    );
\regs_reg[6][13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][15]_i_1_n_0\,
      D => s_axi_wdata(13),
      Q => regs_out(205),
      R => p_0_in
    );
\regs_reg[6][14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][15]_i_1_n_0\,
      D => s_axi_wdata(14),
      Q => regs_out(206),
      R => p_0_in
    );
\regs_reg[6][15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][15]_i_1_n_0\,
      D => s_axi_wdata(15),
      Q => regs_out(207),
      R => p_0_in
    );
\regs_reg[6][16]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][23]_i_1_n_0\,
      D => s_axi_wdata(16),
      Q => regs_out(208),
      R => p_0_in
    );
\regs_reg[6][17]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][23]_i_1_n_0\,
      D => s_axi_wdata(17),
      Q => regs_out(209),
      R => p_0_in
    );
\regs_reg[6][18]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][23]_i_1_n_0\,
      D => s_axi_wdata(18),
      Q => regs_out(210),
      R => p_0_in
    );
\regs_reg[6][19]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][23]_i_1_n_0\,
      D => s_axi_wdata(19),
      Q => regs_out(211),
      R => p_0_in
    );
\regs_reg[6][1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][7]_i_1_n_0\,
      D => s_axi_wdata(1),
      Q => regs_out(193),
      R => p_0_in
    );
\regs_reg[6][20]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][23]_i_1_n_0\,
      D => s_axi_wdata(20),
      Q => regs_out(212),
      R => p_0_in
    );
\regs_reg[6][21]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][23]_i_1_n_0\,
      D => s_axi_wdata(21),
      Q => regs_out(213),
      R => p_0_in
    );
\regs_reg[6][22]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][23]_i_1_n_0\,
      D => s_axi_wdata(22),
      Q => regs_out(214),
      R => p_0_in
    );
\regs_reg[6][23]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][23]_i_1_n_0\,
      D => s_axi_wdata(23),
      Q => regs_out(215),
      R => p_0_in
    );
\regs_reg[6][24]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][31]_i_1_n_0\,
      D => s_axi_wdata(24),
      Q => regs_out(216),
      R => p_0_in
    );
\regs_reg[6][25]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][31]_i_1_n_0\,
      D => s_axi_wdata(25),
      Q => regs_out(217),
      R => p_0_in
    );
\regs_reg[6][26]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][31]_i_1_n_0\,
      D => s_axi_wdata(26),
      Q => regs_out(218),
      R => p_0_in
    );
\regs_reg[6][27]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][31]_i_1_n_0\,
      D => s_axi_wdata(27),
      Q => regs_out(219),
      R => p_0_in
    );
\regs_reg[6][28]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][31]_i_1_n_0\,
      D => s_axi_wdata(28),
      Q => regs_out(220),
      R => p_0_in
    );
\regs_reg[6][29]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][31]_i_1_n_0\,
      D => s_axi_wdata(29),
      Q => regs_out(221),
      R => p_0_in
    );
\regs_reg[6][2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][7]_i_1_n_0\,
      D => s_axi_wdata(2),
      Q => regs_out(194),
      R => p_0_in
    );
\regs_reg[6][30]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][31]_i_1_n_0\,
      D => s_axi_wdata(30),
      Q => regs_out(222),
      R => p_0_in
    );
\regs_reg[6][31]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][31]_i_1_n_0\,
      D => s_axi_wdata(31),
      Q => regs_out(223),
      R => p_0_in
    );
\regs_reg[6][3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][7]_i_1_n_0\,
      D => s_axi_wdata(3),
      Q => regs_out(195),
      R => p_0_in
    );
\regs_reg[6][4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][7]_i_1_n_0\,
      D => s_axi_wdata(4),
      Q => regs_out(196),
      R => p_0_in
    );
\regs_reg[6][5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][7]_i_1_n_0\,
      D => s_axi_wdata(5),
      Q => regs_out(197),
      R => p_0_in
    );
\regs_reg[6][6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][7]_i_1_n_0\,
      D => s_axi_wdata(6),
      Q => regs_out(198),
      R => p_0_in
    );
\regs_reg[6][7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][7]_i_1_n_0\,
      D => s_axi_wdata(7),
      Q => regs_out(199),
      R => p_0_in
    );
\regs_reg[6][8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][15]_i_1_n_0\,
      D => s_axi_wdata(8),
      Q => regs_out(200),
      R => p_0_in
    );
\regs_reg[6][9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[6][15]_i_1_n_0\,
      D => s_axi_wdata(9),
      Q => regs_out(201),
      R => p_0_in
    );
\regs_reg[7][0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][7]_i_1_n_0\,
      D => s_axi_wdata(0),
      Q => regs_out(224),
      R => p_0_in
    );
\regs_reg[7][10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][15]_i_1_n_0\,
      D => s_axi_wdata(10),
      Q => regs_out(234),
      R => p_0_in
    );
\regs_reg[7][11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][15]_i_1_n_0\,
      D => s_axi_wdata(11),
      Q => regs_out(235),
      R => p_0_in
    );
\regs_reg[7][12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][15]_i_1_n_0\,
      D => s_axi_wdata(12),
      Q => regs_out(236),
      R => p_0_in
    );
\regs_reg[7][13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][15]_i_1_n_0\,
      D => s_axi_wdata(13),
      Q => regs_out(237),
      R => p_0_in
    );
\regs_reg[7][14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][15]_i_1_n_0\,
      D => s_axi_wdata(14),
      Q => regs_out(238),
      R => p_0_in
    );
\regs_reg[7][15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][15]_i_1_n_0\,
      D => s_axi_wdata(15),
      Q => regs_out(239),
      R => p_0_in
    );
\regs_reg[7][16]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][23]_i_1_n_0\,
      D => s_axi_wdata(16),
      Q => regs_out(240),
      R => p_0_in
    );
\regs_reg[7][17]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][23]_i_1_n_0\,
      D => s_axi_wdata(17),
      Q => regs_out(241),
      R => p_0_in
    );
\regs_reg[7][18]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][23]_i_1_n_0\,
      D => s_axi_wdata(18),
      Q => regs_out(242),
      R => p_0_in
    );
\regs_reg[7][19]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][23]_i_1_n_0\,
      D => s_axi_wdata(19),
      Q => regs_out(243),
      R => p_0_in
    );
\regs_reg[7][1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][7]_i_1_n_0\,
      D => s_axi_wdata(1),
      Q => regs_out(225),
      R => p_0_in
    );
\regs_reg[7][20]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][23]_i_1_n_0\,
      D => s_axi_wdata(20),
      Q => regs_out(244),
      R => p_0_in
    );
\regs_reg[7][21]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][23]_i_1_n_0\,
      D => s_axi_wdata(21),
      Q => regs_out(245),
      R => p_0_in
    );
\regs_reg[7][22]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][23]_i_1_n_0\,
      D => s_axi_wdata(22),
      Q => regs_out(246),
      R => p_0_in
    );
\regs_reg[7][23]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][23]_i_1_n_0\,
      D => s_axi_wdata(23),
      Q => regs_out(247),
      R => p_0_in
    );
\regs_reg[7][24]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][31]_i_1_n_0\,
      D => s_axi_wdata(24),
      Q => regs_out(248),
      R => p_0_in
    );
\regs_reg[7][25]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][31]_i_1_n_0\,
      D => s_axi_wdata(25),
      Q => regs_out(249),
      R => p_0_in
    );
\regs_reg[7][26]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][31]_i_1_n_0\,
      D => s_axi_wdata(26),
      Q => regs_out(250),
      R => p_0_in
    );
\regs_reg[7][27]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][31]_i_1_n_0\,
      D => s_axi_wdata(27),
      Q => regs_out(251),
      R => p_0_in
    );
\regs_reg[7][28]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][31]_i_1_n_0\,
      D => s_axi_wdata(28),
      Q => regs_out(252),
      R => p_0_in
    );
\regs_reg[7][29]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][31]_i_1_n_0\,
      D => s_axi_wdata(29),
      Q => regs_out(253),
      R => p_0_in
    );
\regs_reg[7][2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][7]_i_1_n_0\,
      D => s_axi_wdata(2),
      Q => regs_out(226),
      R => p_0_in
    );
\regs_reg[7][30]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][31]_i_1_n_0\,
      D => s_axi_wdata(30),
      Q => regs_out(254),
      R => p_0_in
    );
\regs_reg[7][31]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][31]_i_1_n_0\,
      D => s_axi_wdata(31),
      Q => regs_out(255),
      R => p_0_in
    );
\regs_reg[7][3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][7]_i_1_n_0\,
      D => s_axi_wdata(3),
      Q => regs_out(227),
      R => p_0_in
    );
\regs_reg[7][4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][7]_i_1_n_0\,
      D => s_axi_wdata(4),
      Q => regs_out(228),
      R => p_0_in
    );
\regs_reg[7][5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][7]_i_1_n_0\,
      D => s_axi_wdata(5),
      Q => regs_out(229),
      R => p_0_in
    );
\regs_reg[7][6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][7]_i_1_n_0\,
      D => s_axi_wdata(6),
      Q => regs_out(230),
      R => p_0_in
    );
\regs_reg[7][7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][7]_i_1_n_0\,
      D => s_axi_wdata(7),
      Q => regs_out(231),
      R => p_0_in
    );
\regs_reg[7][8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][15]_i_1_n_0\,
      D => s_axi_wdata(8),
      Q => regs_out(232),
      R => p_0_in
    );
\regs_reg[7][9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \regs[7][15]_i_1_n_0\,
      D => s_axi_wdata(9),
      Q => regs_out(233),
      R => p_0_in
    );
s_axi_arready_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => s_axi_arvalid,
      I1 => \^s_axi_rvalid\,
      O => \^e\(0)
    );
s_axi_bvalid_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"72220000"
    )
        port map (
      I0 => \^s_axi_bvalid\,
      I1 => s_axi_bready,
      I2 => s_axi_awvalid,
      I3 => s_axi_wvalid,
      I4 => aresetn,
      O => s_axi_bvalid_i_1_n_0
    );
s_axi_bvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => s_axi_bvalid_i_1_n_0,
      Q => \^s_axi_bvalid\,
      R => '0'
    );
\s_axi_rdata[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(96),
      I1 => regs_in(64),
      I2 => s_axi_araddr(1),
      I3 => regs_in(32),
      I4 => s_axi_araddr(0),
      I5 => regs_in(0),
      O => \s_axi_rdata[0]_i_2_n_0\
    );
\s_axi_rdata[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(224),
      I1 => regs_in(192),
      I2 => s_axi_araddr(1),
      I3 => regs_in(160),
      I4 => s_axi_araddr(0),
      I5 => regs_in(128),
      O => \s_axi_rdata[0]_i_3_n_0\
    );
\s_axi_rdata[10]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(106),
      I1 => regs_in(74),
      I2 => s_axi_araddr(1),
      I3 => regs_in(42),
      I4 => s_axi_araddr(0),
      I5 => regs_in(10),
      O => \s_axi_rdata[10]_i_2_n_0\
    );
\s_axi_rdata[10]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(234),
      I1 => regs_in(202),
      I2 => s_axi_araddr(1),
      I3 => regs_in(170),
      I4 => s_axi_araddr(0),
      I5 => regs_in(138),
      O => \s_axi_rdata[10]_i_3_n_0\
    );
\s_axi_rdata[11]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(107),
      I1 => regs_in(75),
      I2 => s_axi_araddr(1),
      I3 => regs_in(43),
      I4 => s_axi_araddr(0),
      I5 => regs_in(11),
      O => \s_axi_rdata[11]_i_2_n_0\
    );
\s_axi_rdata[11]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(235),
      I1 => regs_in(203),
      I2 => s_axi_araddr(1),
      I3 => regs_in(171),
      I4 => s_axi_araddr(0),
      I5 => regs_in(139),
      O => \s_axi_rdata[11]_i_3_n_0\
    );
\s_axi_rdata[12]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(108),
      I1 => regs_in(76),
      I2 => s_axi_araddr(1),
      I3 => regs_in(44),
      I4 => s_axi_araddr(0),
      I5 => regs_in(12),
      O => \s_axi_rdata[12]_i_2_n_0\
    );
\s_axi_rdata[12]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(236),
      I1 => regs_in(204),
      I2 => s_axi_araddr(1),
      I3 => regs_in(172),
      I4 => s_axi_araddr(0),
      I5 => regs_in(140),
      O => \s_axi_rdata[12]_i_3_n_0\
    );
\s_axi_rdata[13]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(109),
      I1 => regs_in(77),
      I2 => s_axi_araddr(1),
      I3 => regs_in(45),
      I4 => s_axi_araddr(0),
      I5 => regs_in(13),
      O => \s_axi_rdata[13]_i_2_n_0\
    );
\s_axi_rdata[13]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(237),
      I1 => regs_in(205),
      I2 => s_axi_araddr(1),
      I3 => regs_in(173),
      I4 => s_axi_araddr(0),
      I5 => regs_in(141),
      O => \s_axi_rdata[13]_i_3_n_0\
    );
\s_axi_rdata[14]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(110),
      I1 => regs_in(78),
      I2 => s_axi_araddr(1),
      I3 => regs_in(46),
      I4 => s_axi_araddr(0),
      I5 => regs_in(14),
      O => \s_axi_rdata[14]_i_2_n_0\
    );
\s_axi_rdata[14]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(238),
      I1 => regs_in(206),
      I2 => s_axi_araddr(1),
      I3 => regs_in(174),
      I4 => s_axi_araddr(0),
      I5 => regs_in(142),
      O => \s_axi_rdata[14]_i_3_n_0\
    );
\s_axi_rdata[15]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(111),
      I1 => regs_in(79),
      I2 => s_axi_araddr(1),
      I3 => regs_in(47),
      I4 => s_axi_araddr(0),
      I5 => regs_in(15),
      O => \s_axi_rdata[15]_i_2_n_0\
    );
\s_axi_rdata[15]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(239),
      I1 => regs_in(207),
      I2 => s_axi_araddr(1),
      I3 => regs_in(175),
      I4 => s_axi_araddr(0),
      I5 => regs_in(143),
      O => \s_axi_rdata[15]_i_3_n_0\
    );
\s_axi_rdata[16]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(112),
      I1 => regs_in(80),
      I2 => s_axi_araddr(1),
      I3 => regs_in(48),
      I4 => s_axi_araddr(0),
      I5 => regs_in(16),
      O => \s_axi_rdata[16]_i_2_n_0\
    );
\s_axi_rdata[16]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(240),
      I1 => regs_in(208),
      I2 => s_axi_araddr(1),
      I3 => regs_in(176),
      I4 => s_axi_araddr(0),
      I5 => regs_in(144),
      O => \s_axi_rdata[16]_i_3_n_0\
    );
\s_axi_rdata[17]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(113),
      I1 => regs_in(81),
      I2 => s_axi_araddr(1),
      I3 => regs_in(49),
      I4 => s_axi_araddr(0),
      I5 => regs_in(17),
      O => \s_axi_rdata[17]_i_2_n_0\
    );
\s_axi_rdata[17]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(241),
      I1 => regs_in(209),
      I2 => s_axi_araddr(1),
      I3 => regs_in(177),
      I4 => s_axi_araddr(0),
      I5 => regs_in(145),
      O => \s_axi_rdata[17]_i_3_n_0\
    );
\s_axi_rdata[18]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(114),
      I1 => regs_in(82),
      I2 => s_axi_araddr(1),
      I3 => regs_in(50),
      I4 => s_axi_araddr(0),
      I5 => regs_in(18),
      O => \s_axi_rdata[18]_i_2_n_0\
    );
\s_axi_rdata[18]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(242),
      I1 => regs_in(210),
      I2 => s_axi_araddr(1),
      I3 => regs_in(178),
      I4 => s_axi_araddr(0),
      I5 => regs_in(146),
      O => \s_axi_rdata[18]_i_3_n_0\
    );
\s_axi_rdata[19]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(115),
      I1 => regs_in(83),
      I2 => s_axi_araddr(1),
      I3 => regs_in(51),
      I4 => s_axi_araddr(0),
      I5 => regs_in(19),
      O => \s_axi_rdata[19]_i_2_n_0\
    );
\s_axi_rdata[19]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(243),
      I1 => regs_in(211),
      I2 => s_axi_araddr(1),
      I3 => regs_in(179),
      I4 => s_axi_araddr(0),
      I5 => regs_in(147),
      O => \s_axi_rdata[19]_i_3_n_0\
    );
\s_axi_rdata[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(97),
      I1 => regs_in(65),
      I2 => s_axi_araddr(1),
      I3 => regs_in(33),
      I4 => s_axi_araddr(0),
      I5 => regs_in(1),
      O => \s_axi_rdata[1]_i_2_n_0\
    );
\s_axi_rdata[1]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(225),
      I1 => regs_in(193),
      I2 => s_axi_araddr(1),
      I3 => regs_in(161),
      I4 => s_axi_araddr(0),
      I5 => regs_in(129),
      O => \s_axi_rdata[1]_i_3_n_0\
    );
\s_axi_rdata[20]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(116),
      I1 => regs_in(84),
      I2 => s_axi_araddr(1),
      I3 => regs_in(52),
      I4 => s_axi_araddr(0),
      I5 => regs_in(20),
      O => \s_axi_rdata[20]_i_2_n_0\
    );
\s_axi_rdata[20]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(244),
      I1 => regs_in(212),
      I2 => s_axi_araddr(1),
      I3 => regs_in(180),
      I4 => s_axi_araddr(0),
      I5 => regs_in(148),
      O => \s_axi_rdata[20]_i_3_n_0\
    );
\s_axi_rdata[21]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(117),
      I1 => regs_in(85),
      I2 => s_axi_araddr(1),
      I3 => regs_in(53),
      I4 => s_axi_araddr(0),
      I5 => regs_in(21),
      O => \s_axi_rdata[21]_i_2_n_0\
    );
\s_axi_rdata[21]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(245),
      I1 => regs_in(213),
      I2 => s_axi_araddr(1),
      I3 => regs_in(181),
      I4 => s_axi_araddr(0),
      I5 => regs_in(149),
      O => \s_axi_rdata[21]_i_3_n_0\
    );
\s_axi_rdata[22]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(118),
      I1 => regs_in(86),
      I2 => s_axi_araddr(1),
      I3 => regs_in(54),
      I4 => s_axi_araddr(0),
      I5 => regs_in(22),
      O => \s_axi_rdata[22]_i_2_n_0\
    );
\s_axi_rdata[22]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(246),
      I1 => regs_in(214),
      I2 => s_axi_araddr(1),
      I3 => regs_in(182),
      I4 => s_axi_araddr(0),
      I5 => regs_in(150),
      O => \s_axi_rdata[22]_i_3_n_0\
    );
\s_axi_rdata[23]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(119),
      I1 => regs_in(87),
      I2 => s_axi_araddr(1),
      I3 => regs_in(55),
      I4 => s_axi_araddr(0),
      I5 => regs_in(23),
      O => \s_axi_rdata[23]_i_2_n_0\
    );
\s_axi_rdata[23]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(247),
      I1 => regs_in(215),
      I2 => s_axi_araddr(1),
      I3 => regs_in(183),
      I4 => s_axi_araddr(0),
      I5 => regs_in(151),
      O => \s_axi_rdata[23]_i_3_n_0\
    );
\s_axi_rdata[24]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(120),
      I1 => regs_in(88),
      I2 => s_axi_araddr(1),
      I3 => regs_in(56),
      I4 => s_axi_araddr(0),
      I5 => regs_in(24),
      O => \s_axi_rdata[24]_i_2_n_0\
    );
\s_axi_rdata[24]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(248),
      I1 => regs_in(216),
      I2 => s_axi_araddr(1),
      I3 => regs_in(184),
      I4 => s_axi_araddr(0),
      I5 => regs_in(152),
      O => \s_axi_rdata[24]_i_3_n_0\
    );
\s_axi_rdata[25]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(121),
      I1 => regs_in(89),
      I2 => s_axi_araddr(1),
      I3 => regs_in(57),
      I4 => s_axi_araddr(0),
      I5 => regs_in(25),
      O => \s_axi_rdata[25]_i_2_n_0\
    );
\s_axi_rdata[25]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(249),
      I1 => regs_in(217),
      I2 => s_axi_araddr(1),
      I3 => regs_in(185),
      I4 => s_axi_araddr(0),
      I5 => regs_in(153),
      O => \s_axi_rdata[25]_i_3_n_0\
    );
\s_axi_rdata[26]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(122),
      I1 => regs_in(90),
      I2 => s_axi_araddr(1),
      I3 => regs_in(58),
      I4 => s_axi_araddr(0),
      I5 => regs_in(26),
      O => \s_axi_rdata[26]_i_2_n_0\
    );
\s_axi_rdata[26]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(250),
      I1 => regs_in(218),
      I2 => s_axi_araddr(1),
      I3 => regs_in(186),
      I4 => s_axi_araddr(0),
      I5 => regs_in(154),
      O => \s_axi_rdata[26]_i_3_n_0\
    );
\s_axi_rdata[27]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(123),
      I1 => regs_in(91),
      I2 => s_axi_araddr(1),
      I3 => regs_in(59),
      I4 => s_axi_araddr(0),
      I5 => regs_in(27),
      O => \s_axi_rdata[27]_i_2_n_0\
    );
\s_axi_rdata[27]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(251),
      I1 => regs_in(219),
      I2 => s_axi_araddr(1),
      I3 => regs_in(187),
      I4 => s_axi_araddr(0),
      I5 => regs_in(155),
      O => \s_axi_rdata[27]_i_3_n_0\
    );
\s_axi_rdata[28]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(124),
      I1 => regs_in(92),
      I2 => s_axi_araddr(1),
      I3 => regs_in(60),
      I4 => s_axi_araddr(0),
      I5 => regs_in(28),
      O => \s_axi_rdata[28]_i_2_n_0\
    );
\s_axi_rdata[28]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(252),
      I1 => regs_in(220),
      I2 => s_axi_araddr(1),
      I3 => regs_in(188),
      I4 => s_axi_araddr(0),
      I5 => regs_in(156),
      O => \s_axi_rdata[28]_i_3_n_0\
    );
\s_axi_rdata[29]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(125),
      I1 => regs_in(93),
      I2 => s_axi_araddr(1),
      I3 => regs_in(61),
      I4 => s_axi_araddr(0),
      I5 => regs_in(29),
      O => \s_axi_rdata[29]_i_2_n_0\
    );
\s_axi_rdata[29]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(253),
      I1 => regs_in(221),
      I2 => s_axi_araddr(1),
      I3 => regs_in(189),
      I4 => s_axi_araddr(0),
      I5 => regs_in(157),
      O => \s_axi_rdata[29]_i_3_n_0\
    );
\s_axi_rdata[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(98),
      I1 => regs_in(66),
      I2 => s_axi_araddr(1),
      I3 => regs_in(34),
      I4 => s_axi_araddr(0),
      I5 => regs_in(2),
      O => \s_axi_rdata[2]_i_2_n_0\
    );
\s_axi_rdata[2]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(226),
      I1 => regs_in(194),
      I2 => s_axi_araddr(1),
      I3 => regs_in(162),
      I4 => s_axi_araddr(0),
      I5 => regs_in(130),
      O => \s_axi_rdata[2]_i_3_n_0\
    );
\s_axi_rdata[30]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(126),
      I1 => regs_in(94),
      I2 => s_axi_araddr(1),
      I3 => regs_in(62),
      I4 => s_axi_araddr(0),
      I5 => regs_in(30),
      O => \s_axi_rdata[30]_i_2_n_0\
    );
\s_axi_rdata[30]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(254),
      I1 => regs_in(222),
      I2 => s_axi_araddr(1),
      I3 => regs_in(190),
      I4 => s_axi_araddr(0),
      I5 => regs_in(158),
      O => \s_axi_rdata[30]_i_3_n_0\
    );
\s_axi_rdata[31]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => aresetn,
      O => p_0_in
    );
\s_axi_rdata[31]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(127),
      I1 => regs_in(95),
      I2 => s_axi_araddr(1),
      I3 => regs_in(63),
      I4 => s_axi_araddr(0),
      I5 => regs_in(31),
      O => \s_axi_rdata[31]_i_3_n_0\
    );
\s_axi_rdata[31]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(255),
      I1 => regs_in(223),
      I2 => s_axi_araddr(1),
      I3 => regs_in(191),
      I4 => s_axi_araddr(0),
      I5 => regs_in(159),
      O => \s_axi_rdata[31]_i_4_n_0\
    );
\s_axi_rdata[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(99),
      I1 => regs_in(67),
      I2 => s_axi_araddr(1),
      I3 => regs_in(35),
      I4 => s_axi_araddr(0),
      I5 => regs_in(3),
      O => \s_axi_rdata[3]_i_2_n_0\
    );
\s_axi_rdata[3]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(227),
      I1 => regs_in(195),
      I2 => s_axi_araddr(1),
      I3 => regs_in(163),
      I4 => s_axi_araddr(0),
      I5 => regs_in(131),
      O => \s_axi_rdata[3]_i_3_n_0\
    );
\s_axi_rdata[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(100),
      I1 => regs_in(68),
      I2 => s_axi_araddr(1),
      I3 => regs_in(36),
      I4 => s_axi_araddr(0),
      I5 => regs_in(4),
      O => \s_axi_rdata[4]_i_2_n_0\
    );
\s_axi_rdata[4]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(228),
      I1 => regs_in(196),
      I2 => s_axi_araddr(1),
      I3 => regs_in(164),
      I4 => s_axi_araddr(0),
      I5 => regs_in(132),
      O => \s_axi_rdata[4]_i_3_n_0\
    );
\s_axi_rdata[5]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(101),
      I1 => regs_in(69),
      I2 => s_axi_araddr(1),
      I3 => regs_in(37),
      I4 => s_axi_araddr(0),
      I5 => regs_in(5),
      O => \s_axi_rdata[5]_i_2_n_0\
    );
\s_axi_rdata[5]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(229),
      I1 => regs_in(197),
      I2 => s_axi_araddr(1),
      I3 => regs_in(165),
      I4 => s_axi_araddr(0),
      I5 => regs_in(133),
      O => \s_axi_rdata[5]_i_3_n_0\
    );
\s_axi_rdata[6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(102),
      I1 => regs_in(70),
      I2 => s_axi_araddr(1),
      I3 => regs_in(38),
      I4 => s_axi_araddr(0),
      I5 => regs_in(6),
      O => \s_axi_rdata[6]_i_2_n_0\
    );
\s_axi_rdata[6]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(230),
      I1 => regs_in(198),
      I2 => s_axi_araddr(1),
      I3 => regs_in(166),
      I4 => s_axi_araddr(0),
      I5 => regs_in(134),
      O => \s_axi_rdata[6]_i_3_n_0\
    );
\s_axi_rdata[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(103),
      I1 => regs_in(71),
      I2 => s_axi_araddr(1),
      I3 => regs_in(39),
      I4 => s_axi_araddr(0),
      I5 => regs_in(7),
      O => \s_axi_rdata[7]_i_2_n_0\
    );
\s_axi_rdata[7]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(231),
      I1 => regs_in(199),
      I2 => s_axi_araddr(1),
      I3 => regs_in(167),
      I4 => s_axi_araddr(0),
      I5 => regs_in(135),
      O => \s_axi_rdata[7]_i_3_n_0\
    );
\s_axi_rdata[8]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(104),
      I1 => regs_in(72),
      I2 => s_axi_araddr(1),
      I3 => regs_in(40),
      I4 => s_axi_araddr(0),
      I5 => regs_in(8),
      O => \s_axi_rdata[8]_i_2_n_0\
    );
\s_axi_rdata[8]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(232),
      I1 => regs_in(200),
      I2 => s_axi_araddr(1),
      I3 => regs_in(168),
      I4 => s_axi_araddr(0),
      I5 => regs_in(136),
      O => \s_axi_rdata[8]_i_3_n_0\
    );
\s_axi_rdata[9]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(105),
      I1 => regs_in(73),
      I2 => s_axi_araddr(1),
      I3 => regs_in(41),
      I4 => s_axi_araddr(0),
      I5 => regs_in(9),
      O => \s_axi_rdata[9]_i_2_n_0\
    );
\s_axi_rdata[9]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => regs_in(233),
      I1 => regs_in(201),
      I2 => s_axi_araddr(1),
      I3 => regs_in(169),
      I4 => s_axi_araddr(0),
      I5 => regs_in(137),
      O => \s_axi_rdata[9]_i_3_n_0\
    );
\s_axi_rdata_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[0]_i_1_n_0\,
      Q => s_axi_rdata(0),
      R => p_0_in
    );
\s_axi_rdata_reg[0]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[0]_i_2_n_0\,
      I1 => \s_axi_rdata[0]_i_3_n_0\,
      O => \s_axi_rdata_reg[0]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[10]_i_1_n_0\,
      Q => s_axi_rdata(10),
      R => p_0_in
    );
\s_axi_rdata_reg[10]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[10]_i_2_n_0\,
      I1 => \s_axi_rdata[10]_i_3_n_0\,
      O => \s_axi_rdata_reg[10]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[11]_i_1_n_0\,
      Q => s_axi_rdata(11),
      R => p_0_in
    );
\s_axi_rdata_reg[11]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[11]_i_2_n_0\,
      I1 => \s_axi_rdata[11]_i_3_n_0\,
      O => \s_axi_rdata_reg[11]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[12]_i_1_n_0\,
      Q => s_axi_rdata(12),
      R => p_0_in
    );
\s_axi_rdata_reg[12]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[12]_i_2_n_0\,
      I1 => \s_axi_rdata[12]_i_3_n_0\,
      O => \s_axi_rdata_reg[12]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[13]_i_1_n_0\,
      Q => s_axi_rdata(13),
      R => p_0_in
    );
\s_axi_rdata_reg[13]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[13]_i_2_n_0\,
      I1 => \s_axi_rdata[13]_i_3_n_0\,
      O => \s_axi_rdata_reg[13]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[14]_i_1_n_0\,
      Q => s_axi_rdata(14),
      R => p_0_in
    );
\s_axi_rdata_reg[14]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[14]_i_2_n_0\,
      I1 => \s_axi_rdata[14]_i_3_n_0\,
      O => \s_axi_rdata_reg[14]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[15]_i_1_n_0\,
      Q => s_axi_rdata(15),
      R => p_0_in
    );
\s_axi_rdata_reg[15]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[15]_i_2_n_0\,
      I1 => \s_axi_rdata[15]_i_3_n_0\,
      O => \s_axi_rdata_reg[15]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[16]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[16]_i_1_n_0\,
      Q => s_axi_rdata(16),
      R => p_0_in
    );
\s_axi_rdata_reg[16]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[16]_i_2_n_0\,
      I1 => \s_axi_rdata[16]_i_3_n_0\,
      O => \s_axi_rdata_reg[16]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[17]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[17]_i_1_n_0\,
      Q => s_axi_rdata(17),
      R => p_0_in
    );
\s_axi_rdata_reg[17]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[17]_i_2_n_0\,
      I1 => \s_axi_rdata[17]_i_3_n_0\,
      O => \s_axi_rdata_reg[17]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[18]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[18]_i_1_n_0\,
      Q => s_axi_rdata(18),
      R => p_0_in
    );
\s_axi_rdata_reg[18]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[18]_i_2_n_0\,
      I1 => \s_axi_rdata[18]_i_3_n_0\,
      O => \s_axi_rdata_reg[18]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[19]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[19]_i_1_n_0\,
      Q => s_axi_rdata(19),
      R => p_0_in
    );
\s_axi_rdata_reg[19]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[19]_i_2_n_0\,
      I1 => \s_axi_rdata[19]_i_3_n_0\,
      O => \s_axi_rdata_reg[19]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[1]_i_1_n_0\,
      Q => s_axi_rdata(1),
      R => p_0_in
    );
\s_axi_rdata_reg[1]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[1]_i_2_n_0\,
      I1 => \s_axi_rdata[1]_i_3_n_0\,
      O => \s_axi_rdata_reg[1]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[20]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[20]_i_1_n_0\,
      Q => s_axi_rdata(20),
      R => p_0_in
    );
\s_axi_rdata_reg[20]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[20]_i_2_n_0\,
      I1 => \s_axi_rdata[20]_i_3_n_0\,
      O => \s_axi_rdata_reg[20]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[21]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[21]_i_1_n_0\,
      Q => s_axi_rdata(21),
      R => p_0_in
    );
\s_axi_rdata_reg[21]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[21]_i_2_n_0\,
      I1 => \s_axi_rdata[21]_i_3_n_0\,
      O => \s_axi_rdata_reg[21]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[22]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[22]_i_1_n_0\,
      Q => s_axi_rdata(22),
      R => p_0_in
    );
\s_axi_rdata_reg[22]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[22]_i_2_n_0\,
      I1 => \s_axi_rdata[22]_i_3_n_0\,
      O => \s_axi_rdata_reg[22]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[23]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[23]_i_1_n_0\,
      Q => s_axi_rdata(23),
      R => p_0_in
    );
\s_axi_rdata_reg[23]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[23]_i_2_n_0\,
      I1 => \s_axi_rdata[23]_i_3_n_0\,
      O => \s_axi_rdata_reg[23]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[24]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[24]_i_1_n_0\,
      Q => s_axi_rdata(24),
      R => p_0_in
    );
\s_axi_rdata_reg[24]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[24]_i_2_n_0\,
      I1 => \s_axi_rdata[24]_i_3_n_0\,
      O => \s_axi_rdata_reg[24]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[25]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[25]_i_1_n_0\,
      Q => s_axi_rdata(25),
      R => p_0_in
    );
\s_axi_rdata_reg[25]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[25]_i_2_n_0\,
      I1 => \s_axi_rdata[25]_i_3_n_0\,
      O => \s_axi_rdata_reg[25]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[26]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[26]_i_1_n_0\,
      Q => s_axi_rdata(26),
      R => p_0_in
    );
\s_axi_rdata_reg[26]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[26]_i_2_n_0\,
      I1 => \s_axi_rdata[26]_i_3_n_0\,
      O => \s_axi_rdata_reg[26]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[27]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[27]_i_1_n_0\,
      Q => s_axi_rdata(27),
      R => p_0_in
    );
\s_axi_rdata_reg[27]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[27]_i_2_n_0\,
      I1 => \s_axi_rdata[27]_i_3_n_0\,
      O => \s_axi_rdata_reg[27]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[28]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[28]_i_1_n_0\,
      Q => s_axi_rdata(28),
      R => p_0_in
    );
\s_axi_rdata_reg[28]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[28]_i_2_n_0\,
      I1 => \s_axi_rdata[28]_i_3_n_0\,
      O => \s_axi_rdata_reg[28]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[29]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[29]_i_1_n_0\,
      Q => s_axi_rdata(29),
      R => p_0_in
    );
\s_axi_rdata_reg[29]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[29]_i_2_n_0\,
      I1 => \s_axi_rdata[29]_i_3_n_0\,
      O => \s_axi_rdata_reg[29]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[2]_i_1_n_0\,
      Q => s_axi_rdata(2),
      R => p_0_in
    );
\s_axi_rdata_reg[2]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[2]_i_2_n_0\,
      I1 => \s_axi_rdata[2]_i_3_n_0\,
      O => \s_axi_rdata_reg[2]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[30]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[30]_i_1_n_0\,
      Q => s_axi_rdata(30),
      R => p_0_in
    );
\s_axi_rdata_reg[30]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[30]_i_2_n_0\,
      I1 => \s_axi_rdata[30]_i_3_n_0\,
      O => \s_axi_rdata_reg[30]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[31]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[31]_i_2_n_0\,
      Q => s_axi_rdata(31),
      R => p_0_in
    );
\s_axi_rdata_reg[31]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[31]_i_3_n_0\,
      I1 => \s_axi_rdata[31]_i_4_n_0\,
      O => \s_axi_rdata_reg[31]_i_2_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[3]_i_1_n_0\,
      Q => s_axi_rdata(3),
      R => p_0_in
    );
\s_axi_rdata_reg[3]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[3]_i_2_n_0\,
      I1 => \s_axi_rdata[3]_i_3_n_0\,
      O => \s_axi_rdata_reg[3]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[4]_i_1_n_0\,
      Q => s_axi_rdata(4),
      R => p_0_in
    );
\s_axi_rdata_reg[4]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[4]_i_2_n_0\,
      I1 => \s_axi_rdata[4]_i_3_n_0\,
      O => \s_axi_rdata_reg[4]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[5]_i_1_n_0\,
      Q => s_axi_rdata(5),
      R => p_0_in
    );
\s_axi_rdata_reg[5]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[5]_i_2_n_0\,
      I1 => \s_axi_rdata[5]_i_3_n_0\,
      O => \s_axi_rdata_reg[5]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[6]_i_1_n_0\,
      Q => s_axi_rdata(6),
      R => p_0_in
    );
\s_axi_rdata_reg[6]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[6]_i_2_n_0\,
      I1 => \s_axi_rdata[6]_i_3_n_0\,
      O => \s_axi_rdata_reg[6]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[7]_i_1_n_0\,
      Q => s_axi_rdata(7),
      R => p_0_in
    );
\s_axi_rdata_reg[7]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[7]_i_2_n_0\,
      I1 => \s_axi_rdata[7]_i_3_n_0\,
      O => \s_axi_rdata_reg[7]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[8]_i_1_n_0\,
      Q => s_axi_rdata(8),
      R => p_0_in
    );
\s_axi_rdata_reg[8]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[8]_i_2_n_0\,
      I1 => \s_axi_rdata[8]_i_3_n_0\,
      O => \s_axi_rdata_reg[8]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
\s_axi_rdata_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => \^e\(0),
      D => \s_axi_rdata_reg[9]_i_1_n_0\,
      Q => s_axi_rdata(9),
      R => p_0_in
    );
\s_axi_rdata_reg[9]_i_1\: unisim.vcomponents.MUXF7
     port map (
      I0 => \s_axi_rdata[9]_i_2_n_0\,
      I1 => \s_axi_rdata[9]_i_3_n_0\,
      O => \s_axi_rdata_reg[9]_i_1_n_0\,
      S => s_axi_araddr(2)
    );
s_axi_rvalid_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7200"
    )
        port map (
      I0 => \^s_axi_rvalid\,
      I1 => s_axi_rready,
      I2 => s_axi_arvalid,
      I3 => aresetn,
      O => s_axi_rvalid_i_1_n_0
    );
s_axi_rvalid_reg: unisim.vcomponents.FDRE
     port map (
      C => aclk,
      CE => '1',
      D => s_axi_rvalid_i_1_n_0,
      Q => \^s_axi_rvalid\,
      R => '0'
    );
s_axi_wready_INST_0: unisim.vcomponents.LUT3
    generic map(
      INIT => X"20"
    )
        port map (
      I0 => s_axi_awvalid,
      I1 => \^s_axi_bvalid\,
      I2 => s_axi_wvalid,
      O => \^s_axi_awvalid_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_main_axil_regs_0_0 is
  port (
    aclk : in STD_LOGIC;
    aresetn : in STD_LOGIC;
    s_axi_awaddr : in STD_LOGIC_VECTOR ( 4 downto 0 );
    s_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_awvalid : in STD_LOGIC;
    s_axi_awready : out STD_LOGIC;
    s_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_wvalid : in STD_LOGIC;
    s_axi_wready : out STD_LOGIC;
    s_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_bvalid : out STD_LOGIC;
    s_axi_bready : in STD_LOGIC;
    s_axi_araddr : in STD_LOGIC_VECTOR ( 4 downto 0 );
    s_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s_axi_arvalid : in STD_LOGIC;
    s_axi_arready : out STD_LOGIC;
    s_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_rvalid : out STD_LOGIC;
    s_axi_rready : in STD_LOGIC;
    regs_out : out STD_LOGIC_VECTOR ( 255 downto 0 );
    regs_in : in STD_LOGIC_VECTOR ( 255 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_main_axil_regs_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_main_axil_regs_0_0 : entity is "design_main_axil_regs_0_0,axil_regs,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of design_main_axil_regs_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of design_main_axil_regs_0_0 : entity is "module_ref";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of design_main_axil_regs_0_0 : entity is "axil_regs,Vivado 2024.2.2";
end design_main_axil_regs_0_0;

architecture STRUCTURE of design_main_axil_regs_0_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \^s_axi_awready\ : STD_LOGIC;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of aclk : signal is "xilinx.com:signal:clock:1.0 aclk CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of aclk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk : signal is "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF s_axi, ASSOCIATED_RESET aresetn, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_main_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of aresetn : signal is "xilinx.com:signal:reset:1.0 aresetn RST";
  attribute X_INTERFACE_MODE of aresetn : signal is "slave";
  attribute X_INTERFACE_PARAMETER of aresetn : signal is "XIL_INTERFACENAME aresetn, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_arready : signal is "xilinx.com:interface:aximm:1.0 s_axi ARREADY";
  attribute X_INTERFACE_INFO of s_axi_arvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi ARVALID";
  attribute X_INTERFACE_INFO of s_axi_awready : signal is "xilinx.com:interface:aximm:1.0 s_axi AWREADY";
  attribute X_INTERFACE_INFO of s_axi_awvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi AWVALID";
  attribute X_INTERFACE_INFO of s_axi_bready : signal is "xilinx.com:interface:aximm:1.0 s_axi BREADY";
  attribute X_INTERFACE_INFO of s_axi_bvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi BVALID";
  attribute X_INTERFACE_INFO of s_axi_rready : signal is "xilinx.com:interface:aximm:1.0 s_axi RREADY";
  attribute X_INTERFACE_INFO of s_axi_rvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi RVALID";
  attribute X_INTERFACE_INFO of s_axi_wready : signal is "xilinx.com:interface:aximm:1.0 s_axi WREADY";
  attribute X_INTERFACE_INFO of s_axi_wvalid : signal is "xilinx.com:interface:aximm:1.0 s_axi WVALID";
  attribute X_INTERFACE_INFO of s_axi_araddr : signal is "xilinx.com:interface:aximm:1.0 s_axi ARADDR";
  attribute X_INTERFACE_INFO of s_axi_arprot : signal is "xilinx.com:interface:aximm:1.0 s_axi ARPROT";
  attribute X_INTERFACE_INFO of s_axi_awaddr : signal is "xilinx.com:interface:aximm:1.0 s_axi AWADDR";
  attribute X_INTERFACE_MODE of s_axi_awaddr : signal is "slave";
  attribute X_INTERFACE_PARAMETER of s_axi_awaddr : signal is "XIL_INTERFACENAME s_axi, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 50000000, ID_WIDTH 0, ADDR_WIDTH 5, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN design_main_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_awprot : signal is "xilinx.com:interface:aximm:1.0 s_axi AWPROT";
  attribute X_INTERFACE_INFO of s_axi_bresp : signal is "xilinx.com:interface:aximm:1.0 s_axi BRESP";
  attribute X_INTERFACE_INFO of s_axi_rdata : signal is "xilinx.com:interface:aximm:1.0 s_axi RDATA";
  attribute X_INTERFACE_INFO of s_axi_rresp : signal is "xilinx.com:interface:aximm:1.0 s_axi RRESP";
  attribute X_INTERFACE_INFO of s_axi_wdata : signal is "xilinx.com:interface:aximm:1.0 s_axi WDATA";
  attribute X_INTERFACE_INFO of s_axi_wstrb : signal is "xilinx.com:interface:aximm:1.0 s_axi WSTRB";
begin
  s_axi_awready <= \^s_axi_awready\;
  s_axi_bresp(1) <= \<const0>\;
  s_axi_bresp(0) <= \<const0>\;
  s_axi_rresp(1) <= \<const0>\;
  s_axi_rresp(0) <= \<const0>\;
  s_axi_wready <= \^s_axi_awready\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
inst: entity work.design_main_axil_regs_0_0_axil_regs
     port map (
      E(0) => s_axi_arready,
      aclk => aclk,
      aresetn => aresetn,
      regs_in(255 downto 0) => regs_in(255 downto 0),
      regs_out(255 downto 0) => regs_out(255 downto 0),
      s_axi_araddr(2 downto 0) => s_axi_araddr(4 downto 2),
      s_axi_arvalid => s_axi_arvalid,
      s_axi_awaddr(2 downto 0) => s_axi_awaddr(4 downto 2),
      s_axi_awvalid => s_axi_awvalid,
      s_axi_awvalid_0 => \^s_axi_awready\,
      s_axi_bready => s_axi_bready,
      s_axi_bvalid => s_axi_bvalid,
      s_axi_rdata(31 downto 0) => s_axi_rdata(31 downto 0),
      s_axi_rready => s_axi_rready,
      s_axi_rvalid => s_axi_rvalid,
      s_axi_wdata(31 downto 0) => s_axi_wdata(31 downto 0),
      s_axi_wstrb(3 downto 0) => s_axi_wstrb(3 downto 0),
      s_axi_wvalid => s_axi_wvalid
    );
end STRUCTURE;
