library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- entity declaration goes here
entity ROM16x8 is
    Port ( address : in UNSIGNED (3 downto 0);
           data_out : out STD_LOGIC_VECTOR (7 downto 0));
end ROM16x8;

-- architecture definition goes here
architecture Behavioral of ROM16x8 is

type ROM_ARRAY is array(0 to 15) of STD_LOGIC_VECTOR(7 downto 0);
    constant Content: ROM_ARRAY := (
        0 => b"00000000",  -- 0
        1 => b"00000001",  -- 1
        2 => b"00000001",  -- 1
        3 => b"00000010",  -- 2
        4 => b"00000011",  -- 3
        5 => b"00000101",  -- 5
        6 => b"00001000",  -- 8
        7 => b"00001101",  -- 13
        8 => b"00010101",  -- 21
        9 => b"00100010",  -- 34
        10 => b"00110111",  -- 55
        11 => b"01011001",  -- 89
        12 => b"10010000",  -- 144
        13 => b"11101001",  -- 233
        others => b"00000000"
    );

begin
    data_out <= Content(to_integer(address));

end Behavioral;
