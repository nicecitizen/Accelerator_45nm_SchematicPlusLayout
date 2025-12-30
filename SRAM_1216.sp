** Generated for: hspiceD
** Generated on: Dec 17 03:01:31 2025
** Design library name: prj
** Design cell name: sram_16_48_tb
** Design view name: schematic



** Library name: prj
** Cell name: sram_cell
** View name: schematic
.subckt sram_cell bl bl_n vdd vss wl
m5 q_n wl bl_n vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m4 q wl bl vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m1 q_n q vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m0 q q_n vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m3 q_n q vdd vdd PMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m2 q q_n vdd vdd PMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
.ends sram_cell
** End of subcircuit definition.

** Library name: prj
** Cell name: nand2_decoder
** View name: schematic
.subckt nand2_decoder a b f vdd vss
m1 f b vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m0 f a vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m3 net16 b vss net15 NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m2 f a net16 net15 NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
.ends nand2_decoder
** End of subcircuit definition.

** Library name: prj
** Cell name: nor2_decoder
** View name: schematic
.subckt nor2_decoder a b f vdd vss
m1 f b vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m0 f a vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m3 net19 a vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m2 f b net19 vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
.ends nor2_decoder
** End of subcircuit definition.

** Library name: prj
** Cell name: decoder_4_16
** View name: schematic
.subckt decoder_4_16 a b c d f1 f10 f11 f12 f13 f14 f15 f16 f2 f3 f4 f5 f6 f7 f8 f9 vdd vss
m9 d_n d vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m7 c_n c vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m2 b_n b vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m0 a_n a vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m10 d_n d vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m8 c_n c vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m3 b_n b vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m1 a_n a vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
xi7 c d net46 vdd vss nand2_decoder
xi6 c d_n net45 vdd vss nand2_decoder
xi5 c_n d net44 vdd vss nand2_decoder
xi4 c_n d_n net43 vdd vss nand2_decoder
xi3 a b net24 vdd vss nand2_decoder
xi2 a b_n net25 vdd vss nand2_decoder
xi1 a_n b net28 vdd vss nand2_decoder
xi0 a_n b_n net29 vdd vss nand2_decoder
xi23 net24 net46 f16 vdd vss nor2_decoder
xi22 net24 net45 f15 vdd vss nor2_decoder
xi21 net24 net44 f14 vdd vss nor2_decoder
xi20 net24 net43 f13 vdd vss nor2_decoder
xi19 net25 net46 f12 vdd vss nor2_decoder
xi18 net25 net45 f11 vdd vss nor2_decoder
xi17 net25 net44 f10 vdd vss nor2_decoder
xi16 net25 net43 f9 vdd vss nor2_decoder
xi15 net28 net46 f8 vdd vss nor2_decoder
xi14 net28 net45 f7 vdd vss nor2_decoder
xi13 net28 net44 f6 vdd vss nor2_decoder
xi12 net28 net43 f5 vdd vss nor2_decoder
xi11 net29 net46 f4 vdd vss nor2_decoder
xi10 net29 net45 f3 vdd vss nor2_decoder
xi9 net29 net44 f2 vdd vss nor2_decoder
xi8 net29 net43 f1 vdd vss nor2_decoder
.ends decoder_4_16
** End of subcircuit definition.

** Library name: prj
** Cell name: sram_16_48
** View name: schematic
.subckt sram_16_48 addr<3> addr<2> addr<1> addr<0> data<47> data<46> data<45> data<44> data<43> data<42> data<41> data<40> data<39> data<38> data<37> data<36> data<35> data<34> data<33> data<32> data<31> data<30> data<29> data<28> data<27> data<26> data<25> data<24> data<23> data<22> data<21> data<20> data<19> data<18> data<17> data<16> data<15> data<14> data<13> data<12> data<11> data<10> data<9> data<8> data<7> data<6> data<5> data<4> data<3> data<2> data<1> data<0> data_read<47> data_read<46> data_read<45> data_read<44> data_read<43> data_read<42> data_read<41> data_read<40> data_read<39> data_read<38> data_read<37> data_read<36> data_read<35> data_read<34> data_read<33> data_read<32> data_read<31> data_read<30> data_read<29> data_read<28> data_read<27> data_read<26> data_read<25> data_read<24> data_read<23> data_read<22> data_read<21> data_read<20> data_read<19> data_read<18> data_read<17> data_read<16> data_read<15> data_read<14> data_read<13> data_read<12> data_read<11> data_read<10> data_read<9>
+data_read<8> data_read<7> data_read<6> data_read<5> data_read<4> data_read<3> data_read<2> data_read<1> data_read<0> prc sram_read sram_write
m517 data_read<47> net9366 net9362 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m516 net9363 net9360 net9362 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m515 data_read<46> net9353 net9349 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m514 net9350 net9347 net9349 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m513 data_read<45> net9340 net9336 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m512 net9337 net9334 net9336 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m511 data_read<44> net9327 net9323 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m510 net9324 net9321 net9323 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m509 data_read<43> net9314 net9310 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m508 net9311 net9308 net9310 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m507 data_read<42> net9301 net9297 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m506 net9298 net9295 net9297 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m505 data_read<41> net9288 net9284 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m504 net9285 net9282 net9284 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m503 data_read<40> net9275 net9271 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m502 net9272 net9269 net9271 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m501 data_read<39> net9262 net9258 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m500 net9259 net9256 net9258 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m499 data_read<38> net9249 net9245 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m498 net9246 net9243 net9245 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m497 data_read<37> net9236 net9232 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m496 net9233 net9230 net9232 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m494 net9362 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m491 net9349 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m488 net9336 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m485 net9323 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m482 net9310 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m479 net9297 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m476 net9284 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m473 net9271 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m470 net9258 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m467 net9245 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m464 net9232 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m462 net9360 sram_write net9358 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m461 net9347 sram_write net9345 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m460 net9334 sram_write net9332 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m459 net9321 sram_write net9319 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m458 net9308 sram_write net9306 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m457 net9295 sram_write net9293 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m456 net9282 sram_write net9280 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m455 net9269 sram_write net9267 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m454 net9256 sram_write net9254 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m453 net9243 sram_write net9241 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m452 net9230 sram_write net9228 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m451 net9358 net9356 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m450 net9345 net9343 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m449 net9343 data<46> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m448 net9356 data<47> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m447 net9332 net9330 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m446 net9319 net9317 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m445 net9317 data<44> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m444 net9330 data<45> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m443 net9306 net9304 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m442 net9293 net9291 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m441 net9304 data<43> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m440 net9291 data<42> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m439 net9280 net9278 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m438 net9267 net9265 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m437 net9265 data<40> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m436 net9278 data<41> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m435 net9254 net9252 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m434 net9241 net9239 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m433 net9239 data<38> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m432 net9252 data<39> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m431 net9228 net9226 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m430 net9226 data<37> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m429 net9366 sram_write net9356 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m428 net9353 sram_write net9343 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m427 net9340 sram_write net9330 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m426 net9327 sram_write net9317 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m425 net9314 sram_write net9304 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m424 net9301 sram_write net9291 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m423 net9288 sram_write net9278 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m422 net9275 sram_write net9265 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m421 net9262 sram_write net9252 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m420 net9249 sram_write net9239 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m419 net9236 sram_write net9226 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m410 data_read<36> net9223 net9219 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m409 net9220 net9217 net9219 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m408 data_read<35> net9210 net9206 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m407 net9207 net9204 net9206 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m406 data_read<34> net9197 net9193 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m405 net9194 net9191 net9193 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m404 data_read<33> net9184 net9180 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m403 net9181 net9178 net9180 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m401 net9219 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m398 net9206 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m395 net9193 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m392 net9180 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m390 net9217 sram_write net9215 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m389 net9204 sram_write net9202 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m388 net9191 sram_write net9189 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m387 net9178 sram_write net9176 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m386 net9215 net9213 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m385 net9213 data<36> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m384 net9202 net9200 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m383 net9189 net9187 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m382 net9187 data<34> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m381 net9200 data<35> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m380 net9176 net9174 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m379 net9174 data<33> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m378 net9223 sram_write net9213 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m377 net9210 sram_write net9200 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m376 net9197 sram_write net9187 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m375 net9184 sram_write net9174 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m362 data_read<32> net9171 net9167 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m361 net9168 net9165 net9167 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m360 data_read<31> net9158 net9154 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m359 net9155 net9152 net9154 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m358 data_read<30> net9145 net9141 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m357 net9142 net9139 net9141 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m356 data_read<29> net9132 net9128 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m355 net9129 net9126 net9128 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m354 data_read<28> net9119 net9115 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m353 net9116 net9113 net9115 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m352 data_read<27> net9106 net9102 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m351 net9103 net9100 net9102 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m349 net9167 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m346 net9154 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m343 net9141 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m340 net9128 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m337 net9115 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m334 net9102 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m333 net9165 sram_write net9163 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m332 net9152 sram_write net9150 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m331 net9139 sram_write net9137 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m330 net9126 sram_write net9124 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m329 net9113 sram_write net9111 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m328 net9100 sram_write net9098 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m327 net9163 net9161 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m326 net9150 net9148 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m325 net9148 data<31> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m324 net9161 data<32> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m323 net9137 net9135 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m322 net9124 net9122 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m321 net9122 data<29> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m320 net9135 data<30> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m319 net9111 net9109 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m318 net9098 net9096 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m317 net9109 data<28> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m316 net9171 sram_write net9161 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m315 net9158 sram_write net9148 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m314 net9145 sram_write net9135 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m313 net9132 sram_write net9122 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m312 net9119 sram_write net9109 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m311 net9106 sram_write net9096 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m298 data_read<26> net9093 net9089 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m297 net9090 net9087 net9089 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m296 data_read<25> net9080 net9076 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m295 net9077 net9074 net9076 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m294 data_read<24> net9067 net9063 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m293 net9064 net9061 net9063 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m292 data_read<23> net9054 net9050 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m291 net9051 net9048 net9050 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m290 data_read<22> net9041 net9037 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m289 net9038 net9035 net9037 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m288 data_read<21> net9028 net9024 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m287 net9025 net9022 net9024 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m284 net9089 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m281 net9076 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m278 net9063 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m275 net9050 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m272 net9037 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m269 net9024 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m268 net9087 sram_write net9085 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m267 net9074 sram_write net9072 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m266 net9061 sram_write net9059 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m265 net9048 sram_write net9046 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m264 net9035 sram_write net9033 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m263 net9022 sram_write net9020 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m262 net9096 data<27> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m261 net9085 net9083 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m260 net9072 net9070 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m259 net9070 data<25> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m258 net9083 data<26> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m257 net9059 net9057 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m256 net9046 net9044 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m255 net9044 data<23> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m254 net9057 data<24> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m253 net9033 net9031 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m252 net9020 net9018 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m251 net9031 data<22> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m250 net9093 sram_write net9083 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m249 net9080 sram_write net9070 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m248 net9067 sram_write net9057 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m247 net9054 sram_write net9044 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m246 net9041 sram_write net9031 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m245 net9028 sram_write net9018 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m236 data_read<20> net9015 net9011 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m235 net9012 net9009 net9011 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m234 data_read<19> net9002 net8998 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m233 net8999 net8996 net8998 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m232 data_read<18> net8989 net8985 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m231 net8986 net8983 net8985 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m230 data_read<17> net8976 net8972 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m229 net8973 net8970 net8972 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m226 net9011 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m223 net8998 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m220 net8985 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m217 net8972 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m215 net9009 sram_write net9007 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m214 net8996 sram_write net8994 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m213 net8983 sram_write net8981 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m212 net8970 sram_write net8968 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m211 net9018 data<21> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m210 net9007 net9005 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m209 net8994 net8992 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m208 net8992 data<19> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m207 net9005 data<20> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m206 net8981 net8979 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m205 net8968 net8966 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m204 net8966 data<17> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m203 net8979 data<18> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m202 net9015 sram_write net9005 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m201 net9002 sram_write net8992 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m200 net8989 sram_write net8979 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m199 net8976 sram_write net8966 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m196 net8963 sram_write net8953 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m195 net8957 sram_write net8955 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m193 net8955 net8953 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m192 net8959 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m191 data_read<16> net8963 net8959 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m190 net8960 net8957 net8959 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m187 net8950 sram_write net8940 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m186 net8944 sram_write net8942 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m184 net8942 net8940 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m182 net8946 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m181 data_read<15> net8950 net8946 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m180 net8947 net8944 net8946 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m178 net8940 data<15> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m177 net8953 data<16> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m174 net8937 sram_write net8927 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m173 net8931 sram_write net8929 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m171 net8929 net8927 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m170 net8933 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m169 data_read<14> net8937 net8933 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m168 net8934 net8931 net8933 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m165 net8924 sram_write net8914 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m164 net8918 sram_write net8916 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m162 net8916 net8914 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m160 net8920 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m159 data_read<13> net8924 net8920 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m158 net8921 net8918 net8920 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m156 net8914 data<13> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m155 net8927 data<14> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m152 net8911 sram_write net8901 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m151 net8905 sram_write net8903 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m149 net8903 net8901 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m148 net8907 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m147 data_read<12> net8911 net8907 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m146 net8908 net8905 net8907 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m143 net8898 sram_write net8888 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m142 net8892 sram_write net8890 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m140 net8890 net8888 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m138 net8894 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m137 data_read<11> net8898 net8894 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m136 net8895 net8892 net8894 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m134 net8888 data<11> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m133 net8901 data<12> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m130 net8885 sram_write net8875 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m129 net8879 sram_write net8877 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m127 net8877 net8875 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m126 net8881 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m125 data_read<10> net8885 net8881 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m124 net8882 net8879 net8881 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m121 net8872 sram_write net8862 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m120 net8866 sram_write net8864 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m118 net8864 net8862 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m116 net8868 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m115 data_read<9> net8872 net8868 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m114 net8869 net8866 net8868 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m112 net8862 data<9> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m111 net8875 data<10> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m108 net8859 sram_write net8849 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m107 net8853 sram_write net8851 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m105 net8851 net8849 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m104 net8855 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m103 data_read<8> net8859 net8855 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m102 net8856 net8853 net8855 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m99 net8846 sram_write net8836 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m98 net8840 sram_write net8838 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m96 net8838 net8836 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m94 net8842 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m93 data_read<7> net8846 net8842 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m92 net8843 net8840 net8842 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m90 net8836 data<7> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m89 net8849 data<8> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m86 net8833 sram_write net8823 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m85 net8827 sram_write net8825 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m83 net8825 net8823 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m82 net8829 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m81 data_read<6> net8833 net8829 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m80 net8830 net8827 net8829 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m77 net8820 sram_write net8810 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m76 net8814 sram_write net8812 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m74 net8812 net8810 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m72 net8816 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m71 data_read<5> net8820 net8816 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m70 net8817 net8814 net8816 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m68 net8810 data<5> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m67 net8823 data<6> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m64 net8807 sram_write net8797 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m63 net8801 sram_write net8799 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m61 net8799 net8797 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m60 net8803 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m59 data_read<4> net8807 net8803 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m58 net8804 net8801 net8803 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m55 net8794 sram_write net8784 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m54 net8788 sram_write net8786 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m52 net8786 net8784 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m50 net8790 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m49 data_read<3> net8794 net8790 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m48 net8791 net8788 net8790 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m46 net8784 data<3> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m45 net8797 data<4> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m42 net8781 sram_write net8771 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m41 net8775 sram_write net8773 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m39 net8773 net8771 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m26 net8777 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m25 data_read<2> net8781 net8777 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m24 net8778 net8775 net8777 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m13 net8768 sram_write net8758 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m12 net8762 sram_write net8760 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m10 net8760 net8758 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m9 net8764 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m8 data_read<1> net8768 net8764 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m2 net8765 net8762 net8764 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m0 net8758 data<1> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m23 net8753 sram_write net8719 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m22 net8727 sram_write net8723 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m20 net8723 net8719 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m16 net8771 data<2> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m7 net8731 ren_true vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m6 data_read<0> net8753 net8731 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m5 net8732 net8727 net8731 vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m32 net9471 sram_read vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m28 prc_n prc vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m35 net8751 sram_read net9472 vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m31 prc_true prc_n net9471 vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m19 net8719 data<0> vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m37 ren_true net8751 vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m36 net9472 prc vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m731 net9366 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m730 net9360 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m729 net9360 prc_true net9366 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m728 net9353 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m727 net9347 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m726 net9347 prc_true net9353 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m725 net9340 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m724 net9334 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m723 net9334 prc_true net9340 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m722 net9327 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m721 net9321 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m720 net9321 prc_true net9327 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m719 net9314 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m718 net9308 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m717 net9308 prc_true net9314 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m716 net9301 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m715 net9295 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m714 net9295 prc_true net9301 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m713 net9288 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m712 net9282 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m711 net9282 prc_true net9288 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m710 net9275 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m709 net9269 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m708 net9269 prc_true net9275 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m707 net9262 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m706 net9256 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m705 net9256 prc_true net9262 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m704 net9249 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m703 net9243 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m702 net9243 prc_true net9249 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m701 net9236 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m700 net9230 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m699 net9230 prc_true net9236 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m698 net9223 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m697 net9217 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m696 net9217 prc_true net9223 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m695 net9210 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m694 net9204 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m693 net9204 prc_true net9210 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m692 net9197 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m691 net9191 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m690 net9191 prc_true net9197 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m689 net9184 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m688 net9178 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m687 net9178 prc_true net9184 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m686 net9171 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m685 net9165 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m684 net9165 prc_true net9171 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m683 net9158 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m682 net9152 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m681 net9152 prc_true net9158 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m680 net9145 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m679 net9139 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m678 net9139 prc_true net9145 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m677 net9132 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m676 net9126 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m675 net9126 prc_true net9132 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m674 net9119 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m673 net9113 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m672 net9113 prc_true net9119 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m671 net9106 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m670 net9100 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m669 net9100 prc_true net9106 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m668 net9093 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m667 net9087 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m666 net9087 prc_true net9093 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m665 net9080 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m664 net9074 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m663 net9074 prc_true net9080 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m662 net9067 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m661 net9061 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m660 net9061 prc_true net9067 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m659 net9054 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m658 net9048 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m657 net9048 prc_true net9054 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m656 net9041 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m655 net9035 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m654 net9035 prc_true net9041 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m653 net9028 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m652 net9022 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m651 net9022 prc_true net9028 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m650 net9015 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m649 net9009 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m648 net9009 prc_true net9015 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m647 net9002 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m646 net8996 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m645 net8996 prc_true net9002 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m644 net8989 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m643 net8983 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m642 net8983 prc_true net8989 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m641 net8976 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m640 net8970 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m639 net8970 prc_true net8976 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m590 net8963 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m589 net8957 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m588 net8957 prc_true net8963 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m587 net8950 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m586 net8944 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m585 net8944 prc_true net8950 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m584 net8937 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m583 net8931 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m582 net8931 prc_true net8937 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m581 net8924 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m580 net8918 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m579 net8918 prc_true net8924 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m578 net8911 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m577 net8905 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m576 net8905 prc_true net8911 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m575 net8898 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m574 net8892 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m573 net8892 prc_true net8898 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m572 net8885 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m571 net8879 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m570 net8879 prc_true net8885 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m569 net8872 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m568 net8866 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m567 net8866 prc_true net8872 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m566 net8859 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m565 net8853 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m564 net8853 prc_true net8859 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m563 net8846 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m562 net8840 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m561 net8840 prc_true net8846 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m560 net8833 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m559 net8827 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m558 net8827 prc_true net8833 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m557 net8820 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m556 net8814 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m555 net8814 prc_true net8820 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m554 net8807 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m553 net8801 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m552 net8801 prc_true net8807 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m551 net8794 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m550 net8788 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m549 net8788 prc_true net8794 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m548 net8781 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m547 net8775 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m546 net8775 prc_true net8781 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m545 net8768 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m544 net8762 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m543 net8762 prc_true net8768 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m542 net8753 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m541 net8727 prc_true vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m540 net8727 prc_true net8753 vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m539 data_read<47> net9363 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m538 net9363 net9363 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m537 data_read<46> net9350 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m536 net9350 net9350 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m535 data_read<45> net9337 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m534 net9337 net9337 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m533 data_read<44> net9324 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m532 net9324 net9324 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m531 data_read<43> net9311 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m530 net9311 net9311 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m529 data_read<42> net9298 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m528 net9298 net9298 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m527 data_read<41> net9285 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m526 net9285 net9285 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m525 data_read<40> net9272 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m524 net9272 net9272 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m523 data_read<39> net9259 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m522 net9259 net9259 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m521 data_read<38> net9246 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m520 net9246 net9246 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m519 data_read<37> net9233 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m518 net9233 net9233 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m495 net9358 net9356 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m493 net9345 net9343 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m492 net9356 data<47> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m490 net9343 data<46> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m489 net9332 net9330 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m487 net9319 net9317 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m486 net9330 data<45> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m484 net9317 data<44> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m483 net9306 net9304 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m481 net9293 net9291 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m480 net9304 data<43> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m478 net9291 data<42> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m477 net9280 net9278 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m475 net9267 net9265 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m474 net9278 data<41> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m472 net9265 data<40> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m471 net9254 net9252 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m469 net9241 net9239 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m468 net9252 data<39> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m466 net9239 data<38> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m465 net9228 net9226 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m463 net9226 data<37> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m418 data_read<36> net9220 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m417 net9220 net9220 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m416 data_read<35> net9207 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m415 net9207 net9207 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m414 data_read<34> net9194 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m413 net9194 net9194 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m412 data_read<33> net9181 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m411 net9181 net9181 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m402 net9215 net9213 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m400 net9213 data<36> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m399 net9202 net9200 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m397 net9189 net9187 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m396 net9200 data<35> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m394 net9187 data<34> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m393 net9176 net9174 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m391 net9174 data<33> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m374 data_read<32> net9168 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m373 net9168 net9168 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m372 data_read<31> net9155 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m371 net9155 net9155 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m370 data_read<30> net9142 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m369 net9142 net9142 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m368 data_read<29> net9129 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m367 net9129 net9129 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m366 data_read<28> net9116 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m365 net9116 net9116 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m364 data_read<27> net9103 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m363 net9103 net9103 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m350 net9163 net9161 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m348 net9150 net9148 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m347 net9161 data<32> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m345 net9148 data<31> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m344 net9137 net9135 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m342 net9124 net9122 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m341 net9135 data<30> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m339 net9122 data<29> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m338 net9111 net9109 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m336 net9098 net9096 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m335 net9109 data<28> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m310 data_read<26> net9090 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m309 net9090 net9090 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m308 data_read<25> net9077 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m307 net9077 net9077 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m306 data_read<24> net9064 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m305 net9064 net9064 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m304 data_read<23> net9051 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m303 net9051 net9051 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m302 data_read<22> net9038 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m301 net9038 net9038 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m300 data_read<21> net9025 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m299 net9025 net9025 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m286 net9096 data<27> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m285 net9085 net9083 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m283 net9072 net9070 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m282 net9083 data<26> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m280 net9070 data<25> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m279 net9059 net9057 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m277 net9046 net9044 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m276 net9057 data<24> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m274 net9044 data<23> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m273 net9033 net9031 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m271 net9020 net9018 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m270 net9031 data<22> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m244 data_read<20> net9012 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m243 net9012 net9012 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m242 data_read<19> net8999 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m241 net8999 net8999 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m240 data_read<18> net8986 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m239 net8986 net8986 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m238 data_read<17> net8973 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m237 net8973 net8973 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m228 net9018 data<21> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m227 net9007 net9005 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m225 net8994 net8992 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m224 net9005 data<20> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m222 net8992 data<19> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m221 net8981 net8979 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m219 net8968 net8966 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m218 net8979 data<18> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m216 net8966 data<17> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m198 data_read<16> net8960 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m197 net8960 net8960 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m194 net8955 net8953 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m189 data_read<15> net8947 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m188 net8947 net8947 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m185 net8942 net8940 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m183 net8953 data<16> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m179 net8940 data<15> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m176 data_read<14> net8934 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m175 net8934 net8934 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m172 net8929 net8927 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m167 data_read<13> net8921 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m166 net8921 net8921 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m163 net8916 net8914 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m161 net8927 data<14> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m157 net8914 data<13> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m154 data_read<12> net8908 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m153 net8908 net8908 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m150 net8903 net8901 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m145 data_read<11> net8895 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m144 net8895 net8895 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m141 net8890 net8888 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m139 net8901 data<12> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m135 net8888 data<11> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m132 data_read<10> net8882 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m131 net8882 net8882 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m128 net8877 net8875 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m123 data_read<9> net8869 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m122 net8869 net8869 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m119 net8864 net8862 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m117 net8875 data<10> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m113 net8862 data<9> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m110 data_read<8> net8856 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m109 net8856 net8856 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m106 net8851 net8849 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m101 data_read<7> net8843 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m100 net8843 net8843 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m97 net8838 net8836 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m95 net8849 data<8> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m91 net8836 data<7> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m88 data_read<6> net8830 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m87 net8830 net8830 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m84 net8825 net8823 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m79 data_read<5> net8817 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m78 net8817 net8817 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m75 net8812 net8810 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m73 net8823 data<6> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m69 net8810 data<5> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m66 data_read<4> net8804 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m65 net8804 net8804 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m62 net8799 net8797 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m57 data_read<3> net8791 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m56 net8791 net8791 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m53 net8786 net8784 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m51 net8797 data<4> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m47 net8784 data<3> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m44 data_read<2> net8778 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m43 net8778 net8778 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m40 net8773 net8771 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m15 data_read<1> net8765 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m14 net8765 net8765 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m11 net8760 net8758 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m17 net8771 data<2> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m1 net8758 data<1> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m4 data_read<0> net8732 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m3 net8732 net8732 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m21 net8723 net8719 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m18 net8719 data<0> vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m30 prc_true sram_read vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m29 prc_true prc_n vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m27 prc_n prc vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m33 net8751 sram_read vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m34 net8751 prc vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m38 ren_true net8751 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
xi1521 net9334 net9340 vdd vss net8748 sram_cell
xi1520 net9321 net9327 vdd vss net8748 sram_cell
xi1519 net9308 net9314 vdd vss net8748 sram_cell
xi1518 net9295 net9301 vdd vss net8748 sram_cell
xi1517 net9360 net9366 vdd vss net8748 sram_cell
xi1516 net9269 net9275 vdd vss net8748 sram_cell
xi1515 net9282 net9288 vdd vss net8748 sram_cell
xi1514 net9256 net9262 vdd vss net8748 sram_cell
xi1513 net9243 net9249 vdd vss net8748 sram_cell
xi1512 net9230 net9236 vdd vss net8748 sram_cell
xi1511 net9347 net9353 vdd vss net8748 sram_cell
xi1510 net9360 net9366 vdd vss net8747 sram_cell
xi1509 net9347 net9353 vdd vss net8747 sram_cell
xi1508 net9334 net9340 vdd vss net8747 sram_cell
xi1507 net9321 net9327 vdd vss net8747 sram_cell
xi1506 net9308 net9314 vdd vss net8747 sram_cell
xi1505 net9295 net9301 vdd vss net8747 sram_cell
xi1504 net9282 net9288 vdd vss net8747 sram_cell
xi1503 net9269 net9275 vdd vss net8747 sram_cell
xi1502 net9256 net9262 vdd vss net8747 sram_cell
xi1501 net9243 net9249 vdd vss net8747 sram_cell
xi1500 net9230 net9236 vdd vss net8747 sram_cell
xi1499 net9360 net9366 vdd vss net8746 sram_cell
xi1498 net9347 net9353 vdd vss net8746 sram_cell
xi1497 net9334 net9340 vdd vss net8746 sram_cell
xi1496 net9321 net9327 vdd vss net8746 sram_cell
xi1495 net9308 net9314 vdd vss net8746 sram_cell
xi1494 net9295 net9301 vdd vss net8746 sram_cell
xi1493 net9282 net9288 vdd vss net8746 sram_cell
xi1492 net9269 net9275 vdd vss net8746 sram_cell
xi1491 net9256 net9262 vdd vss net8746 sram_cell
xi1490 net9243 net9249 vdd vss net8746 sram_cell
xi1489 net9230 net9236 vdd vss net8746 sram_cell
xi1488 net9360 net9366 vdd vss net8745 sram_cell
xi1487 net9347 net9353 vdd vss net8745 sram_cell
xi1486 net9334 net9340 vdd vss net8745 sram_cell
xi1485 net9321 net9327 vdd vss net8745 sram_cell
xi1484 net9308 net9314 vdd vss net8745 sram_cell
xi1483 net9295 net9301 vdd vss net8745 sram_cell
xi1482 net9282 net9288 vdd vss net8745 sram_cell
xi1481 net9269 net9275 vdd vss net8745 sram_cell
xi1480 net9256 net9262 vdd vss net8745 sram_cell
xi1479 net9243 net9249 vdd vss net8745 sram_cell
xi1478 net9230 net9236 vdd vss net8745 sram_cell
xi1477 net9360 net9366 vdd vss net8744 sram_cell
xi1476 net9347 net9353 vdd vss net8744 sram_cell
xi1475 net9334 net9340 vdd vss net8744 sram_cell
xi1474 net9321 net9327 vdd vss net8744 sram_cell
xi1473 net9308 net9314 vdd vss net8744 sram_cell
xi1472 net9295 net9301 vdd vss net8744 sram_cell
xi1471 net9282 net9288 vdd vss net8744 sram_cell
xi1470 net9269 net9275 vdd vss net8744 sram_cell
xi1469 net9256 net9262 vdd vss net8744 sram_cell
xi1468 net9243 net9249 vdd vss net8744 sram_cell
xi1467 net9230 net9236 vdd vss net8744 sram_cell
xi1466 net9360 net9366 vdd vss net8743 sram_cell
xi1465 net9347 net9353 vdd vss net8743 sram_cell
xi1464 net9334 net9340 vdd vss net8743 sram_cell
xi1463 net9321 net9327 vdd vss net8743 sram_cell
xi1462 net9308 net9314 vdd vss net8743 sram_cell
xi1461 net9295 net9301 vdd vss net8743 sram_cell
xi1460 net9282 net9288 vdd vss net8743 sram_cell
xi1459 net9269 net9275 vdd vss net8743 sram_cell
xi1458 net9256 net9262 vdd vss net8743 sram_cell
xi1457 net9243 net9249 vdd vss net8743 sram_cell
xi1456 net9230 net9236 vdd vss net8743 sram_cell
xi1455 net9360 net9366 vdd vss net8742 sram_cell
xi1454 net9347 net9353 vdd vss net8742 sram_cell
xi1453 net9334 net9340 vdd vss net8742 sram_cell
xi1452 net9321 net9327 vdd vss net8742 sram_cell
xi1451 net9308 net9314 vdd vss net8742 sram_cell
xi1450 net9295 net9301 vdd vss net8742 sram_cell
xi1449 net9282 net9288 vdd vss net8742 sram_cell
xi1448 net9269 net9275 vdd vss net8742 sram_cell
xi1447 net9256 net9262 vdd vss net8742 sram_cell
xi1446 net9243 net9249 vdd vss net8742 sram_cell
xi1445 net9230 net9236 vdd vss net8742 sram_cell
xi1444 net9204 net9210 vdd vss net8748 sram_cell
xi1443 net9191 net9197 vdd vss net8748 sram_cell
xi1442 net9178 net9184 vdd vss net8748 sram_cell
xi1441 net9217 net9223 vdd vss net8748 sram_cell
xi1440 net9217 net9223 vdd vss net8747 sram_cell
xi1439 net9204 net9210 vdd vss net8747 sram_cell
xi1438 net9191 net9197 vdd vss net8747 sram_cell
xi1437 net9178 net9184 vdd vss net8747 sram_cell
xi1436 net9217 net9223 vdd vss net8746 sram_cell
xi1435 net9204 net9210 vdd vss net8746 sram_cell
xi1434 net9191 net9197 vdd vss net8746 sram_cell
xi1433 net9178 net9184 vdd vss net8746 sram_cell
xi1432 net9217 net9223 vdd vss net8745 sram_cell
xi1431 net9204 net9210 vdd vss net8745 sram_cell
xi1430 net9191 net9197 vdd vss net8745 sram_cell
xi1429 net9178 net9184 vdd vss net8745 sram_cell
xi1428 net9217 net9223 vdd vss net8744 sram_cell
xi1427 net9204 net9210 vdd vss net8744 sram_cell
xi1426 net9191 net9197 vdd vss net8744 sram_cell
xi1425 net9178 net9184 vdd vss net8744 sram_cell
xi1424 net9217 net9223 vdd vss net8743 sram_cell
xi1423 net9204 net9210 vdd vss net8743 sram_cell
xi1422 net9191 net9197 vdd vss net8743 sram_cell
xi1421 net9178 net9184 vdd vss net8743 sram_cell
xi1420 net9217 net9223 vdd vss net8742 sram_cell
xi1419 net9204 net9210 vdd vss net8742 sram_cell
xi1418 net9191 net9197 vdd vss net8742 sram_cell
xi1417 net9178 net9184 vdd vss net8742 sram_cell
xi1416 net9334 net9340 vdd vss net8741 sram_cell
xi1415 net9321 net9327 vdd vss net8741 sram_cell
xi1414 net9308 net9314 vdd vss net8741 sram_cell
xi1413 net9295 net9301 vdd vss net8741 sram_cell
xi1412 net9360 net9366 vdd vss net8741 sram_cell
xi1411 net9269 net9275 vdd vss net8741 sram_cell
xi1410 net9282 net9288 vdd vss net8741 sram_cell
xi1409 net9256 net9262 vdd vss net8741 sram_cell
xi1408 net9243 net9249 vdd vss net8741 sram_cell
xi1407 net9230 net9236 vdd vss net8741 sram_cell
xi1406 net9347 net9353 vdd vss net8741 sram_cell
xi1405 net9360 net9366 vdd vss net8740 sram_cell
xi1404 net9347 net9353 vdd vss net8740 sram_cell
xi1403 net9334 net9340 vdd vss net8740 sram_cell
xi1402 net9321 net9327 vdd vss net8740 sram_cell
xi1401 net9308 net9314 vdd vss net8740 sram_cell
xi1400 net9295 net9301 vdd vss net8740 sram_cell
xi1399 net9282 net9288 vdd vss net8740 sram_cell
xi1398 net9269 net9275 vdd vss net8740 sram_cell
xi1397 net9256 net9262 vdd vss net8740 sram_cell
xi1396 net9243 net9249 vdd vss net8740 sram_cell
xi1395 net9230 net9236 vdd vss net8740 sram_cell
xi1394 net9360 net9366 vdd vss net8739 sram_cell
xi1393 net9347 net9353 vdd vss net8739 sram_cell
xi1392 net9334 net9340 vdd vss net8739 sram_cell
xi1391 net9321 net9327 vdd vss net8739 sram_cell
xi1390 net9308 net9314 vdd vss net8739 sram_cell
xi1389 net9295 net9301 vdd vss net8739 sram_cell
xi1388 net9282 net9288 vdd vss net8739 sram_cell
xi1387 net9269 net9275 vdd vss net8739 sram_cell
xi1386 net9256 net9262 vdd vss net8739 sram_cell
xi1385 net9243 net9249 vdd vss net8739 sram_cell
xi1384 net9230 net9236 vdd vss net8739 sram_cell
xi1383 net9360 net9366 vdd vss net8738 sram_cell
xi1382 net9347 net9353 vdd vss net8738 sram_cell
xi1381 net9334 net9340 vdd vss net8738 sram_cell
xi1380 net9321 net9327 vdd vss net8738 sram_cell
xi1379 net9308 net9314 vdd vss net8738 sram_cell
xi1378 net9295 net9301 vdd vss net8738 sram_cell
xi1377 net9282 net9288 vdd vss net8738 sram_cell
xi1376 net9269 net9275 vdd vss net8738 sram_cell
xi1375 net9256 net9262 vdd vss net8738 sram_cell
xi1374 net9243 net9249 vdd vss net8738 sram_cell
xi1373 net9230 net9236 vdd vss net8738 sram_cell
xi1372 net9360 net9366 vdd vss net8737 sram_cell
xi1371 net9347 net9353 vdd vss net8737 sram_cell
xi1370 net9334 net9340 vdd vss net8737 sram_cell
xi1369 net9321 net9327 vdd vss net8737 sram_cell
xi1368 net9308 net9314 vdd vss net8737 sram_cell
xi1367 net9295 net9301 vdd vss net8737 sram_cell
xi1366 net9282 net9288 vdd vss net8737 sram_cell
xi1365 net9269 net9275 vdd vss net8737 sram_cell
xi1364 net9256 net9262 vdd vss net8737 sram_cell
xi1363 net9243 net9249 vdd vss net8737 sram_cell
xi1362 net9230 net9236 vdd vss net8737 sram_cell
xi1361 net9360 net9366 vdd vss net8736 sram_cell
xi1360 net9347 net9353 vdd vss net8736 sram_cell
xi1359 net9334 net9340 vdd vss net8736 sram_cell
xi1358 net9321 net9327 vdd vss net8736 sram_cell
xi1357 net9308 net9314 vdd vss net8736 sram_cell
xi1356 net9295 net9301 vdd vss net8736 sram_cell
xi1355 net9282 net9288 vdd vss net8736 sram_cell
xi1354 net9269 net9275 vdd vss net8736 sram_cell
xi1353 net9256 net9262 vdd vss net8736 sram_cell
xi1352 net9243 net9249 vdd vss net8736 sram_cell
xi1351 net9230 net9236 vdd vss net8736 sram_cell
xi1350 net9360 net9366 vdd vss net8735 sram_cell
xi1349 net9347 net9353 vdd vss net8735 sram_cell
xi1348 net9334 net9340 vdd vss net8735 sram_cell
xi1347 net9321 net9327 vdd vss net8735 sram_cell
xi1346 net9308 net9314 vdd vss net8735 sram_cell
xi1345 net9295 net9301 vdd vss net8735 sram_cell
xi1344 net9282 net9288 vdd vss net8735 sram_cell
xi1343 net9269 net9275 vdd vss net8735 sram_cell
xi1342 net9256 net9262 vdd vss net8735 sram_cell
xi1341 net9243 net9249 vdd vss net8735 sram_cell
xi1340 net9230 net9236 vdd vss net8735 sram_cell
xi1339 net9204 net9210 vdd vss net8741 sram_cell
xi1338 net9191 net9197 vdd vss net8741 sram_cell
xi1337 net9178 net9184 vdd vss net8741 sram_cell
xi1336 net9217 net9223 vdd vss net8741 sram_cell
xi1335 net9217 net9223 vdd vss net8740 sram_cell
xi1334 net9204 net9210 vdd vss net8740 sram_cell
xi1333 net9191 net9197 vdd vss net8740 sram_cell
xi1332 net9178 net9184 vdd vss net8740 sram_cell
xi1331 net9217 net9223 vdd vss net8739 sram_cell
xi1330 net9204 net9210 vdd vss net8739 sram_cell
xi1329 net9191 net9197 vdd vss net8739 sram_cell
xi1328 net9178 net9184 vdd vss net8739 sram_cell
xi1327 net9217 net9223 vdd vss net8738 sram_cell
xi1326 net9204 net9210 vdd vss net8738 sram_cell
xi1325 net9191 net9197 vdd vss net8738 sram_cell
xi1324 net9178 net9184 vdd vss net8738 sram_cell
xi1323 net9217 net9223 vdd vss net8737 sram_cell
xi1322 net9204 net9210 vdd vss net8737 sram_cell
xi1321 net9191 net9197 vdd vss net8737 sram_cell
xi1320 net9178 net9184 vdd vss net8737 sram_cell
xi1319 net9217 net9223 vdd vss net8736 sram_cell
xi1318 net9204 net9210 vdd vss net8736 sram_cell
xi1317 net9191 net9197 vdd vss net8736 sram_cell
xi1316 net9178 net9184 vdd vss net8736 sram_cell
xi1315 net9217 net9223 vdd vss net8735 sram_cell
xi1314 net9204 net9210 vdd vss net8735 sram_cell
xi1313 net9191 net9197 vdd vss net8735 sram_cell
xi1312 net9178 net9184 vdd vss net8735 sram_cell
xi1311 net9334 net9340 vdd vss net8734 sram_cell
xi1310 net9321 net9327 vdd vss net8734 sram_cell
xi1309 net9308 net9314 vdd vss net8734 sram_cell
xi1308 net9295 net9301 vdd vss net8734 sram_cell
xi1307 net9360 net9366 vdd vss net8734 sram_cell
xi1306 net9269 net9275 vdd vss net8734 sram_cell
xi1305 net9282 net9288 vdd vss net8734 sram_cell
xi1304 net9256 net9262 vdd vss net8734 sram_cell
xi1303 net9243 net9249 vdd vss net8734 sram_cell
xi1302 net9230 net9236 vdd vss net8734 sram_cell
xi1301 net9347 net9353 vdd vss net8734 sram_cell
xi1300 net9360 net9366 vdd vss net8733 sram_cell
xi1299 net9347 net9353 vdd vss net8733 sram_cell
xi1298 net9334 net9340 vdd vss net8733 sram_cell
xi1297 net9321 net9327 vdd vss net8733 sram_cell
xi1296 net9308 net9314 vdd vss net8733 sram_cell
xi1295 net9295 net9301 vdd vss net8733 sram_cell
xi1294 net9282 net9288 vdd vss net8733 sram_cell
xi1293 net9269 net9275 vdd vss net8733 sram_cell
xi1292 net9256 net9262 vdd vss net8733 sram_cell
xi1291 net9243 net9249 vdd vss net8733 sram_cell
xi1290 net9230 net9236 vdd vss net8733 sram_cell
xi1289 net9204 net9210 vdd vss net8734 sram_cell
xi1288 net9191 net9197 vdd vss net8734 sram_cell
xi1287 net9178 net9184 vdd vss net8734 sram_cell
xi1286 net9217 net9223 vdd vss net8734 sram_cell
xi1285 net9217 net9223 vdd vss net8733 sram_cell
xi1284 net9204 net9210 vdd vss net8733 sram_cell
xi1283 net9191 net9197 vdd vss net8733 sram_cell
xi1282 net9178 net9184 vdd vss net8733 sram_cell
xi1281 net9152 net9158 vdd vss net8748 sram_cell
xi1280 net9139 net9145 vdd vss net8748 sram_cell
xi1279 net9126 net9132 vdd vss net8748 sram_cell
xi1278 net9113 net9119 vdd vss net8748 sram_cell
xi1277 net9100 net9106 vdd vss net8748 sram_cell
xi1276 net9165 net9171 vdd vss net8748 sram_cell
xi1275 net9165 net9171 vdd vss net8747 sram_cell
xi1274 net9152 net9158 vdd vss net8747 sram_cell
xi1273 net9139 net9145 vdd vss net8747 sram_cell
xi1272 net9126 net9132 vdd vss net8747 sram_cell
xi1271 net9113 net9119 vdd vss net8747 sram_cell
xi1270 net9100 net9106 vdd vss net8747 sram_cell
xi1269 net9165 net9171 vdd vss net8746 sram_cell
xi1268 net9152 net9158 vdd vss net8746 sram_cell
xi1267 net9139 net9145 vdd vss net8746 sram_cell
xi1266 net9126 net9132 vdd vss net8746 sram_cell
xi1265 net9113 net9119 vdd vss net8746 sram_cell
xi1264 net9100 net9106 vdd vss net8746 sram_cell
xi1263 net9165 net9171 vdd vss net8745 sram_cell
xi1262 net9152 net9158 vdd vss net8745 sram_cell
xi1261 net9139 net9145 vdd vss net8745 sram_cell
xi1260 net9126 net9132 vdd vss net8745 sram_cell
xi1259 net9113 net9119 vdd vss net8745 sram_cell
xi1258 net9100 net9106 vdd vss net8745 sram_cell
xi1257 net9165 net9171 vdd vss net8744 sram_cell
xi1256 net9152 net9158 vdd vss net8744 sram_cell
xi1255 net9139 net9145 vdd vss net8744 sram_cell
xi1254 net9126 net9132 vdd vss net8744 sram_cell
xi1253 net9113 net9119 vdd vss net8744 sram_cell
xi1252 net9100 net9106 vdd vss net8744 sram_cell
xi1251 net9165 net9171 vdd vss net8743 sram_cell
xi1250 net9152 net9158 vdd vss net8743 sram_cell
xi1249 net9139 net9145 vdd vss net8743 sram_cell
xi1248 net9126 net9132 vdd vss net8743 sram_cell
xi1247 net9113 net9119 vdd vss net8743 sram_cell
xi1246 net9100 net9106 vdd vss net8743 sram_cell
xi1245 net9165 net9171 vdd vss net8742 sram_cell
xi1244 net9152 net9158 vdd vss net8742 sram_cell
xi1243 net9139 net9145 vdd vss net8742 sram_cell
xi1242 net9126 net9132 vdd vss net8742 sram_cell
xi1241 net9113 net9119 vdd vss net8742 sram_cell
xi1240 net9100 net9106 vdd vss net8742 sram_cell
xi1239 net9074 net9080 vdd vss net8748 sram_cell
xi1238 net9087 net9093 vdd vss net8748 sram_cell
xi1237 net9061 net9067 vdd vss net8748 sram_cell
xi1236 net9048 net9054 vdd vss net8748 sram_cell
xi1235 net9035 net9041 vdd vss net8748 sram_cell
xi1234 net9022 net9028 vdd vss net8748 sram_cell
xi1233 net9087 net9093 vdd vss net8747 sram_cell
xi1232 net9074 net9080 vdd vss net8747 sram_cell
xi1231 net9061 net9067 vdd vss net8747 sram_cell
xi1230 net9048 net9054 vdd vss net8747 sram_cell
xi1229 net9035 net9041 vdd vss net8747 sram_cell
xi1228 net9022 net9028 vdd vss net8747 sram_cell
xi1227 net9087 net9093 vdd vss net8746 sram_cell
xi1226 net9074 net9080 vdd vss net8746 sram_cell
xi1225 net9061 net9067 vdd vss net8746 sram_cell
xi1224 net9048 net9054 vdd vss net8746 sram_cell
xi1223 net9035 net9041 vdd vss net8746 sram_cell
xi1222 net9022 net9028 vdd vss net8746 sram_cell
xi1221 net9087 net9093 vdd vss net8745 sram_cell
xi1220 net9074 net9080 vdd vss net8745 sram_cell
xi1219 net9061 net9067 vdd vss net8745 sram_cell
xi1218 net9048 net9054 vdd vss net8745 sram_cell
xi1217 net9035 net9041 vdd vss net8745 sram_cell
xi1216 net9022 net9028 vdd vss net8745 sram_cell
xi1215 net9087 net9093 vdd vss net8744 sram_cell
xi1214 net9074 net9080 vdd vss net8744 sram_cell
xi1213 net9061 net9067 vdd vss net8744 sram_cell
xi1212 net9048 net9054 vdd vss net8744 sram_cell
xi1211 net9035 net9041 vdd vss net8744 sram_cell
xi1210 net9022 net9028 vdd vss net8744 sram_cell
xi1209 net9087 net9093 vdd vss net8743 sram_cell
xi1208 net9074 net9080 vdd vss net8743 sram_cell
xi1207 net9061 net9067 vdd vss net8743 sram_cell
xi1206 net9048 net9054 vdd vss net8743 sram_cell
xi1205 net9035 net9041 vdd vss net8743 sram_cell
xi1204 net9022 net9028 vdd vss net8743 sram_cell
xi1203 net9087 net9093 vdd vss net8742 sram_cell
xi1202 net9074 net9080 vdd vss net8742 sram_cell
xi1201 net9061 net9067 vdd vss net8742 sram_cell
xi1200 net9048 net9054 vdd vss net8742 sram_cell
xi1199 net9035 net9041 vdd vss net8742 sram_cell
xi1198 net9022 net9028 vdd vss net8742 sram_cell
xi1197 net9009 net9015 vdd vss net8748 sram_cell
xi1196 net8996 net9002 vdd vss net8748 sram_cell
xi1195 net8983 net8989 vdd vss net8748 sram_cell
xi1194 net8970 net8976 vdd vss net8748 sram_cell
xi1193 net9009 net9015 vdd vss net8747 sram_cell
xi1192 net8996 net9002 vdd vss net8747 sram_cell
xi1191 net8983 net8989 vdd vss net8747 sram_cell
xi1190 net8970 net8976 vdd vss net8747 sram_cell
xi1189 net9009 net9015 vdd vss net8746 sram_cell
xi1188 net8996 net9002 vdd vss net8746 sram_cell
xi1187 net8983 net8989 vdd vss net8746 sram_cell
xi1186 net8970 net8976 vdd vss net8746 sram_cell
xi1185 net9009 net9015 vdd vss net8745 sram_cell
xi1184 net8996 net9002 vdd vss net8745 sram_cell
xi1183 net8983 net8989 vdd vss net8745 sram_cell
xi1182 net8970 net8976 vdd vss net8745 sram_cell
xi1181 net9009 net9015 vdd vss net8744 sram_cell
xi1180 net8996 net9002 vdd vss net8744 sram_cell
xi1179 net8983 net8989 vdd vss net8744 sram_cell
xi1178 net8970 net8976 vdd vss net8744 sram_cell
xi1177 net9009 net9015 vdd vss net8743 sram_cell
xi1176 net8996 net9002 vdd vss net8743 sram_cell
xi1175 net8983 net8989 vdd vss net8743 sram_cell
xi1174 net8970 net8976 vdd vss net8743 sram_cell
xi1173 net9009 net9015 vdd vss net8742 sram_cell
xi1172 net8996 net9002 vdd vss net8742 sram_cell
xi1171 net8983 net8989 vdd vss net8742 sram_cell
xi1170 net8970 net8976 vdd vss net8742 sram_cell
xi1169 net9152 net9158 vdd vss net8741 sram_cell
xi1168 net9139 net9145 vdd vss net8741 sram_cell
xi1167 net9126 net9132 vdd vss net8741 sram_cell
xi1166 net9113 net9119 vdd vss net8741 sram_cell
xi1165 net9100 net9106 vdd vss net8741 sram_cell
xi1164 net9165 net9171 vdd vss net8741 sram_cell
xi1163 net9165 net9171 vdd vss net8740 sram_cell
xi1162 net9152 net9158 vdd vss net8740 sram_cell
xi1161 net9139 net9145 vdd vss net8740 sram_cell
xi1160 net9126 net9132 vdd vss net8740 sram_cell
xi1159 net9113 net9119 vdd vss net8740 sram_cell
xi1158 net9100 net9106 vdd vss net8740 sram_cell
xi1157 net9165 net9171 vdd vss net8739 sram_cell
xi1156 net9152 net9158 vdd vss net8739 sram_cell
xi1155 net9139 net9145 vdd vss net8739 sram_cell
xi1154 net9126 net9132 vdd vss net8739 sram_cell
xi1153 net9113 net9119 vdd vss net8739 sram_cell
xi1152 net9100 net9106 vdd vss net8739 sram_cell
xi1151 net9165 net9171 vdd vss net8738 sram_cell
xi1150 net9152 net9158 vdd vss net8738 sram_cell
xi1149 net9139 net9145 vdd vss net8738 sram_cell
xi1148 net9126 net9132 vdd vss net8738 sram_cell
xi1147 net9113 net9119 vdd vss net8738 sram_cell
xi1146 net9100 net9106 vdd vss net8738 sram_cell
xi1145 net9165 net9171 vdd vss net8737 sram_cell
xi1144 net9152 net9158 vdd vss net8737 sram_cell
xi1143 net9139 net9145 vdd vss net8737 sram_cell
xi1142 net9126 net9132 vdd vss net8737 sram_cell
xi1141 net9113 net9119 vdd vss net8737 sram_cell
xi1140 net9100 net9106 vdd vss net8737 sram_cell
xi1139 net9165 net9171 vdd vss net8736 sram_cell
xi1138 net9152 net9158 vdd vss net8736 sram_cell
xi1137 net9139 net9145 vdd vss net8736 sram_cell
xi1136 net9126 net9132 vdd vss net8736 sram_cell
xi1135 net9113 net9119 vdd vss net8736 sram_cell
xi1134 net9100 net9106 vdd vss net8736 sram_cell
xi1133 net9165 net9171 vdd vss net8735 sram_cell
xi1132 net9152 net9158 vdd vss net8735 sram_cell
xi1131 net9139 net9145 vdd vss net8735 sram_cell
xi1130 net9126 net9132 vdd vss net8735 sram_cell
xi1129 net9113 net9119 vdd vss net8735 sram_cell
xi1128 net9100 net9106 vdd vss net8735 sram_cell
xi1127 net9074 net9080 vdd vss net8741 sram_cell
xi1126 net9087 net9093 vdd vss net8741 sram_cell
xi1125 net9061 net9067 vdd vss net8741 sram_cell
xi1124 net9048 net9054 vdd vss net8741 sram_cell
xi1123 net9035 net9041 vdd vss net8741 sram_cell
xi1122 net9022 net9028 vdd vss net8741 sram_cell
xi1121 net9087 net9093 vdd vss net8740 sram_cell
xi1120 net9074 net9080 vdd vss net8740 sram_cell
xi1119 net9061 net9067 vdd vss net8740 sram_cell
xi1118 net9048 net9054 vdd vss net8740 sram_cell
xi1117 net9035 net9041 vdd vss net8740 sram_cell
xi1116 net9022 net9028 vdd vss net8740 sram_cell
xi1115 net9087 net9093 vdd vss net8739 sram_cell
xi1114 net9074 net9080 vdd vss net8739 sram_cell
xi1113 net9061 net9067 vdd vss net8739 sram_cell
xi1112 net9048 net9054 vdd vss net8739 sram_cell
xi1111 net9035 net9041 vdd vss net8739 sram_cell
xi1110 net9022 net9028 vdd vss net8739 sram_cell
xi1109 net9087 net9093 vdd vss net8738 sram_cell
xi1108 net9074 net9080 vdd vss net8738 sram_cell
xi1107 net9061 net9067 vdd vss net8738 sram_cell
xi1106 net9048 net9054 vdd vss net8738 sram_cell
xi1105 net9035 net9041 vdd vss net8738 sram_cell
xi1104 net9022 net9028 vdd vss net8738 sram_cell
xi1103 net9087 net9093 vdd vss net8737 sram_cell
xi1102 net9074 net9080 vdd vss net8737 sram_cell
xi1101 net9061 net9067 vdd vss net8737 sram_cell
xi1100 net9048 net9054 vdd vss net8737 sram_cell
xi1099 net9035 net9041 vdd vss net8737 sram_cell
xi1098 net9022 net9028 vdd vss net8737 sram_cell
xi1097 net9087 net9093 vdd vss net8736 sram_cell
xi1096 net9074 net9080 vdd vss net8736 sram_cell
xi1095 net9061 net9067 vdd vss net8736 sram_cell
xi1094 net9048 net9054 vdd vss net8736 sram_cell
xi1093 net9035 net9041 vdd vss net8736 sram_cell
xi1092 net9022 net9028 vdd vss net8736 sram_cell
xi1091 net9087 net9093 vdd vss net8735 sram_cell
xi1090 net9074 net9080 vdd vss net8735 sram_cell
xi1089 net9061 net9067 vdd vss net8735 sram_cell
xi1088 net9048 net9054 vdd vss net8735 sram_cell
xi1087 net9035 net9041 vdd vss net8735 sram_cell
xi1086 net9022 net9028 vdd vss net8735 sram_cell
xi1085 net9009 net9015 vdd vss net8741 sram_cell
xi1084 net8996 net9002 vdd vss net8741 sram_cell
xi1083 net8983 net8989 vdd vss net8741 sram_cell
xi1082 net8970 net8976 vdd vss net8741 sram_cell
xi1081 net9009 net9015 vdd vss net8740 sram_cell
xi1080 net8996 net9002 vdd vss net8740 sram_cell
xi1079 net8983 net8989 vdd vss net8740 sram_cell
xi1078 net8970 net8976 vdd vss net8740 sram_cell
xi1077 net9009 net9015 vdd vss net8739 sram_cell
xi1076 net8996 net9002 vdd vss net8739 sram_cell
xi1075 net8983 net8989 vdd vss net8739 sram_cell
xi1074 net8970 net8976 vdd vss net8739 sram_cell
xi1073 net9009 net9015 vdd vss net8738 sram_cell
xi1072 net8996 net9002 vdd vss net8738 sram_cell
xi1071 net8983 net8989 vdd vss net8738 sram_cell
xi1070 net8970 net8976 vdd vss net8738 sram_cell
xi1069 net9009 net9015 vdd vss net8737 sram_cell
xi1068 net8996 net9002 vdd vss net8737 sram_cell
xi1067 net8983 net8989 vdd vss net8737 sram_cell
xi1066 net8970 net8976 vdd vss net8737 sram_cell
xi1065 net9009 net9015 vdd vss net8736 sram_cell
xi1064 net8996 net9002 vdd vss net8736 sram_cell
xi1063 net8983 net8989 vdd vss net8736 sram_cell
xi1062 net8970 net8976 vdd vss net8736 sram_cell
xi1061 net9009 net9015 vdd vss net8735 sram_cell
xi1060 net8996 net9002 vdd vss net8735 sram_cell
xi1059 net8983 net8989 vdd vss net8735 sram_cell
xi1058 net8970 net8976 vdd vss net8735 sram_cell
xi1057 net9152 net9158 vdd vss net8734 sram_cell
xi1056 net9139 net9145 vdd vss net8734 sram_cell
xi1055 net9126 net9132 vdd vss net8734 sram_cell
xi1054 net9113 net9119 vdd vss net8734 sram_cell
xi1053 net9100 net9106 vdd vss net8734 sram_cell
xi1052 net9165 net9171 vdd vss net8734 sram_cell
xi1051 net9165 net9171 vdd vss net8733 sram_cell
xi1050 net9152 net9158 vdd vss net8733 sram_cell
xi1049 net9139 net9145 vdd vss net8733 sram_cell
xi1048 net9126 net9132 vdd vss net8733 sram_cell
xi1047 net9113 net9119 vdd vss net8733 sram_cell
xi1046 net9100 net9106 vdd vss net8733 sram_cell
xi1045 net9074 net9080 vdd vss net8734 sram_cell
xi1044 net9087 net9093 vdd vss net8734 sram_cell
xi1043 net9061 net9067 vdd vss net8734 sram_cell
xi1042 net9048 net9054 vdd vss net8734 sram_cell
xi1041 net9035 net9041 vdd vss net8734 sram_cell
xi1040 net9022 net9028 vdd vss net8734 sram_cell
xi1039 net9087 net9093 vdd vss net8733 sram_cell
xi1038 net9074 net9080 vdd vss net8733 sram_cell
xi1037 net9061 net9067 vdd vss net8733 sram_cell
xi1036 net9048 net9054 vdd vss net8733 sram_cell
xi1035 net9035 net9041 vdd vss net8733 sram_cell
xi1034 net9022 net9028 vdd vss net8733 sram_cell
xi1033 net9009 net9015 vdd vss net8734 sram_cell
xi1032 net8996 net9002 vdd vss net8734 sram_cell
xi1031 net8983 net8989 vdd vss net8734 sram_cell
xi1030 net8970 net8976 vdd vss net8734 sram_cell
xi1029 net9009 net9015 vdd vss net8733 sram_cell
xi1028 net8996 net9002 vdd vss net8733 sram_cell
xi1027 net8983 net8989 vdd vss net8733 sram_cell
xi1026 net8970 net8976 vdd vss net8733 sram_cell
xi1025 net8957 net8963 vdd vss net8747 sram_cell
xi1024 net8957 net8963 vdd vss net8748 sram_cell
xi1023 net8957 net8963 vdd vss net8745 sram_cell
xi1022 net8957 net8963 vdd vss net8746 sram_cell
xi1021 net8957 net8963 vdd vss net8743 sram_cell
xi1020 net8957 net8963 vdd vss net8744 sram_cell
xi1019 net8957 net8963 vdd vss net8741 sram_cell
xi1018 net8957 net8963 vdd vss net8742 sram_cell
xi1017 net8957 net8963 vdd vss net8739 sram_cell
xi1016 net8957 net8963 vdd vss net8740 sram_cell
xi1015 net8957 net8963 vdd vss net8737 sram_cell
xi1014 net8957 net8963 vdd vss net8738 sram_cell
xi1013 net8957 net8963 vdd vss net8735 sram_cell
xi1012 net8957 net8963 vdd vss net8736 sram_cell
xi1011 net8957 net8963 vdd vss net8733 sram_cell
xi1010 net8957 net8963 vdd vss net8734 sram_cell
xi1009 net8944 net8950 vdd vss net8747 sram_cell
xi1008 net8944 net8950 vdd vss net8748 sram_cell
xi1007 net8944 net8950 vdd vss net8745 sram_cell
xi1006 net8944 net8950 vdd vss net8746 sram_cell
xi1005 net8944 net8950 vdd vss net8743 sram_cell
xi1004 net8944 net8950 vdd vss net8744 sram_cell
xi1003 net8944 net8950 vdd vss net8741 sram_cell
xi1002 net8944 net8950 vdd vss net8742 sram_cell
xi1001 net8944 net8950 vdd vss net8739 sram_cell
xi1000 net8944 net8950 vdd vss net8740 sram_cell
xi999 net8944 net8950 vdd vss net8737 sram_cell
xi998 net8944 net8950 vdd vss net8738 sram_cell
xi997 net8944 net8950 vdd vss net8735 sram_cell
xi996 net8944 net8950 vdd vss net8736 sram_cell
xi995 net8944 net8950 vdd vss net8733 sram_cell
xi994 net8944 net8950 vdd vss net8734 sram_cell
xi993 net8931 net8937 vdd vss net8747 sram_cell
xi992 net8931 net8937 vdd vss net8748 sram_cell
xi991 net8931 net8937 vdd vss net8745 sram_cell
xi990 net8931 net8937 vdd vss net8746 sram_cell
xi989 net8931 net8937 vdd vss net8743 sram_cell
xi988 net8931 net8937 vdd vss net8744 sram_cell
xi987 net8931 net8937 vdd vss net8741 sram_cell
xi986 net8931 net8937 vdd vss net8742 sram_cell
xi985 net8931 net8937 vdd vss net8739 sram_cell
xi984 net8931 net8937 vdd vss net8740 sram_cell
xi983 net8931 net8937 vdd vss net8737 sram_cell
xi982 net8931 net8937 vdd vss net8738 sram_cell
xi981 net8931 net8937 vdd vss net8735 sram_cell
xi980 net8931 net8937 vdd vss net8736 sram_cell
xi979 net8931 net8937 vdd vss net8733 sram_cell
xi978 net8931 net8937 vdd vss net8734 sram_cell
xi977 net8918 net8924 vdd vss net8747 sram_cell
xi976 net8918 net8924 vdd vss net8748 sram_cell
xi975 net8918 net8924 vdd vss net8745 sram_cell
xi974 net8918 net8924 vdd vss net8746 sram_cell
xi973 net8918 net8924 vdd vss net8743 sram_cell
xi972 net8918 net8924 vdd vss net8744 sram_cell
xi971 net8918 net8924 vdd vss net8741 sram_cell
xi970 net8918 net8924 vdd vss net8742 sram_cell
xi969 net8918 net8924 vdd vss net8739 sram_cell
xi968 net8918 net8924 vdd vss net8740 sram_cell
xi967 net8918 net8924 vdd vss net8737 sram_cell
xi966 net8918 net8924 vdd vss net8738 sram_cell
xi965 net8918 net8924 vdd vss net8735 sram_cell
xi964 net8918 net8924 vdd vss net8736 sram_cell
xi963 net8918 net8924 vdd vss net8733 sram_cell
xi962 net8918 net8924 vdd vss net8734 sram_cell
xi961 net8905 net8911 vdd vss net8747 sram_cell
xi960 net8905 net8911 vdd vss net8748 sram_cell
xi959 net8905 net8911 vdd vss net8745 sram_cell
xi958 net8905 net8911 vdd vss net8746 sram_cell
xi957 net8905 net8911 vdd vss net8743 sram_cell
xi956 net8905 net8911 vdd vss net8744 sram_cell
xi955 net8905 net8911 vdd vss net8741 sram_cell
xi954 net8905 net8911 vdd vss net8742 sram_cell
xi953 net8905 net8911 vdd vss net8739 sram_cell
xi952 net8905 net8911 vdd vss net8740 sram_cell
xi951 net8905 net8911 vdd vss net8737 sram_cell
xi950 net8905 net8911 vdd vss net8738 sram_cell
xi949 net8905 net8911 vdd vss net8735 sram_cell
xi948 net8905 net8911 vdd vss net8736 sram_cell
xi947 net8905 net8911 vdd vss net8733 sram_cell
xi946 net8905 net8911 vdd vss net8734 sram_cell
xi945 net8892 net8898 vdd vss net8747 sram_cell
xi944 net8892 net8898 vdd vss net8748 sram_cell
xi943 net8892 net8898 vdd vss net8745 sram_cell
xi942 net8892 net8898 vdd vss net8746 sram_cell
xi941 net8892 net8898 vdd vss net8743 sram_cell
xi940 net8892 net8898 vdd vss net8744 sram_cell
xi939 net8892 net8898 vdd vss net8741 sram_cell
xi938 net8892 net8898 vdd vss net8742 sram_cell
xi937 net8892 net8898 vdd vss net8739 sram_cell
xi936 net8892 net8898 vdd vss net8740 sram_cell
xi935 net8892 net8898 vdd vss net8737 sram_cell
xi934 net8892 net8898 vdd vss net8738 sram_cell
xi933 net8892 net8898 vdd vss net8735 sram_cell
xi932 net8892 net8898 vdd vss net8736 sram_cell
xi931 net8892 net8898 vdd vss net8733 sram_cell
xi930 net8892 net8898 vdd vss net8734 sram_cell
xi929 net8879 net8885 vdd vss net8747 sram_cell
xi928 net8879 net8885 vdd vss net8748 sram_cell
xi927 net8879 net8885 vdd vss net8745 sram_cell
xi926 net8879 net8885 vdd vss net8746 sram_cell
xi925 net8879 net8885 vdd vss net8743 sram_cell
xi924 net8879 net8885 vdd vss net8744 sram_cell
xi923 net8879 net8885 vdd vss net8741 sram_cell
xi922 net8879 net8885 vdd vss net8742 sram_cell
xi921 net8879 net8885 vdd vss net8739 sram_cell
xi920 net8879 net8885 vdd vss net8740 sram_cell
xi919 net8879 net8885 vdd vss net8737 sram_cell
xi918 net8879 net8885 vdd vss net8738 sram_cell
xi917 net8879 net8885 vdd vss net8735 sram_cell
xi916 net8879 net8885 vdd vss net8736 sram_cell
xi915 net8879 net8885 vdd vss net8733 sram_cell
xi914 net8879 net8885 vdd vss net8734 sram_cell
xi913 net8866 net8872 vdd vss net8747 sram_cell
xi912 net8866 net8872 vdd vss net8748 sram_cell
xi911 net8866 net8872 vdd vss net8745 sram_cell
xi910 net8866 net8872 vdd vss net8746 sram_cell
xi909 net8866 net8872 vdd vss net8743 sram_cell
xi908 net8866 net8872 vdd vss net8744 sram_cell
xi907 net8866 net8872 vdd vss net8741 sram_cell
xi906 net8866 net8872 vdd vss net8742 sram_cell
xi905 net8866 net8872 vdd vss net8739 sram_cell
xi904 net8866 net8872 vdd vss net8740 sram_cell
xi903 net8866 net8872 vdd vss net8737 sram_cell
xi902 net8866 net8872 vdd vss net8738 sram_cell
xi901 net8866 net8872 vdd vss net8735 sram_cell
xi900 net8866 net8872 vdd vss net8736 sram_cell
xi899 net8866 net8872 vdd vss net8733 sram_cell
xi898 net8866 net8872 vdd vss net8734 sram_cell
xi897 net8853 net8859 vdd vss net8747 sram_cell
xi896 net8853 net8859 vdd vss net8748 sram_cell
xi895 net8853 net8859 vdd vss net8745 sram_cell
xi894 net8853 net8859 vdd vss net8746 sram_cell
xi893 net8853 net8859 vdd vss net8743 sram_cell
xi892 net8853 net8859 vdd vss net8744 sram_cell
xi891 net8853 net8859 vdd vss net8741 sram_cell
xi890 net8853 net8859 vdd vss net8742 sram_cell
xi889 net8853 net8859 vdd vss net8739 sram_cell
xi888 net8853 net8859 vdd vss net8740 sram_cell
xi887 net8853 net8859 vdd vss net8737 sram_cell
xi886 net8853 net8859 vdd vss net8738 sram_cell
xi885 net8853 net8859 vdd vss net8735 sram_cell
xi884 net8853 net8859 vdd vss net8736 sram_cell
xi883 net8853 net8859 vdd vss net8733 sram_cell
xi882 net8853 net8859 vdd vss net8734 sram_cell
xi881 net8840 net8846 vdd vss net8747 sram_cell
xi880 net8840 net8846 vdd vss net8748 sram_cell
xi879 net8840 net8846 vdd vss net8745 sram_cell
xi878 net8840 net8846 vdd vss net8746 sram_cell
xi877 net8840 net8846 vdd vss net8743 sram_cell
xi876 net8840 net8846 vdd vss net8744 sram_cell
xi875 net8840 net8846 vdd vss net8741 sram_cell
xi874 net8840 net8846 vdd vss net8742 sram_cell
xi873 net8840 net8846 vdd vss net8739 sram_cell
xi872 net8840 net8846 vdd vss net8740 sram_cell
xi871 net8840 net8846 vdd vss net8737 sram_cell
xi870 net8840 net8846 vdd vss net8738 sram_cell
xi869 net8840 net8846 vdd vss net8735 sram_cell
xi868 net8840 net8846 vdd vss net8736 sram_cell
xi867 net8840 net8846 vdd vss net8733 sram_cell
xi866 net8840 net8846 vdd vss net8734 sram_cell
xi865 net8827 net8833 vdd vss net8747 sram_cell
xi864 net8827 net8833 vdd vss net8748 sram_cell
xi863 net8827 net8833 vdd vss net8745 sram_cell
xi862 net8827 net8833 vdd vss net8746 sram_cell
xi861 net8827 net8833 vdd vss net8743 sram_cell
xi860 net8827 net8833 vdd vss net8744 sram_cell
xi859 net8827 net8833 vdd vss net8741 sram_cell
xi858 net8827 net8833 vdd vss net8742 sram_cell
xi857 net8827 net8833 vdd vss net8739 sram_cell
xi856 net8827 net8833 vdd vss net8740 sram_cell
xi855 net8827 net8833 vdd vss net8737 sram_cell
xi854 net8827 net8833 vdd vss net8738 sram_cell
xi853 net8827 net8833 vdd vss net8735 sram_cell
xi852 net8827 net8833 vdd vss net8736 sram_cell
xi851 net8827 net8833 vdd vss net8733 sram_cell
xi850 net8827 net8833 vdd vss net8734 sram_cell
xi849 net8814 net8820 vdd vss net8747 sram_cell
xi848 net8814 net8820 vdd vss net8748 sram_cell
xi847 net8814 net8820 vdd vss net8745 sram_cell
xi846 net8814 net8820 vdd vss net8746 sram_cell
xi845 net8814 net8820 vdd vss net8743 sram_cell
xi844 net8814 net8820 vdd vss net8744 sram_cell
xi843 net8814 net8820 vdd vss net8741 sram_cell
xi842 net8814 net8820 vdd vss net8742 sram_cell
xi841 net8814 net8820 vdd vss net8739 sram_cell
xi840 net8814 net8820 vdd vss net8740 sram_cell
xi839 net8814 net8820 vdd vss net8737 sram_cell
xi838 net8814 net8820 vdd vss net8738 sram_cell
xi837 net8814 net8820 vdd vss net8735 sram_cell
xi836 net8814 net8820 vdd vss net8736 sram_cell
xi835 net8814 net8820 vdd vss net8733 sram_cell
xi834 net8814 net8820 vdd vss net8734 sram_cell
xi833 net8801 net8807 vdd vss net8747 sram_cell
xi832 net8801 net8807 vdd vss net8748 sram_cell
xi831 net8801 net8807 vdd vss net8745 sram_cell
xi830 net8801 net8807 vdd vss net8746 sram_cell
xi829 net8801 net8807 vdd vss net8743 sram_cell
xi828 net8801 net8807 vdd vss net8744 sram_cell
xi827 net8801 net8807 vdd vss net8741 sram_cell
xi826 net8801 net8807 vdd vss net8742 sram_cell
xi825 net8801 net8807 vdd vss net8739 sram_cell
xi824 net8801 net8807 vdd vss net8740 sram_cell
xi823 net8801 net8807 vdd vss net8737 sram_cell
xi822 net8801 net8807 vdd vss net8738 sram_cell
xi821 net8801 net8807 vdd vss net8735 sram_cell
xi820 net8801 net8807 vdd vss net8736 sram_cell
xi819 net8801 net8807 vdd vss net8733 sram_cell
xi818 net8801 net8807 vdd vss net8734 sram_cell
xi817 net8788 net8794 vdd vss net8747 sram_cell
xi816 net8788 net8794 vdd vss net8748 sram_cell
xi815 net8788 net8794 vdd vss net8745 sram_cell
xi814 net8788 net8794 vdd vss net8746 sram_cell
xi813 net8788 net8794 vdd vss net8743 sram_cell
xi812 net8788 net8794 vdd vss net8744 sram_cell
xi811 net8788 net8794 vdd vss net8741 sram_cell
xi810 net8788 net8794 vdd vss net8742 sram_cell
xi809 net8788 net8794 vdd vss net8739 sram_cell
xi808 net8788 net8794 vdd vss net8740 sram_cell
xi807 net8788 net8794 vdd vss net8737 sram_cell
xi806 net8788 net8794 vdd vss net8738 sram_cell
xi805 net8788 net8794 vdd vss net8735 sram_cell
xi804 net8788 net8794 vdd vss net8736 sram_cell
xi803 net8788 net8794 vdd vss net8733 sram_cell
xi802 net8788 net8794 vdd vss net8734 sram_cell
xi801 net8775 net8781 vdd vss net8747 sram_cell
xi800 net8775 net8781 vdd vss net8748 sram_cell
xi799 net8775 net8781 vdd vss net8745 sram_cell
xi798 net8775 net8781 vdd vss net8746 sram_cell
xi797 net8775 net8781 vdd vss net8743 sram_cell
xi796 net8775 net8781 vdd vss net8744 sram_cell
xi795 net8775 net8781 vdd vss net8741 sram_cell
xi794 net8775 net8781 vdd vss net8742 sram_cell
xi793 net8775 net8781 vdd vss net8739 sram_cell
xi792 net8775 net8781 vdd vss net8740 sram_cell
xi791 net8775 net8781 vdd vss net8737 sram_cell
xi790 net8775 net8781 vdd vss net8738 sram_cell
xi789 net8775 net8781 vdd vss net8735 sram_cell
xi788 net8775 net8781 vdd vss net8736 sram_cell
xi787 net8775 net8781 vdd vss net8733 sram_cell
xi786 net8775 net8781 vdd vss net8734 sram_cell
xi785 net8762 net8768 vdd vss net8747 sram_cell
xi784 net8762 net8768 vdd vss net8748 sram_cell
xi783 net8762 net8768 vdd vss net8745 sram_cell
xi782 net8762 net8768 vdd vss net8746 sram_cell
xi781 net8762 net8768 vdd vss net8743 sram_cell
xi780 net8762 net8768 vdd vss net8744 sram_cell
xi779 net8762 net8768 vdd vss net8741 sram_cell
xi778 net8762 net8768 vdd vss net8742 sram_cell
xi777 net8762 net8768 vdd vss net8739 sram_cell
xi776 net8762 net8768 vdd vss net8740 sram_cell
xi775 net8762 net8768 vdd vss net8737 sram_cell
xi774 net8762 net8768 vdd vss net8738 sram_cell
xi773 net8762 net8768 vdd vss net8735 sram_cell
xi772 net8762 net8768 vdd vss net8736 sram_cell
xi771 net8762 net8768 vdd vss net8733 sram_cell
xi770 net8762 net8768 vdd vss net8734 sram_cell
xi16 net8727 net8753 vdd vss net8747 sram_cell
xi15 net8727 net8753 vdd vss net8748 sram_cell
xi14 net8727 net8753 vdd vss net8745 sram_cell
xi13 net8727 net8753 vdd vss net8746 sram_cell
xi12 net8727 net8753 vdd vss net8743 sram_cell
xi11 net8727 net8753 vdd vss net8744 sram_cell
xi10 net8727 net8753 vdd vss net8741 sram_cell
xi9 net8727 net8753 vdd vss net8742 sram_cell
xi8 net8727 net8753 vdd vss net8739 sram_cell
xi7 net8727 net8753 vdd vss net8740 sram_cell
xi6 net8727 net8753 vdd vss net8737 sram_cell
xi5 net8727 net8753 vdd vss net8738 sram_cell
xi4 net8727 net8753 vdd vss net8735 sram_cell
xi3 net8727 net8753 vdd vss net8736 sram_cell
xi1 net8727 net8753 vdd vss net8733 sram_cell
xi0 net8727 net8753 vdd vss net8734 sram_cell
xi2 addr<3> addr<2> addr<1> addr<0> net8748 net8739 net8738 net8737 net8736 net8735 net8734 net8733 net8747 net8746 net8745 net8744 net8743 net8742 net8741 net8740 vdd vss decoder_4_16
v1 vss 0 DC=0
v0 vdd 0 DC=700e-3
.ends sram_16_48
** End of subcircuit definition.

** Library name: prj
** Cell name: sram_16_48_tb
** View name: schematic
.subckt sram_array_25 
+ addr<3> addr<2> addr<1> addr<0>
+ prc 
+ data_read<47> data_read<46> data_read<45> data_read<44> data_read<43> data_read<42> data_read<41> data_read<40> data_read<39> data_read<38> data_read<37> data_read<36> data_read<35> data_read<34> data_read<33> data_read<32> data_read<31> data_read<30> data_read<29> data_read<28> data_read<27> data_read<26> data_read<25> data_read<24> data_read<23> data_read<22> data_read<21> data_read<20> data_read<19> data_read<18> data_read<17> data_read<16> data_read<15> data_read<14> data_read<13> data_read<12> data_read<11> data_read<10> data_read<9> data_read<8> data_read<7> data_read<6> data_read<5> data_read<4> data_read<3> data_read<2> data_read<1> data_read<0> 
+ sram_read sram_write
+ data<47> data<46> data<45> data<44> data<43> data<42> data<41> data<40> data<39> data<38> data<37> data<36> data<35> data<34> data<33> data<32> data<31> data<30> data<29> data<28> data<27> data<26> data<25> data<24> data<23> data<22> data<21> data<20> data<19> data<18> data<17> data<16> data<15>
+data<14> data<13> data<12> data<11> data<10> data<9> data<8> data<7> data<6> data<5> data<4> data<3> data<2> data<1> data<0>


xi0 addr<3> addr<2> addr<1> addr<0> data<47> data<46> data<45> data<44> data<43> data<42> data<41> data<40> data<39> data<38> data<37> data<36> data<35> data<34> data<33> data<32> data<31> data<30> data<29> data<28> data<27> data<26> data<25> data<24> data<23> data<22> data<21> data<20> data<19> data<18> data<17> data<16> data<15> data<14> data<13> data<12> data<11> data<10> data<9> data<8> data<7> data<6> data<5> data<4> data<3> data<2> data<1> data<0> data_read<47> data_read<46> data_read<45> data_read<44> data_read<43> data_read<42> data_read<41> data_read<40> data_read<39> data_read<38> data_read<37> data_read<36> data_read<35> data_read<34> data_read<33> data_read<32> data_read<31> data_read<30> data_read<29> data_read<28> data_read<27> data_read<26> data_read<25> data_read<24> data_read<23> data_read<22> data_read<21> data_read<20> data_read<19> data_read<18> data_read<17> data_read<16> data_read<15> data_read<14> data_read<13> data_read<12> data_read<11> data_read<10> data_read<9> data_read<8>
+data_read<7> data_read<6> data_read<5> data_read<4> data_read<3> data_read<2> data_read<1> data_read<0> prc sram_read sram_write sram_16_48
c0<47> data_read<47> 0 40e-15
c0<46> data_read<46> 0 40e-15
c0<45> data_read<45> 0 40e-15
c0<44> data_read<44> 0 40e-15
c0<43> data_read<43> 0 40e-15
c0<42> data_read<42> 0 40e-15
c0<41> data_read<41> 0 40e-15
c0<40> data_read<40> 0 40e-15
c0<39> data_read<39> 0 40e-15
c0<38> data_read<38> 0 40e-15
c0<37> data_read<37> 0 40e-15
c0<36> data_read<36> 0 40e-15
c0<35> data_read<35> 0 40e-15
c0<34> data_read<34> 0 40e-15
c0<33> data_read<33> 0 40e-15
c0<32> data_read<32> 0 40e-15
c0<31> data_read<31> 0 40e-15
c0<30> data_read<30> 0 40e-15
c0<29> data_read<29> 0 40e-15
c0<28> data_read<28> 0 40e-15
c0<27> data_read<27> 0 40e-15
c0<26> data_read<26> 0 40e-15
c0<25> data_read<25> 0 40e-15
c0<24> data_read<24> 0 40e-15
c0<23> data_read<23> 0 40e-15
c0<22> data_read<22> 0 40e-15
c0<21> data_read<21> 0 40e-15
c0<20> data_read<20> 0 40e-15
c0<19> data_read<19> 0 40e-15
c0<18> data_read<18> 0 40e-15
c0<17> data_read<17> 0 40e-15
c0<16> data_read<16> 0 40e-15
c0<15> data_read<15> 0 40e-15
c0<14> data_read<14> 0 40e-15
c0<13> data_read<13> 0 40e-15
c0<12> data_read<12> 0 40e-15
c0<11> data_read<11> 0 40e-15
c0<10> data_read<10> 0 40e-15
c0<9> data_read<9> 0 40e-15
c0<8> data_read<8> 0 40e-15
c0<7> data_read<7> 0 40e-15
c0<6> data_read<6> 0 40e-15
c0<5> data_read<5> 0 40e-15
c0<4> data_read<4> 0 40e-15
c0<3> data_read<3> 0 40e-15
c0<2> data_read<2> 0 40e-15
c0<1> data_read<1> 0 40e-15
c0<0> data_read<0> 0 40e-15
.ends sram_array_25
