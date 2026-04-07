----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/06/2026 02:23:07 PM
-- Design Name: 
-- Module Name: init_state_machine - Behavioral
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

entity i2s_init_state_machine is
    Port ( previous_state : in STD_LOGIC;
           mclk : in STD_LOGIC;
           reset : in STD_LOGIC;
           reg : out unsigned(7 downto 0);
           data_and : out unsigned(31 downto 0);
           data_or : out unsigned(31 downto 0)
           );
end i2s_init_state_machine;

architecture Behavioral of i2s_init_state_machine is
 
 ----------- Register Values ------------------------------
 constant INIT : unsigned(7 downto 0) := x"00";
 constant CORE_CONFIG : unsigned(7 downto 0) := x"04";
 constant CONTROL_REG : unsigned(7 downto 0) := x"08";
 constant ICR_REG : unsigned(7 downto 0) := x"10";
 constant INTERUPT_STATUS : unsigned(7 downto 0) := x"14";
 constant TIMING_CONTROL : unsigned(7 downto 0) := x"20";
 ----------------------------------------------------------
 
 ------------ Register Data -------------------------------
 signal a : unsigned(31 downto 0);
 signal o : unsigned(31 downto 0);
 signal pa : unsigned(31 downto 0);
 signal po : unsigned(31 downto 0);
 ----------------------------------------------------------
 
 
 signal current_state : unsigned(7 downto 0) := x"00";
 signal state_complete : std_logic := '0';
   
begin
    init_state_machine : process(mclk, reset):
    begin
        case current_state is
            when INIT =>
                state_complete <= '0';
                current_state <= CORE_CONFIG;
                state_complete <= '1';
            when CORE_CONFIG =>
                state_complete <= '0';
                reg <= CORE_CONFIG; 
                data_and <= x"FFFFFFFE";
                data_or <= x"00010800";
                -- LOGIC TO NEXT STATE
            
            
        end case;
    end process init_state_machine;
    
    data_and <= a;
    data_or <= o;
end Behavioral;
