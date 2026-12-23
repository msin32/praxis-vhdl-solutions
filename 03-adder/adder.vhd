-- Add the 8-bit numbers a and b and the carry-in bit cin.
-- sum is the low eight bits of the result and cout is the ninth bit.

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity adder is
  port (
    a, b : in  std_logic_vector(7 downto 0);
    cin  : in  std_logic;
    sum  : out std_logic_vector(7 downto 0);
    cout : out std_logic
  );
end entity;

architecture rtl of adder is
  -- signal bigsum : std_logic_vector(8 downto 0); --should use a variable
  -- instead since we dont need persistence between processes
begin
  -- TODO: replace these placeholder assignments with your design.
  p_adder : process(a, b, cin)
    variable bigsum : std_logic_vector(8 downto 0); -- more local than signal
  begin
    if cin = '1' then
      bigsum :=
       std_logic_vector(resize(unsigned(a), 9) + resize(unsigned(b), 9)+1);
    else bigsum := std_logic_vector(resize(unsigned(a), 9) + resize(unsigned(b), 9));
    end if;
    sum <= bigsum(7 downto 0);
    cout <= bigsum(8);
  end process p_adder;
end architecture;
