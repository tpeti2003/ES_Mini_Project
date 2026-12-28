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
set cdfgNum 15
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
		imu_in {Type I LastRead 4 FirstWrite -1}
		scores {Type O LastRead -1 FirstWrite 11}
		pred_class {Type O LastRead -1 FirstWrite 4}
		SNN_FC1_B {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC1_W_0 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC1_W_1 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC1_W_2 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC1_W_3 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC1_W_4 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC1_W_5 {Type I LastRead -1 FirstWrite -1}
		SNN_FC2_B {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_0 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_1 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_2 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_3 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_4 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_5 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_6 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_7 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_8 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_9 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_10 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_11 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_12 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_13 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_14 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_15 {Type I LastRead -1 FirstWrite -1}
		SNN_OUT_B {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_OUT_W_0 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_OUT_W_1 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_OUT_W_2 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_OUT_W_3 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_OUT_W_4 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_OUT_W_6 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_OUT_W_7 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_OUT_W_8 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_OUT_W_9 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_OUT_W_10 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_OUT_W_11 {Type I LastRead -1 FirstWrite -1}}
	shape_accel_Pipeline_1 {
		mem1 {Type O LastRead -1 FirstWrite 0}}
	shape_accel_Pipeline_2 {
		mem2 {Type O LastRead -1 FirstWrite 0}}
	shape_accel_Pipeline_3 {
		out_acc {Type O LastRead -1 FirstWrite 0}}
	shape_accel_Pipeline_4 {
		prev_bin {Type O LastRead -1 FirstWrite 0}}
	shape_accel_Pipeline_5 {
		s0 {Type O LastRead -1 FirstWrite 0}}
	shape_accel_Pipeline_7 {
		s1 {Type O LastRead -1 FirstWrite 0}}
	shape_accel_Pipeline_9 {
		s2 {Type O LastRead -1 FirstWrite 0}}
	shape_accel_Pipeline_VITIS_LOOP_82_10 {
		out_acc {Type I LastRead 0 FirstWrite -1}
		scores {Type O LastRead -1 FirstWrite 11}
		best_cls_out {Type O LastRead -1 FirstWrite 11}}
	shape_accel_Pipeline_VITIS_LOOP_26_2 {
		mul_ln30 {Type I LastRead 0 FirstWrite -1}
		imu_in {Type I LastRead 4 FirstWrite -1}
		prev_bin {Type IO LastRead 5 FirstWrite 8}
		s0 {Type O LastRead -1 FirstWrite 8}}
	shape_accel_Pipeline_VITIS_LOOP_41_4 {
		mem1 {Type IO LastRead 0 FirstWrite 7}
		s0_load {Type I LastRead 0 FirstWrite -1}
		s0_load_1 {Type I LastRead 0 FirstWrite -1}
		s0_load_2 {Type I LastRead 0 FirstWrite -1}
		s0_load_3 {Type I LastRead 0 FirstWrite -1}
		s0_load_4 {Type I LastRead 0 FirstWrite -1}
		s0_load_5 {Type I LastRead 0 FirstWrite -1}
		s0_load_6 {Type I LastRead 0 FirstWrite -1}
		s0_load_7 {Type I LastRead 0 FirstWrite -1}
		s0_load_8 {Type I LastRead 0 FirstWrite -1}
		s0_load_9 {Type I LastRead 0 FirstWrite -1}
		s0_load_10 {Type I LastRead 0 FirstWrite -1}
		s0_load_11 {Type I LastRead 0 FirstWrite -1}
		s1 {Type O LastRead -1 FirstWrite 7}
		SNN_FC1_B {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC1_W_0 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC1_W_1 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC1_W_2 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC1_W_3 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC1_W_4 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC1_W_5 {Type I LastRead -1 FirstWrite -1}}
	shape_accel_Pipeline_VITIS_LOOP_56_6 {
		mem2 {Type IO LastRead 0 FirstWrite 15}
		s1_load {Type I LastRead 0 FirstWrite -1}
		s1_load_1 {Type I LastRead 0 FirstWrite -1}
		s1_load_2 {Type I LastRead 0 FirstWrite -1}
		s1_load_3 {Type I LastRead 0 FirstWrite -1}
		s1_load_4 {Type I LastRead 0 FirstWrite -1}
		s1_load_5 {Type I LastRead 0 FirstWrite -1}
		s1_load_6 {Type I LastRead 0 FirstWrite -1}
		s1_load_7 {Type I LastRead 0 FirstWrite -1}
		s1_load_8 {Type I LastRead 0 FirstWrite -1}
		s1_load_9 {Type I LastRead 0 FirstWrite -1}
		s1_load_10 {Type I LastRead 0 FirstWrite -1}
		s1_load_11 {Type I LastRead 0 FirstWrite -1}
		s1_load_12 {Type I LastRead 0 FirstWrite -1}
		s1_load_13 {Type I LastRead 0 FirstWrite -1}
		s1_load_14 {Type I LastRead 0 FirstWrite -1}
		s1_load_15 {Type I LastRead 0 FirstWrite -1}
		s1_load_16 {Type I LastRead 0 FirstWrite -1}
		s1_load_17 {Type I LastRead 0 FirstWrite -1}
		s1_load_18 {Type I LastRead 0 FirstWrite -1}
		s1_load_19 {Type I LastRead 0 FirstWrite -1}
		s1_load_20 {Type I LastRead 0 FirstWrite -1}
		s1_load_21 {Type I LastRead 0 FirstWrite -1}
		s1_load_22 {Type I LastRead 0 FirstWrite -1}
		s1_load_23 {Type I LastRead 0 FirstWrite -1}
		s1_load_24 {Type I LastRead 0 FirstWrite -1}
		s1_load_25 {Type I LastRead 0 FirstWrite -1}
		s1_load_26 {Type I LastRead 0 FirstWrite -1}
		s1_load_27 {Type I LastRead 0 FirstWrite -1}
		s1_load_28 {Type I LastRead 0 FirstWrite -1}
		s1_load_29 {Type I LastRead 0 FirstWrite -1}
		s1_load_30 {Type I LastRead 0 FirstWrite -1}
		s1_load_31 {Type I LastRead 0 FirstWrite -1}
		s2 {Type O LastRead -1 FirstWrite 15}
		SNN_FC2_B {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_0 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_1 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_2 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_3 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_4 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_5 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_6 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_7 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_8 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_9 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_10 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_11 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_12 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_13 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_14 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_FC2_W_15 {Type I LastRead -1 FirstWrite -1}}
	shape_accel_Pipeline_VITIS_LOOP_70_8 {
		s2_load {Type I LastRead 0 FirstWrite -1}
		s2_load_1 {Type I LastRead 0 FirstWrite -1}
		s2_load_2 {Type I LastRead 0 FirstWrite -1}
		s2_load_3 {Type I LastRead 0 FirstWrite -1}
		s2_load_4 {Type I LastRead 0 FirstWrite -1}
		s2_load_5 {Type I LastRead 0 FirstWrite -1}
		s2_load_6 {Type I LastRead 0 FirstWrite -1}
		s2_load_7 {Type I LastRead 0 FirstWrite -1}
		s2_load_8 {Type I LastRead 0 FirstWrite -1}
		s2_load_9 {Type I LastRead 0 FirstWrite -1}
		s2_load_10 {Type I LastRead 0 FirstWrite -1}
		s2_load_11 {Type I LastRead 0 FirstWrite -1}
		s2_load_12 {Type I LastRead 0 FirstWrite -1}
		s2_load_13 {Type I LastRead 0 FirstWrite -1}
		s2_load_14 {Type I LastRead 0 FirstWrite -1}
		s2_load_15 {Type I LastRead 0 FirstWrite -1}
		s2_load_16 {Type I LastRead 0 FirstWrite -1}
		s2_load_17 {Type I LastRead 0 FirstWrite -1}
		s2_load_18 {Type I LastRead 0 FirstWrite -1}
		s2_load_19 {Type I LastRead 0 FirstWrite -1}
		s2_load_20 {Type I LastRead 0 FirstWrite -1}
		s2_load_21 {Type I LastRead 0 FirstWrite -1}
		out_acc {Type IO LastRead 8 FirstWrite 9}
		SNN_OUT_B {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_OUT_W_0 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_OUT_W_1 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_OUT_W_2 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_OUT_W_3 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_OUT_W_4 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_OUT_W_6 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_OUT_W_7 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_OUT_W_8 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_OUT_W_9 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_OUT_W_10 {Type I LastRead -1 FirstWrite -1}
		p_ZL9SNN_OUT_W_11 {Type I LastRead -1 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "4196", "Max" : "4196"}
	, {"Name" : "Interval", "Min" : "4197", "Max" : "4197"}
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
