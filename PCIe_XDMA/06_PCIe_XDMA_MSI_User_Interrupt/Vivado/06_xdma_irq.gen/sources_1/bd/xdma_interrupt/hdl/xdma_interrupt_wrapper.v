//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
//Date        : Fri Jan  1 14:18:29 2027
//Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
//Command     : generate_target xdma_interrupt_wrapper.bd
//Design      : xdma_interrupt_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module xdma_interrupt_wrapper
   (pci_exp_rxn,
    pci_exp_rxp,
    pci_exp_txn,
    pci_exp_txp,
    pcie_perst_n,
    pcie_refclk_n,
    pcie_refclk_p);
  input [3:0]pci_exp_rxn;
  input [3:0]pci_exp_rxp;
  output [3:0]pci_exp_txn;
  output [3:0]pci_exp_txp;
  input pcie_perst_n;
  input pcie_refclk_n;
  input pcie_refclk_p;

  wire [3:0]pci_exp_rxn;
  wire [3:0]pci_exp_rxp;
  wire [3:0]pci_exp_txn;
  wire [3:0]pci_exp_txp;
  wire pcie_perst_n;
  wire pcie_refclk_n;
  wire pcie_refclk_p;

  xdma_interrupt xdma_interrupt_i
       (.pci_exp_rxn(pci_exp_rxn),
        .pci_exp_rxp(pci_exp_rxp),
        .pci_exp_txn(pci_exp_txn),
        .pci_exp_txp(pci_exp_txp),
        .pcie_perst_n(pcie_perst_n),
        .pcie_refclk_n(pcie_refclk_n),
        .pcie_refclk_p(pcie_refclk_p));
endmodule
