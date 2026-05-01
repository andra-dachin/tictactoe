----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 04/27/2026 09:29:54 AM
-- Design Name: 
-- Module Name: v_pos_counter - Behavioral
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

entity v_pos_counter is
    Port ( clk,rst : in STD_LOGIC;
           vpos : out STD_LOGIC_VECTOR (9 downto 0));
end v_pos_counter;

architecture Behavioral of v_pos_counter is
constant vd: integer:=480;
constant vbp: integer:=31;
constant vfp: integer:=11;
constant vsp: integer:=2;
constant total: integer:=vd+vbp+vfp+vsp;--525

component h_pos_counter is
    Port ( clk,rst : in STD_LOGIC;
           hpos : out STD_LOGIC_VECTOR(9 downto 0));
           
end component;
signal hpos :std_logic_vector (9 downto 0);
begin
l1: h_pos_counter port map (clk=>clk,rst=>rst,hpos=>hpos);
process(clk,rst)
begin
    if rst = '1' then vpos <= "0";
    elsif rising_edge (clk) then
            if hpos = "1100011111" then
                if vpos=total-1 then vpos<="0";
                else vpos<=vpos+1;
                end if;
            end if;
    end if;
end process;
end Behavioral;
