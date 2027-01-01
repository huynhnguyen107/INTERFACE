//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2022.2 (win64) Build 3671981 Fri Oct 14 05:00:03 MDT 2022
//Date        : Fri Jan  1 14:18:29 2027
//Host        : LAPTOP-CHCSI1R5 running 64-bit major release  (build 9200)
//Command     : generate_target xdma_interrupt.bd
//Design      : xdma_interrupt
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "xdma_interrupt,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=xdma_interrupt,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=6,numReposBlks=6,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=1,numPkgbdBlks=0,bdsource=USER,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "xdma_interrupt.hwdef" *) 
module xdma_interrupt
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
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.PCIE_PERST_N RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.PCIE_PERST_N, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input pcie_perst_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.PCIE_REFCLK_N CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.PCIE_REFCLK_N, CLK_DOMAIN xdma_interrupt_pcie_refclk_n, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input pcie_refclk_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.PCIE_REFCLK_P CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.PCIE_REFCLK_P, CLK_DOMAIN xdma_interrupt_pcie_refclk_p, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input pcie_refclk_p;

  wire [31:0]axi_gpio_0_gpio_io_o;
  (* CONN_BUS_INFO = "axis_data_fifo_0_M_AXIS xilinx.com:interface:axis:1.0 None TDATA" *) (* DONT_TOUCH *) wire [127:0]axis_data_fifo_0_M_AXIS_TDATA;
  (* CONN_BUS_INFO = "axis_data_fifo_0_M_AXIS xilinx.com:interface:axis:1.0 None TKEEP" *) (* DONT_TOUCH *) wire [15:0]axis_data_fifo_0_M_AXIS_TKEEP;
  (* CONN_BUS_INFO = "axis_data_fifo_0_M_AXIS xilinx.com:interface:axis:1.0 None TLAST" *) (* DONT_TOUCH *) wire axis_data_fifo_0_M_AXIS_TLAST;
  (* CONN_BUS_INFO = "axis_data_fifo_0_M_AXIS xilinx.com:interface:axis:1.0 None TREADY" *) (* DONT_TOUCH *) wire axis_data_fifo_0_M_AXIS_TREADY;
  (* CONN_BUS_INFO = "axis_data_fifo_0_M_AXIS xilinx.com:interface:axis:1.0 None TVALID" *) (* DONT_TOUCH *) wire axis_data_fifo_0_M_AXIS_TVALID;
  wire [31:0]irq_timer_0_status;
  wire [0:0]irq_timer_0_usr_irq_req;
  wire [3:0]pci_exp_rxn_1;
  wire [3:0]pci_exp_rxp_1;
  wire pcie_perst_n_1;
  wire pcie_refclk_n_1;
  wire pcie_refclk_p_1;
  wire [0:0]util_ds_buf_0_IBUF_DS_ODIV2;
  wire [0:0]util_ds_buf_0_IBUF_OUT;
  wire [127:0]xdma_0_M_AXIS_H2C_0_TDATA;
  wire [15:0]xdma_0_M_AXIS_H2C_0_TKEEP;
  wire xdma_0_M_AXIS_H2C_0_TLAST;
  wire xdma_0_M_AXIS_H2C_0_TREADY;
  wire xdma_0_M_AXIS_H2C_0_TVALID;
  wire [31:0]xdma_0_M_AXI_LITE_ARADDR;
  wire xdma_0_M_AXI_LITE_ARREADY;
  wire xdma_0_M_AXI_LITE_ARVALID;
  wire [31:0]xdma_0_M_AXI_LITE_AWADDR;
  wire xdma_0_M_AXI_LITE_AWREADY;
  wire xdma_0_M_AXI_LITE_AWVALID;
  wire xdma_0_M_AXI_LITE_BREADY;
  wire [1:0]xdma_0_M_AXI_LITE_BRESP;
  wire xdma_0_M_AXI_LITE_BVALID;
  wire [31:0]xdma_0_M_AXI_LITE_RDATA;
  wire xdma_0_M_AXI_LITE_RREADY;
  wire [1:0]xdma_0_M_AXI_LITE_RRESP;
  wire xdma_0_M_AXI_LITE_RVALID;
  wire [31:0]xdma_0_M_AXI_LITE_WDATA;
  wire xdma_0_M_AXI_LITE_WREADY;
  wire [3:0]xdma_0_M_AXI_LITE_WSTRB;
  wire xdma_0_M_AXI_LITE_WVALID;
  wire xdma_0_axi_aclk;
  wire xdma_0_axi_aresetn;
  wire [3:0]xdma_0_pci_exp_txn;
  wire [3:0]xdma_0_pci_exp_txp;
  wire xdma_0_user_lnk_up;
  wire [0:0]xdma_0_usr_irq_ack;

  assign pci_exp_rxn_1 = pci_exp_rxn[3:0];
  assign pci_exp_rxp_1 = pci_exp_rxp[3:0];
  assign pci_exp_txn[3:0] = xdma_0_pci_exp_txn;
  assign pci_exp_txp[3:0] = xdma_0_pci_exp_txp;
  assign pcie_perst_n_1 = pcie_perst_n;
  assign pcie_refclk_n_1 = pcie_refclk_n;
  assign pcie_refclk_p_1 = pcie_refclk_p;
  xdma_interrupt_axi_gpio_0_0 axi_gpio_0
       (.gpio2_io_i(irq_timer_0_status),
        .gpio_io_o(axi_gpio_0_gpio_io_o),
        .s_axi_aclk(xdma_0_axi_aclk),
        .s_axi_araddr(xdma_0_M_AXI_LITE_ARADDR[8:0]),
        .s_axi_aresetn(xdma_0_axi_aresetn),
        .s_axi_arready(xdma_0_M_AXI_LITE_ARREADY),
        .s_axi_arvalid(xdma_0_M_AXI_LITE_ARVALID),
        .s_axi_awaddr(xdma_0_M_AXI_LITE_AWADDR[8:0]),
        .s_axi_awready(xdma_0_M_AXI_LITE_AWREADY),
        .s_axi_awvalid(xdma_0_M_AXI_LITE_AWVALID),
        .s_axi_bready(xdma_0_M_AXI_LITE_BREADY),
        .s_axi_bresp(xdma_0_M_AXI_LITE_BRESP),
        .s_axi_bvalid(xdma_0_M_AXI_LITE_BVALID),
        .s_axi_rdata(xdma_0_M_AXI_LITE_RDATA),
        .s_axi_rready(xdma_0_M_AXI_LITE_RREADY),
        .s_axi_rresp(xdma_0_M_AXI_LITE_RRESP),
        .s_axi_rvalid(xdma_0_M_AXI_LITE_RVALID),
        .s_axi_wdata(xdma_0_M_AXI_LITE_WDATA),
        .s_axi_wready(xdma_0_M_AXI_LITE_WREADY),
        .s_axi_wstrb(xdma_0_M_AXI_LITE_WSTRB),
        .s_axi_wvalid(xdma_0_M_AXI_LITE_WVALID));
  xdma_interrupt_axis_data_fifo_0_0 axis_data_fifo_0
       (.m_axis_tdata(axis_data_fifo_0_M_AXIS_TDATA),
        .m_axis_tkeep(axis_data_fifo_0_M_AXIS_TKEEP),
        .m_axis_tlast(axis_data_fifo_0_M_AXIS_TLAST),
        .m_axis_tready(axis_data_fifo_0_M_AXIS_TREADY),
        .m_axis_tvalid(axis_data_fifo_0_M_AXIS_TVALID),
        .s_axis_aclk(xdma_0_axi_aclk),
        .s_axis_aresetn(xdma_0_axi_aresetn),
        .s_axis_tdata(xdma_0_M_AXIS_H2C_0_TDATA),
        .s_axis_tkeep(xdma_0_M_AXIS_H2C_0_TKEEP),
        .s_axis_tlast(xdma_0_M_AXIS_H2C_0_TLAST),
        .s_axis_tready(xdma_0_M_AXIS_H2C_0_TREADY),
        .s_axis_tvalid(xdma_0_M_AXIS_H2C_0_TVALID));
  xdma_interrupt_irq_timer_0_0 irq_timer_0
       (.clk(xdma_0_axi_aclk),
        .control(axi_gpio_0_gpio_io_o),
        .resetn(xdma_0_axi_aresetn),
        .status(irq_timer_0_status),
        .usr_irq_ack(xdma_0_usr_irq_ack),
        .usr_irq_req(irq_timer_0_usr_irq_req));
  xdma_interrupt_system_ila_0_0 system_ila_0
       (.SLOT_0_AXIS_tdata(axis_data_fifo_0_M_AXIS_TDATA),
        .SLOT_0_AXIS_tkeep(axis_data_fifo_0_M_AXIS_TKEEP),
        .SLOT_0_AXIS_tlast(axis_data_fifo_0_M_AXIS_TLAST),
        .SLOT_0_AXIS_tready(axis_data_fifo_0_M_AXIS_TREADY),
        .SLOT_0_AXIS_tvalid(axis_data_fifo_0_M_AXIS_TVALID),
        .clk(xdma_0_axi_aclk),
        .probe0(axi_gpio_0_gpio_io_o),
        .probe1(xdma_0_user_lnk_up),
        .probe2(pcie_perst_n_1),
        .probe3(irq_timer_0_status),
        .probe4(xdma_0_usr_irq_ack),
        .probe5(irq_timer_0_usr_irq_req),
        .resetn(xdma_0_axi_aresetn));
  xdma_interrupt_util_ds_buf_0_0 util_ds_buf_0
       (.IBUF_DS_N(pcie_refclk_n_1),
        .IBUF_DS_ODIV2(util_ds_buf_0_IBUF_DS_ODIV2),
        .IBUF_DS_P(pcie_refclk_p_1),
        .IBUF_OUT(util_ds_buf_0_IBUF_OUT));
  xdma_interrupt_xdma_0_0 xdma_0
       (.axi_aclk(xdma_0_axi_aclk),
        .axi_aresetn(xdma_0_axi_aresetn),
        .m_axil_araddr(xdma_0_M_AXI_LITE_ARADDR),
        .m_axil_arready(xdma_0_M_AXI_LITE_ARREADY),
        .m_axil_arvalid(xdma_0_M_AXI_LITE_ARVALID),
        .m_axil_awaddr(xdma_0_M_AXI_LITE_AWADDR),
        .m_axil_awready(xdma_0_M_AXI_LITE_AWREADY),
        .m_axil_awvalid(xdma_0_M_AXI_LITE_AWVALID),
        .m_axil_bready(xdma_0_M_AXI_LITE_BREADY),
        .m_axil_bresp(xdma_0_M_AXI_LITE_BRESP),
        .m_axil_bvalid(xdma_0_M_AXI_LITE_BVALID),
        .m_axil_rdata(xdma_0_M_AXI_LITE_RDATA),
        .m_axil_rready(xdma_0_M_AXI_LITE_RREADY),
        .m_axil_rresp(xdma_0_M_AXI_LITE_RRESP),
        .m_axil_rvalid(xdma_0_M_AXI_LITE_RVALID),
        .m_axil_wdata(xdma_0_M_AXI_LITE_WDATA),
        .m_axil_wready(xdma_0_M_AXI_LITE_WREADY),
        .m_axil_wstrb(xdma_0_M_AXI_LITE_WSTRB),
        .m_axil_wvalid(xdma_0_M_AXI_LITE_WVALID),
        .m_axis_h2c_tdata_0(xdma_0_M_AXIS_H2C_0_TDATA),
        .m_axis_h2c_tkeep_0(xdma_0_M_AXIS_H2C_0_TKEEP),
        .m_axis_h2c_tlast_0(xdma_0_M_AXIS_H2C_0_TLAST),
        .m_axis_h2c_tready_0(xdma_0_M_AXIS_H2C_0_TREADY),
        .m_axis_h2c_tvalid_0(xdma_0_M_AXIS_H2C_0_TVALID),
        .pci_exp_rxn(pci_exp_rxn_1),
        .pci_exp_rxp(pci_exp_rxp_1),
        .pci_exp_txn(xdma_0_pci_exp_txn),
        .pci_exp_txp(xdma_0_pci_exp_txp),
        .s_axis_c2h_tdata_0(axis_data_fifo_0_M_AXIS_TDATA),
        .s_axis_c2h_tkeep_0(axis_data_fifo_0_M_AXIS_TKEEP),
        .s_axis_c2h_tlast_0(axis_data_fifo_0_M_AXIS_TLAST),
        .s_axis_c2h_tready_0(axis_data_fifo_0_M_AXIS_TREADY),
        .s_axis_c2h_tvalid_0(axis_data_fifo_0_M_AXIS_TVALID),
        .sys_clk(util_ds_buf_0_IBUF_DS_ODIV2),
        .sys_clk_gt(util_ds_buf_0_IBUF_OUT),
        .sys_rst_n(pcie_perst_n_1),
        .user_lnk_up(xdma_0_user_lnk_up),
        .usr_irq_ack(xdma_0_usr_irq_ack),
        .usr_irq_req(irq_timer_0_usr_irq_req));
endmodule
