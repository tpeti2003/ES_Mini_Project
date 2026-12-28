# This script segment is generated automatically by AutoPilot

if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler shape_accel_shape_accel_Pipeline_VITIS_LOOP_70_8_SNN_OUT_B_ROM_AUTO_1R BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler shape_accel_shape_accel_Pipeline_VITIS_LOOP_70_8_p_ZL9SNN_OUT_W_0_ROM_AUTO_1R BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler shape_accel_shape_accel_Pipeline_VITIS_LOOP_70_8_p_ZL9SNN_OUT_W_1_ROM_AUTO_1R BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler shape_accel_shape_accel_Pipeline_VITIS_LOOP_70_8_p_ZL9SNN_OUT_W_2_ROM_AUTO_1R BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler shape_accel_shape_accel_Pipeline_VITIS_LOOP_70_8_p_ZL9SNN_OUT_W_3_ROM_AUTO_1R BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler shape_accel_shape_accel_Pipeline_VITIS_LOOP_70_8_p_ZL9SNN_OUT_W_4_ROM_AUTO_1R BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler shape_accel_shape_accel_Pipeline_VITIS_LOOP_70_8_p_ZL9SNN_OUT_W_6_ROM_AUTO_1R BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler shape_accel_shape_accel_Pipeline_VITIS_LOOP_70_8_p_ZL9SNN_OUT_W_7_ROM_AUTO_1R BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler shape_accel_shape_accel_Pipeline_VITIS_LOOP_70_8_p_ZL9SNN_OUT_W_8_ROM_AUTO_1R BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler shape_accel_shape_accel_Pipeline_VITIS_LOOP_70_8_p_ZL9SNN_OUT_W_9_ROM_AUTO_1R BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler shape_accel_shape_accel_Pipeline_VITIS_LOOP_70_8_p_ZL9SNN_OUT_W_10_ROM_AUTO_1R BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler shape_accel_shape_accel_Pipeline_VITIS_LOOP_70_8_p_ZL9SNN_OUT_W_11_ROM_AUTO_1R BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
}


# clear list
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_begin
    cg_default_interface_gen_bundle_begin
    AESL_LIB_XILADAPTER::native_axis_begin
}

# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 120 \
    name out_acc \
    reset_level 1 \
    sync_rst true \
    dir IO \
    corename out_acc \
    op interface \
    ports { out_acc_address0 { O 3 vector } out_acc_ce0 { O 1 bit } out_acc_we0 { O 1 bit } out_acc_d0 { O 32 vector } out_acc_address1 { O 3 vector } out_acc_ce1 { O 1 bit } out_acc_q1 { I 32 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'out_acc'"
}
}


# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 98 \
    name s2_load \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_s2_load \
    op interface \
    ports { s2_load { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 99 \
    name s2_load_1 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_s2_load_1 \
    op interface \
    ports { s2_load_1 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 100 \
    name s2_load_2 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_s2_load_2 \
    op interface \
    ports { s2_load_2 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 101 \
    name s2_load_3 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_s2_load_3 \
    op interface \
    ports { s2_load_3 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 102 \
    name s2_load_4 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_s2_load_4 \
    op interface \
    ports { s2_load_4 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 103 \
    name s2_load_5 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_s2_load_5 \
    op interface \
    ports { s2_load_5 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 104 \
    name s2_load_6 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_s2_load_6 \
    op interface \
    ports { s2_load_6 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 105 \
    name s2_load_7 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_s2_load_7 \
    op interface \
    ports { s2_load_7 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 106 \
    name s2_load_8 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_s2_load_8 \
    op interface \
    ports { s2_load_8 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 107 \
    name s2_load_9 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_s2_load_9 \
    op interface \
    ports { s2_load_9 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 108 \
    name s2_load_10 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_s2_load_10 \
    op interface \
    ports { s2_load_10 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 109 \
    name s2_load_11 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_s2_load_11 \
    op interface \
    ports { s2_load_11 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 110 \
    name s2_load_12 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_s2_load_12 \
    op interface \
    ports { s2_load_12 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 111 \
    name s2_load_13 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_s2_load_13 \
    op interface \
    ports { s2_load_13 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 112 \
    name s2_load_14 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_s2_load_14 \
    op interface \
    ports { s2_load_14 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 113 \
    name s2_load_15 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_s2_load_15 \
    op interface \
    ports { s2_load_15 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 114 \
    name s2_load_16 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_s2_load_16 \
    op interface \
    ports { s2_load_16 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 115 \
    name s2_load_17 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_s2_load_17 \
    op interface \
    ports { s2_load_17 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 116 \
    name s2_load_18 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_s2_load_18 \
    op interface \
    ports { s2_load_18 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 117 \
    name s2_load_19 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_s2_load_19 \
    op interface \
    ports { s2_load_19 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 118 \
    name s2_load_20 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_s2_load_20 \
    op interface \
    ports { s2_load_20 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 119 \
    name s2_load_21 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_s2_load_21 \
    op interface \
    ports { s2_load_21 { I 1 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id -1 \
    name ap_ctrl \
    type ap_ctrl \
    reset_level 1 \
    sync_rst true \
    corename ap_ctrl \
    op interface \
    ports { ap_start { I 1 bit } ap_ready { O 1 bit } ap_done { O 1 bit } ap_idle { O 1 bit } } \
} "
}


# Adapter definition:
set PortName ap_clk
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_clock] == "cg_default_interface_gen_clock"} {
eval "cg_default_interface_gen_clock { \
    id -2 \
    name ${PortName} \
    reset_level 1 \
    sync_rst true \
    corename apif_ap_clk \
    data_wd ${DataWd} \
    op interface \
}"
} else {
puts "@W \[IMPL-113\] Cannot find bus interface model in the library. Ignored generation of bus interface for '${PortName}'"
}
}


# Adapter definition:
set PortName ap_rst
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_reset] == "cg_default_interface_gen_reset"} {
eval "cg_default_interface_gen_reset { \
    id -3 \
    name ${PortName} \
    reset_level 1 \
    sync_rst true \
    corename apif_ap_rst \
    data_wd ${DataWd} \
    op interface \
}"
} else {
puts "@W \[IMPL-114\] Cannot find bus interface model in the library. Ignored generation of bus interface for '${PortName}'"
}
}



# merge
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_end
    cg_default_interface_gen_bundle_end
    AESL_LIB_XILADAPTER::native_axis_end
}


# flow_control definition:
set InstName shape_accel_flow_control_loop_pipe_sequential_init_U
set CompName shape_accel_flow_control_loop_pipe_sequential_init
set name flow_control_loop_pipe_sequential_init
if {${::AESL::PGuard_autocg_gen} && ${::AESL::PGuard_autocg_ipmgen}} {
if {[info proc ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control] == "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control"} {
eval "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control { \
    name ${name} \
    prefix shape_accel_ \
}"
} else {
puts "@W \[IMPL-107\] Cannot find ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control, check your platform lib"
}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $CompName BINDTYPE interface TYPE internal_upc_flow_control INSTNAME $InstName
}


