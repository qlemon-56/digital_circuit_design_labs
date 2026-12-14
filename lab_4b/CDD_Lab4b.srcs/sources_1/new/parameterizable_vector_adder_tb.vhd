library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity parameterizable_vector_adder_tb is
end parameterizable_vector_adder_tb;

architecture Behavioral of parameterizable_vector_adder_tb is
    
    constant num_comps: NATURAL := 3;
    constant size_comps: NATURAL := 8;
    signal A, B, S : STD_LOGIC_VECTOR((num_comps*size_comps)-1 downto 0):= (others => '0');
    signal Overflow: STD_LOGIC_VECTOR(num_comps-1 downto 0);
    
    -- record type holding one test case
    type test_record is record
        input_a       : STD_LOGIC_VECTOR(num_comps*size_comps-1 downto 0);
        input_b       : STD_LOGIC_VECTOR(num_comps*size_comps-1 downto 0);
        expected_s   : STD_LOGIC_VECTOR(num_comps*size_comps-1 downto 0);
        expected_ovf : STD_LOGIC_VECTOR(num_comps-1 downto 0);
    end record;

    -- array type of test cases
    type test_array is array (natural range <>) of test_record;

    -- the test vectors themselves - in this case 8 by 3
    constant tests_vector : test_array := (
        -- test 1 - all zeros
        (input_a => X"000000", input_b => X"000000", expected_s => X"000000", expected_ovf => "000"),
        -- test 2 - all ones
        (input_a => X"FFFFFF", input_b => X"FFFFFF", expected_s => X"FEFEFE", expected_ovf => "111"),
        -- test 3 -- fake check for simple overflow by one
        (input_a => X"000011", input_b => X"000000", expected_s => X"000000", expected_ovf => "001"),
        -- test 4 -- add all 0s and all 1s
        (input_a => X"000000", input_b => X"FFFFFF", expected_s => X"FFFFFF", expected_ovf => "000"), 
        -- test 5 -- test vectors 1: here I test only the 1st vector group
        (input_a => X"FF0000", input_b => X"F20000", expected_s => X"F10000", expected_ovf => "100"), 
        -- test 6 -- test vectors 2: here I test only the 2nd vector group
        (input_a => X"00E900", input_b => X"FFFFFF", expected_s => X"00DA00", expected_ovf => "010"), 
        -- test 7 -- test vectors 3: here I test only the 3rd vector group
        (input_a => X"0000A4", input_b => X"0000B8", expected_s => X"00005C", expected_ovf => "001"), 
        -- test 8 - alternating 0s and 1s
        (input_a => X"555555", input_b => X"AAAAAA", expected_s => X"FFFFFF", expected_ovf => "000")
    );
begin
    
    -- UUT instantiation
    UUT: entity work.parameterizable_vector_adder
    -- Overwrites the generics
    Generic Map (
        num_comps => num_comps,
        size_comps => size_comps
    )
    
    -- port mapping for UUT
    Port Map (
        A => A,
        B => B,
        S => S,
        Overflow => overflow
    );
    
    -- no clock process needed here
    test: process
    begin
    
        -- wait for 100ns
        wait for 100ns;
        
        -- no need for reset here as there is no reset signal
                
        -- run through the tests_vector loop and check if each test works as expected (expected results exlpained in test vector list)
         
        for i in tests_vector'range loop
            
            -- assigns val of tests_vector(i).input_a and ... .input_b to variables a and b
            a <= tests_vector(i).input_a;
            b <= tests_vector(i).input_b;
            
            wait for 20 ns;   -- multiple of period when sequential
            
            -- assert checks if results meets expectation
            assert ((s = tests_vector(i).expected_s) and 
                    (overflow = tests_vector(i).expected_ovf))
                    
                 -- prints out a message of what failed: the inputs a and b, expected outputs s and ovf, and observed outptus s and ovf
                 report "Test vector " & integer'image(i) &
                   " FAILED for inputs a=" & integer'image(to_integer(unsigned(a))) &
                   " and b=" & integer'image(to_integer(unsigned(b))) &
                   ". Expected s=" & integer'image(to_integer(unsigned(tests_vector(i).expected_s))) &
                   " and ovf=" & integer'image(to_integer(unsigned(tests_vector(i).expected_ovf))) &
                   ". Observed s=" & integer'image(to_integer(unsigned(s))) &
                   " and ovf=" & integer'image(to_integer(unsigned(overflow)))
                severity failure;
            
            -- reports for a passing test
            report "Test vector " & integer'image(i) &
               " passed for inputs a=" & integer'image(to_integer(unsigned(a))) &
               " and b=" & integer'image(to_integer(unsigned(b)));
                   
           end loop;

        -- waits indefinitely after test ends
        wait;
    end process test;
end Behavioral;
