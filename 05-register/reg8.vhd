-- Build an 8-bit register with a synchronous, active-high reset.
-- On a rising clock edge: reset clears q to 0; otherwise, if en is 1, q takes d;
-- otherwise q keeps its value. Reset wins over en.

library ieee;
use ieee.std_logic_1164.all;

entity reg8 is
  port (
    clk, rst, en : in  std_logic;
    d            : in  std_logic_vector(7 downto 0);
    q            : out std_logic_vector(7 downto 0)
  );
end entity;

architecture rtl of reg8 is
begin
  -- TODO: replace these placeholder assignments with your design.
  p_register : process(clk, rst, en, d)
  begin
    if rising_edge(clk) then
      if rst = '1' then
        q <= (others => '0');
      elsif en = '1' then
        q <= d;
      end if;  
    end if;
  end process p_register;
end architecture;
