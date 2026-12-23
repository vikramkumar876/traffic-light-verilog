
## ==========================================
## TRAFFIC LIGHT CONTROLLER
## Board: Real Digital Boolean Board
## FPGA: Spartan-7 XC7S50
## Clock: 100 MHz
## ==========================================

## CLOCK - 100 MHz


set_property -dict {PACKAGE_PIN F14 IOSTANDARD LVCMOS33} [get_ports clk]
create_clock -add -name sys_clk_pin -period 83.333 [get_ports clk]


set_property -dict {PACKAGE_PIN G15 IOSTANDARD LVCMOS33} [get_ports reset]



set_property -dict {PACKAGE_PIN L17 IOSTANDARD LVCMOS33} [get_ports {seg_n[0]}]
set_property -dict {PACKAGE_PIN L18 IOSTANDARD LVCMOS33} [get_ports {seg_n[1]}]
set_property -dict {PACKAGE_PIN M14 IOSTANDARD LVCMOS33} [get_ports {seg_n[2]}]
set_property -dict {PACKAGE_PIN N14 IOSTANDARD LVCMOS33} [get_ports {seg_n[3]}]
set_property -dict {PACKAGE_PIN M16 IOSTANDARD LVCMOS33} [get_ports {seg_n[4]}]
set_property -dict {PACKAGE_PIN M17 IOSTANDARD LVCMOS33} [get_ports {seg_n[5]}]
set_property -dict {PACKAGE_PIN M18 IOSTANDARD LVCMOS33} [get_ports {seg_n[6]}]
set_property -dict {PACKAGE_PIN N18 IOSTANDARD LVCMOS33} [get_ports {seg_n[7]}]



set_property -dict {PACKAGE_PIN P17 IOSTANDARD LVCMOS33} [get_ports {an_n[0]}]
set_property -dict {PACKAGE_PIN P18 IOSTANDARD LVCMOS33} [get_ports {an_n[1]}]
set_property -dict {PACKAGE_PIN R18 IOSTANDARD LVCMOS33} [get_ports {an_n[2]}]
set_property -dict {PACKAGE_PIN T18 IOSTANDARD LVCMOS33} [get_ports {an_n[3]}]



set_property -dict {PACKAGE_PIN P14 IOSTANDARD LVCMOS33} [get_ports {traffic_led[0]}]
set_property -dict {PACKAGE_PIN P15 IOSTANDARD LVCMOS33} [get_ports {traffic_led[1]}]
set_property -dict {PACKAGE_PIN N15 IOSTANDARD LVCMOS33} [get_ports {traffic_led[2]}]

