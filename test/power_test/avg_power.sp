** power_avg

.INCLUDE "/home/mengzhh2024/EE213_assistant_25fall/project_25_release/trans_models/NMOS_VTL.inc"
.INCLUDE "/home/mengzhh2024/EE213_assistant_25fall/project_25_release/trans_models/PMOS_VTL.inc"

** INCLUDE SIMULATION CONFIGURATION
**.INCLUDE "./test/accelerator_test/sim_config.sp"

** INCLUDE WEIGHT ROM
.INCLUDE "./test/accelerator_test/weight/weight_rom/weight.sp"

** INCLUDE INPUT ROM
.INCLUDE "./test/accelerator_test/input/input_rom/input.sp"

** INCLUDE CONTROL & BUFFER & QUANTIZATION & PERIPHERY circuit
.INCLUDE "./test/accelerator_test/testbench.sp"

** INCLUDE TEST_BENCH_CIRCUIT inst
.INCLUDE "./test/accelerator_test/testbench_inst.sp"

** INCLUDE TOP inst
.INCLUDE "./test/inst/Combined_inst.sp"

.GLOBAL vdd!
.PARAM vdd_val = 0.7

** T1 IS THE TOT_DELAY MEASURED IN TOT_DELAY.SP, YOU NEED TO ENTER THE VALUE OF T1.

.PARAM T0= 0.1NS
.PARAM T1= 
.PARAM T2= T1+0.1NS
.PARAM STEP= 1PS
.TRAN STEP T2

.MEASURE TOT_POWER AVG POWER FROM T0 TO T1

.END