library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- library which provides the size and X functions
use work.DigEng.all;

-- counter goes from 0 to LIMIT - 1 and has synchronous reset and enabld
entity parameterizable_counter is
generic (LIMIT : NATURAL := 17);

    Port ( clk, rst, en : in STD_LOGIC;
           count_out: out UNSIGNED (log2(LIMIT)-1 downto 0)
           );
           
end parameterizable_counter;

architecture Behavioral of parameterizable_counter is
    
    signal count_int: UNSIGNED (log2(LIMIT) - 1 downto 0); 
begin
    counter: process (clk)
    begin
        if rising_edge(clk) then
            if (rst = '1') then
                count_int <= (others => '0');
            elsif (en = '1') then
                if (count_int = LIMIT-1) then
                    count_int <= (others => '0');
                else
                    count_int <= count_int + 1;
                end if;
            end if;
        end if;
    end process counter;
    count_out <= count_int;

end Behavioral;