LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
ENTITY Fibonacci_TB IS
END Fibonacci_TB;
 
ARCHITECTURE behavior OF Fibonacci_TB IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT Fibonacci
    PORT(
         clk : IN  std_logic;
         rst : IN  std_logic;
         nxt : IN  std_logic;
         Fib_Out : OUT  std_logic_vector(15 downto 0)
        );
    END COMPONENT;
    

   --Inputs
   signal clk : std_logic := '0';
   signal rst : std_logic := '1';
   signal nxt : std_logic := '0';

 	--Outputs
   signal Fib_Out : std_logic_vector(15 downto 0);

   -- Clock period definitions
   constant clk_period : time := 10 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: Fibonacci PORT MAP (
          clk => clk,
          rst => rst,
          nxt => nxt,
          Fib_Out => Fib_Out
        );

   -- Clock process definitions
   clk_process :process
   begin
		clk <= '0';
		wait for clk_period/2;
		clk <= '1';
		wait for clk_period/2;
   end process;
 

   -- Stimulus process
   stim_proc: process
   begin		
      -- hold reset state for 100 ns.
      wait for 100 ns;	

      -- sync to falling edge
      wait until falling_edge(clk);
      
      -- initial reset
      rst <= '0';
      wait for clk_period*3;
      rst <= '1';
      wait for clk_period*3;
      
      -- run circuit past freeze point
      nxt_loop: for i in 0 to 25 loop
         nxt <= '1';
         wait for clk_period*3;
         nxt <= '0';
         wait for clk_period*3; 
      end loop;
      
      -- reset after freeze
      rst <= '0';
      wait for clk_period*3;
      rst <= '1';
      wait for clk_period*3;
      
      -- restart after reset
      nxt_loop_2: for i in 0 to 5 loop
         nxt <= '1';
         wait for clk_period*3;
         nxt <= '0';
         wait for clk_period*3;
      end loop;

      -- reset in middle of computation, then restart
      nxt <= '1';
      wait for clk_period*2;
      rst <= '0';
      wait for clk_period*2;
      nxt <= '0';
      wait for clk_period*2;
      rst <= '1';
      wait for clk_period*5;
      nxt_loop_3: for i in 0 to 5 loop
         nxt <= '1';
         wait for clk_period*3;
         nxt <= '0';
         wait for clk_period*3;
      end loop;
     

      wait;
   end process;

END;
