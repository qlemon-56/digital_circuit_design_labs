library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity parameterizable_vector_adder is
    -- generic definition here
    Generic (
        num_comps: NATURAL:= 8;
        size_comps: NATURAL:= 16
    );
    
    -- port definition here
    Port ( 
        A, B : in STD_LOGIC_VECTOR ((num_comps*size_comps)-1 downto 0);
        S : out STD_LOGIC_VECTOR ((num_comps*size_comps)-1 downto 0);
        Overflow : out STD_LOGIC_VECTOR (num_comps-1 downto 0)
     );
end parameterizable_vector_adder;

architecture Behavioral of parameterizable_vector_adder is

    signal overflow_line: UNSIGNED(num_comps-1 downto 0);    
begin
    
    parameterizable_full_adder_bank: for i in 0 to num_comps-1 generate
        param_full_adder: entity work.parameterizable_full_adder
            Generic map (N => size_comps)
            Port map(
                A => A((i+1)*size_comps-1 downto i*size_comps),
                B => B((i+1)*size_comps-1 downto i*size_comps),
                S => S((i+1)*size_comps-1 downto i*size_comps),
                Cout => Overflow(i),
                Cin => '0'
            );
    end generate;

    Overflow <= STD_LOGIC_VECTOR(overflow_line);
    
end Behavioral;
