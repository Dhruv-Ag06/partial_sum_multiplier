----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 22.03.2025 16:06:28
-- Design Name: 
-- Module Name: control_multiplier - Behavioral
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

entity control_multiplier is
    Port ( reset,clk,b0 : in STD_LOGIC;
           rst_out,loaden,adden,shiften,endofprocess : out STD_LOGIC);
end control_multiplier;

architecture Behavioral of control_multiplier is
type states is (rst,load,idle,add,shift,eop);
signal ps,ns:states;
signal count:integer range 0 to 4:=0;
begin
process(ps,reset,b0)
begin
 case ps is
    when rst=>
          if (reset='0')then
           rst_out<='0';
           ns<=load;
          else
           rst_out<='1';
           loaden<='0';
           adden<='0';
           shiften<='0';
           endofprocess<='0';
           ns<=rst;
         end if;
    
    when load=>
        rst_out<='0';
        loaden<='1';
        ns<=idle;
    
    when idle=>
        loaden<='0';
        adden<='0';
        shiften<='0';
        if(b0='1')then
            ns<=add;
        else
            ns<=shift;
        end if;
        
      when add=>
        adden<='1';
        ns<=shift;
       
       when shift=>
        adden<='0';
        shiften<='1';
        count<=count+1;
        if count=3 then
            ns<=eop;
        else
            ns<=idle;
        end if;
    
    when eop=>
        shiften<='0';
        endofprocess<='1';
        if reset='1' then 
            ns<=rst;
        else
            ns<=eop;
        end if;
        
 end case;
end process;

process(reset,clk)
begin 
if (reset='1') then
ps<=rst;
    elsif rising_edge(clk)then
        ps<=ns;
    end if;
end process;
end Behavioral;
