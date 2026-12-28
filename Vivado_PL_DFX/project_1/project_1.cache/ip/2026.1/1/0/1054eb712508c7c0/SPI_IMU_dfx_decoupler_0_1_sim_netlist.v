// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Tue Dec 15 12:06:33 2026
// Host        : tpeti-Legion-5-15AHP11 running 64-bit Ubuntu 26.04.1 LTS
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ SPI_IMU_dfx_decoupler_0_1_sim_netlist.v
// Design      : SPI_IMU_dfx_decoupler_0_1
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "SPI_IMU_dfx_decoupler_0_1,dfx_decoupler_SPI_IMU_dfx_decoupler_0_1,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "dfx_decoupler_SPI_IMU_dfx_decoupler_0_1,Vivado 2026.1" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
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
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_dfx_decoupler_SPI_IMU_dfx_decoupler_0_1 U0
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 5008)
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
