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

--    BAUDRATER
    constant freq_clk: integer := 27e6;
    constant baudrate: integer := 9600;
    constant max_counter: integer := (baudrate / freq_clk) - 1;
    signal inside_clk: std_logic := '0';
    signal counter: integer := 0;


--    UART TX
    type UART_STAGE is (START_BIT, DATA_BITS, STOP_BITS, FINISH);
    signal tx_tx: std_logic := '1';
    signal status: std_logic := '0';
    signal stage: UART_STAGE := START_BIT;
    signal index: integer := 0;
    

    

begin
    
    busy <= status;
    tx <= tx_tx;

    Baudrater: process(clk)
    begin
        if status = '1' then
            if counter >= max_counter then
                inside_clk <= not inside_clk;
                counter <= 0;
            else
                counter <= counter + 1;
            end if;
        else
            counter <= 0;
            inside_clk <= '0';
        end if;
    end process;

    Init: process(start, clk)

    begin 
        if rising_edge(start) and status = '0' then
            status <= '1';
        elsif stage = FINISH then
            status <= '0';
        end if;

    end process;

    Transmission: process(inside_clk)
    begin

        if rising_edge(inside_clk) and status = '1' then
            case stage is
                when START_BIT =>
                    tx_tx <= '0';
                    stage <= DATA_BITS;
                when DATA_BITS =>
                    tx_tx <= data(index);
                    index <= index + 1;
                    if index = 7 then
                        index <= 0;
                        stage <= STOP_BITS;
                    end if;
                when STOP_BITS =>
                    tx_tx <= '1';
                    stage <= FINISH;
                when FINISH =>
                    stage <= START_BIT;
            end case;
        end if;

    end process;

end architecture;