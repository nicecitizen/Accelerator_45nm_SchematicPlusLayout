.subckt xrom_input_inv a z s=1
m1 z a vdd! vdd! PMOS_VTL L=50e-9 W='s*180e-9'
m0 z a 0 0 NMOS_VTL L=50e-9 W='s*90e-9'
.ends

.subckt xrom_input_and a b out s=1
m1 net16 a 0 0 NMOS_VTL L=50e-9 W='s*90e-9'
m0 z b net16 0 NMOS_VTL L=50e-9 W='s*90e-9'
m3 z b vdd! vdd! PMOS_VTL L=50e-9 W='s*90e-9'
m4 z a vdd! vdd! PMOS_VTL L=50e-9 W='s*90e-9'
xinv z out xrom_input_inv
.ends

.subckt xrom_input_and_tree a<0> a<1> a<2> a<3> out
xrom_and0 and0_left_in and0_right_in out xrom_input_and s=1
xrom_and1 a<0> a<1> and0_left_in xrom_input_and s=1
xrom_and2 a<2> a<3> and0_right_in xrom_input_and s=1
.ends

.subckt xrom_input_dec a<0> a<1> a<2> a<3> q<0> q<1> q<2> q<3> q<4> q<5> q<6> q<7> q<8> q<9> q<10> q<11>
+ q<12> q<13> q<14> q<15>
xrom_inv0 a<0> a_inv<0> xrom_input_inv s=2
xrom_inv1 a<1> a_inv<1> xrom_input_inv s=2
xrom_inv2 a<2> a_inv<2> xrom_input_inv s=2
xrom_inv3 a<3> a_inv<3> xrom_input_inv s=2
xrom_and_tree0 a_inv<0> a_inv<1> a_inv<2> a_inv<3> q<0> xrom_input_and_tree
xrom_and_tree1 a<0> a_inv<1> a_inv<2> a_inv<3> q<1> xrom_input_and_tree
xrom_and_tree2 a_inv<0> a<1> a_inv<2> a_inv<3> q<2> xrom_input_and_tree
xrom_and_tree3 a<0> a<1> a_inv<2> a_inv<3> q<3> xrom_input_and_tree
xrom_and_tree4 a_inv<0> a_inv<1> a<2> a_inv<3> q<4> xrom_input_and_tree
xrom_and_tree5 a<0> a_inv<1> a<2> a_inv<3> q<5> xrom_input_and_tree
xrom_and_tree6 a_inv<0> a<1> a<2> a_inv<3> q<6> xrom_input_and_tree
xrom_and_tree7 a<0> a<1> a<2> a_inv<3> q<7> xrom_input_and_tree
xrom_and_tree8 a_inv<0> a_inv<1> a_inv<2> a<3> q<8> xrom_input_and_tree
xrom_and_tree9 a<0> a_inv<1> a_inv<2> a<3> q<9> xrom_input_and_tree
xrom_and_tree10 a_inv<0> a<1> a_inv<2> a<3> q<10> xrom_input_and_tree
xrom_and_tree11 a<0> a<1> a_inv<2> a<3> q<11> xrom_input_and_tree
xrom_and_tree12 a_inv<0> a_inv<1> a<2> a<3> q<12> xrom_input_and_tree
xrom_and_tree13 a<0> a_inv<1> a<2> a<3> q<13> xrom_input_and_tree
xrom_and_tree14 a_inv<0> a<1> a<2> a<3> q<14> xrom_input_and_tree
xrom_and_tree15 a<0> a<1> a<2> a<3> q<15> xrom_input_and_tree
.ends

.subckt xrom_input_array sel<0> sel<1> sel<2> sel<3> sel<4> sel<5> sel<6> sel<7> sel<8> sel<9> sel<10> sel<11> sel<12> sel<13> sel<14> sel<15>
+ out<0> out<1> out<2> out<3>
R0 vdd! col<0> 310000
R1 vdd! col<1> 310000
R2 vdd! col<2> 310000
R3 vdd! col<3> 310000
mn1 col<1> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn2 col<2> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn3 col<3> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
xrom_inv0 col<0> out<0> xrom_input_inv s=1
xrom_inv1 col<1> out<1> xrom_input_inv s=1
xrom_inv2 col<2> out<2> xrom_input_inv s=1
xrom_inv3 col<3> out<3> xrom_input_inv s=1
.ends

.subckt xrom_input addr<0> addr<1> addr<2> addr<3> input<0> input<1> input<2> input<3>
xrom_dec_inst addr<0> addr<1> addr<2> addr<3> wl<0> wl<1> wl<2> wl<3> wl<4> wl<5> wl<6> wl<7> wl<8> wl<9> wl<10> wl<11>
+ wl<12> wl<13> wl<14> wl<15> xrom_input_dec
xrom_array_inst wl<0> wl<1> wl<2> wl<3> wl<4> wl<5> wl<6> wl<7> wl<8> wl<9> wl<10> wl<11> wl<12> wl<13> wl<14> wl<15>
+ input<0> input<1> input<2> input<3> xrom_input_array
.ends

