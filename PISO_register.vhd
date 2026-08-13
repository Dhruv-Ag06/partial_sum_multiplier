----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 28.03.2025 12:49:37
-- Design Name: 
-- Module Name: PISO_register - Behavioral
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

entity PISO_register is
    Port (
        shift    : in STD_LOGIC:='0';
        din      : in  STD_LOGIC_VECTOR (3 downto 0);
        clk      : in  STD_LOGIC;
        reset    : in  STD_LOGIC:='0';
        loaden   : in  STD_LOGIC;
        shiften  : in  STD_LOGIC;
        dout     : out STD_LOGIC_VECTOR (3 downto 0);
        shiftout : out STD_LOGIC:='0'
    );
end PISO_register;

architecture Behavioral of PISO_register is
    signal sdout : STD_LOGIC_VECTOR (3 downto 0) := "0000"; -- Initialize internally
    signal sshiftout:std_logic;
    signal loadshift:std_logic_vector(1 downto 0);
begin
loadshift(1)<=loaden; loadshift(0)<=shiften;
    process(clk, reset)
    begin
        if reset = '1' then
            sdout <= "0000";
            sshiftout<='0';
        elsif rising_edge(clk) then
           case loadshift is
           when "10"=>
                sdout <= din; -- Load parallel input into register
            when "01"=>
                sshiftout <= sdout(0); -- Output the bit to shiftout
                sdout <= shift & sdout(3 downto 1);
            when others=> sdout<=sdout;
            end case;        
        end if;
    end process;
    dout <= sdout; -- Connect internal signal to output
    shiftout<=sdout(0);
end Behavioral;
