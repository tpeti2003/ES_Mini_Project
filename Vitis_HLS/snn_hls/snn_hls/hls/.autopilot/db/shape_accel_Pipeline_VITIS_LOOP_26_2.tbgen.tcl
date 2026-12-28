set moduleName shape_accel_Pipeline_VITIS_LOOP_26_2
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
set C_modelName {shape_accel_Pipeline_VITIS_LOOP_26_2}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict imu_in { MEM_WIDTH 8 MEM_SIZE 600 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict prev_bin { MEM_WIDTH 10 MEM_SIZE 12 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict s0 { MEM_WIDTH 1 MEM_SIZE 12 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
set C_modelArgList {
	{ mul_ln30 int 10 regular  }
	{ imu_in int 8 regular {array 600 { 1 } 1 1 }  }
	{ prev_bin int 10 regular {array 6 { 2 3 } 1 1 }  }
	{ s0 int 1 regular {array 12 { 0 0 } 0 1 }  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "mul_ln30", "interface" : "wire", "bitwidth" : 10, "direction" : "READONLY"} , 
 	{ "Name" : "imu_in", "interface" : "memory", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "prev_bin", "interface" : "memory", "bitwidth" : 10, "direction" : "READWRITE"} , 
 	{ "Name" : "s0", "interface" : "memory", "bitwidth" : 1, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 23
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ mul_ln30 sc_in sc_lv 10 signal 0 } 
	{ imu_in_address0 sc_out sc_lv 10 signal 1 } 
	{ imu_in_ce0 sc_out sc_logic 1 signal 1 } 
	{ imu_in_q0 sc_in sc_lv 8 signal 1 } 
	{ prev_bin_address0 sc_out sc_lv 3 signal 2 } 
	{ prev_bin_ce0 sc_out sc_logic 1 signal 2 } 
	{ prev_bin_we0 sc_out sc_logic 1 signal 2 } 
	{ prev_bin_d0 sc_out sc_lv 10 signal 2 } 
	{ prev_bin_q0 sc_in sc_lv 10 signal 2 } 
	{ s0_address0 sc_out sc_lv 4 signal 3 } 
	{ s0_ce0 sc_out sc_logic 1 signal 3 } 
	{ s0_we0 sc_out sc_logic 1 signal 3 } 
	{ s0_d0 sc_out sc_lv 1 signal 3 } 
	{ s0_address1 sc_out sc_lv 4 signal 3 } 
	{ s0_ce1 sc_out sc_logic 1 signal 3 } 
	{ s0_we1 sc_out sc_logic 1 signal 3 } 
	{ s0_d1 sc_out sc_lv 1 signal 3 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "mul_ln30", "direction": "in", "datatype": "sc_lv", "bitwidth":10, "type": "signal", "bundle":{"name": "mul_ln30", "role": "default" }} , 
 	{ "name": "imu_in_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":10, "type": "signal", "bundle":{"name": "imu_in", "role": "address0" }} , 
 	{ "name": "imu_in_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_in", "role": "ce0" }} , 
 	{ "name": "imu_in_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "imu_in", "role": "q0" }} , 
 	{ "name": "prev_bin_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "prev_bin", "role": "address0" }} , 
 	{ "name": "prev_bin_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "prev_bin", "role": "ce0" }} , 
 	{ "name": "prev_bin_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "prev_bin", "role": "we0" }} , 
 	{ "name": "prev_bin_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":10, "type": "signal", "bundle":{"name": "prev_bin", "role": "d0" }} , 
 	{ "name": "prev_bin_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":10, "type": "signal", "bundle":{"name": "prev_bin", "role": "q0" }} , 
 	{ "name": "s0_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "s0", "role": "address0" }} , 
 	{ "name": "s0_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "s0", "role": "ce0" }} , 
 	{ "name": "s0_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "s0", "role": "we0" }} , 
 	{ "name": "s0_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s0", "role": "d0" }} , 
 	{ "name": "s0_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "s0", "role": "address1" }} , 
 	{ "name": "s0_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "s0", "role": "ce1" }} , 
 	{ "name": "s0_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "s0", "role": "we1" }} , 
 	{ "name": "s0_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "s0", "role": "d1" }}  ]}

set ArgLastReadFirstWriteLatency {
	shape_accel_Pipeline_VITIS_LOOP_26_2 {
		mul_ln30 {Type I LastRead 0 FirstWrite -1}
		imu_in {Type I LastRead 4 FirstWrite -1}
		prev_bin {Type IO LastRead 5 FirstWrite 8}
		s0 {Type O LastRead -1 FirstWrite 8}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "35", "Max" : "35"}
	, {"Name" : "Interval", "Min" : "34", "Max" : "34"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	mul_ln30 { ap_none {  { mul_ln30 in_data 0 10 } } }
	imu_in { ap_memory {  { imu_in_address0 mem_address 1 10 }  { imu_in_ce0 mem_ce 1 1 }  { imu_in_q0 mem_dout 0 8 } } }
	prev_bin { ap_memory {  { prev_bin_address0 mem_address 1 3 }  { prev_bin_ce0 mem_ce 1 1 }  { prev_bin_we0 mem_we 1 1 }  { prev_bin_d0 mem_din 1 10 }  { prev_bin_q0 mem_dout 0 10 } } }
	s0 { ap_memory {  { s0_address0 mem_address 1 4 }  { s0_ce0 mem_ce 1 1 }  { s0_we0 mem_we 1 1 }  { s0_d0 mem_din 1 1 }  { s0_address1 MemPortADDR2 1 4 }  { s0_ce1 MemPortCE2 1 1 }  { s0_we1 MemPortWE2 1 1 }  { s0_d1 MemPortDIN2 1 1 } } }
}
