set moduleName shape_accel_Pipeline_VITIS_LOOP_70_8
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set isPipelined_legacy 1
set pipeline_type loop_auto_rewind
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
set C_modelName {shape_accel_Pipeline_VITIS_LOOP_70_8}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict out_acc { MEM_WIDTH 32 MEM_SIZE 20 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
set C_modelArgList {
	{ s2_load int 1 regular  }
	{ s2_load_1 int 1 regular  }
	{ s2_load_2 int 1 regular  }
	{ s2_load_3 int 1 regular  }
	{ s2_load_4 int 1 regular  }
	{ s2_load_5 int 1 regular  }
	{ s2_load_6 int 1 regular  }
	{ s2_load_7 int 1 regular  }
	{ s2_load_8 int 1 regular  }
	{ s2_load_9 int 1 regular  }
	{ s2_load_10 int 1 regular  }
	{ s2_load_11 int 1 regular  }
	{ s2_load_12 int 1 regular  }
	{ s2_load_13 int 1 regular  }
	{ s2_load_14 int 1 regular  }
	{ s2_load_15 int 1 regular  }
	{ s2_load_16 int 1 regular  }
	{ s2_load_17 int 1 regular  }
	{ s2_load_18 int 1 regular  }
	{ s2_load_19 int 1 regular  }
	{ s2_load_20 int 1 regular  }
	{ s2_load_21 int 1 regular  }
	{ out_acc int 32 regular {array 5 { 0 1 } 1 1 }  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "s2_load", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s2_load_1", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s2_load_2", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s2_load_3", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s2_load_4", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s2_load_5", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s2_load_6", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s2_load_7", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s2_load_8", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s2_load_9", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s2_load_10", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s2_load_11", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s2_load_12", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s2_load_13", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s2_load_14", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s2_load_15", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s2_load_16", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s2_load_17", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s2_load_18", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s2_load_19", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s2_load_20", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s2_load_21", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "out_acc", "interface" : "memory", "bitwidth" : 32, "direction" : "READWRITE"} ]}
# RTL Port declarations: 
set portNum 35
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ s2_load sc_in sc_lv 1 signal 0 } 
	{ s2_load_1 sc_in sc_lv 1 signal 1 } 
	{ s2_load_2 sc_in sc_lv 1 signal 2 } 
	{ s2_load_3 sc_in sc_lv 1 signal 3 } 
	{ s2_load_4 sc_in sc_lv 1 signal 4 } 
	{ s2_load_5 sc_in sc_lv 1 signal 5 } 
	{ s2_load_6 sc_in sc_lv 1 signal 6 } 
	{ s2_load_7 sc_in sc_lv 1 signal 7 } 
	{ s2_load_8 sc_in sc_lv 1 signal 8 } 
	{ s2_load_9 sc_in sc_lv 1 signal 9 } 
	{ s2_load_10 sc_in sc_lv 1 signal 10 } 
	{ s2_load_11 sc_in sc_lv 1 signal 11 } 
	{ s2_load_12 sc_in sc_lv 1 signal 12 } 
	{ s2_load_13 sc_in sc_lv 1 signal 13 } 
	{ s2_load_14 sc_in sc_lv 1 signal 14 } 
	{ s2_load_15 sc_in sc_lv 1 signal 15 } 
	{ s2_load_16 sc_in sc_lv 1 signal 16 } 
	{ s2_load_17 sc_in sc_lv 1 signal 17 } 
	{ s2_load_18 sc_in sc_lv 1 signal 18 } 
	{ s2_load_19 sc_in sc_lv 1 signal 19 } 
	{ s2_load_20 sc_in sc_lv 1 signal 20 } 
	{ s2_load_21 sc_in sc_lv 1 signal 21 } 
	{ out_acc_address0 sc_out sc_lv 3 signal 22 } 
	{ out_acc_ce0 sc_out sc_logic 1 signal 22 } 
	{ out_acc_we0 sc_out sc_logic 1 signal 22 } 
	{ out_acc_d0 sc_out sc_lv 32 signal 22 } 
	{ out_acc_address1 sc_out sc_lv 3 signal 22 } 
	{ out_acc_ce1 sc_out sc_logic 1 signal 22 } 
	{ out_acc_q1 sc_in sc_lv 32 signal 22 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "s2_load", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s2_load", "role": "default" }} , 
 	{ "name": "s2_load_1", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s2_load_1", "role": "default" }} , 
 	{ "name": "s2_load_2", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s2_load_2", "role": "default" }} , 
 	{ "name": "s2_load_3", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s2_load_3", "role": "default" }} , 
 	{ "name": "s2_load_4", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s2_load_4", "role": "default" }} , 
 	{ "name": "s2_load_5", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s2_load_5", "role": "default" }} , 
 	{ "name": "s2_load_6", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s2_load_6", "role": "default" }} , 
 	{ "name": "s2_load_7", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s2_load_7", "role": "default" }} , 
 	{ "name": "s2_load_8", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s2_load_8", "role": "default" }} , 
 	{ "name": "s2_load_9", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s2_load_9", "role": "default" }} , 
 	{ "name": "s2_load_10", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s2_load_10", "role": "default" }} , 
 	{ "name": "s2_load_11", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s2_load_11", "role": "default" }} , 
 	{ "name": "s2_load_12", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s2_load_12", "role": "default" }} , 
 	{ "name": "s2_load_13", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s2_load_13", "role": "default" }} , 
 	{ "name": "s2_load_14", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s2_load_14", "role": "default" }} , 
 	{ "name": "s2_load_15", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s2_load_15", "role": "default" }} , 
 	{ "name": "s2_load_16", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s2_load_16", "role": "default" }} , 
 	{ "name": "s2_load_17", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s2_load_17", "role": "default" }} , 
 	{ "name": "s2_load_18", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s2_load_18", "role": "default" }} , 
 	{ "name": "s2_load_19", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s2_load_19", "role": "default" }} , 
 	{ "name": "s2_load_20", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s2_load_20", "role": "default" }} , 
 	{ "name": "s2_load_21", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s2_load_21", "role": "default" }} , 
 	{ "name": "out_acc_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "out_acc", "role": "address0" }} , 
 	{ "name": "out_acc_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "out_acc", "role": "ce0" }} , 
 	{ "name": "out_acc_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "out_acc", "role": "we0" }} , 
 	{ "name": "out_acc_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "out_acc", "role": "d0" }} , 
 	{ "name": "out_acc_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "out_acc", "role": "address1" }} , 
 	{ "name": "out_acc_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "out_acc", "role": "ce1" }} , 
 	{ "name": "out_acc_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "out_acc", "role": "q1" }}  ]}

set ArgLastReadFirstWriteLatency {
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
	{"Name" : "Latency", "Min" : "15", "Max" : "15"}
	, {"Name" : "Interval", "Min" : "6", "Max" : "6"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	s2_load { ap_none {  { s2_load in_data 0 1 } } }
	s2_load_1 { ap_none {  { s2_load_1 in_data 0 1 } } }
	s2_load_2 { ap_none {  { s2_load_2 in_data 0 1 } } }
	s2_load_3 { ap_none {  { s2_load_3 in_data 0 1 } } }
	s2_load_4 { ap_none {  { s2_load_4 in_data 0 1 } } }
	s2_load_5 { ap_none {  { s2_load_5 in_data 0 1 } } }
	s2_load_6 { ap_none {  { s2_load_6 in_data 0 1 } } }
	s2_load_7 { ap_none {  { s2_load_7 in_data 0 1 } } }
	s2_load_8 { ap_none {  { s2_load_8 in_data 0 1 } } }
	s2_load_9 { ap_none {  { s2_load_9 in_data 0 1 } } }
	s2_load_10 { ap_none {  { s2_load_10 in_data 0 1 } } }
	s2_load_11 { ap_none {  { s2_load_11 in_data 0 1 } } }
	s2_load_12 { ap_none {  { s2_load_12 in_data 0 1 } } }
	s2_load_13 { ap_none {  { s2_load_13 in_data 0 1 } } }
	s2_load_14 { ap_none {  { s2_load_14 in_data 0 1 } } }
	s2_load_15 { ap_none {  { s2_load_15 in_data 0 1 } } }
	s2_load_16 { ap_none {  { s2_load_16 in_data 0 1 } } }
	s2_load_17 { ap_none {  { s2_load_17 in_data 0 1 } } }
	s2_load_18 { ap_none {  { s2_load_18 in_data 0 1 } } }
	s2_load_19 { ap_none {  { s2_load_19 in_data 0 1 } } }
	s2_load_20 { ap_none {  { s2_load_20 in_data 0 1 } } }
	s2_load_21 { ap_none {  { s2_load_21 in_data 0 1 } } }
	out_acc { ap_memory {  { out_acc_address0 mem_address 1 3 }  { out_acc_ce0 mem_ce 1 1 }  { out_acc_we0 mem_we 1 1 }  { out_acc_d0 mem_din 1 32 }  { out_acc_address1 MemPortADDR2 1 3 }  { out_acc_ce1 MemPortCE2 1 1 }  { out_acc_q1 MemPortDOUT2 0 32 } } }
}
