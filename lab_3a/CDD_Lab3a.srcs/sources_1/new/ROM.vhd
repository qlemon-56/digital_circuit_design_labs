library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- entity declaration goes here
entity ROM16x8 is
    Port ( address : in STD_LOGIC_VECTOR (3 downto 0);
           data_out : out STD_LOGIC_VECTOR (7 downto 0));
end ROM16x8;

-- architecture definition goes here
architecture Behavioral of ROM16x8 is

type ROM_ARRAY is array(0 to 7) of STD_LOGIC_VECTOR(7 downto 0);
    constant Content: ROM_ARRAY := (
        0 => b"00000000",
        1 => b"00000000",
        2 => b"00000000",
        3 => b"00000000",
        4 => b"00000000",
        5 => b"00000000",
        6 => b"00000000",
        7 => b"00000000",
        8 => b"00000000",
        9 => b"00000000",
        10 => b"00000000",
        11 => b"00000000",
        12 => b"00000000",
        13 => b"00000000",
    
        Others => B"00000000"
    );

begin



end Behavioral;
