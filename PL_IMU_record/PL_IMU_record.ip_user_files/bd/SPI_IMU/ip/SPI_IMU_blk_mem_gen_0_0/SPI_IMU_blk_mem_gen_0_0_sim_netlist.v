// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Mon Sep 28 11:40:11 2026
// Host        : tpeti-Legion-5-15AHP11 running 64-bit Ubuntu 24.04.5 LTS
// Command     : write_verilog -force -mode funcsim -rename_top SPI_IMU_blk_mem_gen_0_0 -prefix
//               SPI_IMU_blk_mem_gen_0_0_ SPI_IMU_blk_mem_gen_0_0_sim_netlist.v
// Design      : SPI_IMU_blk_mem_gen_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "SPI_IMU_blk_mem_gen_0_0,blk_mem_gen_v8_4_13,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_13,Vivado 2026.1" *) 
(* NotValidForBitStream *)
module SPI_IMU_blk_mem_gen_0_0
   (clka,
    rsta,
    ena,
    wea,
    addra,
    dina,
    douta,
    clkb,
    rstb,
    enb,
    web,
    addrb,
    dinb,
    doutb,
    rsta_busy,
    rstb_busy);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_mode = "slave BRAM_PORTA" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE BRAM_CTRL, READ_WRITE_MODE READ_WRITE, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA RST" *) input rsta;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA EN" *) input ena;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [3:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [31:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [31:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [31:0]douta;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB CLK" *) (* x_interface_mode = "slave BRAM_PORTB" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTB, MEM_ADDRESS_MODE BYTE_ADDRESS, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE BRAM_CTRL, READ_WRITE_MODE READ_WRITE, READ_LATENCY 1" *) input clkb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB RST" *) input rstb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB EN" *) input enb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB WE" *) input [3:0]web;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB ADDR" *) input [31:0]addrb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DIN" *) input [31:0]dinb;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTB DOUT" *) output [31:0]doutb;
  output rsta_busy;
  output rstb_busy;

  wire [31:0]addra;
  wire [31:0]addrb;
  wire clka;
  wire clkb;
  wire [31:0]dina;
  wire [31:0]dinb;
  wire [31:0]douta;
  wire [31:0]doutb;
  wire ena;
  wire enb;
  wire rsta;
  wire rsta_busy;
  wire rstb;
  wire rstb_busy;
  wire [3:0]wea;
  wire [3:0]web;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [31:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [31:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "32" *) 
  (* C_ADDRB_WIDTH = "32" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "8" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "0" *) 
  (* C_COUNT_36K_BRAM = "2" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "1" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "1" *) 
  (* C_EN_SHUTDOWN_PIN = "0" *) 
  (* C_EN_SLEEP_PIN = "0" *) 
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     10.7492 mW" *) 
  (* C_FAMILY = "zynq" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "1" *) 
  (* C_HAS_ENB = "1" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "1" *) 
  (* C_HAS_RSTB = "1" *) 
  (* C_HAS_SOFTECC_INPUT_REGS_A = "0" *) 
  (* C_HAS_SOFTECC_OUTPUT_REGS_B = "0" *) 
  (* C_INITA_VAL = "0" *) 
  (* C_INITB_VAL = "0" *) 
  (* C_INIT_FILE = "NONE" *) 
  (* C_INIT_FILE_NAME = "no_coe_file_loaded" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "0" *) 
  (* C_MEMORY_OPTIMIZATION = "1" *) 
  (* C_MEM_TYPE = "2" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "2048" *) 
  (* C_READ_DEPTH_B = "2048" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "32" *) 
  (* C_READ_WIDTH_B = "32" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "1" *) 
  (* C_USE_BYTE_WEA = "1" *) 
  (* C_USE_BYTE_WEB = "1" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "4" *) 
  (* C_WEB_WIDTH = "4" *) 
  (* C_WRITE_DEPTH_A = "2048" *) 
  (* C_WRITE_DEPTH_B = "2048" *) 
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "32" *) 
  (* C_WRITE_WIDTH_B = "32" *) 
  (* C_XDEVICEFAMILY = "zynq" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  SPI_IMU_blk_mem_gen_0_0_blk_mem_gen_v8_4_13 U0
       (.addra({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,addra[12:2],1'b0,1'b0}),
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,addrb[12:2],1'b0,1'b0}),
        .clka(clka),
        .clkb(clkb),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina(dina),
        .dinb(dinb),
        .douta(douta),
        .doutb(doutb),
        .eccpipece(1'b0),
        .ena(ena),
        .enb(enb),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[31:0]),
        .regcea(1'b1),
        .regceb(1'b1),
        .rsta(rsta),
        .rsta_busy(rsta_busy),
        .rstb(rstb),
        .rstb_busy(rstb_busy),
        .s_aclk(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[3:0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_dbiterr(NLW_U0_s_axi_dbiterr_UNCONNECTED),
        .s_axi_injectdbiterr(1'b0),
        .s_axi_injectsbiterr(1'b0),
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[31:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[31:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(1'b0),
        .sleep(1'b0),
        .wea(wea),
        .web(web));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2026.1"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
kZgFhM2d/jlaPzxpf6XHBAvY3udA2n90sVrL5ios3dCU6DHMG01BptGv7AEkMGv1nBWc9wOv8Ao5
MO+RYUWfJloAgvE9oz3EJHrmhQHk1oDdQ/EpnejIRbEZCjmfHUEI21gyKS6oLdkyx2gHs3HX+wks
75MnE8jDP5XEe0wRk70=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
CotVlRfEkpF8whBUKgocdcjhKyrcMEGPZvHkGVHISj+GCXwa3Gdeme07eFJpz/ZotBRm0H+nvk9U
c+cu76zAYcGZA4BB8k5S5CN9te+cdcMud4cLzxM3NWHdGuMLRnzIf+YH7ADhhyN/3GRT3GlBC9un
8gg46/rnawNHyJnmhY8sUwhYJFSC6Zp+YpCreJEMMsSSR0D4CM0VZx3eT8IWhFsOz6ekLOhifcRk
JdWdOdywGnTqpOq97/LmRPbfEGBiYB5YDEex+rP8S+WkdfZSRXRcMfIMDifCL2F9vyvALaXXU/HK
kczWE+R+OoMRMGX7ipHLpx7Q08Lk2uu9pJiE9Q==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
tZnJNN2Qmv8npxJcsUh1oNo5AcwWv4Go3b6+WqtB8cYERd3tAiuYpzM9E8x0/NSOgU2lO+XGGWqL
PXOFRGE6+vT9Uw+MMZ7IhiFhNUxakIUv/kmA/Kpo9+5Y8aWN581krtWN9KT8/ccdMg7//qZ5aT8D
c323EB+407vCn2c62Ug=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
KKZGVVr56cxydgpa10+BIppw9vsPylE78OMiTW7WTk1ML6QnGGk6Ufm83Q5BYCGjf79wKt+EDVr2
Faz5O4p7NqDjYc+6UH+r3tYhzg8ax3QQ/lL0h4ROXjjznYZN4GT3jpmEVd5M9uz0VZRUklNggvzs
aHgFve9gt7F5cG1cwxr+CFWUfKcsH6XCTrNM3UP1/Ye33LxT6qzhZVuCb4w1zybXO9K1HZRARNeE
XmaMeB1MHLiswqCVSWCi3ahqMoTIL8Nkwb7LISvYxN88qxMca/sR/Y59W48DrGDRBBzZ48hIpVXK
9wpPb6wF5zA03FsVqRSc5JxQzfKhTSxAnXSVMA==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
ywVnQUL8hRlFZUGP9Kpsx7UfX2m6K2oMp1dIrzsl1e7ahG0jDMr0uZjciYiQvVpl++f7jBR3qTGo
/E63+MEs3aH3oSmrd0H/Etz+j2FU3ASZNwvS98uACXUBPzAeEwFUuJ9/8jqLJsiNybXigf8spDDy
xB/JnUfJl4/mmyClxySXyscK3aOnErzAZ9B9i8PeHPttmRn6onzR+wukt29Z0ETtVcyKKb9JQeO5
4ipDn79/o1IPYLzFyyiP5/oKUP/4zmX/6pbiO6bdzi2kdrhBtRE6ztlUGTI0WBHPOO+nZcIlF5S4
jckQo17l4fcqBJC8p6S7fb4eyfp+IU8PFj6wDQ==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2026.1-2030.x", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
GUQu/hEzrCx6whrKX9cnRKGYwu/EkGwKC+5ZIAahvY/upngQfvNVWyz4hLS5Q+jQdoupTTPWruY8
5QnccTfRLO/UNkPmbg8atB4asCjrKgLIhzPG1pqhoH9BtKKby74jLu4vyRH0Hk9XOXkAXLos7eBX
Nudw/vzxy74RzWXjstE5NRhMqfXi+jrP7VLV+NT9AN7PZQ8SsVifNwD2P2HwGzqQT/beYW8LvNbr
bRbtDAwcCcJomfkUvNb4pYE7MuJK22aox2ar8nUAviLnxnmy/ASVSGou0mCxgkZKW88UP70HDIhl
aueFj0IyK2H6IPJM9GCgGAwEeA0w0rzI7faPlg==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
YHSFaIRKyhIVU+ZO/EyZESP/nTM928AcWJGbKx6Nxkm8PEl7yBr3z8S8G0MbToKUpAO14Ei843y2
QSES26grec+g5bQHTjG1w5mR0gi3IRbGAT8ctIbI6qe8HxLmMViuDiYNb2JRHPBhpGjx1o9s0K53
1FVtSLcIMPdvZ6vGzYYlswxXiOA7D0qdnIFeJXb/6BzeYM/ZSO3kXFNYZVuhaNU0AcFxQzxAe/sK
lx5QdNGpyfexd+UnTCdHIul+eFr91+gTUaOVHDR7qvAiX+c3k+nbn4d1gBOExbPG5xXxO9QzpWZH
pkGcv5/2mmPVGGa6bx1rd+/wxxqJYs2r4GBQhQ==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
SuOFRD2tIt83R5vOz6fwY9Uj1WJom9jlw00FrgpAa9zzHh8NDaN1pvHliEpw0RI/EXGai+RqFTtv
ODI2Qchq2R+Ohalo8v9B//WzHrQEoZOqY8ExEpKNbhp2IJiwsZKz4enjUze+QgFiZFFBQSuEtvRx
6PvI0tTjXp4d4nJZP6HbKHFzj2SEggoTEvkYm2QqrEIRu3HQ9cXOaM9B77eWbQvHHj8yGYRw4A5u
Grwq5j0VzH8/eaysSLlB32jy65hpz1XiigFMnu01jNTA/Fh2qkMYpJeiiityiftiHDGBeEi78AUU
DCNlSbHo0NgXbyxwgV82OqxM0bTJUXK6Gh6/8xgla6TEAub1vTzQH5Uche+S6QnV24o6ll5HwYyV
RoBr27Aj0mceN3MNqSTnsoEMthFh1MLmp0imxgG/6NjNFKABJTDuaGPLE9XjU59knvKP1VKk9Fp5
rI7Y3IvGFhu0bHKEhV60LLTosXWr9gzS3uKCMCb0T38cAx5GX6FcChb0

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
WC3gV9hDsJlJGDWXD9/OXXBzEn6vsr7+oOdKz7gm4Rk/FFR50y93jhYmcWd1K2InGg42AOhIHo2Z
TvhSjky9Smc6kaftDv0qbAD/y3awUgVWMhvanfJnlEuAZfoFEJGwGr9jYg55AvfvuX1rQTtKoUFi
ACZ7pJVaLnkCKFVPNuhRAQxCs7KLW7cG1ALcdtOdnRrcG3bh4dHzct2JzL2/VK03C8gPKr3uM6DE
9O0lltoTf/AzP3jfV2LZekZChJx+UY4WWMhnVCiQKoa9voReSAKbrxHl/hqJvWQiYa6CFpABdUpX
fjEHVkVIdpnVpslTz0sOxXMvpxX7F8T6O5KvOA==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Iqc6J3NDm5J0Ukvjev1H/S4Q4RmJahnBq0A8nClyXeu33t4xanh+aGq3+WcR0KQRtSZvQDrbXWvy
VpRaHzQu/lgwraB5780gv5qhqt1D3uYyerl5fx6fl2ozWlr8yZKs/qaDlktEWGF0MPUsJuYE6ZcM
72yOpO5/ynMUgwJs9FVcK5pRasgkXgOUeN1tA6mmLAiYCor4CtxoB2CGVa0z1Xsrai6cNrXCDd8I
D1f10kYi4ICIsU7uhC3hLMQ66OSpgzGDdHUq52hVB7ESc7B/fk4nrcm0mSK0cPc0un7O8vvvykdb
kA7qDovHJqWd0VWle0m3J0DvA2pKJUU4AmG51A==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Y+N5GKAwdOuN9nS/lU52Y4ZNhFpP5Eg6jiLvP1rQk7jt7v332HLd3dDgIcKOvTZ+cT2qc/fEH3km
qRW6R6MDwiTEv5NDgR96180FbWhHKmyQ/AZmvgAhcSnKARj27eDEkTFcUfN+RgRNycooCPjQ2LvE
RAHSYS+ob7G8GxymUfgoG2pJ1BZF8n98Yv+Aj+fx3pPWyFx63XYQu0VIla5KV1WkhDxakW9v4pJh
kWzHMGwdhrs9q2KAQjFgZaDXVv5oFd/wcJWXkvkbsRdm3Ok9s3OwuaW9LsKnBGReVg6ii5BR+7Za
9w0kFZHcWjmf5ns8L/rFEzHcIGqE15ZlLKYekg==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 59680)
`pragma protect data_block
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
AQ==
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
