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
        ------------ State Machine Variables ------------
        previous_state : in STD_LOGIC_VECTOR(3 downto 0);
        next_state : out STD_LOGIC_VECTOR(3 downto 0);
        reset : in std_logic;
        mclk : in std_logic
        ------------ I2S Driver Variables ---------------
        
       );
end i2s_state_machine;

architecture Behavioral of i2s_state_machine is
    constant INIT_STATE : STD_LOGIC_VECTOR(3 downto 0) := x"0";
    constant RUNNING_STATE : STD_LOGIC_VECTOR(3 downto 0) := x"1";
    constant RESET_STATE : STD_LOGIC_VECTOR(3 downto 0) := x"2";    
    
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
    
    -- INCLUDE AXI4 DRIVER STATE MACHINE -----------------------------------------
    component axi4_state_machine is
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
    end component;
    
    ------------------------------------------------------------------------------
    
    -- INCLUDE I2S INIT STATE MACHINE --------------------------------------------
    
    component i2s_init_state_machine is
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
    end component;
    
    ------------------------------------------------------------------------------    
    
    signal is_running : std_logic := '0';
    signal state_complete : std_logic := '0';
    signal is_init_finished : std_logic := '0';
    signal previous_init_state : STD_LOGIC_VECTOR(7 downto 0) := x"00";
    signal next_init_state : STD_LOGIC_VECTOR(7 downto 0) := x"00";
    signal previous_control_state : STD_LOGIC_VECTOR(7 downto 0) := x"00";
    signal next_control_state : STD_LOGIC_VECTOR(7 downto 0) := x"00";
    signal current_reg : STD_LOGIC_VECTOR(7 downto 0) := x"00";
    signal current_and : STD_LOGIC_VECTOR(31 downto 0) := x"00000000";
    signal current_or : STD_LOGIC_VECTOR(31 downto 0) := x"11111111";
    signal is_complete : std_logic := '0';
    signal s_axi_ctrl_aclk : STD_LOGIC; -- Input CLK for AXI4-Lite Interface
    signal s_axi_ctrl_aresetn :  STD_LOGIC; -- Active Low reset for AXI4-Lite Interface
    signal s_axi_ctrl_awvalid :  STD_LOGIC; -- AXIS audio interface
    signal s_axi_ctrl_awready :  STD_LOGIC;  -- AXIS audio interface
    signal s_axi_ctrl_awaddr :  STD_LOGIC_VECTOR(7 DOWNTO 0); -- AXIS audio interface
    signal s_axi_ctrl_wvalid :  STD_LOGIC; --
    signal s_axi_ctrl_wready :  STD_LOGIC; --
    signal s_axi_ctrl_wdata :  STD_LOGIC_VECTOR(31 DOWNTO 0); --
    signal s_axi_ctrl_bvalid :  STD_LOGIC; --
    signal s_axi_ctrl_bready :  STD_LOGIC; --
    signal s_axi_ctrl_bresp :  STD_LOGIC_VECTOR(1 DOWNTO 0); --
    signal s_axi_ctrl_arvalid :  STD_LOGIC; --
    signal s_axi_ctrl_arready :  STD_LOGIC; --
    signal s_axi_ctrl_araddr :  STD_LOGIC_VECTOR(7 DOWNTO 0); --
    signal s_axi_ctrl_rvalid :  STD_LOGIC; --
    signal s_axi_ctrl_rready :  STD_LOGIC; --
    signal s_axi_ctrl_rdata :  STD_LOGIC_VECTOR(31 DOWNTO 0); --
    signal s_axi_ctrl_rresp :  STD_LOGIC_VECTOR(1 DOWNTO 0);
      
begin
    find_next_state : process(mclk)
    begin
        if rising_edge(mclk) then
            case previous_state is
                when INIT_STATE =>
                   is_running <= '1';
                   previous_init_state <= next_init_state;
                   if is_init_finished = '1' then
                     is_running <= '0';
                     next_state <= INIT_STATE;
                   end if;
                   if reset = '1' then
                     is_running <= '0';
                     next_state <= INIT_STATE;
                   end if;
                when RUNNING_STATE =>
                    if reset = '1' then
                        is_running <= '0';
                        next_state <= RESET_STATE;
                    end if;
                when RESET_STATE =>
                    next_state <= INIT_STATE;
            end case;
       end if;
    end process find_next_state;
        
    init : i2s_init_state_machine
    Port Map(
        previous_state => previous_init_state,
        next_state => next_init_state,
        mclk => mclk,
        reset => reset,
        reg => current_reg,
        data_and => current_and,
        data_or => current_or,
        is_state_complete => is_complete,
        is_running => is_running,
        is_finished => is_init_finished,
        state_complete => state_complete
    );
    
    control_state_machie : axi4_state_machine
     Port Map (
            -------------------- Input Variables -----------------------------------
            new_state => state_complete, -- If new init state handshake
            a_mask => current_and,
            o_mask => current_or,
            reg => current_reg,
            mclk => mclk,
            reset => reset,
            previous_state => previous_control_state,
            next_state => next_control_state,
            -------------------- Output Variables ----------------------------------
            is_state_complete => is_complete,
            -------------------- AXI4 Variables ------------------------------------
            s_axi_ctrl_aclk => s_axi_ctrl_aclk,
            s_axi_ctrl_aresetn => s_axi_ctrl_aresetn,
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
            s_axi_ctrl_rresp => s_axi_ctrl_rresp
            -------------------------------------------------------------------------
      );
    
    i2s_driver_UMA8 : i2s_receiver_0
      PORT MAP (
        s_axi_ctrl_aclk => s_axi_ctrl_aclk,
        s_axi_ctrl_aresetn => s_axi_ctrl_aresetn,
        aud_mclk => mclk,
        aud_mrst => reset,
        m_axis_aud_aclk => mclk,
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
