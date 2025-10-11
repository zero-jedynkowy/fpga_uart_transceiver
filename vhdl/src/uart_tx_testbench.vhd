library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity uart_tx_testbench is
end uart_tx_testbench;

architecture behaviour of uart_tx_testbench is
    signal clk: std_logic := '0';
    signal tx_start: std_logic := '0';
    signal tx_tx: std_logic := '0';
    signal tx_busy: std_logic;
    signal tx_data: std_logic_vector(7 downto 0);
begin

    tx: entity work.uart_tx
    port map (  
        clk => clk,
        start => tx_start,
        tx => tx_tx,
        busy => tx_busy,
        data => tx_data
    );

    clk <= not clk after 18.6 ns;
  

    process
    begin
        tx_data <= "10101010";
        wait for 30 ns;
        tx_start <= '1';
        wait for 600 ns;
        tx_data <= "00110011";
        tx_start <= '0';
        wait for 30 ns;
        tx_start <= '1';
        wait for 30 ns;     
        tx_start <= '0';
        wait for 30 ns;
        tx_start <= '1';

        
        wait;
    end process;


end behaviour;