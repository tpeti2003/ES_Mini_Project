// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Thu Dec 10 11:46:55 2026
// Host        : tpeti-Legion-5-15AHP11 running 64-bit Ubuntu 26.04.1 LTS
// Command     : write_verilog -force -mode funcsim
//               /home/tpeti/V_ES_Mini_Project/PL_IMU_record/PL_IMU_record.gen/sources_1/bd/SPI_IMU/ip/SPI_IMU_CTRL_0_1/SPI_IMU_CTRL_0_1_sim_netlist.v
// Design      : SPI_IMU_CTRL_0_1
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "SPI_IMU_CTRL_0_1,CTRL,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "module_ref" *) 
(* x_core_info = "CTRL,Vivado 2026.1" *) 
(* NotValidForBitStream *)
module SPI_IMU_CTRL_0_1
   (clk,
    rst,
    en,
    addr1,
    data1,
    data_ready,
    cs,
    SCLK,
    MOSI,
    MISO);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input clk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 rst RST" *) (* x_interface_mode = "slave rst" *) (* x_interface_parameter = "XIL_INTERFACENAME rst, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst;
  input en;
  input [7:0]addr1;
  output [7:0]data1;
  output data_ready;
  output cs;
  output SCLK;
  output MOSI;
  input MISO;

  wire MISO;
  wire MOSI;
  wire SCLK;
  wire [7:0]addr1;
  wire clk;
  wire cs;
  wire [7:0]data1;
  wire data_ready;
  wire rst;

  SPI_IMU_CTRL_0_1_CTRL U0
       (.MISO(MISO),
        .MOSI(MOSI),
        .SCLK(SCLK),
        .addr1(addr1[6:0]),
        .clk(clk),
        .cs(cs),
        .data1(data1),
        .data_ready(data_ready),
        .rst(rst));
endmodule

(* ORIG_REF_NAME = "CTRL" *) 
module SPI_IMU_CTRL_0_1_CTRL
   (data_ready,
    cs,
    SCLK,
    MOSI,
    data1,
    clk,
    rst,
    addr1,
    MISO);
  output data_ready;
  output cs;
  output SCLK;
  output MOSI;
  output [7:0]data1;
  input clk;
  input rst;
  input [6:0]addr1;
  input MISO;

  wire \FSM_onehot_current_state[0]_i_1_n_0 ;
  wire \FSM_onehot_current_state[10]_i_1_n_0 ;
  wire \FSM_onehot_current_state[11]_i_1_n_0 ;
  wire \FSM_onehot_current_state[12]_i_1_n_0 ;
  wire \FSM_onehot_current_state[1]_i_1_n_0 ;
  wire \FSM_onehot_current_state[2]_i_1_n_0 ;
  wire \FSM_onehot_current_state[3]_i_1_n_0 ;
  wire \FSM_onehot_current_state[4]_i_1_n_0 ;
  wire \FSM_onehot_current_state[5]_i_1_n_0 ;
  wire \FSM_onehot_current_state[6]_i_1_n_0 ;
  wire \FSM_onehot_current_state[7]_i_1_n_0 ;
  wire \FSM_onehot_current_state[8]_i_1_n_0 ;
  wire \FSM_onehot_current_state[9]_i_1_n_0 ;
  wire \FSM_onehot_current_state_reg_n_0_[0] ;
  wire \FSM_onehot_current_state_reg_n_0_[10] ;
  wire \FSM_onehot_current_state_reg_n_0_[11] ;
  wire \FSM_onehot_current_state_reg_n_0_[13] ;
  wire \FSM_onehot_current_state_reg_n_0_[1] ;
  wire \FSM_onehot_current_state_reg_n_0_[2] ;
  wire \FSM_onehot_current_state_reg_n_0_[3] ;
  wire \FSM_onehot_current_state_reg_n_0_[4] ;
  wire \FSM_onehot_current_state_reg_n_0_[5] ;
  wire \FSM_onehot_current_state_reg_n_0_[6] ;
  wire \FSM_onehot_current_state_reg_n_0_[7] ;
  wire \FSM_onehot_current_state_reg_n_0_[8] ;
  wire \FSM_onehot_current_state_reg_n_0_[9] ;
  wire MISO;
  wire MOSI;
  wire SCLK;
  wire SCLK_INST_0_i_1_n_0;
  wire [6:0]addr1;
  wire [0:0]addr_reg;
  wire \addr_reg[0]_i_1_n_0 ;
  wire \addr_reg[1]_i_1_n_0 ;
  wire \addr_reg[2]_i_1_n_0 ;
  wire \addr_reg[3]_i_1_n_0 ;
  wire \addr_reg[4]_i_1_n_0 ;
  wire \addr_reg[5]_i_1_n_0 ;
  wire \addr_reg[6]_i_1_n_0 ;
  wire \addr_reg[7]_i_2_n_0 ;
  wire addr_reg_conf0;
  wire \addr_reg_conf[15]_i_1_n_0 ;
  wire [12:6]addr_reg_conf__0;
  wire clk;
  wire conf_flag;
  wire conf_flag_i_1_n_0;
  wire \count[0]_i_1_n_0 ;
  wire \count[1]_i_1_n_0 ;
  wire \count[2]_i_1_n_0 ;
  wire \count[2]_i_2_n_0 ;
  wire [0:0]count_conf;
  wire \count_conf[0]_i_1_n_0 ;
  wire \count_conf[1]_i_1_n_0 ;
  wire \count_conf[1]_i_2_n_0 ;
  wire \count_conf[2]_i_1_n_0 ;
  wire \count_conf[3]_i_2_n_0 ;
  wire \count_conf[3]_i_3_n_0 ;
  wire \count_conf_reg_n_0_[0] ;
  wire \count_conf_reg_n_0_[1] ;
  wire \count_conf_reg_n_0_[2] ;
  wire \count_conf_reg_n_0_[3] ;
  wire \count_reg_n_0_[0] ;
  wire \count_reg_n_0_[1] ;
  wire \count_reg_n_0_[2] ;
  wire cs;
  wire [7:0]data1;
  wire data_ready;
  wire [0:0]data_reg;
  wire \data_reg[0]_i_1_n_0 ;
  wire \data_reg[1]_i_1_n_0 ;
  wire \data_reg[2]_i_1_n_0 ;
  wire \data_reg[3]_i_1_n_0 ;
  wire \data_reg[4]_i_1_n_0 ;
  wire \data_reg[5]_i_1_n_0 ;
  wire \data_reg[6]_i_1_n_0 ;
  wire \data_reg[7]_i_2_n_0 ;
  wire \data_reg_reg_n_0_[7] ;
  wire [7:1]in10;
  wire [15:3]in11;
  wire [7:1]in13;
  wire p_0_in;
  wire p_1_in;
  wire rst;

  LUT6 #(
    .INIT(64'hAEAAAAAAAAAAAAAA)) 
    \FSM_onehot_current_state[0]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[13] ),
        .I1(\count_conf_reg_n_0_[3] ),
        .I2(\count_conf_reg_n_0_[0] ),
        .I3(\count_conf_reg_n_0_[2] ),
        .I4(\count_conf_reg_n_0_[1] ),
        .I5(\FSM_onehot_current_state_reg_n_0_[7] ),
        .O(\FSM_onehot_current_state[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hEAAA2AAA)) 
    \FSM_onehot_current_state[10]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[10] ),
        .I1(\count_reg_n_0_[1] ),
        .I2(\count_reg_n_0_[0] ),
        .I3(\count_reg_n_0_[2] ),
        .I4(\FSM_onehot_current_state_reg_n_0_[9] ),
        .O(\FSM_onehot_current_state[10]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'hEAAA2AAA)) 
    \FSM_onehot_current_state[11]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[11] ),
        .I1(\count_reg_n_0_[1] ),
        .I2(\count_reg_n_0_[0] ),
        .I3(\count_reg_n_0_[2] ),
        .I4(\FSM_onehot_current_state_reg_n_0_[10] ),
        .O(\FSM_onehot_current_state[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \FSM_onehot_current_state[12]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[11] ),
        .I1(\count_reg_n_0_[2] ),
        .I2(\count_reg_n_0_[0] ),
        .I3(\count_reg_n_0_[1] ),
        .O(\FSM_onehot_current_state[12]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \FSM_onehot_current_state[1]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[0] ),
        .I1(conf_flag),
        .O(\FSM_onehot_current_state[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBFFFFFFFAAAAAAAA)) 
    \FSM_onehot_current_state[2]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[1] ),
        .I1(\count_conf_reg_n_0_[3] ),
        .I2(\count_conf_reg_n_0_[2] ),
        .I3(\count_conf_reg_n_0_[1] ),
        .I4(\count_conf_reg_n_0_[0] ),
        .I5(\FSM_onehot_current_state_reg_n_0_[2] ),
        .O(\FSM_onehot_current_state[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hCAAAAAAA8AAAAAAA)) 
    \FSM_onehot_current_state[3]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[3] ),
        .I1(\count_conf_reg_n_0_[0] ),
        .I2(\count_conf_reg_n_0_[1] ),
        .I3(\count_conf_reg_n_0_[2] ),
        .I4(\count_conf_reg_n_0_[3] ),
        .I5(\FSM_onehot_current_state_reg_n_0_[2] ),
        .O(\FSM_onehot_current_state[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAEAAAAAAA2AAAAAA)) 
    \FSM_onehot_current_state[4]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[4] ),
        .I1(\count_conf_reg_n_0_[3] ),
        .I2(\count_conf_reg_n_0_[0] ),
        .I3(\count_conf_reg_n_0_[2] ),
        .I4(\count_conf_reg_n_0_[1] ),
        .I5(\FSM_onehot_current_state_reg_n_0_[3] ),
        .O(\FSM_onehot_current_state[4]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00800000)) 
    \FSM_onehot_current_state[5]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[4] ),
        .I1(\count_conf_reg_n_0_[1] ),
        .I2(\count_conf_reg_n_0_[2] ),
        .I3(\count_conf_reg_n_0_[0] ),
        .I4(\count_conf_reg_n_0_[3] ),
        .O(\FSM_onehot_current_state[5]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBFFFFFFFAAAAAAAA)) 
    \FSM_onehot_current_state[6]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[5] ),
        .I1(\count_conf_reg_n_0_[3] ),
        .I2(\count_conf_reg_n_0_[2] ),
        .I3(\count_conf_reg_n_0_[1] ),
        .I4(\count_conf_reg_n_0_[0] ),
        .I5(\FSM_onehot_current_state_reg_n_0_[6] ),
        .O(\FSM_onehot_current_state[6]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hCAAAAAAA8AAAAAAA)) 
    \FSM_onehot_current_state[7]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[7] ),
        .I1(\count_conf_reg_n_0_[0] ),
        .I2(\count_conf_reg_n_0_[1] ),
        .I3(\count_conf_reg_n_0_[2] ),
        .I4(\count_conf_reg_n_0_[3] ),
        .I5(\FSM_onehot_current_state_reg_n_0_[6] ),
        .O(\FSM_onehot_current_state[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \FSM_onehot_current_state[8]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[0] ),
        .I1(conf_flag),
        .O(\FSM_onehot_current_state[8]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hBFFFAAAA)) 
    \FSM_onehot_current_state[9]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[8] ),
        .I1(\count_reg_n_0_[1] ),
        .I2(\count_reg_n_0_[0] ),
        .I3(\count_reg_n_0_[2] ),
        .I4(\FSM_onehot_current_state_reg_n_0_[9] ),
        .O(\FSM_onehot_current_state[9]_i_1_n_0 ));
  (* FSM_ENCODED_STATES = "s3:00010000000000,s4:00100000000000,s_conf2_3:00000010000000,s2:00001000000000,s_conf2_1:00000000100000,s_conf2_2:00000001000000,s_conf_gap:00000000010000,s1:00000100000000,s0:00000000000001,s_conf_3:00000000001000,s_conf_1:00000000000010,s6:10000000000000,s_conf_2:00000000000100,s5:01000000000000" *) 
  FDPE #(
    .INIT(1'b1)) 
    \FSM_onehot_current_state_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\FSM_onehot_current_state[0]_i_1_n_0 ),
        .PRE(rst),
        .Q(\FSM_onehot_current_state_reg_n_0_[0] ));
  (* FSM_ENCODED_STATES = "s3:00010000000000,s4:00100000000000,s_conf2_3:00000010000000,s2:00001000000000,s_conf2_1:00000000100000,s_conf2_2:00000001000000,s_conf_gap:00000000010000,s1:00000100000000,s0:00000000000001,s_conf_3:00000000001000,s_conf_1:00000000000010,s6:10000000000000,s_conf_2:00000000000100,s5:01000000000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_current_state_reg[10] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\FSM_onehot_current_state[10]_i_1_n_0 ),
        .Q(\FSM_onehot_current_state_reg_n_0_[10] ));
  (* FSM_ENCODED_STATES = "s3:00010000000000,s4:00100000000000,s_conf2_3:00000010000000,s2:00001000000000,s_conf2_1:00000000100000,s_conf2_2:00000001000000,s_conf_gap:00000000010000,s1:00000100000000,s0:00000000000001,s_conf_3:00000000001000,s_conf_1:00000000000010,s6:10000000000000,s_conf_2:00000000000100,s5:01000000000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_current_state_reg[11] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\FSM_onehot_current_state[11]_i_1_n_0 ),
        .Q(\FSM_onehot_current_state_reg_n_0_[11] ));
  (* FSM_ENCODED_STATES = "s3:00010000000000,s4:00100000000000,s_conf2_3:00000010000000,s2:00001000000000,s_conf2_1:00000000100000,s_conf2_2:00000001000000,s_conf_gap:00000000010000,s1:00000100000000,s0:00000000000001,s_conf_3:00000000001000,s_conf_1:00000000000010,s6:10000000000000,s_conf_2:00000000000100,s5:01000000000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_current_state_reg[12] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\FSM_onehot_current_state[12]_i_1_n_0 ),
        .Q(data_ready));
  (* FSM_ENCODED_STATES = "s3:00010000000000,s4:00100000000000,s_conf2_3:00000010000000,s2:00001000000000,s_conf2_1:00000000100000,s_conf2_2:00000001000000,s_conf_gap:00000000010000,s1:00000100000000,s0:00000000000001,s_conf_3:00000000001000,s_conf_1:00000000000010,s6:10000000000000,s_conf_2:00000000000100,s5:01000000000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_current_state_reg[13] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(data_ready),
        .Q(\FSM_onehot_current_state_reg_n_0_[13] ));
  (* FSM_ENCODED_STATES = "s3:00010000000000,s4:00100000000000,s_conf2_3:00000010000000,s2:00001000000000,s_conf2_1:00000000100000,s_conf2_2:00000001000000,s_conf_gap:00000000010000,s1:00000100000000,s0:00000000000001,s_conf_3:00000000001000,s_conf_1:00000000000010,s6:10000000000000,s_conf_2:00000000000100,s5:01000000000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_current_state_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\FSM_onehot_current_state[1]_i_1_n_0 ),
        .Q(\FSM_onehot_current_state_reg_n_0_[1] ));
  (* FSM_ENCODED_STATES = "s3:00010000000000,s4:00100000000000,s_conf2_3:00000010000000,s2:00001000000000,s_conf2_1:00000000100000,s_conf2_2:00000001000000,s_conf_gap:00000000010000,s1:00000100000000,s0:00000000000001,s_conf_3:00000000001000,s_conf_1:00000000000010,s6:10000000000000,s_conf_2:00000000000100,s5:01000000000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_current_state_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\FSM_onehot_current_state[2]_i_1_n_0 ),
        .Q(\FSM_onehot_current_state_reg_n_0_[2] ));
  (* FSM_ENCODED_STATES = "s3:00010000000000,s4:00100000000000,s_conf2_3:00000010000000,s2:00001000000000,s_conf2_1:00000000100000,s_conf2_2:00000001000000,s_conf_gap:00000000010000,s1:00000100000000,s0:00000000000001,s_conf_3:00000000001000,s_conf_1:00000000000010,s6:10000000000000,s_conf_2:00000000000100,s5:01000000000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_current_state_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\FSM_onehot_current_state[3]_i_1_n_0 ),
        .Q(\FSM_onehot_current_state_reg_n_0_[3] ));
  (* FSM_ENCODED_STATES = "s3:00010000000000,s4:00100000000000,s_conf2_3:00000010000000,s2:00001000000000,s_conf2_1:00000000100000,s_conf2_2:00000001000000,s_conf_gap:00000000010000,s1:00000100000000,s0:00000000000001,s_conf_3:00000000001000,s_conf_1:00000000000010,s6:10000000000000,s_conf_2:00000000000100,s5:01000000000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_current_state_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\FSM_onehot_current_state[4]_i_1_n_0 ),
        .Q(\FSM_onehot_current_state_reg_n_0_[4] ));
  (* FSM_ENCODED_STATES = "s3:00010000000000,s4:00100000000000,s_conf2_3:00000010000000,s2:00001000000000,s_conf2_1:00000000100000,s_conf2_2:00000001000000,s_conf_gap:00000000010000,s1:00000100000000,s0:00000000000001,s_conf_3:00000000001000,s_conf_1:00000000000010,s6:10000000000000,s_conf_2:00000000000100,s5:01000000000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_current_state_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\FSM_onehot_current_state[5]_i_1_n_0 ),
        .Q(\FSM_onehot_current_state_reg_n_0_[5] ));
  (* FSM_ENCODED_STATES = "s3:00010000000000,s4:00100000000000,s_conf2_3:00000010000000,s2:00001000000000,s_conf2_1:00000000100000,s_conf2_2:00000001000000,s_conf_gap:00000000010000,s1:00000100000000,s0:00000000000001,s_conf_3:00000000001000,s_conf_1:00000000000010,s6:10000000000000,s_conf_2:00000000000100,s5:01000000000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_current_state_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\FSM_onehot_current_state[6]_i_1_n_0 ),
        .Q(\FSM_onehot_current_state_reg_n_0_[6] ));
  (* FSM_ENCODED_STATES = "s3:00010000000000,s4:00100000000000,s_conf2_3:00000010000000,s2:00001000000000,s_conf2_1:00000000100000,s_conf2_2:00000001000000,s_conf_gap:00000000010000,s1:00000100000000,s0:00000000000001,s_conf_3:00000000001000,s_conf_1:00000000000010,s6:10000000000000,s_conf_2:00000000000100,s5:01000000000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_current_state_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\FSM_onehot_current_state[7]_i_1_n_0 ),
        .Q(\FSM_onehot_current_state_reg_n_0_[7] ));
  (* FSM_ENCODED_STATES = "s3:00010000000000,s4:00100000000000,s_conf2_3:00000010000000,s2:00001000000000,s_conf2_1:00000000100000,s_conf2_2:00000001000000,s_conf_gap:00000000010000,s1:00000100000000,s0:00000000000001,s_conf_3:00000000001000,s_conf_1:00000000000010,s6:10000000000000,s_conf_2:00000000000100,s5:01000000000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_current_state_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\FSM_onehot_current_state[8]_i_1_n_0 ),
        .Q(\FSM_onehot_current_state_reg_n_0_[8] ));
  (* FSM_ENCODED_STATES = "s3:00010000000000,s4:00100000000000,s_conf2_3:00000010000000,s2:00001000000000,s_conf2_1:00000000100000,s_conf2_2:00000001000000,s_conf_gap:00000000010000,s1:00000100000000,s0:00000000000001,s_conf_3:00000000001000,s_conf_1:00000000000010,s6:10000000000000,s_conf_2:00000000000100,s5:01000000000000" *) 
  FDCE #(
    .INIT(1'b0)) 
    \FSM_onehot_current_state_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\FSM_onehot_current_state[9]_i_1_n_0 ),
        .Q(\FSM_onehot_current_state_reg_n_0_[9] ));
  LUT5 #(
    .INIT(32'hFFF88888)) 
    MOSI_INST_0
       (.I0(p_1_in),
        .I1(\FSM_onehot_current_state_reg_n_0_[9] ),
        .I2(\FSM_onehot_current_state_reg_n_0_[2] ),
        .I3(\FSM_onehot_current_state_reg_n_0_[6] ),
        .I4(p_0_in),
        .O(MOSI));
  LUT6 #(
    .INIT(64'hFFFFFFFF55555554)) 
    SCLK_INST_0
       (.I0(clk),
        .I1(\FSM_onehot_current_state_reg_n_0_[9] ),
        .I2(\FSM_onehot_current_state_reg_n_0_[11] ),
        .I3(\FSM_onehot_current_state_reg_n_0_[6] ),
        .I4(\FSM_onehot_current_state_reg_n_0_[2] ),
        .I5(SCLK_INST_0_i_1_n_0),
        .O(SCLK));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    SCLK_INST_0_i_1
       (.I0(\FSM_onehot_current_state_reg_n_0_[7] ),
        .I1(\FSM_onehot_current_state_reg_n_0_[3] ),
        .I2(data_ready),
        .I3(\FSM_onehot_current_state_reg_n_0_[13] ),
        .I4(\FSM_onehot_current_state_reg_n_0_[10] ),
        .O(SCLK_INST_0_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hEA)) 
    \addr_reg[0]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[0] ),
        .I1(addr1[0]),
        .I2(\FSM_onehot_current_state_reg_n_0_[8] ),
        .O(\addr_reg[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFF888)) 
    \addr_reg[1]_i_1 
       (.I0(in13[1]),
        .I1(\FSM_onehot_current_state_reg_n_0_[9] ),
        .I2(\FSM_onehot_current_state_reg_n_0_[8] ),
        .I3(addr1[1]),
        .I4(\FSM_onehot_current_state_reg_n_0_[0] ),
        .O(\addr_reg[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFF888)) 
    \addr_reg[2]_i_1 
       (.I0(in13[2]),
        .I1(\FSM_onehot_current_state_reg_n_0_[9] ),
        .I2(\FSM_onehot_current_state_reg_n_0_[8] ),
        .I3(addr1[2]),
        .I4(\FSM_onehot_current_state_reg_n_0_[0] ),
        .O(\addr_reg[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFF888)) 
    \addr_reg[3]_i_1 
       (.I0(in13[3]),
        .I1(\FSM_onehot_current_state_reg_n_0_[9] ),
        .I2(\FSM_onehot_current_state_reg_n_0_[8] ),
        .I3(addr1[3]),
        .I4(\FSM_onehot_current_state_reg_n_0_[0] ),
        .O(\addr_reg[3]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFF888)) 
    \addr_reg[4]_i_1 
       (.I0(in13[4]),
        .I1(\FSM_onehot_current_state_reg_n_0_[9] ),
        .I2(\FSM_onehot_current_state_reg_n_0_[8] ),
        .I3(addr1[4]),
        .I4(\FSM_onehot_current_state_reg_n_0_[0] ),
        .O(\addr_reg[4]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFF888)) 
    \addr_reg[5]_i_1 
       (.I0(in13[5]),
        .I1(\FSM_onehot_current_state_reg_n_0_[9] ),
        .I2(\FSM_onehot_current_state_reg_n_0_[8] ),
        .I3(addr1[5]),
        .I4(\FSM_onehot_current_state_reg_n_0_[0] ),
        .O(\addr_reg[5]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFF888)) 
    \addr_reg[6]_i_1 
       (.I0(in13[6]),
        .I1(\FSM_onehot_current_state_reg_n_0_[9] ),
        .I2(\FSM_onehot_current_state_reg_n_0_[8] ),
        .I3(addr1[6]),
        .I4(\FSM_onehot_current_state_reg_n_0_[0] ),
        .O(\addr_reg[6]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hFE)) 
    \addr_reg[7]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[9] ),
        .I1(\FSM_onehot_current_state_reg_n_0_[8] ),
        .I2(\FSM_onehot_current_state_reg_n_0_[0] ),
        .O(addr_reg));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \addr_reg[7]_i_2 
       (.I0(in13[7]),
        .I1(\FSM_onehot_current_state_reg_n_0_[8] ),
        .I2(\FSM_onehot_current_state_reg_n_0_[0] ),
        .O(\addr_reg[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00000000FFFFFFFE)) 
    \addr_reg_conf[12]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[2] ),
        .I1(\FSM_onehot_current_state_reg_n_0_[6] ),
        .I2(\FSM_onehot_current_state_reg_n_0_[0] ),
        .I3(\FSM_onehot_current_state_reg_n_0_[5] ),
        .I4(\FSM_onehot_current_state_reg_n_0_[1] ),
        .I5(rst),
        .O(addr_reg_conf0));
  LUT5 #(
    .INIT(32'hFFFEEEEE)) 
    \addr_reg_conf[12]_i_2 
       (.I0(\FSM_onehot_current_state_reg_n_0_[5] ),
        .I1(\FSM_onehot_current_state_reg_n_0_[1] ),
        .I2(\FSM_onehot_current_state_reg_n_0_[2] ),
        .I3(\FSM_onehot_current_state_reg_n_0_[6] ),
        .I4(in11[12]),
        .O(addr_reg_conf__0[12]));
  LUT6 #(
    .INIT(64'h0000000000005554)) 
    \addr_reg_conf[15]_i_1 
       (.I0(rst),
        .I1(\FSM_onehot_current_state_reg_n_0_[1] ),
        .I2(\FSM_onehot_current_state_reg_n_0_[5] ),
        .I3(\FSM_onehot_current_state_reg_n_0_[0] ),
        .I4(\FSM_onehot_current_state_reg_n_0_[6] ),
        .I5(\FSM_onehot_current_state_reg_n_0_[2] ),
        .O(\addr_reg_conf[15]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hFFFEEEEE)) 
    \addr_reg_conf[6]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[5] ),
        .I1(\FSM_onehot_current_state_reg_n_0_[1] ),
        .I2(\FSM_onehot_current_state_reg_n_0_[2] ),
        .I3(\FSM_onehot_current_state_reg_n_0_[6] ),
        .I4(in11[6]),
        .O(addr_reg_conf__0[6]));
  LUT4 #(
    .INIT(16'hFEAA)) 
    \addr_reg_conf[8]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[5] ),
        .I1(\FSM_onehot_current_state_reg_n_0_[2] ),
        .I2(\FSM_onehot_current_state_reg_n_0_[6] ),
        .I3(in11[8]),
        .O(addr_reg_conf__0[8]));
  FDRE #(
    .INIT(1'b0)) 
    \addr_reg_conf_reg[10] 
       (.C(clk),
        .CE(addr_reg_conf0),
        .D(in11[10]),
        .Q(in11[11]),
        .R(\addr_reg_conf[15]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \addr_reg_conf_reg[11] 
       (.C(clk),
        .CE(addr_reg_conf0),
        .D(in11[11]),
        .Q(in11[12]),
        .R(\addr_reg_conf[15]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \addr_reg_conf_reg[12] 
       (.C(clk),
        .CE(addr_reg_conf0),
        .D(addr_reg_conf__0[12]),
        .Q(in11[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \addr_reg_conf_reg[13] 
       (.C(clk),
        .CE(addr_reg_conf0),
        .D(in11[13]),
        .Q(in11[14]),
        .R(\addr_reg_conf[15]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \addr_reg_conf_reg[14] 
       (.C(clk),
        .CE(addr_reg_conf0),
        .D(in11[14]),
        .Q(in11[15]),
        .R(\addr_reg_conf[15]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \addr_reg_conf_reg[15] 
       (.C(clk),
        .CE(addr_reg_conf0),
        .D(in11[15]),
        .Q(p_0_in),
        .R(\addr_reg_conf[15]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \addr_reg_conf_reg[2] 
       (.C(clk),
        .CE(addr_reg_conf0),
        .D(\FSM_onehot_current_state_reg_n_0_[5] ),
        .Q(in11[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \addr_reg_conf_reg[3] 
       (.C(clk),
        .CE(addr_reg_conf0),
        .D(in11[3]),
        .Q(in11[4]),
        .R(\addr_reg_conf[15]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \addr_reg_conf_reg[4] 
       (.C(clk),
        .CE(addr_reg_conf0),
        .D(in11[4]),
        .Q(in11[5]),
        .R(\addr_reg_conf[15]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \addr_reg_conf_reg[5] 
       (.C(clk),
        .CE(addr_reg_conf0),
        .D(in11[5]),
        .Q(in11[6]),
        .R(\addr_reg_conf[15]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \addr_reg_conf_reg[6] 
       (.C(clk),
        .CE(addr_reg_conf0),
        .D(addr_reg_conf__0[6]),
        .Q(in11[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \addr_reg_conf_reg[7] 
       (.C(clk),
        .CE(addr_reg_conf0),
        .D(in11[7]),
        .Q(in11[8]),
        .R(\addr_reg_conf[15]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \addr_reg_conf_reg[8] 
       (.C(clk),
        .CE(addr_reg_conf0),
        .D(addr_reg_conf__0[8]),
        .Q(in11[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \addr_reg_conf_reg[9] 
       (.C(clk),
        .CE(addr_reg_conf0),
        .D(in11[9]),
        .Q(in11[10]),
        .R(\addr_reg_conf[15]_i_1_n_0 ));
  FDCE \addr_reg_reg[0] 
       (.C(clk),
        .CE(addr_reg),
        .CLR(rst),
        .D(\addr_reg[0]_i_1_n_0 ),
        .Q(in13[1]));
  FDCE \addr_reg_reg[1] 
       (.C(clk),
        .CE(addr_reg),
        .CLR(rst),
        .D(\addr_reg[1]_i_1_n_0 ),
        .Q(in13[2]));
  FDCE \addr_reg_reg[2] 
       (.C(clk),
        .CE(addr_reg),
        .CLR(rst),
        .D(\addr_reg[2]_i_1_n_0 ),
        .Q(in13[3]));
  FDCE \addr_reg_reg[3] 
       (.C(clk),
        .CE(addr_reg),
        .CLR(rst),
        .D(\addr_reg[3]_i_1_n_0 ),
        .Q(in13[4]));
  FDCE \addr_reg_reg[4] 
       (.C(clk),
        .CE(addr_reg),
        .CLR(rst),
        .D(\addr_reg[4]_i_1_n_0 ),
        .Q(in13[5]));
  FDCE \addr_reg_reg[5] 
       (.C(clk),
        .CE(addr_reg),
        .CLR(rst),
        .D(\addr_reg[5]_i_1_n_0 ),
        .Q(in13[6]));
  FDCE \addr_reg_reg[6] 
       (.C(clk),
        .CE(addr_reg),
        .CLR(rst),
        .D(\addr_reg[6]_i_1_n_0 ),
        .Q(in13[7]));
  FDCE \addr_reg_reg[7] 
       (.C(clk),
        .CE(addr_reg),
        .CLR(rst),
        .D(\addr_reg[7]_i_2_n_0 ),
        .Q(p_1_in));
  LUT6 #(
    .INIT(64'hFFFFFFFF00800000)) 
    conf_flag_i_1
       (.I0(\FSM_onehot_current_state_reg_n_0_[7] ),
        .I1(\count_conf_reg_n_0_[1] ),
        .I2(\count_conf_reg_n_0_[2] ),
        .I3(\count_conf_reg_n_0_[0] ),
        .I4(\count_conf_reg_n_0_[3] ),
        .I5(conf_flag),
        .O(conf_flag_i_1_n_0));
  FDCE #(
    .INIT(1'b0)) 
    conf_flag_reg
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(conf_flag_i_1_n_0),
        .Q(conf_flag));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h0001FFFC)) 
    \count[0]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[0] ),
        .I1(\FSM_onehot_current_state_reg_n_0_[11] ),
        .I2(\FSM_onehot_current_state_reg_n_0_[9] ),
        .I3(\FSM_onehot_current_state_reg_n_0_[10] ),
        .I4(\count_reg_n_0_[0] ),
        .O(\count[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h55555553AAAAAAA0)) 
    \count[1]_i_1 
       (.I0(\count_reg_n_0_[0] ),
        .I1(\FSM_onehot_current_state_reg_n_0_[0] ),
        .I2(\FSM_onehot_current_state_reg_n_0_[11] ),
        .I3(\FSM_onehot_current_state_reg_n_0_[9] ),
        .I4(\FSM_onehot_current_state_reg_n_0_[10] ),
        .I5(\count_reg_n_0_[1] ),
        .O(\count[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h770F8800)) 
    \count[2]_i_1 
       (.I0(\count_reg_n_0_[0] ),
        .I1(\count_reg_n_0_[1] ),
        .I2(\FSM_onehot_current_state_reg_n_0_[0] ),
        .I3(\count[2]_i_2_n_0 ),
        .I4(\count_reg_n_0_[2] ),
        .O(\count[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \count[2]_i_2 
       (.I0(\FSM_onehot_current_state_reg_n_0_[10] ),
        .I1(\FSM_onehot_current_state_reg_n_0_[9] ),
        .I2(\FSM_onehot_current_state_reg_n_0_[11] ),
        .O(\count[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00000000FFFFFFFE)) 
    \count_conf[0]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[4] ),
        .I1(\FSM_onehot_current_state_reg_n_0_[6] ),
        .I2(\FSM_onehot_current_state_reg_n_0_[2] ),
        .I3(\FSM_onehot_current_state_reg_n_0_[3] ),
        .I4(\FSM_onehot_current_state_reg_n_0_[7] ),
        .I5(\count_conf_reg_n_0_[0] ),
        .O(\count_conf[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000FFFBFFFB0000)) 
    \count_conf[1]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[4] ),
        .I1(\count_conf[1]_i_2_n_0 ),
        .I2(\FSM_onehot_current_state_reg_n_0_[3] ),
        .I3(\FSM_onehot_current_state_reg_n_0_[7] ),
        .I4(\count_conf_reg_n_0_[0] ),
        .I5(\count_conf_reg_n_0_[1] ),
        .O(\count_conf[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \count_conf[1]_i_2 
       (.I0(\FSM_onehot_current_state_reg_n_0_[2] ),
        .I1(\FSM_onehot_current_state_reg_n_0_[6] ),
        .O(\count_conf[1]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h2A80)) 
    \count_conf[2]_i_1 
       (.I0(\count_conf[3]_i_3_n_0 ),
        .I1(\count_conf_reg_n_0_[1] ),
        .I2(\count_conf_reg_n_0_[0] ),
        .I3(\count_conf_reg_n_0_[2] ),
        .O(\count_conf[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \count_conf[3]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[1] ),
        .I1(\FSM_onehot_current_state_reg_n_0_[5] ),
        .I2(\FSM_onehot_current_state_reg_n_0_[0] ),
        .I3(\count_conf[3]_i_3_n_0 ),
        .O(count_conf));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h2AAA8000)) 
    \count_conf[3]_i_2 
       (.I0(\count_conf[3]_i_3_n_0 ),
        .I1(\count_conf_reg_n_0_[0] ),
        .I2(\count_conf_reg_n_0_[1] ),
        .I3(\count_conf_reg_n_0_[2] ),
        .I4(\count_conf_reg_n_0_[3] ),
        .O(\count_conf[3]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \count_conf[3]_i_3 
       (.I0(\FSM_onehot_current_state_reg_n_0_[7] ),
        .I1(\FSM_onehot_current_state_reg_n_0_[3] ),
        .I2(\FSM_onehot_current_state_reg_n_0_[2] ),
        .I3(\FSM_onehot_current_state_reg_n_0_[6] ),
        .I4(\FSM_onehot_current_state_reg_n_0_[4] ),
        .O(\count_conf[3]_i_3_n_0 ));
  FDCE \count_conf_reg[0] 
       (.C(clk),
        .CE(count_conf),
        .CLR(rst),
        .D(\count_conf[0]_i_1_n_0 ),
        .Q(\count_conf_reg_n_0_[0] ));
  FDCE \count_conf_reg[1] 
       (.C(clk),
        .CE(count_conf),
        .CLR(rst),
        .D(\count_conf[1]_i_1_n_0 ),
        .Q(\count_conf_reg_n_0_[1] ));
  FDCE \count_conf_reg[2] 
       (.C(clk),
        .CE(count_conf),
        .CLR(rst),
        .D(\count_conf[2]_i_1_n_0 ),
        .Q(\count_conf_reg_n_0_[2] ));
  FDCE \count_conf_reg[3] 
       (.C(clk),
        .CE(count_conf),
        .CLR(rst),
        .D(\count_conf[3]_i_2_n_0 ),
        .Q(\count_conf_reg_n_0_[3] ));
  FDCE \count_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\count[0]_i_1_n_0 ),
        .Q(\count_reg_n_0_[0] ));
  FDCE \count_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\count[1]_i_1_n_0 ),
        .Q(\count_reg_n_0_[1] ));
  FDCE \count_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .CLR(rst),
        .D(\count[2]_i_1_n_0 ),
        .Q(\count_reg_n_0_[2] ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'hE)) 
    cs_INST_0
       (.I0(\FSM_onehot_current_state_reg_n_0_[4] ),
        .I1(\FSM_onehot_current_state_reg_n_0_[0] ),
        .O(cs));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hA8)) 
    \data1[0]_INST_0 
       (.I0(in10[1]),
        .I1(\FSM_onehot_current_state_reg_n_0_[13] ),
        .I2(data_ready),
        .O(data1[0]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hA8)) 
    \data1[1]_INST_0 
       (.I0(in10[2]),
        .I1(\FSM_onehot_current_state_reg_n_0_[13] ),
        .I2(data_ready),
        .O(data1[1]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hA8)) 
    \data1[2]_INST_0 
       (.I0(in10[3]),
        .I1(\FSM_onehot_current_state_reg_n_0_[13] ),
        .I2(data_ready),
        .O(data1[2]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT3 #(
    .INIT(8'hA8)) 
    \data1[3]_INST_0 
       (.I0(in10[4]),
        .I1(\FSM_onehot_current_state_reg_n_0_[13] ),
        .I2(data_ready),
        .O(data1[3]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hA8)) 
    \data1[4]_INST_0 
       (.I0(in10[5]),
        .I1(\FSM_onehot_current_state_reg_n_0_[13] ),
        .I2(data_ready),
        .O(data1[4]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hA8)) 
    \data1[5]_INST_0 
       (.I0(in10[6]),
        .I1(\FSM_onehot_current_state_reg_n_0_[13] ),
        .I2(data_ready),
        .O(data1[5]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hA8)) 
    \data1[6]_INST_0 
       (.I0(in10[7]),
        .I1(\FSM_onehot_current_state_reg_n_0_[13] ),
        .I2(data_ready),
        .O(data1[6]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hA8)) 
    \data1[7]_INST_0 
       (.I0(\data_reg_reg_n_0_[7] ),
        .I1(\FSM_onehot_current_state_reg_n_0_[13] ),
        .I2(data_ready),
        .O(data1[7]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \data_reg[0]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[11] ),
        .I1(MISO),
        .O(\data_reg[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \data_reg[1]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[11] ),
        .I1(in10[1]),
        .O(\data_reg[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \data_reg[2]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[11] ),
        .I1(in10[2]),
        .O(\data_reg[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \data_reg[3]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[11] ),
        .I1(in10[3]),
        .O(\data_reg[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \data_reg[4]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[11] ),
        .I1(in10[4]),
        .O(\data_reg[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \data_reg[5]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[11] ),
        .I1(in10[5]),
        .O(\data_reg[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \data_reg[6]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[11] ),
        .I1(in10[6]),
        .O(\data_reg[6]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \data_reg[7]_i_1 
       (.I0(\FSM_onehot_current_state_reg_n_0_[0] ),
        .I1(\FSM_onehot_current_state_reg_n_0_[11] ),
        .O(data_reg));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \data_reg[7]_i_2 
       (.I0(\FSM_onehot_current_state_reg_n_0_[11] ),
        .I1(in10[7]),
        .O(\data_reg[7]_i_2_n_0 ));
  FDCE \data_reg_reg[0] 
       (.C(clk),
        .CE(data_reg),
        .CLR(rst),
        .D(\data_reg[0]_i_1_n_0 ),
        .Q(in10[1]));
  FDCE \data_reg_reg[1] 
       (.C(clk),
        .CE(data_reg),
        .CLR(rst),
        .D(\data_reg[1]_i_1_n_0 ),
        .Q(in10[2]));
  FDCE \data_reg_reg[2] 
       (.C(clk),
        .CE(data_reg),
        .CLR(rst),
        .D(\data_reg[2]_i_1_n_0 ),
        .Q(in10[3]));
  FDCE \data_reg_reg[3] 
       (.C(clk),
        .CE(data_reg),
        .CLR(rst),
        .D(\data_reg[3]_i_1_n_0 ),
        .Q(in10[4]));
  FDCE \data_reg_reg[4] 
       (.C(clk),
        .CE(data_reg),
        .CLR(rst),
        .D(\data_reg[4]_i_1_n_0 ),
        .Q(in10[5]));
  FDCE \data_reg_reg[5] 
       (.C(clk),
        .CE(data_reg),
        .CLR(rst),
        .D(\data_reg[5]_i_1_n_0 ),
        .Q(in10[6]));
  FDCE \data_reg_reg[6] 
       (.C(clk),
        .CE(data_reg),
        .CLR(rst),
        .D(\data_reg[6]_i_1_n_0 ),
        .Q(in10[7]));
  FDCE \data_reg_reg[7] 
       (.C(clk),
        .CE(data_reg),
        .CLR(rst),
        .D(\data_reg[7]_i_2_n_0 ),
        .Q(\data_reg_reg_n_0_[7] ));
endmodule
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
