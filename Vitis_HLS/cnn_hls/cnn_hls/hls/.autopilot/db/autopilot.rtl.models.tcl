set SynModuleInfo {
  {SRCNAME shape_accel_Pipeline_VITIS_LOOP_17_1 MODELNAME shape_accel_Pipeline_VITIS_LOOP_17_1 RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_17_1
    SUBMODULES {
      {MODELNAME shape_accel_flow_control_loop_pipe_sequential_init RTLNAME shape_accel_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME shape_accel_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4 MODELNAME shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4 RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4
    SUBMODULES {
      {MODELNAME shape_accel_mul_64ns_66ns_129_5_1 RTLNAME shape_accel_mul_64ns_66ns_129_5_1 BINDTYPE op TYPE mul IMPL auto LATENCY 4 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_urem_6ns_4ns_3_10_1 RTLNAME shape_accel_urem_6ns_4ns_3_10_1 BINDTYPE op TYPE urem IMPL auto LATENCY 9 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_mul_7ns_9ns_15_1_1 RTLNAME shape_accel_mul_7ns_9ns_15_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_sparsemux_11_3_8_1_1 RTLNAME shape_accel_sparsemux_11_3_8_1_1 BINDTYPE op TYPE sparsemux IMPL compactencoding_dontcare}
      {MODELNAME shape_accel_mac_muladd_8s_7s_11s_14_4_1 RTLNAME shape_accel_mac_muladd_8s_7s_11s_14_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_mac_muladd_6ns_5ns_6ns_10_4_1 RTLNAME shape_accel_mac_muladd_6ns_5ns_6ns_10_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_mac_muladd_8s_7s_14s_15_4_1 RTLNAME shape_accel_mac_muladd_8s_7s_14s_15_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_mac_muladd_8s_6s_15s_15_4_1 RTLNAME shape_accel_mac_muladd_8s_6s_15s_15_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_mac_muladd_8s_7s_15s_16_4_1 RTLNAME shape_accel_mac_muladd_8s_7s_15s_16_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_mac_muladd_8s_6s_16s_16_4_1 RTLNAME shape_accel_mac_muladd_8s_6s_16s_16_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_mac_muladd_8s_7s_16s_16_4_1 RTLNAME shape_accel_mac_muladd_8s_7s_16s_16_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_mac_muladd_8s_7s_16s_17_4_1 RTLNAME shape_accel_mac_muladd_8s_7s_16s_17_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_mac_muladd_8s_7s_17s_17_4_1 RTLNAME shape_accel_mac_muladd_8s_7s_17s_17_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_mac_muladd_8s_6s_17s_17_4_1 RTLNAME shape_accel_mac_muladd_8s_6s_17s_17_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_mac_muladd_8s_7s_17s_18_4_1 RTLNAME shape_accel_mac_muladd_8s_7s_17s_18_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_mac_muladd_8s_7s_18s_18_4_1 RTLNAME shape_accel_mac_muladd_8s_7s_18s_18_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_mac_muladd_8s_6s_18s_18_4_1 RTLNAME shape_accel_mac_muladd_8s_6s_18s_18_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_CNN_C1_B_ROM_AUTO_1R RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_CNN_C1_B_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_2_ROM_AUTObkb RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_2_ROM_AUTObkb BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_3_ROM_AUTOcud RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_3_ROM_AUTOcud BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_7_ROM_AUTOdEe RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_7_ROM_AUTOdEe BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_8_ROM_AUTOeOg RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_8_ROM_AUTOeOg BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_12_ROM_AUTfYi RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_12_ROM_AUTfYi BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_13_ROM_AUTg8j RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_13_ROM_AUTg8j BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_0_ROM_AUTOhbi RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_0_ROM_AUTOhbi BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_1_ROM_AUTOibs RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_1_ROM_AUTOibs BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_4_ROM_AUTOjbC RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_4_ROM_AUTOjbC BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_5_ROM_AUTOkbM RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_5_ROM_AUTOkbM BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_6_ROM_AUTOlbW RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_6_ROM_AUTOlbW BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_9_ROM_AUTOmb6 RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_9_ROM_AUTOmb6 BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_10_ROM_AUTncg RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_10_ROM_AUTncg BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_11_ROM_AUTocq RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_11_ROM_AUTocq BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_14_ROM_AUTpcA RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_26_3_VITIS_LOOP_27_4_p_ZL8CNN_C1_W_14_ROM_AUTpcA BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME shape_accel_Pipeline_VITIS_LOOP_48_7_VITIS_LOOP_49_8 MODELNAME shape_accel_Pipeline_VITIS_LOOP_48_7_VITIS_LOOP_49_8 RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_48_7_VITIS_LOOP_49_8
    SUBMODULES {
      {MODELNAME shape_accel_urem_5ns_3ns_2_9_1 RTLNAME shape_accel_urem_5ns_3ns_2_9_1 BINDTYPE op TYPE urem IMPL auto LATENCY 8 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_mul_5ns_7ns_10_1_1 RTLNAME shape_accel_mul_5ns_7ns_10_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_mul_5ns_7ns_11_1_1 RTLNAME shape_accel_mul_5ns_7ns_11_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10 MODELNAME shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10 RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10
    SUBMODULES {
      {MODELNAME shape_accel_urem_4ns_3ns_2_8_1 RTLNAME shape_accel_urem_4ns_3ns_2_8_1 BINDTYPE op TYPE urem IMPL auto LATENCY 7 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_sparsemux_7_2_7_1_1 RTLNAME shape_accel_sparsemux_7_2_7_1_1 BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
      {MODELNAME shape_accel_mul_11ns_9ns_18_1_1 RTLNAME shape_accel_mul_11ns_9ns_18_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_mac_muladd_7ns_6s_10s_13_4_1 RTLNAME shape_accel_mac_muladd_7ns_6s_10s_13_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_mac_muladd_7ns_6s_13s_14_4_1 RTLNAME shape_accel_mac_muladd_7ns_6s_13s_14_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_mac_muladd_7ns_6s_14s_15_4_1 RTLNAME shape_accel_mac_muladd_7ns_6s_14s_15_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_mac_muladd_7ns_6s_15s_15_4_1 RTLNAME shape_accel_mac_muladd_7ns_6s_15s_15_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_mac_muladd_7ns_6s_15s_16_4_1 RTLNAME shape_accel_mac_muladd_7ns_6s_15s_16_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_mac_muladd_7ns_7s_16s_16_4_1 RTLNAME shape_accel_mac_muladd_7ns_7s_16s_16_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_mac_muladd_7ns_6s_16s_16_4_1 RTLNAME shape_accel_mac_muladd_7ns_6s_16s_16_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_mac_muladd_7ns_6s_16s_17_4_1 RTLNAME shape_accel_mac_muladd_7ns_6s_16s_17_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_mac_muladd_7ns_6s_17s_17_4_1 RTLNAME shape_accel_mac_muladd_7ns_6s_17s_17_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_mac_muladd_7ns_7s_17s_17_4_1 RTLNAME shape_accel_mac_muladd_7ns_7s_17s_17_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_mac_muladd_7ns_7s_17s_18_4_1 RTLNAME shape_accel_mac_muladd_7ns_7s_17s_18_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_mac_muladd_7ns_6s_18s_18_4_1 RTLNAME shape_accel_mac_muladd_7ns_6s_18s_18_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_mac_muladd_7ns_7s_18s_18_4_1 RTLNAME shape_accel_mac_muladd_7ns_7s_18s_18_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_mac_muladd_7ns_6s_18s_19_4_1 RTLNAME shape_accel_mac_muladd_7ns_6s_18s_19_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_mac_muladd_7ns_6s_19s_19_4_1 RTLNAME shape_accel_mac_muladd_7ns_6s_19s_19_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_mac_muladd_7ns_7s_19s_19_4_1 RTLNAME shape_accel_mac_muladd_7ns_7s_19s_19_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_CNN_C2_B_ROM_AUTO_1R RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_CNN_C2_B_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_1_ROM_AUTqcK RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_1_ROM_AUTqcK BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_4_ROM_AUTrcU RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_4_ROM_AUTrcU BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_7_ROM_AUTsc4 RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_7_ROM_AUTsc4 BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_10_ROM_AUtde RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_10_ROM_AUtde BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_13_ROM_AUudo RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_13_ROM_AUudo BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_16_ROM_AUvdy RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_16_ROM_AUvdy BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_19_ROM_AUwdI RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_19_ROM_AUwdI BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_22_ROM_AUxdS RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_22_ROM_AUxdS BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_0_ROM_AUTyd2 RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_0_ROM_AUTyd2 BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_2_ROM_AUTzec RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_2_ROM_AUTzec BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_3_ROM_AUTAem RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_3_ROM_AUTAem BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_5_ROM_AUTBew RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_5_ROM_AUTBew BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_6_ROM_AUTCeG RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_6_ROM_AUTCeG BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_8_ROM_AUTDeQ RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_8_ROM_AUTDeQ BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_9_ROM_AUTEe0 RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_9_ROM_AUTEe0 BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_11_ROM_AUFfa RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_11_ROM_AUFfa BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_12_ROM_AUGfk RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_12_ROM_AUGfk BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_14_ROM_AUHfu RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_14_ROM_AUHfu BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_15_ROM_AUIfE RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_15_ROM_AUIfE BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_17_ROM_AUJfO RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_17_ROM_AUJfO BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_18_ROM_AUKfY RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_18_ROM_AUKfY BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_20_ROM_AULf8 RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_20_ROM_AULf8 BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_21_ROM_AUMgi RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_21_ROM_AUMgi BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_23_ROM_AUNgs RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_59_9_VITIS_LOOP_61_10_p_ZL8CNN_C2_W_23_ROM_AUNgs BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME shape_accel_Pipeline_VITIS_LOOP_86_14 MODELNAME shape_accel_Pipeline_VITIS_LOOP_86_14 RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_86_14
    SUBMODULES {
      {MODELNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_86_14_CNN_FC_W_ROM_AUTO_1R RTLNAME shape_accel_shape_accel_Pipeline_VITIS_LOOP_86_14_CNN_FC_W_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME shape_accel MODELNAME shape_accel RTLNAME shape_accel IS_TOP 1
    SUBMODULES {
      {MODELNAME shape_accel_fmul_32ns_32ns_32_4_max_dsp_1 RTLNAME shape_accel_fmul_32ns_32ns_32_4_max_dsp_1 BINDTYPE op TYPE fmul IMPL maxdsp LATENCY 3 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_sitofp_32s_32_6_no_dsp_1 RTLNAME shape_accel_sitofp_32s_32_6_no_dsp_1 BINDTYPE op TYPE sitofp IMPL auto LATENCY 5 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_CNN_FC_B_ROM_AUTO_1R RTLNAME shape_accel_CNN_FC_B_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_in_buf_RAM_AUTO_1R1W RTLNAME shape_accel_in_buf_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_c1_out_RAM_AUTO_1R1W RTLNAME shape_accel_c1_out_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_p1_out_RAM_AUTO_1R1W RTLNAME shape_accel_p1_out_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_gap_acc_RAM_AUTO_1R1W RTLNAME shape_accel_gap_acc_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME shape_accel_CTRL_s_axi RTLNAME shape_accel_CTRL_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
