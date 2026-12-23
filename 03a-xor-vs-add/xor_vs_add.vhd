-- a xor b and a + b look alike but they are different operations.
--   x        is the bitwise xor of a and b.
--   sum      is a + b, truncated to eight bits.
--   overflow is 1 when a + b does not fit in eight bits (the true sum is above 255).
-- XOR adds each bit position on its own and throws the carries away, so the
-- two agree only when no position has a 1 in both a and b.

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity xor_vs_add is
  port (
    a, b     : in  std_logic_vector(7 downto 0);
    x, sum   : out std_logic_vector(7 downto 0);
    overflow : out std_logic
  );
end entity;

architecture rtl of xor_vs_add is
begin
  -- TODO: replace these placeholder assignments with your design.
  x        <= a xor b;
  process (a, b)
  variable bigsum : std_logic_vector(8 downto 0);
  begin
    bigsum := std_logic_vector(resize(unsigned(a), 9) + resize(unsigned(b), 9));
      sum  <= bigsum(7 downto 0);
      overflow <= bigsum(8);
  end process;
end architecture;
