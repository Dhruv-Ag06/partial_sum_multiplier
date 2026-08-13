----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12.03.2025 15:10:11
-- Design Name: 
-- Module Name: clk_1Hz - Behavioral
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

entity clk_1Hz is
    Port ( clk,resetout : out STD_LOGIC);
end clk_1Hz;

architecture Behavioral of clk_1Hz is
begin 
process
begin
clk<='0';wait for 50ns;
clk<='1';wait for 50ns;
end process;
process
begin
resetout<='1'; wait for 100ns;
resetout<='0'; wait;
end process;

end Behavioral;
