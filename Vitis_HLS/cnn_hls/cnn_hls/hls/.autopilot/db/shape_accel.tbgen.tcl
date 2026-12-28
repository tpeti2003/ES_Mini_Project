set moduleName shape_accel
set isTopModule 1
set isCombinational 0
set isDatapathOnly 0
set isPipelined 0
set isPipelined_legacy 0
set pipeline_type none
set FunctionProtocol ap_ctrl_hs
set restart_counter_num 0
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set DLRegFirstOffset 0
set DLRegItemOffset 0
set svuvm_can_support 1
set cdfgNum 8
set C_modelName {shape_accel}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict imu_in { MEM_WIDTH 8 MEM_SIZE 600 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict scores { MEM_WIDTH 32 MEM_SIZE 20 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ imu_in int 8 regular {axi_slave 0}  }
	{ scores int 32 regular {axi_slave 1}  }
	{ pred_class int 32 regular {axi_slave 1}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "imu_in", "interface" : "axi_slave", "bundle":"CTRL","type":"ap_memory","bitwidth" : 8, "direction" : "READONLY", "offset" : {"in":1024}, "offset_end" : {"in":2047}} , 
 	{ "Name" : "scores", "interface" : "axi_slave", "bundle":"CTRL","type":"ap_memory","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":32}, "offset_end" : {"out":63}} , 
 	{ "Name" : "pred_class", "interface" : "axi_slave", "bundle":"CTRL","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":16}, "offset_end" : {"out":23}} ]}
# RTL Port declarations: 
set portNum 20
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst_n sc_in sc_logic 1 reset -1 active_low_sync } 
	{ s_axi_CTRL_AWVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_CTRL_AWREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_CTRL_AWADDR sc_in sc_lv 11 signal -1 } 
	{ s_axi_CTRL_WVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_CTRL_WREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_CTRL_WDATA sc_in sc_lv 32 signal -1 } 
	{ s_axi_CTRL_WSTRB sc_in sc_lv 4 signal -1 } 
	{ s_axi_CTRL_ARVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_CTRL_ARREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_CTRL_ARADDR sc_in sc_lv 11 signal -1 } 
	{ s_axi_CTRL_RVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_CTRL_RREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_CTRL_RDATA sc_out sc_lv 32 signal -1 } 
	{ s_axi_CTRL_RRESP sc_out sc_lv 2 signal -1 } 
	{ s_axi_CTRL_BVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_CTRL_BREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_CTRL_BRESP sc_out sc_lv 2 signal -1 } 
	{ interrupt sc_out sc_logic 1 signal -1 } 
}
set NewPortList {[ 
	{ "name": "s_axi_CTRL_AWADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "CTRL", "role": "AWADDR" },"address":[{"name":"shape_accel","role":"start","value":"0","valid_bit":"0"},{"name":"shape_accel","role":"continue","value":"0","valid_bit":"4"},{"name":"shape_accel","role":"auto_start","value":"0","valid_bit":"7"},{"name":"imu_in","role":"data","value":"1024"}] },
	{ "name": "s_axi_CTRL_AWVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "AWVALID" } },
	{ "name": "s_axi_CTRL_AWREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "AWREADY" } },
	{ "name": "s_axi_CTRL_WVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "WVALID" } },
	{ "name": "s_axi_CTRL_WREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "WREADY" } },
	{ "name": "s_axi_CTRL_WDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "CTRL", "role": "WDATA" } },
	{ "name": "s_axi_CTRL_WSTRB", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "CTRL", "role": "WSTRB" } },
	{ "name": "s_axi_CTRL_ARADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "CTRL", "role": "ARADDR" },"address":[{"name":"shape_accel","role":"start","value":"0","valid_bit":"0"},{"name":"shape_accel","role":"done","value":"0","valid_bit":"1"},{"name":"shape_accel","role":"idle","value":"0","valid_bit":"2"},{"name":"shape_accel","role":"ready","value":"0","valid_bit":"3"},{"name":"shape_accel","role":"auto_start","value":"0","valid_bit":"7"},{"name":"pred_class","role":"data","value":"16"}, {"name":"pred_class","role":"valid","value":"20","valid_bit":"0"},{"name":"scores","role":"data","value":"32"}] },
	{ "name": "s_axi_CTRL_ARVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "ARVALID" } },
	{ "name": "s_axi_CTRL_ARREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "ARREADY" } },
	{ "name": "s_axi_CTRL_RVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "RVALID" } },
	{ "name": "s_axi_CTRL_RREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "RREADY" } },
	{ "name": "s_axi_CTRL_RDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "CTRL", "role": "RDATA" } },
	{ "name": "s_axi_CTRL_RRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "CTRL", "role": "RRESP" } },
	{ "name": "s_axi_CTRL_BVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "BVALID" } },
	{ "name": "s_axi_CTRL_BREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "BREADY" } },
	{ "name": "s_axi_CTRL_BRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "CTRL", "role": "BRESP" } },
	{ "name": "interrupt", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "CTRL", "role": "interrupt" } }, 
 	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst_n", "role": "default" }}  ]}

set ArgLastReadFirstWriteLatency {
	shape_accel {
		imu_in {Type I LastRead 5 FirstWrite -1}
		scores {Type O LastRead -1 FirstWrite 20}
		pred_class {Type O LastRead -1 FirstWrite 8}
		CNN_C1_B {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_2 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_3 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_7 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_8 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_12 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_13 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_0 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_1 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_4 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_5 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_6 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_9 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_10 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_11 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_14 {Type I LastRead -1 FirstWrite -1}
		CNN_C2_B {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_1 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_4 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_7 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_10 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_13 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_16 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_19 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_22 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_0 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_2 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_3 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_5 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_6 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_8 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_9 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_11 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_12 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_14 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_15 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_17 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_18 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_20 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_21 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_23 {Type I LastRead -1 FirstWrite -1}
		CNN_FC_B {Type I LastRead -1 FirstWrite -1}
		CNN_FC_W {Type I LastRead -1 FirstWrite -1}}
	shape_accel_Pipeline_VITIS_LOOP_17_1 {
		in_buf_29 {Type O LastRead -1 FirstWrite 6}
		in_buf_28 {Type O LastRead -1 FirstWrite 6}
		in_buf_27 {Type O LastRead -1 FirstWrite 6}
		in_buf_26 {Type O LastRead -1 FirstWrite 6}
		in_buf_25 {Type O LastRead -1 FirstWrite 6}
		in_buf_24 {Type O LastRead -1 FirstWrite 5}
		in_buf_23 {Type O LastRead -1 FirstWrite 5}
		in_buf_22 {Type O LastRead -1 FirstWrite 5}
		in_buf_21 {Type O LastRead -1 FirstWrite 5}
		in_buf_20 {Type O LastRead -1 FirstWrite 5}
		in_buf_19 {Type O LastRead -1 FirstWrite 4}
		in_buf_18 {Type O LastRead -1 FirstWrite 4}
		in_buf_17 {Type O LastRead -1 FirstWrite 4}
		in_buf_16 {Type O LastRead -1 FirstWrite 4}
		in_buf_15 {Type O LastRead -1 FirstWrite 4}
		in_buf_14 {Type O LastRead -1 FirstWrite 3}
		in_buf_13 {Type O LastRead -1 FirstWrite 3}
		in_buf_12 {Type O LastRead -1 FirstWrite 3}
		in_buf_11 {Type O LastRead -1 FirstWrite 3}
		in_buf_10 {Type O LastRead -1 FirstWrite 3}
		in_buf_9 {Type O LastRead -1 FirstWrite 2}
		in_buf_8 {Type O LastRead -1 FirstWrite 2}
		in_buf_7 {Type O LastRead -1 FirstWrite 2}
		in_buf_6 {Type O LastRead -1 FirstWrite 2}
		in_buf_5 {Type O LastRead -1 FirstWrite 2}
		in_buf_4 {Type O LastRead -1 FirstWrite 1}
		in_buf_3 {Type O LastRead -1 FirstWrite 1}
		in_buf_2 {Type O LastRead -1 FirstWrite 1}
		in_buf_1 {Type O LastRead -1 FirstWrite 1}
		in_buf {Type O LastRead -1 FirstWrite 1}
		imu_in {Type I LastRead 5 FirstWrite -1}}
	shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4 {
		c1_out {Type O LastRead -1 FirstWrite 44}
		in_buf {Type I LastRead 11 FirstWrite -1}
		in_buf_1 {Type I LastRead 11 FirstWrite -1}
		in_buf_2 {Type I LastRead 11 FirstWrite -1}
		in_buf_3 {Type I LastRead 11 FirstWrite -1}
		in_buf_4 {Type I LastRead 11 FirstWrite -1}
		in_buf_5 {Type I LastRead 11 FirstWrite -1}
		in_buf_6 {Type I LastRead 11 FirstWrite -1}
		in_buf_7 {Type I LastRead 11 FirstWrite -1}
		in_buf_8 {Type I LastRead 11 FirstWrite -1}
		in_buf_9 {Type I LastRead 11 FirstWrite -1}
		in_buf_10 {Type I LastRead 11 FirstWrite -1}
		in_buf_11 {Type I LastRead 11 FirstWrite -1}
		in_buf_12 {Type I LastRead 11 FirstWrite -1}
		in_buf_13 {Type I LastRead 11 FirstWrite -1}
		in_buf_14 {Type I LastRead 11 FirstWrite -1}
		in_buf_15 {Type I LastRead 11 FirstWrite -1}
		in_buf_16 {Type I LastRead 11 FirstWrite -1}
		in_buf_17 {Type I LastRead 11 FirstWrite -1}
		in_buf_18 {Type I LastRead 11 FirstWrite -1}
		in_buf_19 {Type I LastRead 11 FirstWrite -1}
		in_buf_20 {Type I LastRead 11 FirstWrite -1}
		in_buf_21 {Type I LastRead 11 FirstWrite -1}
		in_buf_22 {Type I LastRead 11 FirstWrite -1}
		in_buf_23 {Type I LastRead 11 FirstWrite -1}
		in_buf_24 {Type I LastRead 11 FirstWrite -1}
		in_buf_25 {Type I LastRead 11 FirstWrite -1}
		in_buf_26 {Type I LastRead 11 FirstWrite -1}
		in_buf_27 {Type I LastRead 11 FirstWrite -1}
		in_buf_28 {Type I LastRead 11 FirstWrite -1}
		in_buf_29 {Type I LastRead 11 FirstWrite -1}
		CNN_C1_B {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_2 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_3 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_7 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_8 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_12 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_13 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_0 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_1 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_4 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_5 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_6 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_9 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_10 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_11 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C1_W_14 {Type I LastRead -1 FirstWrite -1}}
	shape_accel_Pipeline_VITIS_LOOP_48_7_VITIS_LOOP_49_8 {
		p1_out_47 {Type O LastRead -1 FirstWrite 8}
		p1_out_46 {Type O LastRead -1 FirstWrite 8}
		p1_out_45 {Type O LastRead -1 FirstWrite 8}
		p1_out_44 {Type O LastRead -1 FirstWrite 8}
		p1_out_43 {Type O LastRead -1 FirstWrite 8}
		p1_out_42 {Type O LastRead -1 FirstWrite 8}
		p1_out_41 {Type O LastRead -1 FirstWrite 8}
		p1_out_40 {Type O LastRead -1 FirstWrite 8}
		p1_out_39 {Type O LastRead -1 FirstWrite 8}
		p1_out_38 {Type O LastRead -1 FirstWrite 8}
		p1_out_37 {Type O LastRead -1 FirstWrite 8}
		p1_out_36 {Type O LastRead -1 FirstWrite 8}
		p1_out_35 {Type O LastRead -1 FirstWrite 8}
		p1_out_34 {Type O LastRead -1 FirstWrite 8}
		p1_out_33 {Type O LastRead -1 FirstWrite 8}
		p1_out_32 {Type O LastRead -1 FirstWrite 8}
		p1_out_31 {Type O LastRead -1 FirstWrite 8}
		p1_out_30 {Type O LastRead -1 FirstWrite 8}
		p1_out_29 {Type O LastRead -1 FirstWrite 8}
		p1_out_28 {Type O LastRead -1 FirstWrite 8}
		p1_out_27 {Type O LastRead -1 FirstWrite 8}
		p1_out_26 {Type O LastRead -1 FirstWrite 8}
		p1_out_25 {Type O LastRead -1 FirstWrite 8}
		p1_out_24 {Type O LastRead -1 FirstWrite 8}
		p1_out_23 {Type O LastRead -1 FirstWrite 8}
		p1_out_22 {Type O LastRead -1 FirstWrite 8}
		p1_out_21 {Type O LastRead -1 FirstWrite 8}
		p1_out_20 {Type O LastRead -1 FirstWrite 8}
		p1_out_19 {Type O LastRead -1 FirstWrite 8}
		p1_out_18 {Type O LastRead -1 FirstWrite 8}
		p1_out_17 {Type O LastRead -1 FirstWrite 8}
		p1_out_16 {Type O LastRead -1 FirstWrite 8}
		p1_out_15 {Type O LastRead -1 FirstWrite 8}
		p1_out_14 {Type O LastRead -1 FirstWrite 8}
		p1_out_13 {Type O LastRead -1 FirstWrite 8}
		p1_out_12 {Type O LastRead -1 FirstWrite 8}
		p1_out_11 {Type O LastRead -1 FirstWrite 8}
		p1_out_10 {Type O LastRead -1 FirstWrite 8}
		p1_out_9 {Type O LastRead -1 FirstWrite 8}
		p1_out_8 {Type O LastRead -1 FirstWrite 8}
		p1_out_7 {Type O LastRead -1 FirstWrite 8}
		p1_out_6 {Type O LastRead -1 FirstWrite 8}
		p1_out_5 {Type O LastRead -1 FirstWrite 8}
		p1_out_4 {Type O LastRead -1 FirstWrite 8}
		p1_out_3 {Type O LastRead -1 FirstWrite 8}
		p1_out_2 {Type O LastRead -1 FirstWrite 8}
		p1_out_1 {Type O LastRead -1 FirstWrite 8}
		p1_out {Type O LastRead -1 FirstWrite 8}
		c1_out {Type I LastRead 7 FirstWrite -1}}
	shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10 {
		p1_out {Type I LastRead 8 FirstWrite -1}
		p1_out_1 {Type I LastRead 8 FirstWrite -1}
		p1_out_2 {Type I LastRead 8 FirstWrite -1}
		p1_out_3 {Type I LastRead 8 FirstWrite -1}
		p1_out_4 {Type I LastRead 8 FirstWrite -1}
		p1_out_5 {Type I LastRead 8 FirstWrite -1}
		p1_out_6 {Type I LastRead 8 FirstWrite -1}
		p1_out_7 {Type I LastRead 8 FirstWrite -1}
		p1_out_8 {Type I LastRead 8 FirstWrite -1}
		p1_out_9 {Type I LastRead 8 FirstWrite -1}
		p1_out_10 {Type I LastRead 8 FirstWrite -1}
		p1_out_11 {Type I LastRead 8 FirstWrite -1}
		p1_out_12 {Type I LastRead 8 FirstWrite -1}
		p1_out_13 {Type I LastRead 8 FirstWrite -1}
		p1_out_14 {Type I LastRead 8 FirstWrite -1}
		p1_out_15 {Type I LastRead 8 FirstWrite -1}
		p1_out_16 {Type I LastRead 8 FirstWrite -1}
		p1_out_17 {Type I LastRead 8 FirstWrite -1}
		p1_out_18 {Type I LastRead 8 FirstWrite -1}
		p1_out_19 {Type I LastRead 8 FirstWrite -1}
		p1_out_20 {Type I LastRead 8 FirstWrite -1}
		p1_out_21 {Type I LastRead 8 FirstWrite -1}
		p1_out_22 {Type I LastRead 8 FirstWrite -1}
		p1_out_23 {Type I LastRead 8 FirstWrite -1}
		p1_out_24 {Type I LastRead 8 FirstWrite -1}
		p1_out_25 {Type I LastRead 8 FirstWrite -1}
		p1_out_26 {Type I LastRead 8 FirstWrite -1}
		p1_out_27 {Type I LastRead 8 FirstWrite -1}
		p1_out_28 {Type I LastRead 8 FirstWrite -1}
		p1_out_29 {Type I LastRead 8 FirstWrite -1}
		p1_out_30 {Type I LastRead 8 FirstWrite -1}
		p1_out_31 {Type I LastRead 8 FirstWrite -1}
		p1_out_32 {Type I LastRead 8 FirstWrite -1}
		p1_out_33 {Type I LastRead 8 FirstWrite -1}
		p1_out_34 {Type I LastRead 8 FirstWrite -1}
		p1_out_35 {Type I LastRead 8 FirstWrite -1}
		p1_out_36 {Type I LastRead 8 FirstWrite -1}
		p1_out_37 {Type I LastRead 8 FirstWrite -1}
		p1_out_38 {Type I LastRead 8 FirstWrite -1}
		p1_out_39 {Type I LastRead 8 FirstWrite -1}
		p1_out_40 {Type I LastRead 8 FirstWrite -1}
		p1_out_41 {Type I LastRead 8 FirstWrite -1}
		p1_out_42 {Type I LastRead 8 FirstWrite -1}
		p1_out_43 {Type I LastRead 8 FirstWrite -1}
		p1_out_44 {Type I LastRead 8 FirstWrite -1}
		p1_out_45 {Type I LastRead 8 FirstWrite -1}
		p1_out_46 {Type I LastRead 8 FirstWrite -1}
		p1_out_47 {Type I LastRead 8 FirstWrite -1}
		gap_acc {Type O LastRead -1 FirstWrite 60}
		CNN_C2_B {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_1 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_4 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_7 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_10 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_13 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_16 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_19 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_22 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_0 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_2 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_3 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_5 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_6 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_8 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_9 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_11 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_12 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_14 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_15 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_17 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_18 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_20 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_21 {Type I LastRead -1 FirstWrite -1}
		p_ZL8CNN_C2_W_23 {Type I LastRead -1 FirstWrite -1}}
	shape_accel_Pipeline_VITIS_LOOP_86_14 {
		sext_ln85 {Type I LastRead 0 FirstWrite -1}
		gap_acc {Type I LastRead 0 FirstWrite -1}
		mul_ln86 {Type I LastRead 0 FirstWrite -1}
		acc_18_out {Type O LastRead -1 FirstWrite 3}
		CNN_FC_W {Type I LastRead -1 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "2452", "Max" : "2452"}
	, {"Name" : "Interval", "Min" : "2453", "Max" : "2453"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
}

set maxi_interface_dict [dict create]

# RTL port scheduling information:
set fifoSchedulingInfoList { 
}

# RTL bus port read request latency information:
set busReadReqLatencyList { 
}

# RTL bus port write response latency information:
set busWriteResLatencyList { 
}

# RTL array port load latency information:
set memoryLoadLatencyList { 
}
