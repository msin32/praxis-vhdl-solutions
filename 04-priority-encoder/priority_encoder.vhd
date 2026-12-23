-- req has four request bits. idx is the number of the HIGHEST set bit and
-- valid is 1 when any bit is set. With no request, idx is 0 and valid is 0.
-- This is combinational logic: assign every output on every path.

library ieee;
use ieee.std_logic_1164.all;

entity priority_encoder is
  port (
    req   : in  std_logic_vector(3 downto 0);
    idx   : out std_logic_vector(1 downto 0);
    valid : out std_logic
  );
end entity;

architecture rtl of priority_encoder is
begin
  -- TODO: replace these placeholder assignments with your design.
  process(req)
  begin
  case? req is -- requires VHDL '08
    when "1---" => idx <= "11";
                   valid <= '1';
    when "01--" => idx <= "10";
                   valid <= '1';
    when "001-" => idx <= "01";
                   valid <= '1';
    when "0001" => idx <= "00";
                   valid <= '1';
    when "0000" => idx <= "00";
                   valid <= '0'; 
    when others => idx <= "00";
                   valid <= '0';
  end case?;
  end process;
  -- idx   <= "00";
  -- valid <= '0';
end architecture;
