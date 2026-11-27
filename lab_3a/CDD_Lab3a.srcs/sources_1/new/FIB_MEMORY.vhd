library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- entity port mapping goes here
-- accepts clk, rst, and count signals as input
-- produces 8 bit output as fib_out

entity FIB_MEMORY is
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           count : in STD_LOGIC;
           fib_out : out STD_LOGIC_VECTOR (7 downto 0));
end FIB_MEMORY;

architecture Behavioral of FIB_MEMORY is
    
    signal rst_sig, en: STD_LOGIC := '0';
    signal address_in: UNSIGNED(3 downto 0);
begin
    
    -- instantiate rst_button component
    rst_button: entity work.DEBOUNCER Port Map(
        CLK => clk, 
        Sig => rst,
        Deb_Sig => rst_sig
    );
    
    -- instantiate enable counter button component
    cnt_button: entity work.DEBOUNCER Port Map(
        CLK => clk, 
        Sig => count,
        Deb_Sig => en
    );

    -- instantiate counter component
    counter: entity work.COUNT Port Map(
        clk => clk,
        rst => rst_sig,
        en => en,
        cnt_out => address_in        
    );
    
    -- instantiate ROM
    FIB_ROM: entity work.ROM16x8 Port Map(
        address => address_in,
        data_out => fib_out
    );
    
end Behavioral;
