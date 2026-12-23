-- Build a half adder for the one-bit inputs a and b.
-- sum is the low bit of a + b and carry is the high bit.

library ieee;
use ieee.std_logic_1164.all;

entity half_adder is
  port (
    a, b  : in  std_logic;
    sum   : out std_logic;
    carry : out std_logic
  );
end entity;

architecture rtl of half_adder is
begin
  -- TODO: replace these placeholder assignments with your design.
  sum   <= a XOR b;
  carry <= a AND b;
end architecture;
