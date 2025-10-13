library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity main is

    port
    (
        my_clk: in std_logic;
        my_tx: out std_logic
    );

end main;

architecture behaviour of main is
    signal my_start: std_logic := '0';
    signal my_busy: std_logic := '0';
    signal my_data: std_logic_vector(8 downto 0) := (others => '0');
    signal my_parity: std_logic := '0';
    signal my_stop_bits: std_logic := '0';
    signal my_data_length: std_logic_vector(2 downto 0) := std_logic_vector(to_unsigned(3, 3));
begin
    
    my_data <= "111110000";
    my_parity <= '0';
    my_stop_bits <= '0';

    tx: entity work.uart_tx
    port map 
    (  
        clk => my_clk,
        start => my_start,
        tx => my_tx,
        busy => my_busy,
        data => my_data,
        parity => my_parity,
        stop_bits => my_stop_bits,
        data_length => my_data_length
    );

    process(my_clk) is
    begin
        if rising_edge(my_clk) then
            if my_busy = '0' then
                my_start <= '1';
            else
                my_start <= '0';
            end if;
        end if;
 
    end process;

end behaviour;