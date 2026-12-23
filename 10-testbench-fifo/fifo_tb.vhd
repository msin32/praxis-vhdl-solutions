-- Write a testbench for the design in fifo.vhd (C-c C-d shows it).
-- 
-- You pass when your testbench accepts the correct design and rejects every
-- buggy version of it. Report a problem with
--     assert <condition> report "message" severity error;
-- and end the simulation with std.env.finish once all checks are done.
-- 
-- The design under test is a FIFO holding up to four 8-bit words.
-- Reset is synchronous and empties it. On each rising clock edge:
--   - a write (write enable = 1) stores din, unless the FIFO is full;
--   - a read (read enable = 1) removes the oldest word, unless it is empty;
--   - both may happen on the same edge. When empty, only the write happens;
--     when full, only the read happens.
-- dout shows the oldest word whenever empty is 0, before you read it.
-- When empty is 1, dout has no defined value. full means four words are stored.

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb is
end entity;

architecture sim of tb is
  signal clk          : std_logic := '0';
  signal rst          : std_logic := '0';
  signal wr_en, rd_en : std_logic := '0';
  signal din          : std_logic_vector(7 downto 0) := (others => '0');
  signal dout         : std_logic_vector(7 downto 0);
  signal full, empty  : std_logic;
begin
  dut : entity work.fifo
    port map (clk => clk, rst => rst, wr_en => wr_en, rd_en => rd_en,
              din => din, dout => dout, full => full, empty => empty);

  clk <= not clk after 5 ns;

  stimulus : process
  begin
    -- Change inputs after a falling edge and check after the next one.
    rst <= '1';
    wait until falling_edge(clk);
    rst <= '0';
    -- TODO: write and read words, and check dout, full and empty.
    assert empty = '1' and full = '0' severity error;
    --test reading when empty should do nothing
    rd_en <= '1';
    wait until rising_edge(clk);
    wait for 1 ns;
    assert empty = '1' and full = '0';
    --write and read when empty (only writes)
    wr_en <= '1'; 
    din <= X"AA";
    wait until rising_edge(clk);
    wait for 1 ns;
    assert dout = X"AA" and empty = '0' and full = '0'; --check write only
    --write 00000001
    rd_en <= '0'; 
    wr_en <= '1';
    din <= (0 => '1', others => '0'); 
    wait until rising_edge(clk);
    wait for 1 ns;
    assert dout = X"AA" and empty = '0' and full = '0'; --check second write
    --write third word
    din <= (1 downto 0 => '1', others => '0');
    wait until rising_edge(clk);
    wait for 1 ns;
    assert dout = X"AA" and empty = '0' and full = '0'; --check third write
    --write and read when 3 words stored
    rd_en <= '1';
    din <= X"F0";
    wait until rising_edge(clk);
    wait for 1 ns;
    assert dout = "00000001" and empty = '0' and full = '0'; --check write and read
    -- test write full words
    rd_en <= '0';
    din <= X"BB";
    wait until rising_edge(clk);
    wait for 1 ns;
    assert dout = "00000001" and empty = '0' and full = '1';
    --write and read when full (only reads)
    rd_en <= '1';
    wait until rising_edge(clk);
    wait for 1 ns;
    assert dout = "00000011" and empty = '0' and full = '0'; --check read only
    std.env.finish;
  end process;
end architecture;
