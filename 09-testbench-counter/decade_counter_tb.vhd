-- Write a testbench for the design in decade_counter.vhd (C-c C-d shows it).
-- 
-- You pass when your testbench accepts the correct design and rejects every
-- buggy version of it. Report a problem with
--     assert <condition> report "message" severity error;
-- and end the simulation with std.env.finish once all checks are done.
-- 
-- The design under test is a decade counter. It counts 0..9 and wraps,
-- only while en is 1. Reset is synchronous, wins over en and clears the
-- count. last is 1 whenever the count is 9.

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb is
end entity;

architecture sim of tb is
  signal clk   : std_logic := '0';
  signal rst   : std_logic := '0';
  signal en    : std_logic := '0';
  signal count : std_logic_vector(3 downto 0);
  signal last  : std_logic;
begin
  dut : entity work.decade_counter
    port map (clk => clk, rst => rst, en => en, count => count, last => last);

  clk <= not clk after 5 ns;

  stimulus : process
  begin
    -- Change inputs after a falling edge and check after the next one.
    rst <= '1';
    wait until falling_edge(clk);
    rst <= '0';
    -- TODO: drive en and rst, and check count and last.
    en <= '1';
    wait until rising_edge(clk);
    wait for 1 ns; -- allow scheduled signal updates to occur (delta-cycles)
    assert count = "0001" AND last = '0' report "Mismatch" severity error;
    wait until rising_edge(clk);
    wait for 1 ns;
    assert count = "0010" AND last = '0' report "Mismatch" severity error;
    en <= '0'; -- check if holds value
    wait until rising_edge(clk);
    wait until rising_edge(clk);
    wait for 1 ns;
    assert count = "0010" AND last = '0' report "Mismatch" severity error;
    en <= '1';
    rst <= '1'; --test reset
    wait until rising_edge(clk);
    wait for 1 ns;
    assert count = "0000" and last = '0' report "Mismatch" severity error;
    rst <= '0';
    wait until falling_edge(clk);
    wait for 90 ns; -- count 9
    wait for 1 ns;
    assert count = "1001" and last = '1' report "Mismatch" severity error;
    wait until rising_edge(clk);
    wait for 1 ns;
    assert count = "0000" and last = '0' report "Mismatch" severity error;
    std.env.finish;
  end process;
end architecture;
