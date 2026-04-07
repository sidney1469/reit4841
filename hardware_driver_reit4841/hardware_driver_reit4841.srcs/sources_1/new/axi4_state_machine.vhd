----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 07.04.2026 18:53:28
-- Design Name: 
-- Module Name: axi4_state_machine - Behavioral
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
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity axi4_state_machine is
 Port (
        -------------------- Input Variables -----------------------------------
        new_state : in std_logic;
        a_mask : in STD_LOGIC_VECTOR(31 downto 0);
        o_mask : in STD_LOGIC_VECTOR(31 downto 0);
        reg : in STD_LOGIC_VECTOR(7 downto 0);
        mclk : in std_logic;
        reset : in std_logic;
        previous_state : out STD_LOGIC_VECTOR(7 downto 0);
        next_state : in STD_LOGIC_VECTOR(7 downto 0);
        -------------------- Output Variables ----------------------------------
        is_state_complete : out std_logic;
        -------------------- AXI4 Variables ------------------------------------
        s_axi_ctrl_aclk : in STD_LOGIC; -- Input CLK for AXI4-Lite Interface
        s_axi_ctrl_aresetn : in STD_LOGIC; -- Active Low reset for AXI4-Lite Interface
        s_axi_ctrl_awvalid : out STD_LOGIC; -- AXIS audio interface
        s_axi_ctrl_awready : in STD_LOGIC;  -- AXIS audio interface
        s_axi_ctrl_awaddr : out STD_LOGIC_VECTOR(7 DOWNTO 0); -- AXIS audio interface
        s_axi_ctrl_wvalid : out STD_LOGIC; --
        s_axi_ctrl_wready : in STD_LOGIC; --
        s_axi_ctrl_wdata : out STD_LOGIC_VECTOR(31 DOWNTO 0); --
        s_axi_ctrl_bvalid : in STD_LOGIC; --
        s_axi_ctrl_bready : out STD_LOGIC; --
        s_axi_ctrl_bresp : in STD_LOGIC_VECTOR(1 DOWNTO 0); --
        s_axi_ctrl_arvalid : out STD_LOGIC; --
        s_axi_ctrl_arready : in STD_LOGIC; --
        s_axi_ctrl_araddr : out STD_LOGIC_VECTOR(7 DOWNTO 0); --
        s_axi_ctrl_rvalid : in STD_LOGIC; --
        s_axi_ctrl_rready : out STD_LOGIC; --
        s_axi_ctrl_rdata : in STD_LOGIC_VECTOR(31 DOWNTO 0); --
        s_axi_ctrl_rresp : in STD_LOGIC_VECTOR(1 DOWNTO 0)
        -------------------------------------------------------------------------
  );
end axi4_state_machine;

architecture Behavioral of axi4_state_machine is
     CONSTANT INIT : STD_LOGIC_VECTOR(7 downto 0) := x"FE";
     CONSTANT ISREADABLE : STD_LOGIC_VECTOR(7 downto 0) := x"00";
     CONSTANT READ : STD_LOGIC_VECTOR(7 downto 0) := x"01";
     CONSTANT PROCESSING : STD_LOGIC_VECTOR(7 downto 0) := x"02";
     CONSTANT ISWRITE : STD_LOGIC_VECTOR(7 downto 0) := x"03";
     CONSTANT WRITE : STD_LOGIC_VECTOR(7 downto 0) := x"04";
     CONSTANT DONE : STD_LOGIC_VECTOR(7 downto 0) := x"FF";
     
     signal current_state : STD_LOGIC_VECTOR(7 downto 0);
     signal read_data : STD_lOGIC_VECTOR(31 downto 0);
     signal complete : STD_LOGIC := '0';
begin
    process(mclk) 
    begin    
        if rising_edge(mclk) then
            case next_state is
                when INIT =>
                    complete <= '0';
                    if new_state = '1' then
                        current_state <= ISREADABLE;
                    end if;
                when ISREADABLE =>
          
                    s_axi_ctrl_arvalid <= '1';
                    s_axi_ctrl_araddr <= reg;
                    s_axi_ctrl_rready <= '1';
                    if (s_axi_ctrl_arready = '1') then
                        current_state <= READ;
                    end if;
                when READ => 
                    if (s_axi_ctrl_rvalid = '1') then
                        read_data <= s_axi_ctrl_rdata;
                        s_axi_ctrl_arvalid <= '0';
                        s_axi_ctrl_rready <= '0';
                        s_axi_ctrl_araddr <= x"00";
                        current_state <= PROCESSING;
                    end if;
                when PROCESSING =>
                    read_data <= read_data and a_mask;
                    read_data <= read_data and o_mask;
                    current_state <= ISWRITE;
                when ISWRITE =>
                    s_axi_ctrl_awaddr <= reg;
                    s_axi_ctrl_wdata <= read_data;
                    s_axi_ctrl_awvalid <= '1';
                    s_axi_ctrl_wvalid <= '1';
                    s_axi_ctrl_bready <= '1';
                    if (s_axi_ctrl_awready = '1' and s_axi_ctrl_wready = '1') then
                        current_state <= WRITE;
                    end if;
                when WRITE =>
                    if (s_axi_ctrl_bvalid = '1') then
                        current_state <= DONE;
                    end if;
                when DONE =>
                    complete <= '1';
                    if new_state = '1' then
                        current_state <= ISREADABLE;
                    end if;                
            end case;
        end if;
    end process;
    
    is_state_complete <= complete;
    previous_state <= current_state;
    
end Behavioral;
