
ghdl -a uart_tx.vhd
ghdl -a uart_tx_testbench.vhd
ghdl -e uart_tx_testbench
ghdl -r uart_tx_testbench --vcd=uart_tx_testbench.vcd --stop-time=2000us
