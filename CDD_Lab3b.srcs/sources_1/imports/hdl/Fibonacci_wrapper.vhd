--Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
--Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2023.2 (win64) Build 4029153 Fri Oct 13 20:14:34 MDT 2023
--Date        : Fri Oct 24 08:25:42 2025
--Host        : UOY22X680 running 64-bit major release  (build 9200)
--Command     : generate_target Fibonacci_wrapper.bd
--Design      : Fibonacci_wrapper
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity Fibonacci_wrapper is
  port (
    Fib_Out : out STD_LOGIC_VECTOR ( 15 downto 0 );
    clk : in STD_LOGIC;
    nxt : in STD_LOGIC;
    rst : in STD_LOGIC
  );
end Fibonacci_wrapper;

architecture STRUCTURE of Fibonacci_wrapper is
  component Fibonacci is
  port (
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    nxt : in STD_LOGIC;
    Fib_Out : out STD_LOGIC_VECTOR ( 15 downto 0 )
  );
  end component Fibonacci;
begin
Fibonacci_i: component Fibonacci
     port map (
      Fib_Out(15 downto 0) => Fib_Out(15 downto 0),
      clk => clk,
      nxt => nxt,
      rst => rst
    );
end STRUCTURE;
