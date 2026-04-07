// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// -------------------------------------------------------------------------------
// This file contains confidential and proprietary information
// of AMD and is protected under U.S. and international copyright
// and other intellectual property laws.
//
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// AMD, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND AMD HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) AMD shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or AMD had been advised of the
// possibility of the same.
//
// CRITICAL APPLICATIONS
// AMD products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of AMD products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
//
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
//
// DO NOT MODIFY THIS FILE.

// MODULE VLNV: xilinx.com:ip:i2s_receiver:1.0

`timescale 1ps / 1ps

`include "vivado_interfaces.svh"

module i2s_receiver_0_sv (
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_ctrl" *)
  (* X_INTERFACE_MODE = "slave s_axi_ctrl" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axi_ctrl, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 8, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 0, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
  vivado_axi4_lite_v1_0.slave s_axi_ctrl,
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 m_axis_aud" *)
  (* X_INTERFACE_MODE = "master m_axis_aud" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME m_axis_aud, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 3, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 0, HAS_TKEEP 0, HAS_TLAST 0, FREQ_HZ 100000000, PHASE 0.0, LAYERED_METADATA undef, INSERT_VIP 0" *)
  vivado_axis_v1_0.master m_axis_aud,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire s_axi_ctrl_aclk,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire s_axi_ctrl_aresetn,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire aud_mclk,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire aud_mrst,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire m_axis_aud_aclk,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire m_axis_aud_aresetn,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire irq,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire lrclk_out,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire sclk_out,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire sdata_0_in,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire sdata_1_in,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire sdata_2_in,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire sdata_3_in
);

  // interface wire assignments
  assign m_axis_aud.TDEST = 0;
  assign m_axis_aud.TKEEP = 0;
  assign m_axis_aud.TLAST = 0;
  assign m_axis_aud.TSTRB = 0;
  assign m_axis_aud.TUSER = 0;

  i2s_receiver_0 inst (
    .s_axi_ctrl_aclk(s_axi_ctrl_aclk),
    .s_axi_ctrl_aresetn(s_axi_ctrl_aresetn),
    .aud_mclk(aud_mclk),
    .aud_mrst(aud_mrst),
    .m_axis_aud_aclk(m_axis_aud_aclk),
    .m_axis_aud_aresetn(m_axis_aud_aresetn),
    .s_axi_ctrl_awvalid(s_axi_ctrl.AWVALID),
    .s_axi_ctrl_awready(s_axi_ctrl.AWREADY),
    .s_axi_ctrl_awaddr(s_axi_ctrl.AWADDR),
    .s_axi_ctrl_wvalid(s_axi_ctrl.WVALID),
    .s_axi_ctrl_wready(s_axi_ctrl.WREADY),
    .s_axi_ctrl_wdata(s_axi_ctrl.WDATA),
    .s_axi_ctrl_bvalid(s_axi_ctrl.BVALID),
    .s_axi_ctrl_bready(s_axi_ctrl.BREADY),
    .s_axi_ctrl_bresp(s_axi_ctrl.BRESP),
    .s_axi_ctrl_arvalid(s_axi_ctrl.ARVALID),
    .s_axi_ctrl_arready(s_axi_ctrl.ARREADY),
    .s_axi_ctrl_araddr(s_axi_ctrl.ARADDR),
    .s_axi_ctrl_rvalid(s_axi_ctrl.RVALID),
    .s_axi_ctrl_rready(s_axi_ctrl.RREADY),
    .s_axi_ctrl_rdata(s_axi_ctrl.RDATA),
    .s_axi_ctrl_rresp(s_axi_ctrl.RRESP),
    .irq(irq),
    .lrclk_out(lrclk_out),
    .sclk_out(sclk_out),
    .sdata_0_in(sdata_0_in),
    .sdata_1_in(sdata_1_in),
    .sdata_2_in(sdata_2_in),
    .sdata_3_in(sdata_3_in),
    .m_axis_aud_tdata(m_axis_aud.TDATA),
    .m_axis_aud_tid(m_axis_aud.TID),
    .m_axis_aud_tvalid(m_axis_aud.TVALID),
    .m_axis_aud_tready(m_axis_aud.TREADY)
  );

endmodule
