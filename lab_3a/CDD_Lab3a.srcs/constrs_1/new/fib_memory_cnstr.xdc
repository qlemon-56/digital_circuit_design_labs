#clk
set_property -dict { IOSTANDARD LVCMOS33 PACKAGE_PIN Y9 } [get_ports clk]

# inputs
set_property -dict { IOSTANDARD LVCMOS18 PACKAGE_PIN R16 } [get_ports {count}]
set_property -dict { IOSTANDARD LVCMOS18 PACKAGE_PIN R18 } [get_ports {rst}]

# outputs
set_property -dict { IOSTANDARD LVCMOS18 PACKAGE_PIN T22} [get_ports {fib_out[0]}]
set_property -dict { IOSTANDARD LVCMOS18 PACKAGE_PIN T21} [get_ports {fib_out[1]}]
set_property -dict { IOSTANDARD LVCMOS18 PACKAGE_PIN U22} [get_ports {fib_out[2]}]
set_property -dict { IOSTANDARD LVCMOS18 PACKAGE_PIN U21} [get_ports {fib_out[3]}]
set_property -dict { IOSTANDARD LVCMOS18 PACKAGE_PIN V22} [get_ports {fib_out[4]}]
set_property -dict { IOSTANDARD LVCMOS18 PACKAGE_PIN W22} [get_ports {fib_out[5]}]
set_property -dict { IOSTANDARD LVCMOS18 PACKAGE_PIN U19} [get_ports {fib_out[6]}]
set_property -dict { IOSTANDARD LVCMOS18 PACKAGE_PIN U14} [get_ports {fib_out[7]}]