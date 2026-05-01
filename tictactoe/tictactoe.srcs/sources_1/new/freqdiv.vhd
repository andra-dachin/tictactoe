----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03/23/2026 08:10:52 AM
-- Design Name: 
-- Module Name: freqdiv - Behavioral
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

entity freqdiv is
    Port ( rst : in STD_LOGIC;
           clk : in STD_LOGIC;
           divided_clk : out STD_LOGIC);
end freqdiv;

architecture Behavioral of freqdiv is
signal count:integer:=1;
signal clk_new:std_logic:='0';
begin

process(rst,clk)
begin
--rst asynchronus
    if rst='1' then count<=1; --de la 1 ca sa fie fix 50 000 000 
                    clk_new<='0';
    elsif rising_edge(clk) then
        if count=2 then --pentru 1 sec am avut 50 000 000
            clk_new<=not(clk_new);
            --divided_clk=not(divided_clk) nu merge
            count<=1;
        else
            count<=count+1;
        end if;
    end if;
end process;

divided_clk<=clk_new;
end Behavioral;
