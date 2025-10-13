library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity uart_rx is
    port 
    (
        clk: in std_logic;
        rx: in std_logic;
        data: out std_logic_vector(8 downto 0);
        busy: out std_logic;
        data_length: in std_logic_vector(2 downto 0);
        parity: in std_logic;
        stop_bits: in std_logic;
        error: out std_logic
    );

end entity;

architecture behaviour of uart_rx is
    type UART_STAGE is (START_BIT_STAGE, DATA_BITS_STAGE, PARITY_STAGE, STOP_BITS_STAGE, FINISH_STAGE);
    signal stage: UART_STAGE := START_BIT_STAGE;

    signal freq_clk: integer := 27e6;
    signal baudrate: integer := 115200;
    signal max_baudrate_counter: integer := (freq_clk / baudrate) - 1;
    signal baudrate_counter: integer := 0;
    signal receive_flag: std_logic := '0';

begin
    


    Baudrater: process(clk, receive_flag) is
    begin
        if rising_edge(clk) then
            if receive_flag = '1' then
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

    Receive: process is
    begin
        if receive_flag = '0' and rx = '0' then
            receive_flag <= '1';
        end if;

        if receive_flag = '1' then
            case stage is
            when START_BIT_STAGE =>
            
            when DATA_BITS_STAGE => 


            

            end case;
        end if;

    end process;

end architecture;