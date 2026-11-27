library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Control is
    Port ( clk : in  STD_LOGIC;
           rst : in  STD_LOGIC;
           nxt : in  STD_LOGIC;
           mem_wr : out  STD_LOGIC;
           Mem_Addr : out  STD_LOGIC_VECTOR (4 downto 0);
           r1_en : out  STD_LOGIC;
           r2_en : out  STD_LOGIC;
           out_en : out  STD_LOGIC;
           Mux_Sel : out  STD_LOGIC_VECTOR (1 downto 0));
end Control;

architecture Behavioral of Control is
    
    -- required internal signals and states
    type fsm_states is (IDLE, GEN_0, GEN_1, LD_R1, LD_R2, STORE, HOLD);
    signal state, next_state: fsm_states;
    signal done, cnt_en: STD_LOGIC;
    signal count: UNSIGNED(4 downto 0);
begin

    -- STATE REGISTER FOR MY FSM
    state_assignment: process (clk) is
    begin
        if rising_edge(clk) then
            if (rst = '1') then 
                state <= IDLE;
            else 
                state <= next_state;
            end if;
        end if;
    end process state_assignment;

    -- transitions process as shown in slides
    transitions: process (nxt, done, state) is
    begin
        next_state <= state;
        case state is
            when IDLE => 
                if NXT = '1' then
                    -- do whatever
                    next_state <= GEN_0;
                end if;
            when GEN_0 =>
                if NXT = '1' then
                    next_state <= GEN_1;              
                end if;
            when GEN_1 =>
                if NXT = '1' then
                    next_state <= LD_R1;
                end if;
            when LD_R1 =>
                next_state <= LD_R2;
            when LD_R2 =>
                next_state <= STORE;
            when STORE =>
                next_state <= HOLD;
            when HOLD =>
                if NXT = '1' then
                    if done = '0' then
                        next_state <= LD_R1;
                    else
                        next_state <= GEN_0;
                    end if;
                end if;
        end case;
    end process transitions;
    
    -- assign all outputs using combinational logic at the end of the process
    mem_wr <= '0' when state = IDLE or 
                       state = LD_R1 or 
                       state = LD_R2 or
                       state = HOLD else '1'; 
    
    r1_en <= '1' when state = LD_R1 else '0';
    r2_en <= '1' when state = LD_R2 else '0';
   
    out_en <= '1' when state = GEN_0 or 
                       state = GEN_1 Or
                       state = STORE else '0';
                       
    Mux_Sel <= "10" when state = GEN_0 else 
               "11" when state = GEN_1 else
               "00" when state = STORE else "00";
                       
    cnt_en <= nxt when state = GEN_0 or
                       state = GEN_1 or
                       state = HOLD else '0';
                
    Mem_Addr <= STD_LOGIC_VECTOR(count-2) when state = LD_R1 else
                STD_LOGIC_VECTOR(count-1) when state = LD_R2 else
                STD_LOGIC_VECTOR(Count);
    
    
    -- counter process to increment the address
    count_process: process(clk)
    begin
        if (rising_edge(clk)) then
            if (rst = '1') then
                count <= (others => '0');
            else
                if (cnt_en = '1') then
                    if (count = "11000") then
                        count <= (others => '0');
                    else
                        count <= (count + 1);
                    end if;
                end if;
            end if;
        end if;
    end process count_process;
    
    -- assigns internal signals at end
    done <= '1' when count = "11000" else '0';
    
end Behavioral;

