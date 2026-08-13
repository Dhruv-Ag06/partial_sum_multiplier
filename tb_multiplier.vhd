----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 29.03.2025 22:17:05
-- Design Name: 
-- Module Name: tb_multiplier - Behavioral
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

entity tb_multiplier is
    Port ( c : out STD_LOGIC_VECTOR (7 downto 0));
end tb_multiplier;

architecture Behavioral of tb_multiplier is
component multiplier is
    Port ( numa : in STD_LOGIC_VECTOR(3 DOWNTO 0);
           numb : in STD_LOGIC_VECTOR(3 DOWNTO 0);
           c: out std_logic_vector(7 downto 0));
end component;
begin
a0: multiplier port map(numa=>"1101",numb=>"1111",c=>c);

end Behavioral;
