library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity uart_tx is
    port 
    (
        clk: in std_logic;
        start: in std_logic;
        tx: out std_logic;
        busy: out std_logic;
        data: in std_logic_vector(8 downto 0);
        parity: in std_logic;
        stop_bits: in std_logic;
        data_length: in std_logic_vector(2 downto 0)
    );
end entity;

architecture behaviour of uart_tx is

    type UART_STAGE is (START_BIT_STAGE, DATA_BITS_STAGE, PARITY_STAGE, STOP_BITS_STAGE, FINISH_STAGE);
    signal stage: UART_STAGE := START_BIT_STAGE;
    signal index: integer range 0 to 8 := 0;
    signal temporary_tx: std_logic := '1';
    signal freq_clk: integer := 27e6;
    signal baudrate: integer := 1200000;
    signal max_baudrate_counter: integer := (freq_clk / baudrate) - 1;
    signal baudrate_counter: integer := 0;
    signal prev_start: std_logic := '0';
    signal transmit_flag: std_logic := '0';
    signal is_busy: std_logic := '0';
    signal max_index: integer range 0 to 9 := 0;
    signal max_stop_bits: std_logic := '0';
    signal is_parity: std_logic := '0';
    signal parity_bit: std_logic := '1';
    
begin

    tx <= temporary_tx;
    busy <= is_busy;

    Data_Length_Setup: process(clk, max_index, is_busy, data_length) is
        variable temp: integer range 0 to 4 := 0;
    begin
        temp := to_integer(unsigned(data_length));
        if is_busy = '0' and rising_edge(clk) then
            case temp is
                when 0 =>
                    max_index <= 4;
                when 1 =>
                    max_index <= 5;
                when 2 =>
                    max_index <= 6;
                when 3 =>
                    max_index <= 7;
                when 4 =>
                    max_index <= 8;
            end case;
        end if; 
    end process;

    Parity_Setup: process(clk, is_busy) is
    begin
        if is_busy = '0' and rising_edge(clk) then
            is_parity <= parity;
        end if;
    end process;

    Stop_Bits_Setup: process(clk, is_busy) is
    begin
        if is_busy = '0' and rising_edge(clk) then
            max_stop_bits <= max_stop_bits;
        end if;
    end process;

    Transmit_and_Control: process(clk) is
        variable stop_bits_counter: std_logic := '0';
    begin
        if rising_edge(clk) then
            if start = '1' and prev_start = '0' and is_busy = '0' then
                transmit_flag <= '1';
            end if;
            prev_start <= start;
        

            if transmit_flag = '1' then
                if baudrate_counter = 0 and transmit_flag = '1' then

                    case stage is

                        when START_BIT_STAGE => 
                            is_busy <= '1';
                            temporary_tx <= '0';
                            stage <= DATA_BITS_STAGE;

                        when DATA_BITS_STAGE => 
                            temporary_tx <= data(index);
                            if is_parity = '1' and data(index) = '1' then
                                parity_bit <= not parity_bit;
                            end if;
                            if index = max_index then
                                index <= 0;
                                if is_parity = '0' then
                                    stage <= STOP_BITS_STAGE;
                                else
                                    stage <= PARITY_STAGE;
                                end if;
                            else
                                index <= index + 1;
                            end if;

                        when PARITY_STAGE =>
                            temporary_tx <= parity_bit;
                            stage <= STOP_BITS_STAGE;

                        when STOP_BITS_STAGE =>
                            temporary_tx <= '1';
                            if stop_bits = '0' or stop_bits_counter = '1' then
                                stage <= FINISH_STAGE;
                            else
                                stop_bits_counter := '1';
                            end if;
                           
                        when FINISH_STAGE =>
                            is_busy <= '0';
                            stage <= START_BIT_STAGE;
                            transmit_flag <= '0';
                            parity_bit <= '1';
                            stop_bits_counter := '0';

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