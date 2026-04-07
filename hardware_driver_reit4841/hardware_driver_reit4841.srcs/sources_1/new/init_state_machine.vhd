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
    Port ( 
           previous_state : in STD_LOGIC_VECTOR(7 downto 0);
           next_state : out STD_LOGIC_VECTOR(7 downto 0);
           mclk : in STD_LOGIC;
           reset : in STD_LOGIC;
           reg : out STD_LOGIC_VECTOR(7 downto 0);
           data_and : out STD_LOGIC_VECTOR(31 downto 0);
           data_or : out STD_LOGIC_VECTOR(31 downto 0);
           is_state_complete : in std_logic;
           is_running : in std_logic;
           is_finished : out std_logic;
           state_complete : out STD_LOGIC
           );
end i2s_init_state_machine;

architecture Behavioral of i2s_init_state_machine is
 
 ----------- Register Values ------------------------------
 constant INIT : STD_LOGIC_VECTOR(7 downto 0) := x"00";
 constant CORE_CONFIG : STD_LOGIC_VECTOR(7 downto 0) := x"04";
 constant CONTROL_REG : STD_LOGIC_VECTOR(7 downto 0) := x"08";
 constant ICR_REG : STD_LOGIC_VECTOR(7 downto 0) := x"10";
 constant INTERUPT_STATUS : STD_LOGIC_VECTOR(7 downto 0) := x"14";
 constant TIMING_CONTROL : STD_LOGIC_VECTOR(7 downto 0) := x"20";
 constant FINISHED_INIT : STD_LOGIC_VECTOR(7 downto 0) := x"FF";
 ----------------------------------------------------------
 
 ------------ Register Data -------------------------------
 signal a : STD_LOGIC_VECTOR(31 downto 0);
 signal o : STD_LOGIC_VECTOR(31 downto 0);
 signal pa : STD_LOGIC_VECTOR(31 downto 0);
 signal po : STD_LOGIC_VECTOR(31 downto 0);
 ----------------------------------------------------------
 
 
 signal current_state : STD_LOGIC_VECTOR(7 downto 0) := x"00";
   
begin
    init_state_machine : process(mclk, reset)
    begin
        if rising_edge(mclk) then
            if is_running = '1' then
                case current_state is
                    when INIT =>
                        state_complete <= '0';
                        current_state <= CORE_CONFIG;
                        state_complete <= '1';
                        if reset = '1' then
                            current_state <= INIT;
                        end if;
                    when CORE_CONFIG =>
                        state_complete <= '0';            
                        reg <= CORE_CONFIG; 
                        data_and <= x"FFFFFFFE";
                        data_or <= x"00010800";
                        -- LOGIC TO NEXT STATE
                        if is_state_complete = '1' then
                            state_complete <= '1';
                            current_state <= CONTROL_REG;
                        end if;
                        if reset = '1' then
                            current_state <= INIT;
                        end if;
                    when CONTROL_REG =>
                        state_complete <= '0';
                        reg <= CONTROL_REG; 
                        data_and <= x"FFFFFFF8";
                        data_or <= x"00000000";
                        -- LOGIC TO NEXT STATE
                        if is_state_complete = '1' then
                            state_complete <= '1';
                            current_state <= ICR_REG;
                        end if;
                        if reset = '1' then
                            current_state <= INIT;
                        end if;
                    when ICR_REG =>
                        state_complete <= '0';
                        is_finished <= '0';
                        reg <= ICR_REG; 
                        data_and <= x"FFFFFFFF";
                        data_or <= x"80000001";
                        -- LOGIC TO NEXT STATE
                        if is_state_complete = '1' then
                            state_complete <= '1';
                            current_state <= TIMING_CONTROL;
                        end if;
                        if reset = '1' then
                            current_state <= INIT;
                        end if;
                    when TIMING_CONTROL =>
                        state_complete <= '0';
                        reg <= TIMING_CONTROL; 
                        data_and <= x"FFFFFFFF";
                        data_or <= x"00000004";
                        -- LOGIC TO NEXT STATE
                        if is_state_complete = '1' then
                            state_complete <= '1';
                            is_finished <= '1';
                            current_state <= FINISHED_INIT;
                        end if;
                        if reset = '1' then
                            current_state <= INIT;
                        end if;
                    when FINISHED_INIT =>
                        state_complete <= '0';
                        is_finished <= '1';
                        data_and <= x"FFFFFFFF";
                        data_or <= x"00000000";
                        if reset = '1' then
                            state_complete <= '1';
                            is_finished <= '0';
                            current_state <= INIT;
                        end if;
                end case;
           end if;    
        end if;  
    end process init_state_machine;
    
    next_state <= current_state; 
    
end Behavioral;
