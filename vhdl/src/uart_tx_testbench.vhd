library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use ieee.numeric_std.all;

entity uart_tx_testbench is
end uart_tx_testbench;

architecture behaviour of uart_tx_testbench is
    
    signal my_clk: std_logic := '0';
    signal my_start: std_logic := '0';
    signal my_tx: std_logic := '1';
    signal my_busy: std_logic := '0';
    signal my_data: std_logic_vector(8 downto 0) := (others => '0');
    signal my_parity: std_logic := '0';
    signal my_stop_bits: std_logic := '0';
    signal my_data_length: std_logic_vector(2 downto 0) := (others => '0');

begin

    tx: entity work.uart_tx
    port map (  
        clk => my_clk,
        start => my_start,
        tx => my_tx,
        busy => my_busy,
        data => my_data,
        parity => my_parity,
        stop_bits => my_stop_bits,
        data_length => my_data_length
    );

    my_clk <= not my_clk after 18.6 ns;
    my_data <= "111110000";
  


    

    process(my_clk) is

    begin
        if my_busy = '0' then
            case index is
            when 1 =>
                report "STOP_BITS = 0, PARITY = 0, DATA_SIZE = 8";
                my_data_length <= std_logic_vector(to_unsigned(3, 3));
                my_parity <= '0';
                my_stop_bits <= '0';
                my_start <= '1';
                index := index + 1;
            when 2 =>
            when 3 =>
            when 4 =>
            when 5 =>
            when others =>
            end case;
        else
            my_start <= '0';
        end if;






--    case index is
--    when 1 =>
--        DATA SIZE TEST
--        report "STOP_BITS = 0, PARITY = 0, DATA_SIZE = 8";
--        my_data_length <= std_logic_vector(to_unsigned(3, 3));
--        my_parity <= '0';
--        my_stop_bits <= '0';
--    when 2 =>
--        report "STOP_BITS = 0, PARITY = 0, DATA_SIZE = 5";
--        my_data_length <= std_logic_vector(to_unsigned(0, 3));
--        my_parity <= '0';
--        my_stop_bits <= '0';
--    when 3 =>
--    when 4 =>
--    when 5 =>
--    when others =>
--    end case;

    










--report "STOP_BITS = 0, PARITY = 0, DATA_SIZE = 5";
--wait for 1 us;
--my_start <= '1';
--wait for 100 us;
--my_start <= '0';

--report "STOP_BITS = 0, PARITY = 0, DATA_SIZE = 9";

--PARITY TEST
--report "STOP_BITS = 0, PARITY = 1, DATA_SIZE = 8";

--STOP BITS TEST
--report "STOP_BITS = 1, PARITY = 0, DATA_SIZE = 8";


--ALL
--report "STOP_BITS = 1, PARITY = 1, DATA_SIZE = 7";







        

end process;


end behaviour;