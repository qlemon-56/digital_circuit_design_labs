library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity TENS_SEVEN_SEGMENT_DISPLAY is
    Port ( pb_1 : in STD_LOGIC;
           pb_2 : in STD_LOGIC;
           osc: in STD_LOGIC;
           seven_seg_out_units : out UNSIGNED(6 downto 0);
           seven_seg_out_tens : out UNSIGNED(6 downto 0));
end TENS_SEVEN_SEGMENT_DISPLAY;

architecture Behavioral of TENS_SEVEN_SEGMENT_DISPLAY is


    -- need to declare components first
    component debouncer is
        port(
            CLK: in STD_LOGIC;
            sig : in STD_LOGIC;
            sig_deb : out STD_LOGIC
        );
    end component;
    
    component decoder is
        port(
            decoder_input : in UNSIGNED(3 downto 0);
            decoder_output : out UNSIGNED(6 downto 0)
        );
        
    end component;
    
    component counter is
        port(
            clk: in STD_LOGIC;
            en : in STD_LOGIC;
            rst : in STD_LOGIC;
            counter_units_out : out UNSIGNED(3 downto 0);
            counter_tens_out: out UNSIGNED(3 downto 0)
        );
    
    end component;
    
    -- after declaring components they need to bound
    for all: debouncer use entity work.DEBOUNCER(Behavioral);
    for all: decoder use entity work.DECODER(Behavioral);
    for all: counter use entity work.COUNT(Behavioral);

    -- then declare internal signals
    signal units_counter_out, tens_counter_out : UNSIGNED(3 downto 0);
    signal debouncer_en, debouncer_rst: STD_LOGIC;
    
begin
    
    -- instantiate components
    count: counter Port Map(
            clk => osc,
            en => debouncer_en,
            rst => debouncer_rst,
            counter_units_out => units_counter_out,
            counter_tens_out => tens_counter_out
        );
    
    -- units decoder outputs to the units 7seg display
    units_decoder: decoder Port Map(
        decoder_input => units_counter_out,
        decoder_output => seven_seg_out_units
        );
    
    -- tens decoder outputs to the tens 7seg display
    tens_decoder: decoder Port Map(
        decoder_input => tens_counter_out,
        decoder_output => seven_seg_out_tens
        );
        
    -- first push button is for the enable signal of the counter
    debouncer_pb1: debouncer Port Map(
        sig => pb_1,
        clk => osc,
        sig_deb => debouncer_en
        );
        
    -- second push button is for the reset signal of the counter
    debouncer_pb2: debouncer Port Map(
        sig => pb_2,
        clk => osc,
        sig_deb => debouncer_rst
        );
    
end Behavioral;
