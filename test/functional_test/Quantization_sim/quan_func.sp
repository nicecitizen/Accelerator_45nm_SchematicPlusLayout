
** function_test


***********************************
* include your quantization module netlist 
***********************************


.include "./quan.sp"

.inc '/home/centos/PDK/FreePDK45/ncsu_basekit/models/hspice/tran_models/models_nom/NMOS_VTL.inc'
.inc '/home/centos/PDK/FreePDK45/ncsu_basekit/models/hspice/tran_models/models_nom/PMOS_VTL.inc'

***********************************
* Initial input
***********************************
** a<9:0>  = 0000110000
** relu_en = 1
** sh<2:0> = 011



***********************************
** the correct output b<3:0> = 0110, check your output
***********************************




***********************************
* you need to run this .sp file, and use wv& to show the result in your report
***********************************

** Here is an example of the instance. The order of signals may vary with your design.
** Please connect the signals correctly. (Do not modify the instance name when you instantiate your module)

vpower vdd 0 DC=700e-3
vground vss 0 DC=0
.param vdd_val =0.7

xi0 vdd vss relu_en a<0> a<1> a<2> a<3> a<4> a<5> a<6> a<7> a<8> a<9> b<3> b<2> b<1> b<0> shift<2> shift<1> shift<0> quantization



va0 shift<0> 0 PULSE vdd_val 0 0 0 0 'period' 'period*2'
va1 shift<1> 0 PULSE vdd_val 0 0 0 0 'period*2' 'period*4'
va2 shift<2> 0 PULSE vdd_val 0 0 0 0 'period*4' 'period*8'
va3 a<9> 0 PULSE vdd_val 0 0 0 0 'period*8' 'period*16'
va4 relu_en 0 PULSE vdd_val 0 0 0 0 'period*16' 'period*32'

**v4 shift<2> 0 DC=0
**v3<1> shift<1> 0 DC=vdd_val
**v3<0> shift<0> 0 DC=vdd_val
v0<1> a<5> 0 DC=vdd_val
v0<0> a<4> 0 DC=vdd_val
v2<3> a<3> 0 DC=0
v2<2> a<2> 0 DC=0
v2<1> a<1> 0 DC=0
v2<0> a<0> 0 DC=0
**v1<3> a<9> 0 DC=0
v1<2> a<8> 0 DC=0
v1<1> a<7> 0 DC=0
v1<0> a<6> 0 DC=0

.PARAM period = 2ns

** Simulation type
.TRAN 1e-12 'period*40' START=0.0
c0<3> b<3> 0 40e-15
c0<2> b<2> 0 40e-15
c0<1> b<1> 0 40e-15
c0<0> b<0> 0 40e-15 

.Probe 
+V(b<3>)
+V(b<2>) 
+V(b<1>)
+V(b<0>)
.end
