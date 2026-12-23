-- Count 0, 1, ... 9, 0, 1, ... on rising clock edges while en is 1.
-- Reset is synchronous, active high, wins over en and clears the count.
-- last is 1 whenever the count is 9.

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity decade_counter is
  port (
    clk, rst, en : in  std_logic;
    count        : out std_logic_vector(3 downto 0);
    last         : out std_logic
  );
end entity;

architecture rtl of decade_counter is
begin
  -- TODO: replace these placeholder assignments with your design.
  p_counter : process(clk, rst, en)
  begin
    if rising_edge(clk) then
      if rst = '1' then
        count <= (others => '0');
        last <= '0';
      elsif en = '1' then
        if count = D"9" then
          count <= (others => '0');
          last <= '0';
        else
          if count = D"8" then
            last <= '1';
          end if;
          count <= std_logic_vector(unsigned(count) + 1); -- requires VHDL '08
                                                          -- to read out ports
        end if;
        
      end if;
    end if;
  end process p_counter;
end architecture;
