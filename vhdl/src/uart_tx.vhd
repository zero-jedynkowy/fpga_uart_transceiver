library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity uart_tx is
    port 
    (
        clk: in std_logic;
        start: in std_logic;
        tx: out std_logic;
        busy: out std_logic;
        data: in std_logic_vector(7 downto 0)
    );
end entity;

architecture behaviour of uart_tx is

    type UART_STAGE is (START_BIT, DATA_BITS, STOP_BITS, FINISH);
    signal stage: UART_STAGE := START_BIT;

    signal index: integer := 0;
    signal temporary_tx: std_logic := '1';





    signal freq_clk: integer := 27e6;
    signal baudrate: integer := 115200;
    signal max_baudrate_counter: integer := (freq_clk / baudrate) - 1;
    signal baudrate_counter: integer := 0;
    



    
    signal prev_start: std_logic := '0';
    signal transmit_flag: std_logic := '0';
    signal transmit_status: std_logic := '0';
begin

    tx <= temporary_tx;
    busy <= transmit_status;

    Transmit_and_Control: process(clk) is
    begin
        if rising_edge(clk) then

            if start = '1' and prev_start = '0' and transmit_status = '0' then
                transmit_flag <= '1';
            end if;
            prev_start <= start;

            if transmit_flag = '1' then
                if baudrate_counter = 0 and transmit_flag = '1' then
                    case stage is
                        when START_BIT => 
                            transmit_status <= '1';
                            temporary_tx <= '0';
                            stage <= DATA_BITS;
                        when DATA_BITS => 
                            temporary_tx <= data(index);
                            index <= index + 1;
                            if index = 7 then
                                index <= 0;
                                stage <= STOP_BITS;
                            else
                                index <= index + 1;
                            end if;
                        when STOP_BITS =>
                            temporary_tx <= '1';
                            stage <= FINISH;
                        when FINISH =>
                            transmit_status <= '0';
                            stage <= START_BIT;
                            transmit_flag <= '0';
                    end case;
                end if;
            end if;
        
        end if;
    end process;

    Baudrater: process(clk, transmit_flag)
    begin
        if rising_edge(clk) then
            if transmit_flag = '1' then
                if baudrate_counter >= max_baudrate_counter then
                    baudrate_counter <= 0;
                else
                    baudrate_counter <= baudrate_counter + 1;
                end if;
            else
                baudrate_counter <= 0;
            end if;
        end if;
    end process;

end architecture;