-- Build a multiplexer: y is the 8-bit input d0, d1, d2 or d3,
-- chosen by the 2-bit input sel (0 selects d0).

library ieee;
use ieee.std_logic_1164.all;

entity mux4 is
  port (
    d0, d1, d2, d3 : in  std_logic_vector(7 downto 0);
    sel            : in  std_logic_vector(1 downto 0);
    y              : out std_logic_vector(7 downto 0)
  );
end entity;

architecture rtl of mux4 is
begin
  -- TODO: replace these placeholder assignments with your design.
  p_mux : process(d0,d1,d2,d3,sel)
  begin
    case sel is
      when "00" => y<=d0;
      when "01" => y<=d1;
      when "10" => y<=d2;
      when "11" => y<=d3;
      --error case
      -- when others => y<="UUUUUUUU";
      --or
      when others => y <= (others => 'U');
    end case;
  end process p_mux;
end architecture;
