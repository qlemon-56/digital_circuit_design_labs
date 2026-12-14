library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use work.DigEng.ALL;
use IEEE.NUMERIC_STD.ALL;
    
entity parameterizable_debouncer is
    
    generic (DEBOUNCE_LIMIT : NATURAL:= 50000000);
    
    Port ( clk : in STD_LOGIC;
           sig : in STD_LOGIC;
           deb_sig : out STD_LOGIC);
           
end parameterizable_debouncer;

architecture Behavioral of parameterizable_debouncer is

    signal counter_en, counter_rst, Q1, Q2, Q3, edge_detector  : STD_LOGIC;
    signal param_counter_out: UNSIGNED (log2(DEBOUNCE_LIMIT) - 1 downto 0);
    
begin

    -- processes        
    DFF_1: process (clk)
    begin
        if (rising_edge(clk)) then
            Q1 <= sig;
        end if;
    end process DFF_1;
    
    DFF_2: process (clk)
    begin
        if (rising_edge(clk)) then
            Q2 <= Q1;
        end if;
    end process DFF_2;
    
    DFF_3: process (clk)
    begin
        if (rising_edge(clk)) then
            Q3 <= edge_detector;
        end if;
    end process DFF_3;
    
    -- components
    
    counter: entity work.parameterizable_counter
             generic map(LiMIT => DEBOUNCE_LIMIT)
             port map( clk => clk,
                       rst => counter_rst,
                       en => counter_en,
                       count_out => param_counter_out);
    
   -- internal signal combinational logic
   edge_detector <= '1' when param_counter_out = DEBOUNCE_LIMIT - 1 else '0';
   counter_rst <= NOT Q2;
   counter_en <= Q2 AND (NOT edge_detector);
   
   -- output signal combinational logic
   deb_sig <= edge_detector AND (NOT Q3);
   
end Behavioral;
