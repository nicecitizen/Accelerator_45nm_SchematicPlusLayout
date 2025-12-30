.subckt xrom_weight_inv a z s=1
m1 z a vdd! vdd! PMOS_VTL L=50e-9 W='s*180e-9'
m0 z a 0 0 NMOS_VTL L=50e-9 W='s*90e-9'
.ends

.subckt xrom_weight_and a b out s=1
m1 net16 a 0 0 NMOS_VTL L=50e-9 W='s*90e-9'
m0 z b net16 0 NMOS_VTL L=50e-9 W='s*90e-9'
m3 z b vdd! vdd! PMOS_VTL L=50e-9 W='s*90e-9'
m4 z a vdd! vdd! PMOS_VTL L=50e-9 W='s*90e-9'
xinv z out xrom_weight_inv
.ends

.subckt xrom_weight_and_tree a<0> a<1> a<2> a<3> out
xrom_and0 and0_left_in and0_right_in out xrom_weight_and s=1
xrom_and1 a<0> a<1> and0_left_in xrom_weight_and s=1
xrom_and2 a<2> a<3> and0_right_in xrom_weight_and s=1
.ends

.subckt xrom_weight_dec a<0> a<1> a<2> a<3> q<0> q<1> q<2> q<3> q<4> q<5> q<6> q<7> q<8> q<9> q<10> q<11>
+ q<12> q<13> q<14> q<15>
xrom_inv0 a<0> a_inv<0> xrom_weight_inv s=2
xrom_inv1 a<1> a_inv<1> xrom_weight_inv s=2
xrom_inv2 a<2> a_inv<2> xrom_weight_inv s=2
xrom_inv3 a<3> a_inv<3> xrom_weight_inv s=2
xrom_and_tree0 a_inv<0> a_inv<1> a_inv<2> a_inv<3> q<0> xrom_weight_and_tree
xrom_and_tree1 a<0> a_inv<1> a_inv<2> a_inv<3> q<1> xrom_weight_and_tree
xrom_and_tree2 a_inv<0> a<1> a_inv<2> a_inv<3> q<2> xrom_weight_and_tree
xrom_and_tree3 a<0> a<1> a_inv<2> a_inv<3> q<3> xrom_weight_and_tree
xrom_and_tree4 a_inv<0> a_inv<1> a<2> a_inv<3> q<4> xrom_weight_and_tree
xrom_and_tree5 a<0> a_inv<1> a<2> a_inv<3> q<5> xrom_weight_and_tree
xrom_and_tree6 a_inv<0> a<1> a<2> a_inv<3> q<6> xrom_weight_and_tree
xrom_and_tree7 a<0> a<1> a<2> a_inv<3> q<7> xrom_weight_and_tree
xrom_and_tree8 a_inv<0> a_inv<1> a_inv<2> a<3> q<8> xrom_weight_and_tree
xrom_and_tree9 a<0> a_inv<1> a_inv<2> a<3> q<9> xrom_weight_and_tree
xrom_and_tree10 a_inv<0> a<1> a_inv<2> a<3> q<10> xrom_weight_and_tree
xrom_and_tree11 a<0> a<1> a_inv<2> a<3> q<11> xrom_weight_and_tree
xrom_and_tree12 a_inv<0> a_inv<1> a<2> a<3> q<12> xrom_weight_and_tree
xrom_and_tree13 a<0> a_inv<1> a<2> a<3> q<13> xrom_weight_and_tree
xrom_and_tree14 a_inv<0> a<1> a<2> a<3> q<14> xrom_weight_and_tree
xrom_and_tree15 a<0> a<1> a<2> a<3> q<15> xrom_weight_and_tree
.ends

.subckt xrom_weight_array sel<0> sel<1> sel<2> sel<3> sel<4> sel<5> sel<6> sel<7> sel<8> sel<9> sel<10> sel<11> sel<12> sel<13> sel<14> sel<15>
+ out<0> out<1> out<2> out<3> out<4> out<5> out<6> out<7> out<8> out<9> out<10> out<11> out<12> out<13> out<14> out<15>
+ out<16> out<17> out<18> out<19> out<20> out<21> out<22> out<23> out<24> out<25> out<26> out<27> out<28> out<29> out<30> out<31>
+ out<32> out<33> out<34> out<35> out<36> out<37> out<38> out<39> out<40> out<41> out<42> out<43> out<44> out<45> out<46> out<47>
R0 vdd! col<0> 310000
R1 vdd! col<1> 310000
R2 vdd! col<2> 310000
R3 vdd! col<3> 310000
R4 vdd! col<4> 310000
R5 vdd! col<5> 310000
R6 vdd! col<6> 310000
R7 vdd! col<7> 310000
R8 vdd! col<8> 310000
R9 vdd! col<9> 310000
R10 vdd! col<10> 310000
R11 vdd! col<11> 310000
R12 vdd! col<12> 310000
R13 vdd! col<13> 310000
R14 vdd! col<14> 310000
R15 vdd! col<15> 310000
R16 vdd! col<16> 310000
R17 vdd! col<17> 310000
R18 vdd! col<18> 310000
R19 vdd! col<19> 310000
R20 vdd! col<20> 310000
R21 vdd! col<21> 310000
R22 vdd! col<22> 310000
R23 vdd! col<23> 310000
R24 vdd! col<24> 310000
R25 vdd! col<25> 310000
R26 vdd! col<26> 310000
R27 vdd! col<27> 310000
R28 vdd! col<28> 310000
R29 vdd! col<29> 310000
R30 vdd! col<30> 310000
R31 vdd! col<31> 310000
R32 vdd! col<32> 310000
R33 vdd! col<33> 310000
R34 vdd! col<34> 310000
R35 vdd! col<35> 310000
R36 vdd! col<36> 310000
R37 vdd! col<37> 310000
R38 vdd! col<38> 310000
R39 vdd! col<39> 310000
R40 vdd! col<40> 310000
R41 vdd! col<41> 310000
R42 vdd! col<42> 310000
R43 vdd! col<43> 310000
R44 vdd! col<44> 310000
R45 vdd! col<45> 310000
R46 vdd! col<46> 310000
R47 vdd! col<47> 310000
mn0 col<0> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn6 col<6> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn7 col<7> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn12 col<12> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn13 col<13> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn14 col<14> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn16 col<16> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn18 col<18> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn19 col<19> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn21 col<21> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn22 col<22> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn23 col<23> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn25 col<25> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn27 col<27> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn30 col<30> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn31 col<31> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn33 col<33> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn36 col<36> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn39 col<39> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn41 col<41> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn42 col<42> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn46 col<46> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn48 col<0> sel<1> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn50 col<2> sel<1> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn54 col<6> sel<1> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn55 col<7> sel<1> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn56 col<8> sel<1> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn57 col<9> sel<1> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn60 col<12> sel<1> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn66 col<18> sel<1> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn68 col<20> sel<1> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn70 col<22> sel<1> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn73 col<25> sel<1> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn75 col<27> sel<1> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn78 col<30> sel<1> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn82 col<34> sel<1> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn90 col<42> sel<1> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn91 col<43> sel<1> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn92 col<44> sel<1> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn93 col<45> sel<1> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn95 col<47> sel<1> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn96 col<0> sel<2> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn98 col<2> sel<2> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn99 col<3> sel<2> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn103 col<7> sel<2> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn106 col<10> sel<2> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn107 col<11> sel<2> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn111 col<15> sel<2> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn114 col<18> sel<2> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn115 col<19> sel<2> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn116 col<20> sel<2> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn118 col<22> sel<2> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn119 col<23> sel<2> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn120 col<24> sel<2> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn123 col<27> sel<2> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn127 col<31> sel<2> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn128 col<32> sel<2> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn129 col<33> sel<2> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn130 col<34> sel<2> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn131 col<35> sel<2> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn132 col<36> sel<2> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn133 col<37> sel<2> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn136 col<40> sel<2> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn139 col<43> sel<2> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn142 col<46> sel<2> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn144 col<0> sel<3> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn145 col<1> sel<3> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn147 col<3> sel<3> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn148 col<4> sel<3> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn149 col<5> sel<3> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn150 col<6> sel<3> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn151 col<7> sel<3> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn153 col<9> sel<3> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn156 col<12> sel<3> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn158 col<14> sel<3> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn159 col<15> sel<3> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn160 col<16> sel<3> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn161 col<17> sel<3> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn163 col<19> sel<3> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn165 col<21> sel<3> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn166 col<22> sel<3> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn167 col<23> sel<3> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn168 col<24> sel<3> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn169 col<25> sel<3> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn170 col<26> sel<3> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn172 col<28> sel<3> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn174 col<30> sel<3> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn175 col<31> sel<3> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn176 col<32> sel<3> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn177 col<33> sel<3> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn179 col<35> sel<3> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn181 col<37> sel<3> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn183 col<39> sel<3> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn192 col<0> sel<4> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn193 col<1> sel<4> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn194 col<2> sel<4> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn196 col<4> sel<4> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn197 col<5> sel<4> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn198 col<6> sel<4> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn201 col<9> sel<4> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn207 col<15> sel<4> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn208 col<16> sel<4> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn210 col<18> sel<4> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn212 col<20> sel<4> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn216 col<24> sel<4> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn217 col<25> sel<4> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn218 col<26> sel<4> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn226 col<34> sel<4> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn231 col<39> sel<4> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn234 col<42> sel<4> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn235 col<43> sel<4> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn236 col<44> sel<4> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn237 col<45> sel<4> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn240 col<0> sel<5> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn243 col<3> sel<5> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn244 col<4> sel<5> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn245 col<5> sel<5> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn252 col<12> sel<5> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn255 col<15> sel<5> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn256 col<16> sel<5> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn259 col<19> sel<5> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn260 col<20> sel<5> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn261 col<21> sel<5> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn263 col<23> sel<5> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn268 col<28> sel<5> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn270 col<30> sel<5> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn272 col<32> sel<5> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn273 col<33> sel<5> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn274 col<34> sel<5> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn275 col<35> sel<5> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn276 col<36> sel<5> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn277 col<37> sel<5> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn278 col<38> sel<5> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn279 col<39> sel<5> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn280 col<40> sel<5> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn282 col<42> sel<5> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn284 col<44> sel<5> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn286 col<46> sel<5> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn287 col<47> sel<5> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn288 col<0> sel<6> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn290 col<2> sel<6> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn294 col<6> sel<6> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn296 col<8> sel<6> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn301 col<13> sel<6> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn302 col<14> sel<6> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn304 col<16> sel<6> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn305 col<17> sel<6> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn306 col<18> sel<6> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn309 col<21> sel<6> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn311 col<23> sel<6> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn313 col<25> sel<6> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn315 col<27> sel<6> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn316 col<28> sel<6> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn319 col<31> sel<6> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn321 col<33> sel<6> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn324 col<36> sel<6> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn325 col<37> sel<6> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn331 col<43> sel<6> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn332 col<44> sel<6> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn333 col<45> sel<6> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn334 col<46> sel<6> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn335 col<47> sel<6> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn336 col<0> sel<7> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn339 col<3> sel<7> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn340 col<4> sel<7> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn346 col<10> sel<7> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn349 col<13> sel<7> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn351 col<15> sel<7> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn352 col<16> sel<7> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn353 col<17> sel<7> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn357 col<21> sel<7> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn358 col<22> sel<7> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn359 col<23> sel<7> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn361 col<25> sel<7> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn366 col<30> sel<7> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn368 col<32> sel<7> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn373 col<37> sel<7> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn374 col<38> sel<7> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn375 col<39> sel<7> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn378 col<42> sel<7> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn379 col<43> sel<7> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn380 col<44> sel<7> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn381 col<45> sel<7> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn382 col<46> sel<7> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn383 col<47> sel<7> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn388 col<4> sel<8> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn390 col<6> sel<8> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn391 col<7> sel<8> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn393 col<9> sel<8> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn394 col<10> sel<8> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn395 col<11> sel<8> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn396 col<12> sel<8> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn398 col<14> sel<8> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn403 col<19> sel<8> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn405 col<21> sel<8> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn407 col<23> sel<8> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn409 col<25> sel<8> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn415 col<31> sel<8> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn416 col<32> sel<8> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn420 col<36> sel<8> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn422 col<38> sel<8> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn424 col<40> sel<8> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn426 col<42> sel<8> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn427 col<43> sel<8> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn428 col<44> sel<8> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn429 col<45> sel<8> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn430 col<46> sel<8> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn433 col<1> sel<9> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn436 col<4> sel<9> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn437 col<5> sel<9> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn439 col<7> sel<9> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn440 col<8> sel<9> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn441 col<9> sel<9> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn442 col<10> sel<9> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn443 col<11> sel<9> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn447 col<15> sel<9> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn450 col<18> sel<9> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn451 col<19> sel<9> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn452 col<20> sel<9> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn454 col<22> sel<9> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn457 col<25> sel<9> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn458 col<26> sel<9> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn463 col<31> sel<9> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn464 col<32> sel<9> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn466 col<34> sel<9> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn469 col<37> sel<9> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn470 col<38> sel<9> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn471 col<39> sel<9> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn472 col<40> sel<9> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn474 col<42> sel<9> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn475 col<43> sel<9> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn477 col<45> sel<9> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn478 col<46> sel<9> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn480 col<0> sel<10> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn481 col<1> sel<10> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn483 col<3> sel<10> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn484 col<4> sel<10> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn485 col<5> sel<10> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn486 col<6> sel<10> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn492 col<12> sel<10> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn493 col<13> sel<10> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn494 col<14> sel<10> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn496 col<16> sel<10> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn499 col<19> sel<10> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn500 col<20> sel<10> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn502 col<22> sel<10> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn503 col<23> sel<10> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn504 col<24> sel<10> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn507 col<27> sel<10> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn508 col<28> sel<10> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn531 col<3> sel<11> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn533 col<5> sel<11> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn534 col<6> sel<11> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn536 col<8> sel<11> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn537 col<9> sel<11> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn540 col<12> sel<11> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn542 col<14> sel<11> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn544 col<16> sel<11> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn545 col<17> sel<11> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn547 col<19> sel<11> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn552 col<24> sel<11> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn553 col<25> sel<11> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn554 col<26> sel<11> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn555 col<27> sel<11> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn557 col<29> sel<11> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn576 col<0> sel<12> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn583 col<7> sel<12> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn589 col<13> sel<12> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn591 col<15> sel<12> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn594 col<18> sel<12> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn600 col<24> sel<12> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn604 col<28> sel<12> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn624 col<0> sel<13> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn625 col<1> sel<13> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn626 col<2> sel<13> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn628 col<4> sel<13> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn629 col<5> sel<13> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn630 col<6> sel<13> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn632 col<8> sel<13> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn634 col<10> sel<13> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn639 col<15> sel<13> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn640 col<16> sel<13> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn642 col<18> sel<13> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn644 col<20> sel<13> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn646 col<22> sel<13> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn648 col<24> sel<13> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn649 col<25> sel<13> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn650 col<26> sel<13> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn651 col<27> sel<13> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn652 col<28> sel<13> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn673 col<1> sel<14> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn674 col<2> sel<14> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn675 col<3> sel<14> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn676 col<4> sel<14> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn677 col<5> sel<14> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn678 col<6> sel<14> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn679 col<7> sel<14> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn684 col<12> sel<14> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn688 col<16> sel<14> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn689 col<17> sel<14> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn690 col<18> sel<14> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn691 col<19> sel<14> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn693 col<21> sel<14> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn694 col<22> sel<14> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn697 col<25> sel<14> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn720 col<0> sel<15> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn721 col<1> sel<15> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn722 col<2> sel<15> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn723 col<3> sel<15> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn724 col<4> sel<15> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn725 col<5> sel<15> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn727 col<7> sel<15> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn732 col<12> sel<15> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn735 col<15> sel<15> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn737 col<17> sel<15> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn739 col<19> sel<15> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn741 col<21> sel<15> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn747 col<27> sel<15> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn748 col<28> sel<15> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn749 col<29> sel<15> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
xrom_inv0 col<0> out<0> xrom_weight_inv s=1
xrom_inv1 col<1> out<1> xrom_weight_inv s=1
xrom_inv2 col<2> out<2> xrom_weight_inv s=1
xrom_inv3 col<3> out<3> xrom_weight_inv s=1
xrom_inv4 col<4> out<4> xrom_weight_inv s=1
xrom_inv5 col<5> out<5> xrom_weight_inv s=1
xrom_inv6 col<6> out<6> xrom_weight_inv s=1
xrom_inv7 col<7> out<7> xrom_weight_inv s=1
xrom_inv8 col<8> out<8> xrom_weight_inv s=1
xrom_inv9 col<9> out<9> xrom_weight_inv s=1
xrom_inv10 col<10> out<10> xrom_weight_inv s=1
xrom_inv11 col<11> out<11> xrom_weight_inv s=1
xrom_inv12 col<12> out<12> xrom_weight_inv s=1
xrom_inv13 col<13> out<13> xrom_weight_inv s=1
xrom_inv14 col<14> out<14> xrom_weight_inv s=1
xrom_inv15 col<15> out<15> xrom_weight_inv s=1
xrom_inv16 col<16> out<16> xrom_weight_inv s=1
xrom_inv17 col<17> out<17> xrom_weight_inv s=1
xrom_inv18 col<18> out<18> xrom_weight_inv s=1
xrom_inv19 col<19> out<19> xrom_weight_inv s=1
xrom_inv20 col<20> out<20> xrom_weight_inv s=1
xrom_inv21 col<21> out<21> xrom_weight_inv s=1
xrom_inv22 col<22> out<22> xrom_weight_inv s=1
xrom_inv23 col<23> out<23> xrom_weight_inv s=1
xrom_inv24 col<24> out<24> xrom_weight_inv s=1
xrom_inv25 col<25> out<25> xrom_weight_inv s=1
xrom_inv26 col<26> out<26> xrom_weight_inv s=1
xrom_inv27 col<27> out<27> xrom_weight_inv s=1
xrom_inv28 col<28> out<28> xrom_weight_inv s=1
xrom_inv29 col<29> out<29> xrom_weight_inv s=1
xrom_inv30 col<30> out<30> xrom_weight_inv s=1
xrom_inv31 col<31> out<31> xrom_weight_inv s=1
xrom_inv32 col<32> out<32> xrom_weight_inv s=1
xrom_inv33 col<33> out<33> xrom_weight_inv s=1
xrom_inv34 col<34> out<34> xrom_weight_inv s=1
xrom_inv35 col<35> out<35> xrom_weight_inv s=1
xrom_inv36 col<36> out<36> xrom_weight_inv s=1
xrom_inv37 col<37> out<37> xrom_weight_inv s=1
xrom_inv38 col<38> out<38> xrom_weight_inv s=1
xrom_inv39 col<39> out<39> xrom_weight_inv s=1
xrom_inv40 col<40> out<40> xrom_weight_inv s=1
xrom_inv41 col<41> out<41> xrom_weight_inv s=1
xrom_inv42 col<42> out<42> xrom_weight_inv s=1
xrom_inv43 col<43> out<43> xrom_weight_inv s=1
xrom_inv44 col<44> out<44> xrom_weight_inv s=1
xrom_inv45 col<45> out<45> xrom_weight_inv s=1
xrom_inv46 col<46> out<46> xrom_weight_inv s=1
xrom_inv47 col<47> out<47> xrom_weight_inv s=1
.ends

.subckt xrom_weight addr<0> addr<1> addr<2> addr<3> weight<0> weight<1> weight<2> weight<3> weight<4> weight<5> weight<6> weight<7> weight<8> weight<9> weight<10> weight<11>
+ weight<12> weight<13> weight<14> weight<15> weight<16> weight<17> weight<18> weight<19> weight<20> weight<21> weight<22> weight<23> weight<24> weight<25> weight<26> weight<27>
+ weight<28> weight<29> weight<30> weight<31> weight<32> weight<33> weight<34> weight<35> weight<36> weight<37> weight<38> weight<39> weight<40> weight<41> weight<42> weight<43>
+ weight<44> weight<45> weight<46> weight<47>
xrom_dec_inst addr<0> addr<1> addr<2> addr<3> wl<0> wl<1> wl<2> wl<3> wl<4> wl<5> wl<6> wl<7> wl<8> wl<9> wl<10> wl<11>
+ wl<12> wl<13> wl<14> wl<15> xrom_weight_dec
xrom_array_inst wl<0> wl<1> wl<2> wl<3> wl<4> wl<5> wl<6> wl<7> wl<8> wl<9> wl<10> wl<11> wl<12> wl<13> wl<14> wl<15>
+ weight<0> weight<1> weight<2> weight<3> weight<4> weight<5> weight<6> weight<7> weight<8> weight<9> weight<10> weight<11> weight<12> weight<13> weight<14> weight<15>
+ weight<16> weight<17> weight<18> weight<19> weight<20> weight<21> weight<22> weight<23> weight<24> weight<25> weight<26> weight<27> weight<28> weight<29> weight<30> weight<31>
+ weight<32> weight<33> weight<34> weight<35> weight<36> weight<37> weight<38> weight<39> weight<40> weight<41> weight<42> weight<43> weight<44> weight<45> weight<46> weight<47> xrom_weight_array
.ends

