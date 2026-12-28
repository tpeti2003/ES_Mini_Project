set moduleName shape_accel_Pipeline_VITIS_LOOP_41_4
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
set C_modelName {shape_accel_Pipeline_VITIS_LOOP_41_4}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict mem1 { MEM_WIDTH 16 MEM_SIZE 64 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict s1 { MEM_WIDTH 1 MEM_SIZE 32 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
set C_modelArgList {
	{ mem1 int 16 regular {array 32 { 0 1 } 1 1 }  }
	{ s0_load int 1 regular  }
	{ s0_load_1 int 1 regular  }
	{ s0_load_2 int 1 regular  }
	{ s0_load_3 int 1 regular  }
	{ s0_load_4 int 1 regular  }
	{ s0_load_5 int 1 regular  }
	{ s0_load_6 int 1 regular  }
	{ s0_load_7 int 1 regular  }
	{ s0_load_8 int 1 regular  }
	{ s0_load_9 int 1 regular  }
	{ s0_load_10 int 1 regular  }
	{ s0_load_11 int 1 regular  }
	{ s1 int 1 regular {array 32 { 0 3 } 0 1 }  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "mem1", "interface" : "memory", "bitwidth" : 16, "direction" : "READWRITE"} , 
 	{ "Name" : "s0_load", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s0_load_1", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s0_load_2", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s0_load_3", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s0_load_4", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s0_load_5", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s0_load_6", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s0_load_7", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s0_load_8", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s0_load_9", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s0_load_10", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s0_load_11", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "s1", "interface" : "memory", "bitwidth" : 1, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 29
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ mem1_address0 sc_out sc_lv 5 signal 0 } 
	{ mem1_ce0 sc_out sc_logic 1 signal 0 } 
	{ mem1_we0 sc_out sc_logic 1 signal 0 } 
	{ mem1_d0 sc_out sc_lv 16 signal 0 } 
	{ mem1_address1 sc_out sc_lv 5 signal 0 } 
	{ mem1_ce1 sc_out sc_logic 1 signal 0 } 
	{ mem1_q1 sc_in sc_lv 16 signal 0 } 
	{ s0_load sc_in sc_lv 1 signal 1 } 
	{ s0_load_1 sc_in sc_lv 1 signal 2 } 
	{ s0_load_2 sc_in sc_lv 1 signal 3 } 
	{ s0_load_3 sc_in sc_lv 1 signal 4 } 
	{ s0_load_4 sc_in sc_lv 1 signal 5 } 
	{ s0_load_5 sc_in sc_lv 1 signal 6 } 
	{ s0_load_6 sc_in sc_lv 1 signal 7 } 
	{ s0_load_7 sc_in sc_lv 1 signal 8 } 
	{ s0_load_8 sc_in sc_lv 1 signal 9 } 
	{ s0_load_9 sc_in sc_lv 1 signal 10 } 
	{ s0_load_10 sc_in sc_lv 1 signal 11 } 
	{ s0_load_11 sc_in sc_lv 1 signal 12 } 
	{ s1_address0 sc_out sc_lv 5 signal 13 } 
	{ s1_ce0 sc_out sc_logic 1 signal 13 } 
	{ s1_we0 sc_out sc_logic 1 signal 13 } 
	{ s1_d0 sc_out sc_lv 1 signal 13 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "mem1_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "mem1", "role": "address0" }} , 
 	{ "name": "mem1_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "mem1", "role": "ce0" }} , 
 	{ "name": "mem1_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "mem1", "role": "we0" }} , 
 	{ "name": "mem1_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "mem1", "role": "d0" }} , 
 	{ "name": "mem1_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "mem1", "role": "address1" }} , 
 	{ "name": "mem1_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "mem1", "role": "ce1" }} , 
 	{ "name": "mem1_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "mem1", "role": "q1" }} , 
 	{ "name": "s0_load", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s0_load", "role": "default" }} , 
 	{ "name": "s0_load_1", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s0_load_1", "role": "default" }} , 
 	{ "name": "s0_load_2", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s0_load_2", "role": "default" }} , 
 	{ "name": "s0_load_3", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s0_load_3", "role": "default" }} , 
 	{ "name": "s0_load_4", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s0_load_4", "role": "default" }} , 
 	{ "name": "s0_load_5", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s0_load_5", "role": "default" }} , 
 	{ "name": "s0_load_6", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s0_load_6", "role": "default" }} , 
 	{ "name": "s0_load_7", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s0_load_7", "role": "default" }} , 
 	{ "name": "s0_load_8", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s0_load_8", "role": "default" }} , 
 	{ "name": "s0_load_9", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s0_load_9", "role": "default" }} , 
 	{ "name": "s0_load_10", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s0_load_10", "role": "default" }} , 
 	{ "name": "s0_load_11", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s0_load_11", "role": "default" }} , 
 	{ "name": "s1_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "s1", "role": "address0" }} , 
 	{ "name": "s1_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "s1", "role": "ce0" }} , 
 	{ "name": "s1_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "s1", "role": "we0" }} , 
 	{ "name": "s1_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s1", "role": "d0" }}  ]}

set ArgLastReadFirstWriteLatency {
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
		p_ZL9SNN_FC1_W_5 {Type I LastRead -1 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "40", "Max" : "40"}
	, {"Name" : "Interval", "Min" : "33", "Max" : "33"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	mem1 { ap_memory {  { mem1_address0 mem_address 1 5 }  { mem1_ce0 mem_ce 1 1 }  { mem1_we0 mem_we 1 1 }  { mem1_d0 mem_din 1 16 }  { mem1_address1 MemPortADDR2 1 5 }  { mem1_ce1 MemPortCE2 1 1 }  { mem1_q1 MemPortDOUT2 0 16 } } }
	s0_load { ap_none {  { s0_load in_data 0 1 } } }
	s0_load_1 { ap_none {  { s0_load_1 in_data 0 1 } } }
	s0_load_2 { ap_none {  { s0_load_2 in_data 0 1 } } }
	s0_load_3 { ap_none {  { s0_load_3 in_data 0 1 } } }
	s0_load_4 { ap_none {  { s0_load_4 in_data 0 1 } } }
	s0_load_5 { ap_none {  { s0_load_5 in_data 0 1 } } }
	s0_load_6 { ap_none {  { s0_load_6 in_data 0 1 } } }
	s0_load_7 { ap_none {  { s0_load_7 in_data 0 1 } } }
	s0_load_8 { ap_none {  { s0_load_8 in_data 0 1 } } }
	s0_load_9 { ap_none {  { s0_load_9 in_data 0 1 } } }
	s0_load_10 { ap_none {  { s0_load_10 in_data 0 1 } } }
	s0_load_11 { ap_none {  { s0_load_11 in_data 0 1 } } }
	s1 { ap_memory {  { s1_address0 mem_address 1 5 }  { s1_ce0 mem_ce 1 1 }  { s1_we0 mem_we 1 1 }  { s1_d0 mem_din 1 1 } } }
}
