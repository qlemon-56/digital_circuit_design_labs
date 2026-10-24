library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


entity COUNT is
    -- port mappings go here
    Port ( en : in STD_LOGIC;
           rst : in STD_LOGIC;
           clk : in STD_LOGIC;
           counter_units_out : out UNSIGNED(3 downto 0);
           counter_tens_out: out UNSIGNED(3 downto 0)
           );
end COUNT;

architecture Behavioral of COUNT is
    
    -- signal declarations go here
    signal counter_int_units : UNSIGNED(3 downto 0);
    signal counter_int_tens : UNSIGNED(3 downto 0);
    signal en_ten: STD_LOGIC;

begin
    
    -- process for the units digit of the COUNT entity
    counter_out_units : process (CLK)
    begin
             
        if (rising_edge(CLK)) then -- necessary for a synchronous counter
            if (rst = '1') then --  checks if rst is high
                counter_int_units <= (others => '0');
            else
                if (en = '1') then
                    if (counter_int_units = 9) then -- checks if counter has reached the limit of 9
                        counter_int_units <= (others => '0');
                    else -- if it hasnt reached limit then just increment by 1
                        counter_int_units <= counter_int_units+1;
                    end if;
                end if;
            end if;
        end if;
        
    end process counter_out_units;
    
    
    -- process for the tens digit of the COUNT entity
    counter_out_tens : process (CLK)
    begin
        
        if (rising_edge(CLK)) then
            if (rst = '1') then -- checks if rst is high
                counter_int_tens <= (others => '0');
            else
                if (en_ten = '1') then -- uses the units counter as its enable
                    if (counter_int_tens = 9) then -- checks if counter has reached the limit of 9
                        counter_int_tens <= (others => '0');
                    else -- if it hasnt reached limit then just increment by 1
                        counter_int_tens <= counter_int_tens+1;
                    end if;
                end if;
            end if;
        end if;
        
    end process counter_out_tens;
    
    en_ten <= '1' when (counter_int_units = 9 and en = '1') else '0';
    
    -- finally set the outputs to the value of the internal signal
    counter_units_out <= counter_int_units;
    counter_tens_out <= counter_int_tens;

end Behavioral;
