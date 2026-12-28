// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Thu Dec 10 12:10:41 2026
// Host        : tpeti-Legion-5-15AHP11 running 64-bit Ubuntu 26.04.1 LTS
// Command     : write_verilog -force -mode funcsim
//               /home/tpeti/V_ES_Mini_Project/PL_IMU_record/PL_IMU_record.gen/sources_1/bd/SPI_IMU/ip/SPI_IMU_BRAM_Writer_0_1/SPI_IMU_BRAM_Writer_0_1_sim_netlist.v
// Design      : SPI_IMU_BRAM_Writer_0_1
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "SPI_IMU_BRAM_Writer_0_1,BRAM_Writer,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "module_ref" *) 
(* x_core_info = "BRAM_Writer,Vivado 2026.1" *) 
(* NotValidForBitStream *)
module SPI_IMU_BRAM_Writer_0_1
   (clk,
    rst,
    data_in,
    data_ready,
    reg_index,
    btn_pen_down,
    en_sw,
    bram_addr,
    bram_din,
    bram_we,
    bram_en);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN SPI_IMU_clk, INSERT_VIP 0" *) input clk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 rst RST" *) (* x_interface_mode = "slave rst" *) (* x_interface_parameter = "XIL_INTERFACENAME rst, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst;
  input [7:0]data_in;
  input data_ready;
  input [3:0]reg_index;
  input btn_pen_down;
  input en_sw;
  output [10:0]bram_addr;
  output [31:0]bram_din;
  output [3:0]bram_we;
  output bram_en;

  wire \<const0> ;
  wire \<const1> ;
  wire [5:2]\^bram_addr ;
  wire [17:0]\^bram_din ;
  wire [0:0]\^bram_we ;
  wire btn_pen_down;
  wire clk;
  wire [7:0]data_in;
  wire data_ready;
  wire en_sw;
  wire [3:0]reg_index;
  wire rst;

  assign bram_addr[10] = \<const0> ;
  assign bram_addr[9] = \<const0> ;
  assign bram_addr[8] = \<const0> ;
  assign bram_addr[7] = \<const0> ;
  assign bram_addr[6] = \<const0> ;
  assign bram_addr[5:2] = \^bram_addr [5:2];
  assign bram_addr[1] = \<const0> ;
  assign bram_addr[0] = \<const0> ;
  assign bram_din[31] = \<const0> ;
  assign bram_din[30] = \<const0> ;
  assign bram_din[29] = \<const0> ;
  assign bram_din[28] = \<const0> ;
  assign bram_din[27] = \<const0> ;
  assign bram_din[26] = \<const0> ;
  assign bram_din[25] = \<const0> ;
  assign bram_din[24] = \<const0> ;
  assign bram_din[23] = \<const0> ;
  assign bram_din[22] = \<const0> ;
  assign bram_din[21] = \<const0> ;
  assign bram_din[20] = \<const0> ;
  assign bram_din[19] = \<const0> ;
  assign bram_din[18] = \<const0> ;
  assign bram_din[17:16] = \^bram_din [17:16];
  assign bram_din[15] = \<const0> ;
  assign bram_din[14] = \<const0> ;
  assign bram_din[13] = \<const0> ;
  assign bram_din[12] = \<const0> ;
  assign bram_din[11] = \<const0> ;
  assign bram_din[10] = \<const0> ;
  assign bram_din[9] = \<const0> ;
  assign bram_din[8] = \<const0> ;
  assign bram_din[7:0] = \^bram_din [7:0];
  assign bram_en = \<const1> ;
  assign bram_we[3] = \^bram_we [0];
  assign bram_we[2] = \^bram_we [0];
  assign bram_we[1] = \^bram_we [0];
  assign bram_we[0] = \^bram_we [0];
  GND GND
       (.G(\<const0> ));
  SPI_IMU_BRAM_Writer_0_1_BRAM_Writer U0
       (.D({en_sw,btn_pen_down,data_in}),
        .bram_addr(\^bram_addr ),
        .bram_din({\^bram_din [17:16],\^bram_din [7:0]}),
        .bram_we(\^bram_we ),
        .clk(clk),
        .data_ready(data_ready),
        .reg_index(reg_index),
        .rst(rst));
  VCC VCC
       (.P(\<const1> ));
endmodule

(* ORIG_REF_NAME = "BRAM_Writer" *) 
module SPI_IMU_BRAM_Writer_0_1_BRAM_Writer
   (bram_addr,
    bram_din,
    bram_we,
    rst,
    reg_index,
    clk,
    D,
    data_ready);
  output [3:0]bram_addr;
  output [9:0]bram_din;
  output [0:0]bram_we;
  input rst;
  input [3:0]reg_index;
  input clk;
  input [9:0]D;
  input data_ready;

  wire [9:0]D;
  wire [3:0]bram_addr;
  wire \bram_addr[5]_i_1_n_0 ;
  wire [9:0]bram_din;
  wire [0:0]bram_we;
  wire \bram_we[0]_i_1_n_0 ;
  wire clk;
  wire data_ready;
  wire data_ready_prev;
  wire data_ready_prev_i_1_n_0;
  wire [3:0]reg_index;
  wire rst;

  LUT2 #(
    .INIT(4'h2)) 
    \bram_addr[5]_i_1 
       (.I0(data_ready),
        .I1(data_ready_prev),
        .O(\bram_addr[5]_i_1_n_0 ));
  FDRE \bram_addr_reg[2] 
       (.C(clk),
        .CE(\bram_addr[5]_i_1_n_0 ),
        .D(reg_index[0]),
        .Q(bram_addr[0]),
        .R(rst));
  FDRE \bram_addr_reg[3] 
       (.C(clk),
        .CE(\bram_addr[5]_i_1_n_0 ),
        .D(reg_index[1]),
        .Q(bram_addr[1]),
        .R(rst));
  FDRE \bram_addr_reg[4] 
       (.C(clk),
        .CE(\bram_addr[5]_i_1_n_0 ),
        .D(reg_index[2]),
        .Q(bram_addr[2]),
        .R(rst));
  FDRE \bram_addr_reg[5] 
       (.C(clk),
        .CE(\bram_addr[5]_i_1_n_0 ),
        .D(reg_index[3]),
        .Q(bram_addr[3]),
        .R(rst));
  FDRE \bram_din_reg[0] 
       (.C(clk),
        .CE(\bram_addr[5]_i_1_n_0 ),
        .D(D[0]),
        .Q(bram_din[0]),
        .R(rst));
  FDRE \bram_din_reg[16] 
       (.C(clk),
        .CE(\bram_addr[5]_i_1_n_0 ),
        .D(D[8]),
        .Q(bram_din[8]),
        .R(rst));
  FDRE \bram_din_reg[17] 
       (.C(clk),
        .CE(\bram_addr[5]_i_1_n_0 ),
        .D(D[9]),
        .Q(bram_din[9]),
        .R(rst));
  FDRE \bram_din_reg[1] 
       (.C(clk),
        .CE(\bram_addr[5]_i_1_n_0 ),
        .D(D[1]),
        .Q(bram_din[1]),
        .R(rst));
  FDRE \bram_din_reg[2] 
       (.C(clk),
        .CE(\bram_addr[5]_i_1_n_0 ),
        .D(D[2]),
        .Q(bram_din[2]),
        .R(rst));
  FDRE \bram_din_reg[3] 
       (.C(clk),
        .CE(\bram_addr[5]_i_1_n_0 ),
        .D(D[3]),
        .Q(bram_din[3]),
        .R(rst));
  FDRE \bram_din_reg[4] 
       (.C(clk),
        .CE(\bram_addr[5]_i_1_n_0 ),
        .D(D[4]),
        .Q(bram_din[4]),
        .R(rst));
  FDRE \bram_din_reg[5] 
       (.C(clk),
        .CE(\bram_addr[5]_i_1_n_0 ),
        .D(D[5]),
        .Q(bram_din[5]),
        .R(rst));
  FDRE \bram_din_reg[6] 
       (.C(clk),
        .CE(\bram_addr[5]_i_1_n_0 ),
        .D(D[6]),
        .Q(bram_din[6]),
        .R(rst));
  FDRE \bram_din_reg[7] 
       (.C(clk),
        .CE(\bram_addr[5]_i_1_n_0 ),
        .D(D[7]),
        .Q(bram_din[7]),
        .R(rst));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \bram_we[0]_i_1 
       (.I0(data_ready_prev),
        .I1(data_ready),
        .I2(rst),
        .O(\bram_we[0]_i_1_n_0 ));
  FDRE \bram_we_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\bram_we[0]_i_1_n_0 ),
        .Q(bram_we),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h2)) 
    data_ready_prev_i_1
       (.I0(data_ready),
        .I1(rst),
        .O(data_ready_prev_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    data_ready_prev_reg
       (.C(clk),
        .CE(1'b1),
        .D(data_ready_prev_i_1_n_0),
        .Q(data_ready_prev),
        .R(1'b0));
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
