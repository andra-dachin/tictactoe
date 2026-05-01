----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/27/2026 09:11:38 AM
-- Design Name: 
-- Module Name: h_pos_counter - Behavioral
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

entity h_pos_counter is
    Port ( clk,rst : in STD_LOGIC;
           hpos : out STD_LOGIC_VECTOR(9 downto 0));
end h_pos_counter;

architecture Behavioral of h_pos_counter is
constant hd: integer:=640;
constant hbp: integer:=48;
constant hfp: integer:=16;
constant hsp: integer:=96;
constant total: integer:=hd+hbp+hfp+hsp; --800
signal s: std_logic_vector (9 downto 0):="0";
begin
s<=
process (clk,rst)
begin
    if rst='1' then hpos<="0";
    elsif rising_edge (clk) then
        if hpos=total-1 then hpos<="0";
        else hpos<=hpos+1;
        end if;
    end if;
end process;

end Behavioral;
