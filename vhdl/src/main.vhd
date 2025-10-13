library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity main is

    port
    (
        my_clk: in std_logic;
        my_start: in std_logic;
        my_tx: out std_logic;
        my_busy: out std_logic;
        my_led: out std_logic
    );

end main;

architecture behaviour of main is
    signal counter : integer := 0;
    signal other_start: std_logic := '0';
    signal my_data: std_logic_vector(7 downto 0) := "01100001";
    signal index: integer := 1;
begin
    
    my_led <= my_busy;

    tx: entity work.uart_tx
    port map 
    (  
        clk => my_clk,
        start => other_start,
        tx => my_tx,
        busy => my_busy,
        data => my_data
    );

    process(my_clk)
        variable counter: integer := 0;
    begin
        if rising_edge(my_clk) then
            counter := counter + 1;
            if my_busy = '0' then
                case index is
                when 1 =>
                    my_data <= "01100001 ";
                when 2 =>
                    my_data <= "01100010";
                when 3 =>
                    my_data <= "01100011";
                when 4 =>
                    my_data <= "01100100";
                when 5 =>
                    my_data <= "01100101";
                    index <= 0;
                end case;
            else
--                other_start <= '0';
                index <= index + 1;
            end if;
        end if;
    end process;

end behaviour;