-- Watch the serial input din, one bit per rising clock edge.
-- found is 1 for the cycle after the last three bits were 1, 0, 1.
-- Matches may overlap: the input 10101 gives two matches.
-- Reset is synchronous, active high, and forgets the bits seen so far.
-- Use a Moore state machine: found depends only on the state.

library ieee;
use ieee.std_logic_1164.all;

entity sequence_detector is
  port (
    clk, rst, din : in  std_logic;
    found         : out std_logic
  );
end entity;

architecture rtl of sequence_detector is
  type state_t is (idle, got1, got10, got101);
  signal state : state_t := idle;
begin
  -- TODO: replace these placeholder assignments with your design.
  p_sequence : process(clk, rst, din)
  begin
    if(rising_edge(clk)) then
      if rst = '1' then
        state <= idle;
      elsif (din = '1') AND (state = idle) then
        state <= got1;
      elsif (din = '0') AND (state = got1) then
        state <= got10;
      elsif (din = '1') AND (state = got10) then
        state <= got101;
      -- loop cases
      elsif (din = '0') AND (state = got101) then
        state <= got10;
      elsif (din = '1') AND (state = got101) then
        state <= got1;
      elsif (din = '1') AND (state = got1) then
        state <= got1;
      else state <= idle;
      end if;
    end if;

  end process p_sequence;
  -- Much easier to set 'found' here than in every condition above
  -- using continuous assignment:
  found <= '1' when state = got101 else '0';
  -- or separate comb process (which is concurrent)
end architecture;
