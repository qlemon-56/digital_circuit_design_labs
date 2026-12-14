library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity one_bit_full_adder is
    
    -- port definition goes here
    Port(
        addend0, addend1, carry_in: in STD_LOGIC;
        sum, carry_out: out STD_LOGIC
    );
    
end one_bit_full_adder;

architecture Behavioral of one_bit_full_adder is
    
    signal prop, gen, c_prop: STD_LOGIC;

begin
    
    gen <= addend0 and addend1;
    prop <= addend0 xor addend1;
    c_prop <= prop and carry_in;
    
    carry_out <= c_prop or gen;
    sum <= prop xor carry_in;

end Behavioral;