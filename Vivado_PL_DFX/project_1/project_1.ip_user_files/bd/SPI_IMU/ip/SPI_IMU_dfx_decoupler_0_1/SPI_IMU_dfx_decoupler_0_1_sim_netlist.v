// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Tue Dec 15 12:06:34 2026
// Host        : tpeti-Legion-5-15AHP11 running 64-bit Ubuntu 26.04.1 LTS
// Command     : write_verilog -force -mode funcsim
//               /home/tpeti/V_ES_Mini_Project/Vivado_PL_DFX/project_1/project_1.gen/sources_1/bd/SPI_IMU/ip/SPI_IMU_dfx_decoupler_0_1/SPI_IMU_dfx_decoupler_0_1_sim_netlist.v
// Design      : SPI_IMU_dfx_decoupler_0_1
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "SPI_IMU_dfx_decoupler_0_1,dfx_decoupler_SPI_IMU_dfx_decoupler_0_1,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "dfx_decoupler_SPI_IMU_dfx_decoupler_0_1,Vivado 2026.1" *) 
(* NotValidForBitStream *)
module SPI_IMU_dfx_decoupler_0_1
   (s_RP_AXI_ARVALID,
    rp_RP_AXI_ARVALID,
    s_RP_AXI_ARREADY,
    rp_RP_AXI_ARREADY,
    s_RP_AXI_AWVALID,
    rp_RP_AXI_AWVALID,
    s_RP_AXI_AWREADY,
    rp_RP_AXI_AWREADY,
    s_RP_AXI_BVALID,
    rp_RP_AXI_BVALID,
    s_RP_AXI_BREADY,
    rp_RP_AXI_BREADY,
    s_RP_AXI_RVALID,
    rp_RP_AXI_RVALID,
    s_RP_AXI_RREADY,
    rp_RP_AXI_RREADY,
    s_RP_AXI_WVALID,
    rp_RP_AXI_WVALID,
    s_RP_AXI_WREADY,
    rp_RP_AXI_WREADY,
    s_RP_AXI_AWADDR,
    rp_RP_AXI_AWADDR,
    s_RP_AXI_WDATA,
    rp_RP_AXI_WDATA,
    s_RP_AXI_WSTRB,
    rp_RP_AXI_WSTRB,
    s_RP_AXI_BRESP,
    rp_RP_AXI_BRESP,
    s_RP_AXI_ARADDR,
    rp_RP_AXI_ARADDR,
    s_RP_AXI_RDATA,
    rp_RP_AXI_RDATA,
    s_RP_AXI_RRESP,
    rp_RP_AXI_RRESP,
    RP_AXI_aclk,
    RP_AXI_arstn,
    decouple,
    decouple_status);
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI ARVALID" *) (* x_interface_mode = "slave s_RP_AXI" *) (* x_interface_parameter = "XIL_INTERFACENAME s_RP_AXI, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 31, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 8, NUM_WRITE_OUTSTANDING 8, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN SPI_IMU_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, MISC.CLK_REQUIRED FALSE" *) input s_RP_AXI_ARVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI ARVALID" *) (* x_interface_mode = "master rp_RP_AXI" *) (* x_interface_parameter = "XIL_INTERFACENAME rp_RP_AXI, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 31, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN SPI_IMU_processing_system7_0_0_FCLK_CLK0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, MISC.CLK_REQUIRED FALSE" *) output rp_RP_AXI_ARVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI ARREADY" *) output s_RP_AXI_ARREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI ARREADY" *) input rp_RP_AXI_ARREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI AWVALID" *) input s_RP_AXI_AWVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI AWVALID" *) output rp_RP_AXI_AWVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI AWREADY" *) output s_RP_AXI_AWREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI AWREADY" *) input rp_RP_AXI_AWREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI BVALID" *) output s_RP_AXI_BVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI BVALID" *) input rp_RP_AXI_BVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI BREADY" *) input s_RP_AXI_BREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI BREADY" *) output rp_RP_AXI_BREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI RVALID" *) output s_RP_AXI_RVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI RVALID" *) input rp_RP_AXI_RVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI RREADY" *) input s_RP_AXI_RREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI RREADY" *) output rp_RP_AXI_RREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI WVALID" *) input s_RP_AXI_WVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI WVALID" *) output rp_RP_AXI_WVALID;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI WREADY" *) output s_RP_AXI_WREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI WREADY" *) input rp_RP_AXI_WREADY;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI AWADDR" *) input [30:0]s_RP_AXI_AWADDR;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI AWADDR" *) output [30:0]rp_RP_AXI_AWADDR;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI WDATA" *) input [31:0]s_RP_AXI_WDATA;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI WDATA" *) output [31:0]rp_RP_AXI_WDATA;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI WSTRB" *) input [3:0]s_RP_AXI_WSTRB;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI WSTRB" *) output [3:0]rp_RP_AXI_WSTRB;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI BRESP" *) output [1:0]s_RP_AXI_BRESP;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI BRESP" *) input [1:0]rp_RP_AXI_BRESP;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI ARADDR" *) input [30:0]s_RP_AXI_ARADDR;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI ARADDR" *) output [30:0]rp_RP_AXI_ARADDR;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI RDATA" *) output [31:0]s_RP_AXI_RDATA;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI RDATA" *) input [31:0]rp_RP_AXI_RDATA;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 s_RP_AXI RRESP" *) output [1:0]s_RP_AXI_RRESP;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 rp_RP_AXI RRESP" *) input [1:0]rp_RP_AXI_RRESP;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 RP_AXI_aclk_CLOCK CLK" *) (* x_interface_mode = "slave RP_AXI_aclk_CLOCK" *) (* x_interface_parameter = "XIL_INTERFACENAME RP_AXI_aclk_CLOCK, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN SPI_IMU_processing_system7_0_0_FCLK_CLK0, ASSOCIATED_BUSIF s_RP_AXI:rp_RP_AXI, ASSOCIATED_RESET RP_AXI_arstn, INSERT_VIP 0" *) input RP_AXI_aclk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 RP_AXI_arstn RST" *) (* x_interface_mode = "slave RP_AXI_arstn" *) (* x_interface_parameter = "XIL_INTERFACENAME RP_AXI_arstn, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input RP_AXI_arstn;
  input decouple;
  output decouple_status;

  wire decouple;
  wire decouple_status;
  wire [30:0]rp_RP_AXI_ARADDR;
  wire rp_RP_AXI_ARREADY;
  wire rp_RP_AXI_ARVALID;
  wire [30:0]rp_RP_AXI_AWADDR;
  wire rp_RP_AXI_AWREADY;
  wire rp_RP_AXI_AWVALID;
  wire rp_RP_AXI_BREADY;
  wire [1:0]rp_RP_AXI_BRESP;
  wire rp_RP_AXI_BVALID;
  wire [31:0]rp_RP_AXI_RDATA;
  wire rp_RP_AXI_RREADY;
  wire [1:0]rp_RP_AXI_RRESP;
  wire rp_RP_AXI_RVALID;
  wire [31:0]rp_RP_AXI_WDATA;
  wire rp_RP_AXI_WREADY;
  wire [3:0]rp_RP_AXI_WSTRB;
  wire rp_RP_AXI_WVALID;
  wire [30:0]s_RP_AXI_ARADDR;
  wire s_RP_AXI_ARREADY;
  wire s_RP_AXI_ARVALID;
  wire [30:0]s_RP_AXI_AWADDR;
  wire s_RP_AXI_AWREADY;
  wire s_RP_AXI_AWVALID;
  wire s_RP_AXI_BREADY;
  wire [1:0]s_RP_AXI_BRESP;
  wire s_RP_AXI_BVALID;
  wire [31:0]s_RP_AXI_RDATA;
  wire s_RP_AXI_RREADY;
  wire [1:0]s_RP_AXI_RRESP;
  wire s_RP_AXI_RVALID;
  wire [31:0]s_RP_AXI_WDATA;
  wire s_RP_AXI_WREADY;
  wire [3:0]s_RP_AXI_WSTRB;
  wire s_RP_AXI_WVALID;

  (* C_XDEVICEFAMILY = "zynq" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  SPI_IMU_dfx_decoupler_0_1_dfx_decoupler_SPI_IMU_dfx_decoupler_0_1 U0
       (.RP_AXI_aclk(1'b0),
        .RP_AXI_arstn(1'b0),
        .decouple(decouple),
        .decouple_status(decouple_status),
        .rp_RP_AXI_ARADDR(rp_RP_AXI_ARADDR),
        .rp_RP_AXI_ARREADY(rp_RP_AXI_ARREADY),
        .rp_RP_AXI_ARVALID(rp_RP_AXI_ARVALID),
        .rp_RP_AXI_AWADDR(rp_RP_AXI_AWADDR),
        .rp_RP_AXI_AWREADY(rp_RP_AXI_AWREADY),
        .rp_RP_AXI_AWVALID(rp_RP_AXI_AWVALID),
        .rp_RP_AXI_BREADY(rp_RP_AXI_BREADY),
        .rp_RP_AXI_BRESP(rp_RP_AXI_BRESP),
        .rp_RP_AXI_BVALID(rp_RP_AXI_BVALID),
        .rp_RP_AXI_RDATA(rp_RP_AXI_RDATA),
        .rp_RP_AXI_RREADY(rp_RP_AXI_RREADY),
        .rp_RP_AXI_RRESP(rp_RP_AXI_RRESP),
        .rp_RP_AXI_RVALID(rp_RP_AXI_RVALID),
        .rp_RP_AXI_WDATA(rp_RP_AXI_WDATA),
        .rp_RP_AXI_WREADY(rp_RP_AXI_WREADY),
        .rp_RP_AXI_WSTRB(rp_RP_AXI_WSTRB),
        .rp_RP_AXI_WVALID(rp_RP_AXI_WVALID),
        .s_RP_AXI_ARADDR(s_RP_AXI_ARADDR),
        .s_RP_AXI_ARREADY(s_RP_AXI_ARREADY),
        .s_RP_AXI_ARVALID(s_RP_AXI_ARVALID),
        .s_RP_AXI_AWADDR(s_RP_AXI_AWADDR),
        .s_RP_AXI_AWREADY(s_RP_AXI_AWREADY),
        .s_RP_AXI_AWVALID(s_RP_AXI_AWVALID),
        .s_RP_AXI_BREADY(s_RP_AXI_BREADY),
        .s_RP_AXI_BRESP(s_RP_AXI_BRESP),
        .s_RP_AXI_BVALID(s_RP_AXI_BVALID),
        .s_RP_AXI_RDATA(s_RP_AXI_RDATA),
        .s_RP_AXI_RREADY(s_RP_AXI_RREADY),
        .s_RP_AXI_RRESP(s_RP_AXI_RRESP),
        .s_RP_AXI_RVALID(s_RP_AXI_RVALID),
        .s_RP_AXI_WDATA(s_RP_AXI_WDATA),
        .s_RP_AXI_WREADY(s_RP_AXI_WREADY),
        .s_RP_AXI_WSTRB(s_RP_AXI_WSTRB),
        .s_RP_AXI_WVALID(s_RP_AXI_WVALID));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2014"
`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
ncTfx3mPNDjsTDITGATHOri1YFgE1fq6bkUVAEgSK2sTyzBRe1NqHRoKpcqxsg0FDB2FBIU0yUtR
wvwnVAkLV4sqdXyWfZMxU6b8EU3RVifsQr3ZSnJ/t8lgtaG3Se3WQvtZLQbCB7xbXhpR4vOSiM1N
mBQXdgOaRxKsMgbRV6Kzo2E9cVhV+ozJynwo0gfyaM7mgaZ3Eoxw/qIfCvi30QmQ1wjPwp33MPvn
TFxpVZd7UiDb1TDyncRrFJCMG1heXRNn0OZEa659kIwLpp3kGoSVlZ5J6BICpL9PI6Fe0ckgpSCm
QoE4A0jdBvLNjm/o3v6a5P+ZfR45BtWACgH5pA==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
ElpJLymYjUA9yPQznh1Oe3YsPglkHmAHuENq3fKeeeHezoC918JlzX6bUxswLQBQcA5tqYpfa6vO
XmqbkdCZC1fEIWSVpPPYshzPPCxgZLhAC9wQWRChM/9Q39ul1V6bSC8Dbpju4V5xqUfp5aGJ8zrH
qxDOcHXJswpSkQRU1wn59pSoGqL+XYHu4JvYsgU9cWIdk+aVRd8gcebppLTN1GpHgUqwiDjRq+qT
WuDKtcgRYimdDdCqTnRP+HoQcxAkxAFJZukkwWY/wBP9w+ld07yFOyKCbF/jfdf+EL1HLPISzQGM
9X4l/XteOs1MXomRWtv3uMTJ7x5iiAzW9V5J0QAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="cds_rsa_key", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=64)
`pragma protect key_block
GMYHU9n1UY/oXqAkV1mEusCPv0KxcYip2N7GYnTAAlY/Sc7NtwDmltxED2vMRwHalv2Cl4dQrNzu
AUkkwCkPIA==

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
oaQmQDIJuOSN/OPoI0FWNBhXJP0UscFfs0mCtQqYkZf2tGDJviRzkmwzI/7SIv22t40BouU9pXj5
f9LU2NcLPa42cc5q82vhvlE139Q0QmskwfjcjeDH+CiB/ezhiQ7enfJSbUB/MLu/ZuQ1gozDm+qV
TdVwtc8q8mPdr0+gQGtHt436nGXondXCGdCJT1bwjTN1ADEtdDa2wNWrH3gx2gv1dOiF+3kKE+99
KodpJ4qq9YXGClZitGwsRf60kwP+rD4IYHWXJYV7Rq+ZdvpwWV1QF02+nl++pxDVp0Kd5cJWn8gM
9u7PjAwe5qXS8DaOJ3LgEKUzaf9LU80FrwqnIw==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
iOT/gWJTzSCnzyHC/V0IXQNjrCtnCkLt64nyVjc5xsNWlvGKmflthiSk6eFzec7jzcW2yNolpZum
zzyoG8GnBS1gSSZyFHmPEIPB2JGBVHzEslvXIUEb3vySJUzDzm00g7UNIKrWssYEnWVeIL96bGbG
ilq+2VQzBqJ7Y0SMkyuhab9Bf780GpLEykFV6vyX7XZ+ePZjHpQNGIQN3brtjA+hTEyL8mNQIq5F
iJFp/BV4sSEP019fwx4rgr2A17MHKYWmrRjlJ0IRFuiZLv8POAxxD0qwAg3xqxe7oDdXCFrw5bL9
AV5txp6wCZbyJdOofJpNVg3S8Q5PZIjPUIPuvg==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
GK9hpdSWU9JSNxd+1rAB0pSbwsc2zcaBkWdYosTbGQxfYRU4yzQsQTh+b88KUYPzitxj5XTybYff
LPex/OKgjIverOjxXiTWXK1CtJKcQ0Byg/Qv6aGslmBtdG8rKIuZxA1cB5swlL92F9kjEo36Btnk
B/SSt7WFKc2uIbHWceM=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
oksFHJfIfYtT0w5ZtbbQj/4z4BL25PJbNN81i9oX74wf/uODD1TtKlaDPNU8htVCJ6e7egkevMcY
OD4ZpjnT80I4CsM0iuTg76Rcg3PVu5/VCXCB5iiuKQLg1HGI9YZPFO/XUpOVpfrfHRHfFCy+5v49
voD8t7S7pQkhjGriN5W3Auv9rUuT1O2Hikna9wzzeNYLX6J+iEczrDye0LcT7JKnkWW6nmbDHOoX
2eNuQ2RFILHQqmcDg7poF3OIui7+Q/lHDh79FfC8hkQJI2w1DnqX8ifDPdEwVC80ajvZ0l6AU2ZA
X32nRLq7gXg9GWkFoIfMeeb6bNJDIf6oCJirow==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
dSW4EJrVhTTCLGcQ15oFSdsLBM7FEJ93DY2vK2EznHsiwwQ4nt4hvb4391kdlIHfdhj7U0j4BWcV
Rly2lWKKr/RzyMJQse2SJOHHU1r7uFibf4OTXvFkmR8GpwurHCKvD0XM9G0PStgdpzSvAwJJlb1P
K9X7VV0UAROqnVSXODfahGr83zOTt1kzBjHuXeGtX280o/9OOLzH9iouiHnSe/sAR7yx8Kl6lxUm
t2NImsL4uhvnA6wrj1Jgb+AZ4yr2OgHpK4ULSH25CrWD/v7eKMKQiLroZTkC1EyooMSrNsOldp1D
d2byFxpDtJrzI7diUYx/iDtzxdsxxcdb09sZoQ==

`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
WqSz4moUNNs42umqDyIPYASG/vd+eWaa9sHOPkInnotnL2e88AJnoaNGCyS0dUC8JTUxgzI+E725
X0LefbrAkOr133pCOUCQSAz+yLcm1UIuPbb8RoaKmtsTV4WgdQZNEIJyGlxZpA/zAUTV3IzRucqb
zd9r9B6jTs5rG6BGxj0=

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2026.1-2030.x", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
WIeOfyOnPfPcmW1MfRYDYNMaVW7rIA9ZgxDt3ftA53/3xX1VQXPUj0tTg16QEmV98cQgbAU/MDlg
X2VDr6/Zvz7BZGxKo2/hsFgd2HmVGWaolmvdGHIHbB9um4GkXI/HUlW6k75EZ5krE1nvLQ9x2KLU
0he9xqvsrbydYs8u6U6VNRltaLKXHeKC9JGq31iz8OR7Jd05ny/jN+j+KrNYUwlxkV/qQD3E9W5l
+LaEenA34eZ7VS5rpgn5tKpd9rdyJlw46WwaiK9W5FSEMDPZsK1jZHjUcpieJO5YzUlejRuStwGm
zVivbtZ3dpOj0KDk4NLN16jJJGyQAl5m+Rg3aQ==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 5056)
`pragma protect data_block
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
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
