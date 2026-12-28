# Inferred from syn.compile.pipeline_loops=64
set_directive_pipeline shape_accel/VITIS_LOOP_82_10
# Inferred from performance & pipeline pragmas/directives
set_directive_array_partition shape_accel/SNN_FC1_W -dim=1 -type=cyclic -factor=6 SNN_FC1_W
set_directive_array_partition shape_accel/SNN_FC2_W -dim=1 -type=cyclic -factor=16 SNN_FC2_W
set_directive_array_partition shape_accel/SNN_OUT_W -dim=1 -type=cyclic -factor=12 SNN_OUT_W
