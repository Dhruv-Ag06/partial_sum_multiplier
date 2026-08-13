----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 30.03.2025 11:35:25
-- Design Name: 
-- Module Name: reg_carry - Behavioral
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

entity reg_carry is
    Port ( clk,din,loaden,reset : in STD_LOGIC;
           dout : out STD_LOGIC);
end reg_carry;

architecture Behavioral of reg_carry is
signal sdout:std_logic;
begin

    process(clk, reset)
    begin
        if reset = '1' then
            sdout <= '0';
            
        elsif rising_edge(clk) then
            if loaden = '1' then
                sdout <= din; -- Load parallel input into register
                else
                sdout<='0';
            end if;
                
           end if;
    end process;
    dout <= sdout; -- Connect internal signal to output
end Behavioral;



