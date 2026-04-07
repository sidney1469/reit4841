----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/06/2026 01:51:29 PM
-- Design Name: 
-- Module Name: i2s_state_machine - Behavioral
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

entity i2s_state_machine is
    Port ( 
        previous_state : in STD_LOGIC_VECTOR (3 downto 0);
        reset : in std_logic;
        mclk : in std_logic;
       );
end i2s_state_machine;

architecture Behavioral of i2s_state_machine is
    constant INIT_STATE : unsigned(7 downto 0) := x"00";
    constant RUNNING_STATE : unsigned(7 downto 0) := x"00";
    constant RESET_STATE : unsigned(7 downto 0) := x"00";    
      
begin
    find_next_state : process(mclk)
    begin
        case previous_state is
            when INIT_STATE =>
               
               
        end case;
    end process find_next_state;
        

end Behavioral;
