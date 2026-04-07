----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/05/2026 09:55:23 PM
-- Design Name: 
-- Module Name: main - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity main is
    Port ( I2S_IN_0 : in STD_LOGIC;
           I2S_IN_1 : in STD_LOGIC;
           I2S_IN_2 : in STD_LOGIC;
           I2S_IN_3 : in STD_LOGIC;
           MCLK : out STD_LOGIC;
           I2S_BCLK : in STD_LOGIC;
           I2S_LRCLK : in STD_LOGIC;
           REF_0_IN : in STD_LOGIC;
           REF_1_IN : in STD_LOGIC;
           REF_2_IN : in STD_LOGIC;
           REF_3_IN : in STD_LOGIC;
           REF_MLCK : in std_logic;
           REF_BCLK : in std_logic);
end main;

architecture Behavioral of main is

-- INCLUDE I2S DRIVER -----------------------------------------------------
COMPONENT i2s_receiver_0
  PORT (
    s_axi_ctrl_aclk : IN STD_LOGIC; -- Input CLK for AXI4-Lite Interface
    s_axi_ctrl_aresetn : IN STD_LOGIC; -- Active Low reset for AXI4-Lite Interface
    aud_mclk : IN STD_LOGIC; -- Input Audio clock
    aud_mrst : IN STD_LOGIC; -- Active-high reset for audio interface
    m_axis_aud_aclk : IN STD_LOGIC; -- AXIS Audio Streaming Clock 
    m_axis_aud_aresetn : IN STD_LOGIC; -- Active Low Axis Audio reset
    s_axi_ctrl_awvalid : IN STD_LOGIC; -- AXIS audio interface
    s_axi_ctrl_awready : OUT STD_LOGIC;  -- AXIS audio interface
    s_axi_ctrl_awaddr : IN STD_LOGIC_VECTOR(7 DOWNTO 0); -- AXIS audio interface
    s_axi_ctrl_wvalid : IN STD_LOGIC; --
    s_axi_ctrl_wready : OUT STD_LOGIC; --
    s_axi_ctrl_wdata : IN STD_LOGIC_VECTOR(31 DOWNTO 0); --
    s_axi_ctrl_bvalid : OUT STD_LOGIC; --
    s_axi_ctrl_bready : IN STD_LOGIC; --
    s_axi_ctrl_bresp : OUT STD_LOGIC_VECTOR(1 DOWNTO 0); --
    s_axi_ctrl_arvalid : IN STD_LOGIC; --
    s_axi_ctrl_arready : OUT STD_LOGIC; --
    s_axi_ctrl_araddr : IN STD_LOGIC_VECTOR(7 DOWNTO 0); --
    s_axi_ctrl_rvalid : OUT STD_LOGIC; --
    s_axi_ctrl_rready : IN STD_LOGIC; --
    s_axi_ctrl_rdata : OUT STD_LOGIC_VECTOR(31 DOWNTO 0); --
    s_axi_ctrl_rresp : OUT STD_LOGIC_VECTOR(1 DOWNTO 0); --
    irq : OUT STD_LOGIC; -- Active-High Interrupt
    lrclk_out : OUT STD_LOGIC; -- Output LR Clock. Available when core is configured as master
    sclk_out : OUT STD_LOGIC; -- Output SCK Clock. Available when core is configured as master
    sdata_0_in : IN STD_LOGIC; -- I2S Serial Data In
    sdata_1_in : IN STD_LOGIC; --
    m_axis_aud_tdata : OUT STD_LOGIC_VECTOR(31 DOWNTO 0); -- AXIS Audio Interface
    m_axis_aud_tid : OUT STD_LOGIC_VECTOR(2 DOWNTO 0); --
    m_axis_aud_tvalid : OUT STD_LOGIC; --
    m_axis_aud_tready : IN STD_LOGIC --
  );
END COMPONENT;

------------------------------------------------------------------------------

begin

i2s_driver_UMA8 : i2s_receiver_0
  PORT MAP (
    s_axi_ctrl_aclk => s_axi_ctrl_aclk,
    s_axi_ctrl_aresetn => s_axi_ctrl_aresetn,
    aud_mclk => aud_mclk,
    aud_mrst => aud_mrst,
    m_axis_aud_aclk => m_axis_aud_aclk,
    m_axis_aud_aresetn => m_axis_aud_aresetn,
    s_axi_ctrl_awvalid => s_axi_ctrl_awvalid,
    s_axi_ctrl_awready => s_axi_ctrl_awready,
    s_axi_ctrl_awaddr => s_axi_ctrl_awaddr,
    s_axi_ctrl_wvalid => s_axi_ctrl_wvalid,
    s_axi_ctrl_wready => s_axi_ctrl_wready,
    s_axi_ctrl_wdata => s_axi_ctrl_wdata,
    s_axi_ctrl_bvalid => s_axi_ctrl_bvalid,
    s_axi_ctrl_bready => s_axi_ctrl_bready,
    s_axi_ctrl_bresp => s_axi_ctrl_bresp,
    s_axi_ctrl_arvalid => s_axi_ctrl_arvalid,
    s_axi_ctrl_arready => s_axi_ctrl_arready,
    s_axi_ctrl_araddr => s_axi_ctrl_araddr,
    s_axi_ctrl_rvalid => s_axi_ctrl_rvalid,
    s_axi_ctrl_rready => s_axi_ctrl_rready,
    s_axi_ctrl_rdata => s_axi_ctrl_rdata,
    s_axi_ctrl_rresp => s_axi_ctrl_rresp,
    irq => irq,
    lrclk_out => lrclk_out,
    sclk_out => sclk_out,
    sdata_0_in => sdata_0_in,
    sdata_1_in => sdata_1_in,
    m_axis_aud_tdata => m_axis_aud_tdata,
    m_axis_aud_tid => m_axis_aud_tid,
    m_axis_aud_tvalid => m_axis_aud_tvalid,
    m_axis_aud_tready => m_axis_aud_tready
  );


end Behavioral;
