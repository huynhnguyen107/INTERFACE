# Project : PCIe XDMA AXI GPIO
# Device  : XCKU5P-FFVB676-2-I
# Board   : XCKU5P-FMC V1.2
# PCIe    : Gen3 x4
# GT Quad : 224
# 1. PCIe Reference Clock - 100 MHz
set_property PACKAGE_PIN AB7 [get_ports {pcie_refclk_p}]
set_property PACKAGE_PIN AB6 [get_ports {pcie_refclk_n}]
create_clock -period 10.000 -name pcie_refclk [get_ports {pcie_refclk_p}]
# 2. PCIe Reset - Active Low - Bank 65
set_property PACKAGE_PIN T19 [get_ports {pcie_perst_n}]
set_property IOSTANDARD LVCMOS12 [get_ports {pcie_perst_n}]
# 3. PCIe Lane 0 - GTY Channel 3
set_property PACKAGE_PIN AB2 [get_ports {pci_exp_rxp[0]}]
set_property PACKAGE_PIN AB1 [get_ports {pci_exp_rxn[0]}]

set_property PACKAGE_PIN AC5 [get_ports {pci_exp_txp[0]}]
set_property PACKAGE_PIN AC4 [get_ports {pci_exp_txn[0]}]
# 4. PCIe Lane 1 - GTY Channel 2
set_property PACKAGE_PIN AD2 [get_ports {pci_exp_rxp[1]}]
set_property PACKAGE_PIN AD1 [get_ports {pci_exp_rxn[1]}]

set_property PACKAGE_PIN AD7 [get_ports {pci_exp_txp[1]}]
set_property PACKAGE_PIN AD6 [get_ports {pci_exp_txn[1]}]
# 5. PCIe Lane 2 - GTY Channel 1
set_property PACKAGE_PIN AE4 [get_ports {pci_exp_rxp[2]}]
set_property PACKAGE_PIN AE3 [get_ports {pci_exp_rxn[2]}]

set_property PACKAGE_PIN AE9 [get_ports {pci_exp_txp[2]}]
set_property PACKAGE_PIN AE8 [get_ports {pci_exp_txn[2]}]
# 6. PCIe Lane 3 - GTY Channel 0
set_property PACKAGE_PIN AF2 [get_ports {pci_exp_rxp[3]}]
set_property PACKAGE_PIN AF1 [get_ports {pci_exp_rxn[3]}]

set_property PACKAGE_PIN AF7 [get_ports {pci_exp_txp[3]}]
set_property PACKAGE_PIN AF6 [get_ports {pci_exp_txn[3]}]