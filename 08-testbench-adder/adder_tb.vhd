-- Write a testbench for the design in adder.vhd (C-c C-d shows it).
-- 
-- You pass when your testbench accepts the correct design and rejects every
-- buggy version of it. Report a problem with
--     assert <condition> report "message" severity error;
-- and end the simulation with std.env.finish once all checks are done.
-- 
-- The design under test is an 8-bit adder with inputs a, b and cin and
-- outputs sum (low eight bits of a + b + cin) and cout (the ninth bit).

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb is
end entity;

architecture sim of tb is
  signal a, b : std_logic_vector(7 downto 0) := (others => '0');
  signal cin  : std_logic := '0';
  signal sum  : std_logic_vector(7 downto 0);
  signal cout : std_logic;
begin
  dut : entity work.adder
    port map (a => a, b => b, cin => cin, sum => sum, cout => cout);

  stimulus : process
  begin
    -- TODO: apply inputs, wait for them to settle, then check sum and cout.
    wait for 10 ns;
    std.env.finish;
  end process;
end architecture;
