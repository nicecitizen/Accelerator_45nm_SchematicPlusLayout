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

.subckt xrom_input_and_tree a<0> out
v_out out a<0> DC=0
.ends

.subckt xrom_input_dec a<0> q<0> q<1>
xrom_inv0 a<0> a_inv<0> xrom_input_inv s=2
xrom_and_tree0 a_inv<0> q<0> xrom_input_and_tree
xrom_and_tree1 a<0> q<1> xrom_input_and_tree
.ends

.subckt xrom_input_array sel<0> sel<1> out<0> out<1> out<2> out<3> out<4> out<5> out<6> out<7> out<8> out<9> out<10> out<11> out<12> out<13>
+ out<14> out<15> out<16> out<17> out<18> out<19> out<20> out<21> out<22> out<23> out<24> out<25> out<26> out<27> out<28> out<29>
+ out<30> out<31> out<32> out<33> out<34> out<35> out<36> out<37> out<38> out<39> out<40> out<41> out<42> out<43> out<44> out<45>
+ out<46> out<47> out<48> out<49> out<50> out<51> out<52> out<53> out<54> out<55> out<56> out<57> out<58> out<59> out<60> out<61>
+ out<62> out<63>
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
R48 vdd! col<48> 310000
R49 vdd! col<49> 310000
R50 vdd! col<50> 310000
R51 vdd! col<51> 310000
R52 vdd! col<52> 310000
R53 vdd! col<53> 310000
R54 vdd! col<54> 310000
R55 vdd! col<55> 310000
R56 vdd! col<56> 310000
R57 vdd! col<57> 310000
R58 vdd! col<58> 310000
R59 vdd! col<59> 310000
R60 vdd! col<60> 310000
R61 vdd! col<61> 310000
R62 vdd! col<62> 310000
R63 vdd! col<63> 310000
mn0 col<0> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn3 col<3> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn4 col<4> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn5 col<5> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn6 col<6> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn7 col<7> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn10 col<10> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn11 col<11> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn13 col<13> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn14 col<14> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn20 col<20> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn22 col<22> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn26 col<26> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn27 col<27> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn28 col<28> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn32 col<32> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn33 col<33> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn34 col<34> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn35 col<35> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn36 col<36> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn38 col<38> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn39 col<39> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn40 col<40> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn43 col<43> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn45 col<45> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn46 col<46> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn47 col<47> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn48 col<48> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn52 col<52> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn53 col<53> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn54 col<54> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn55 col<55> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn57 col<57> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn59 col<59> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
mn60 col<60> sel<0> 0 0 NMOS_VTL L=50e-9 W='1*90e-9'
xrom_inv0 col<0> out<0> xrom_input_inv s=1
xrom_inv1 col<1> out<1> xrom_input_inv s=1
xrom_inv2 col<2> out<2> xrom_input_inv s=1
xrom_inv3 col<3> out<3> xrom_input_inv s=1
xrom_inv4 col<4> out<4> xrom_input_inv s=1
xrom_inv5 col<5> out<5> xrom_input_inv s=1
xrom_inv6 col<6> out<6> xrom_input_inv s=1
xrom_inv7 col<7> out<7> xrom_input_inv s=1
xrom_inv8 col<8> out<8> xrom_input_inv s=1
xrom_inv9 col<9> out<9> xrom_input_inv s=1
xrom_inv10 col<10> out<10> xrom_input_inv s=1
xrom_inv11 col<11> out<11> xrom_input_inv s=1
xrom_inv12 col<12> out<12> xrom_input_inv s=1
xrom_inv13 col<13> out<13> xrom_input_inv s=1
xrom_inv14 col<14> out<14> xrom_input_inv s=1
xrom_inv15 col<15> out<15> xrom_input_inv s=1
xrom_inv16 col<16> out<16> xrom_input_inv s=1
xrom_inv17 col<17> out<17> xrom_input_inv s=1
xrom_inv18 col<18> out<18> xrom_input_inv s=1
xrom_inv19 col<19> out<19> xrom_input_inv s=1
xrom_inv20 col<20> out<20> xrom_input_inv s=1
xrom_inv21 col<21> out<21> xrom_input_inv s=1
xrom_inv22 col<22> out<22> xrom_input_inv s=1
xrom_inv23 col<23> out<23> xrom_input_inv s=1
xrom_inv24 col<24> out<24> xrom_input_inv s=1
xrom_inv25 col<25> out<25> xrom_input_inv s=1
xrom_inv26 col<26> out<26> xrom_input_inv s=1
xrom_inv27 col<27> out<27> xrom_input_inv s=1
xrom_inv28 col<28> out<28> xrom_input_inv s=1
xrom_inv29 col<29> out<29> xrom_input_inv s=1
xrom_inv30 col<30> out<30> xrom_input_inv s=1
xrom_inv31 col<31> out<31> xrom_input_inv s=1
xrom_inv32 col<32> out<32> xrom_input_inv s=1
xrom_inv33 col<33> out<33> xrom_input_inv s=1
xrom_inv34 col<34> out<34> xrom_input_inv s=1
xrom_inv35 col<35> out<35> xrom_input_inv s=1
xrom_inv36 col<36> out<36> xrom_input_inv s=1
xrom_inv37 col<37> out<37> xrom_input_inv s=1
xrom_inv38 col<38> out<38> xrom_input_inv s=1
xrom_inv39 col<39> out<39> xrom_input_inv s=1
xrom_inv40 col<40> out<40> xrom_input_inv s=1
xrom_inv41 col<41> out<41> xrom_input_inv s=1
xrom_inv42 col<42> out<42> xrom_input_inv s=1
xrom_inv43 col<43> out<43> xrom_input_inv s=1
xrom_inv44 col<44> out<44> xrom_input_inv s=1
xrom_inv45 col<45> out<45> xrom_input_inv s=1
xrom_inv46 col<46> out<46> xrom_input_inv s=1
xrom_inv47 col<47> out<47> xrom_input_inv s=1
xrom_inv48 col<48> out<48> xrom_input_inv s=1
xrom_inv49 col<49> out<49> xrom_input_inv s=1
xrom_inv50 col<50> out<50> xrom_input_inv s=1
xrom_inv51 col<51> out<51> xrom_input_inv s=1
xrom_inv52 col<52> out<52> xrom_input_inv s=1
xrom_inv53 col<53> out<53> xrom_input_inv s=1
xrom_inv54 col<54> out<54> xrom_input_inv s=1
xrom_inv55 col<55> out<55> xrom_input_inv s=1
xrom_inv56 col<56> out<56> xrom_input_inv s=1
xrom_inv57 col<57> out<57> xrom_input_inv s=1
xrom_inv58 col<58> out<58> xrom_input_inv s=1
xrom_inv59 col<59> out<59> xrom_input_inv s=1
xrom_inv60 col<60> out<60> xrom_input_inv s=1
xrom_inv61 col<61> out<61> xrom_input_inv s=1
xrom_inv62 col<62> out<62> xrom_input_inv s=1
xrom_inv63 col<63> out<63> xrom_input_inv s=1
.ends

.subckt xrom_input addr<0> input<0> input<1> input<2> input<3> input<4> input<5> input<6> input<7> input<8> input<9> input<10> input<11> input<12> input<13> input<14>
+ input<15> input<16> input<17> input<18> input<19> input<20> input<21> input<22> input<23> input<24> input<25> input<26> input<27> input<28> input<29> input<30>
+ input<31> input<32> input<33> input<34> input<35> input<36> input<37> input<38> input<39> input<40> input<41> input<42> input<43> input<44> input<45> input<46>
+ input<47> input<48> input<49> input<50> input<51> input<52> input<53> input<54> input<55> input<56> input<57> input<58> input<59> input<60> input<61> input<62>
+ input<63>
xrom_dec_inst addr<0> wl<0> wl<1> xrom_input_dec
xrom_array_inst wl<0> wl<1> input<0> input<1> input<2> input<3> input<4> input<5> input<6> input<7> input<8> input<9> input<10> input<11> input<12> input<13>
+ input<14> input<15> input<16> input<17> input<18> input<19> input<20> input<21> input<22> input<23> input<24> input<25> input<26> input<27> input<28> input<29>
+ input<30> input<31> input<32> input<33> input<34> input<35> input<36> input<37> input<38> input<39> input<40> input<41> input<42> input<43> input<44> input<45>
+ input<46> input<47> input<48> input<49> input<50> input<51> input<52> input<53> input<54> input<55> input<56> input<57> input<58> input<59> input<60> input<61>
+ input<62> input<63> xrom_input_array
.ends

