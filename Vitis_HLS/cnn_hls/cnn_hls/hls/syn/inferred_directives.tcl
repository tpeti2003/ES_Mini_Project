# Inferred from performance & pipeline pragmas/directives
set_directive_array_partition shape_accel/CNN_C1_W -dim=1 -type=cyclic -factor=15 CNN_C1_W
set_directive_array_partition shape_accel/in_buf_0 -dim=1 -type=cyclic -factor=5 in_buf_0
set_directive_loop_flatten shape_accel/VITIS_LOOP_27_4
set_directive_loop_flatten shape_accel/VITIS_LOOP_49_8
set_directive_array_partition shape_accel/CNN_C2_W -dim=1 -type=cyclic -factor=24 CNN_C2_W
set_directive_array_partition shape_accel/p1_out -dim=1 -type=complete p1_out
set_directive_loop_flatten shape_accel/VITIS_LOOP_61_10
