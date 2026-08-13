----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 23.02.2025 11:41:31
-- Design Name: 
-- Module Name: fourbitadder - afourbitadder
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

entity fourbitadder is
    Port ( a,b : in STD_LOGIC_VECTOR (3 downto 0);
           cin : in STD_LOGIC;
           sum : out STD_LOGIC_VECTOR (3 downto 0);
           cout : out STD_LOGIC);
end fourbitadder;

architecture afourbitadder of fourbitadder is
component fulladder is
    Port ( a,b,cin : in STD_LOGIC;
           sum,cout : out STD_LOGIC);
end component;
signal scout0,scout1,scout2:std_logic;
signal sb,ssum:std_logic_vector(3 downto 0);
begin
c0: fulladder port map(a=>a(0),b=>b(0),cin=>cin,sum=>ssum(0),cout=>scout0);
c1: fulladder port map(a=>a(1),b=>b(1),cin=>scout0,sum=>ssum(1),cout=>scout1);
c2: fulladder port map(a=>a(2),b=>b(2),cin=>scout1,sum=>ssum(2),cout=>scout2);
c3: fulladder port map(a=>a(3),b=>b(3),cin=>scout2,sum=>ssum(3),cout=>cout);
sum<=ssum;
end afourbitadder;
