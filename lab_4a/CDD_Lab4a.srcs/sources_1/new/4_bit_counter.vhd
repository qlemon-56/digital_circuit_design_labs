library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- entity declaration goes here
entity four_bit_counter is

 port (CLK, EN, RST : in STD_LOGIC;
	 CNT : out STD_LOGIC_VECTOR(3 downto 0));
	 
end four_bit_counter;

-- architecture begins here
architecture arch of four_bit_counter is

    -- internal signals declared here
    signal count_internal : UNSIGNED(3 downto 0);

begin

  counter: process (CLK)
  begin
    if (rising_edge(CLK)) then
      if (RST = '1') then
        count_internal <= (others => '0');
      else
      
        if (EN = '1') then
          if (count_internal = "1111") then -- counts from 0 to 15
            count_internal <= (others => '0');
          else
	        count_internal <= (count_internal + 1);
          end if;
        end if;
        
      end if;
    end if;
  
  end process counter;
  
  CNT <= STD_LOGIC_VECTOR(count_internal);
  
end arch;
