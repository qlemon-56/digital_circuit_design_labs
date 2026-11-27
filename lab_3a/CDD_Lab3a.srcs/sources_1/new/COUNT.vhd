library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity COUNT is
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           en : in STD_LOGIC;
           cnt_out : out UNSIGNED(3 downto 0));
end COUNT;

architecture Behavioral of COUNT is
    
    signal cnt_int: UNSIGNED(3 downto 0);
begin

    -- process for the limited counter to 14th number
    counter_out: process (CLK)
    begin
        if (rising_edge(CLK)) then -- necessary for a synchronous counter
            if (rst = '1') then --  checks if rst is high
                cnt_int <= (others => '0');
            else
                if (en = '1') then
                    if (cnt_int = 13) then -- checks if counter has reached the limit of 13
                        cnt_int <= (others => '0');
                    else -- if it hasnt reached limit then just increment by 1
                        cnt_int <= cnt_int+1;
                    end if;
                end if;
            end if;
        end if;
        
    end process counter_out;
    
    cnt_out <= cnt_int;
end Behavioral;
