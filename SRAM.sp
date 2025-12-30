** Generated for: hspiceD
** Generated on: Dec 19 14:56:50 2025
** Design library name: prj
** Design cell name: sram_16_48
** Design view name: schematic





** Library name: Lab4
** Cell name: mux
** View name: schematic
.subckt mux a b f s vdd vss
m4 net7 s vdd vdd PMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m2 f net7 b vdd PMOS_VTL L=50e-9 W=300e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m0 f s a vdd PMOS_VTL L=50e-9 W=300e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m5 net7 s vss vss NMOS_VTL L=50e-9 W=300e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m3 f s b vss NMOS_VTL L=50e-9 W=300e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m1 f net7 a vss NMOS_VTL L=50e-9 W=300e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
.ends mux
** End of subcircuit definition.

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
** Cell name: buffer_wl
** View name: schematic
.subckt buffer_wl f o vdd vss
m3 o net09 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m0 net09 f vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m2 o net09 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m1 net09 f vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
.ends buffer_wl
** End of subcircuit definition.

** Library name: prj
** Cell name: sram_16_col
** View name: schematic
.subckt sram_16_col data data_read prc_re sae sram_write vdd vss wl<15> wl<14> wl<13> wl<12> wl<11> wl<10> wl<9> wl<8> wl<7> wl<6> wl<5> wl<4> wl<3> wl<2> wl<1> wl<0>
xi54 ota_loopback ota_n net241 sae_buffered vdd vss mux
m6 data_read net059 vss vss NMOS_VTL L=50e-9 W=800e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m4 net059 net056 vss vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m1 net056 net051 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m0 net051 data_read_unbuffered vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m47 otaout bl_n tail vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m46 leftload bl tail vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m42 tail sae_buffered vss vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m40 bl sram_write net226 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m50 ota_n otaout vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m25 net226 net224 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m24 net224 data vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m17 bl_n sram_write net224 vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m144 data_read_unbuffered net241 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m142 ota_loopback data_read_unbuffered vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m7 data_read net059 vdd vdd PMOS_VTL L=50e-9 W=1.6e-6 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m5 net059 net056 vdd vdd PMOS_VTL L=50e-9 W=800e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m3 net056 net051 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m2 net051 data_read_unbuffered vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m542 bl_n prc_re vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m541 bl prc_re vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m540 bl prc_re bl_n vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m49 otaout leftload vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m48 leftload leftload vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m57 ota_n otaout vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m43 net226 net224 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m41 net224 data vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m145 data_read_unbuffered net241 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m143 ota_loopback data_read_unbuffered vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
x0 bl bl_n vdd vss wl<0> sram_cell
x1 bl bl_n vdd vss wl<1> sram_cell
x2 bl bl_n vdd vss wl<2> sram_cell
x3 bl bl_n vdd vss wl<3> sram_cell
x4 bl bl_n vdd vss wl<4> sram_cell
x5 bl bl_n vdd vss wl<5> sram_cell
x6 bl bl_n vdd vss wl<6> sram_cell
x7 bl bl_n vdd vss wl<7> sram_cell
x8 bl bl_n vdd vss wl<8> sram_cell
x9 bl bl_n vdd vss wl<9> sram_cell
x10 bl bl_n vdd vss wl<10> sram_cell
x11 bl bl_n vdd vss wl<11> sram_cell
x12 bl bl_n vdd vss wl<12> sram_cell
x13 bl bl_n vdd vss wl<13> sram_cell
x14 bl bl_n vdd vss wl<14> sram_cell
x15 bl bl_n vdd vss wl<15> sram_cell
xi0 sae sae_buffered vdd vss buffer_wl
.ends sram_16_col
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
** Cell name: nor2_en
** View name: schematic
.subckt nor2_en a b f vdd vss en_n
m5 f en_n vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m1 f a vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m0 f b vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m4 net017 a vdd vdd PMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m3 net19 b net017 vdd PMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m2 f en_n net19 vdd PMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
.ends nor2_en
** End of subcircuit definition.

** Library name: prj
** Cell name: decoder_4_16_en
** View name: schematic
.subckt decoder_4_16_en addr<3> addr<2> addr<1> addr<0> f<15> f<14> f<13> f<12> f<11> f<10> f<9> f<8> f<7> f<6> f<5> f<4> f<3> f<2> f<1> f<0> vdd vss n_en
m17 en_n net051 vss vss NMOS_VTL L=50e-9 W=800e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m16 net051 net047 vss vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m13 net047 net037 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m11 net037 n_en vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m9 d_n addr<0> vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m7 c_n addr<1> vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m2 b_n addr<2> vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m0 a_n addr<3> vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m19 en_n net051 vdd vdd PMOS_VTL L=50e-9 W=1.6e-6 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m18 net051 net047 vdd vdd PMOS_VTL L=50e-9 W=800e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m14 net047 net037 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m12 net037 n_en vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m10 d_n addr<0> vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m8 c_n addr<1> vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m3 b_n addr<2> vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m1 a_n addr<3> vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
xi7 addr<1> addr<0> net46 vdd vss nand2_decoder
xi6 addr<1> d_n net45 vdd vss nand2_decoder
xi5 c_n addr<0> net44 vdd vss nand2_decoder
xi4 c_n d_n net43 vdd vss nand2_decoder
xi3 addr<3> addr<2> net24 vdd vss nand2_decoder
xi2 addr<3> b_n net25 vdd vss nand2_decoder
xi1 a_n addr<2> net28 vdd vss nand2_decoder
xi0 a_n b_n net29 vdd vss nand2_decoder
xi25 net28 net46 f<7> vdd vss en_n nor2_en
xi26 net28 net45 f<6> vdd vss en_n nor2_en
xi27 net28 net44 f<5> vdd vss en_n nor2_en
xi28 net25 net43 f<8> vdd vss en_n nor2_en
xi29 net24 net44 f<13> vdd vss en_n nor2_en
xi30 net24 net45 f<14> vdd vss en_n nor2_en
xi31 net24 net46 f<15> vdd vss en_n nor2_en
xi32 net24 net43 f<12> vdd vss en_n nor2_en
xi33 net25 net46 f<11> vdd vss en_n nor2_en
xi34 net25 net45 f<10> vdd vss en_n nor2_en
xi35 net25 net44 f<9> vdd vss en_n nor2_en
xi24 net28 net43 f<4> vdd vss en_n nor2_en
xi11 net29 net46 f<3> vdd vss en_n nor2_en
xi10 net29 net45 f<2> vdd vss en_n nor2_en
xi9 net29 net44 f<1> vdd vss en_n nor2_en
xi8 net29 net43 f<0> vdd vss en_n nor2_en
.ends decoder_4_16_en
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
** Cell name: buffer_wl_2x
** View name: schematic
.subckt buffer_wl_2x f o vdd vss
m3 o net09 vdd vdd PMOS_VTL L=50e-9 W=1.6e-6 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m0 net09 f vdd vdd PMOS_VTL L=50e-9 W=800e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m2 o net09 vss vss NMOS_VTL L=50e-9 W=800e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m1 net09 f vss vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
.ends buffer_wl_2x
** End of subcircuit definition.

** Library name: prj
** Cell name: mux
** View name: schematic
.subckt mux_schematic a b f s vdd vss
m4 net7 s vdd vdd PMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m2 f net7 b vdd PMOS_VTL L=50e-9 W=300e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m0 f s a vdd PMOS_VTL L=50e-9 W=300e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m5 net7 s vss vss NMOS_VTL L=50e-9 W=300e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m3 f s b vss NMOS_VTL L=50e-9 W=300e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m1 f net7 a vss NMOS_VTL L=50e-9 W=300e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
.ends mux_schematic
** End of subcircuit definition.

** Library name: prj
** Cell name: latch_data_in_destage
** View name: schematic
.subckt latch_data_in_destage data q s vdd vss
m12 net47 q vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m9 data_in_n data vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m8 q net45 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m13 net47 q vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m11 data_in_n data vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m10 q net45 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
xi1 net47 data_in_n net45 s vdd vss mux_schematic
.ends latch_data_in_destage
** End of subcircuit definition.




** Library name: prj
** Cell name: sram_16_48
** View name: schematic

.subckt sram_array_25 
+ addr<3> addr<2> addr<1> addr<0>
+ prc
+ data_read<47> data_read<46> data_read<45> data_read<44> data_read<43> data_read<42> data_read<41> data_read<40> data_read<39> data_read<38> data_read<37> data_read<36> data_read<35> data_read<34> data_read<33> data_read<32> data_read<31> data_read<30> data_read<29> data_read<28> data_read<27> data_read<26> data_read<25> data_read<24> data_read<23> data_read<22> data_read<21> data_read<20> data_read<19> data_read<18> data_read<17> data_read<16> data_read<15> data_read<14> data_read<13> data_read<12> data_read<11> data_read<10> data_read<9> data_read<8> data_read<7> data_read<6> data_read<5> data_read<4> data_read<3> data_read<2> data_read<1> data_read<0> 
+ sram_read sram_write
+ data<47> data<46> data<45> data<44> data<43> data<42> data<41> data<40> data<39> data<38> data<37> data<36> data<35> data<34> data<33> data<32> data<31> data<30> data<29> data<28> data<27> data<26> data<25> data<24> data<23> data<22> data<21> data<20> data<19> data<18> data<17> data<16> data<15>
+data<14> data<13> data<12> data<11> data<10> data<9> data<8> data<7> data<6> data<5> data<4> data<3> data<2> data<1> data<0>


xi83 data_latched<24> data_read<24> prc_re2 sae2 sram_write2 vdd vss wl2<15> wl2<14> wl2<13> wl2<12> wl2<11> wl2<10> wl2<9> wl2<8> wl2<7> wl2<6> wl2<5> wl2<4> wl2<3> wl2<2> wl2<1> wl2<0> sram_16_col
xi82 data_latched<36> data_read<36> prc_re3 sae3 sram_write3 vdd vss wl3<15> wl3<14> wl3<13> wl3<12> wl3<11> wl3<10> wl3<9> wl3<8> wl3<7> wl3<6> wl3<5> wl3<4> wl3<3> wl3<2> wl3<1> wl3<0> sram_16_col
xi81 data_latched<45> data_read<45> prc_re3 sae3 sram_write3 vdd vss wl3<15> wl3<14> wl3<13> wl3<12> wl3<11> wl3<10> wl3<9> wl3<8> wl3<7> wl3<6> wl3<5> wl3<4> wl3<3> wl3<2> wl3<1> wl3<0> sram_16_col
xi80 data_latched<47> data_read<47> prc_re3 sae3 sram_write3 vdd vss wl3<15> wl3<14> wl3<13> wl3<12> wl3<11> wl3<10> wl3<9> wl3<8> wl3<7> wl3<6> wl3<5> wl3<4> wl3<3> wl3<2> wl3<1> wl3<0> sram_16_col
xi79 data_latched<46> data_read<46> prc_re3 sae3 sram_write3 vdd vss wl3<15> wl3<14> wl3<13> wl3<12> wl3<11> wl3<10> wl3<9> wl3<8> wl3<7> wl3<6> wl3<5> wl3<4> wl3<3> wl3<2> wl3<1> wl3<0> sram_16_col
xi78 data_latched<44> data_read<44> prc_re3 sae3 sram_write3 vdd vss wl3<15> wl3<14> wl3<13> wl3<12> wl3<11> wl3<10> wl3<9> wl3<8> wl3<7> wl3<6> wl3<5> wl3<4> wl3<3> wl3<2> wl3<1> wl3<0> sram_16_col
xi77 data_latched<40> data_read<40> prc_re3 sae3 sram_write3 vdd vss wl3<15> wl3<14> wl3<13> wl3<12> wl3<11> wl3<10> wl3<9> wl3<8> wl3<7> wl3<6> wl3<5> wl3<4> wl3<3> wl3<2> wl3<1> wl3<0> sram_16_col
xi76 data_latched<42> data_read<42> prc_re3 sae3 sram_write3 vdd vss wl3<15> wl3<14> wl3<13> wl3<12> wl3<11> wl3<10> wl3<9> wl3<8> wl3<7> wl3<6> wl3<5> wl3<4> wl3<3> wl3<2> wl3<1> wl3<0> sram_16_col
xi75 data_latched<43> data_read<43> prc_re3 sae3 sram_write3 vdd vss wl3<15> wl3<14> wl3<13> wl3<12> wl3<11> wl3<10> wl3<9> wl3<8> wl3<7> wl3<6> wl3<5> wl3<4> wl3<3> wl3<2> wl3<1> wl3<0> sram_16_col
xi74 data_latched<41> data_read<41> prc_re3 sae3 sram_write3 vdd vss wl3<15> wl3<14> wl3<13> wl3<12> wl3<11> wl3<10> wl3<9> wl3<8> wl3<7> wl3<6> wl3<5> wl3<4> wl3<3> wl3<2> wl3<1> wl3<0> sram_16_col
xi73 data_latched<38> data_read<38> prc_re3 sae3 sram_write3 vdd vss wl3<15> wl3<14> wl3<13> wl3<12> wl3<11> wl3<10> wl3<9> wl3<8> wl3<7> wl3<6> wl3<5> wl3<4> wl3<3> wl3<2> wl3<1> wl3<0> sram_16_col
xi72 data_latched<39> data_read<39> prc_re3 sae3 sram_write3 vdd vss wl3<15> wl3<14> wl3<13> wl3<12> wl3<11> wl3<10> wl3<9> wl3<8> wl3<7> wl3<6> wl3<5> wl3<4> wl3<3> wl3<2> wl3<1> wl3<0> sram_16_col
xi71 data_latched<37> data_read<37> prc_re3 sae3 sram_write3 vdd vss wl3<15> wl3<14> wl3<13> wl3<12> wl3<11> wl3<10> wl3<9> wl3<8> wl3<7> wl3<6> wl3<5> wl3<4> wl3<3> wl3<2> wl3<1> wl3<0> sram_16_col
xi70 data_latched<33> data_read<33> prc_re2 sae2 sram_write2 vdd vss wl2<15> wl2<14> wl2<13> wl2<12> wl2<11> wl2<10> wl2<9> wl2<8> wl2<7> wl2<6> wl2<5> wl2<4> wl2<3> wl2<2> wl2<1> wl2<0> sram_16_col
xi69 data_latched<35> data_read<35> prc_re2 sae2 sram_write2 vdd vss wl2<15> wl2<14> wl2<13> wl2<12> wl2<11> wl2<10> wl2<9> wl2<8> wl2<7> wl2<6> wl2<5> wl2<4> wl2<3> wl2<2> wl2<1> wl2<0> sram_16_col
xi68 data_latched<34> data_read<34> prc_re2 sae2 sram_write2 vdd vss wl2<15> wl2<14> wl2<13> wl2<12> wl2<11> wl2<10> wl2<9> wl2<8> wl2<7> wl2<6> wl2<5> wl2<4> wl2<3> wl2<2> wl2<1> wl2<0> sram_16_col
xi67 data_latched<32> data_read<32> prc_re2 sae2 sram_write2 vdd vss wl2<15> wl2<14> wl2<13> wl2<12> wl2<11> wl2<10> wl2<9> wl2<8> wl2<7> wl2<6> wl2<5> wl2<4> wl2<3> wl2<2> wl2<1> wl2<0> sram_16_col
xi66 data_latched<28> data_read<28> prc_re2 sae2 sram_write2 vdd vss wl2<15> wl2<14> wl2<13> wl2<12> wl2<11> wl2<10> wl2<9> wl2<8> wl2<7> wl2<6> wl2<5> wl2<4> wl2<3> wl2<2> wl2<1> wl2<0> sram_16_col
xi65 data_latched<30> data_read<30> prc_re2 sae2 sram_write2 vdd vss wl2<15> wl2<14> wl2<13> wl2<12> wl2<11> wl2<10> wl2<9> wl2<8> wl2<7> wl2<6> wl2<5> wl2<4> wl2<3> wl2<2> wl2<1> wl2<0> sram_16_col
xi64 data_latched<31> data_read<31> prc_re2 sae2 sram_write2 vdd vss wl2<15> wl2<14> wl2<13> wl2<12> wl2<11> wl2<10> wl2<9> wl2<8> wl2<7> wl2<6> wl2<5> wl2<4> wl2<3> wl2<2> wl2<1> wl2<0> sram_16_col
xi63 data_latched<29> data_read<29> prc_re2 sae2 sram_write2 vdd vss wl2<15> wl2<14> wl2<13> wl2<12> wl2<11> wl2<10> wl2<9> wl2<8> wl2<7> wl2<6> wl2<5> wl2<4> wl2<3> wl2<2> wl2<1> wl2<0> sram_16_col
xi62 data_latched<26> data_read<26> prc_re2 sae2 sram_write2 vdd vss wl2<15> wl2<14> wl2<13> wl2<12> wl2<11> wl2<10> wl2<9> wl2<8> wl2<7> wl2<6> wl2<5> wl2<4> wl2<3> wl2<2> wl2<1> wl2<0> sram_16_col
xi61 data_latched<27> data_read<27> prc_re2 sae2 sram_write2 vdd vss wl2<15> wl2<14> wl2<13> wl2<12> wl2<11> wl2<10> wl2<9> wl2<8> wl2<7> wl2<6> wl2<5> wl2<4> wl2<3> wl2<2> wl2<1> wl2<0> sram_16_col
xi60 data_latched<25> data_read<25> prc_re2 sae2 sram_write2 vdd vss wl2<15> wl2<14> wl2<13> wl2<12> wl2<11> wl2<10> wl2<9> wl2<8> wl2<7> wl2<6> wl2<5> wl2<4> wl2<3> wl2<2> wl2<1> wl2<0> sram_16_col
xi59 data_latched<12> data_read<12> prc_re1 sae1 sram_write1 vdd vss wl1<15> wl1<14> wl1<13> wl1<12> wl1<11> wl1<10> wl1<9> wl1<8> wl1<7> wl1<6> wl1<5> wl1<4> wl1<3> wl1<2> wl1<1> wl1<0> sram_16_col
xi58 data_latched<21> data_read<21> prc_re1 sae1 sram_write1 vdd vss wl1<15> wl1<14> wl1<13> wl1<12> wl1<11> wl1<10> wl1<9> wl1<8> wl1<7> wl1<6> wl1<5> wl1<4> wl1<3> wl1<2> wl1<1> wl1<0> sram_16_col
xi57 data_latched<23> data_read<23> prc_re1 sae1 sram_write1 vdd vss wl1<15> wl1<14> wl1<13> wl1<12> wl1<11> wl1<10> wl1<9> wl1<8> wl1<7> wl1<6> wl1<5> wl1<4> wl1<3> wl1<2> wl1<1> wl1<0> sram_16_col
xi56 data_latched<22> data_read<22> prc_re1 sae1 sram_write1 vdd vss wl1<15> wl1<14> wl1<13> wl1<12> wl1<11> wl1<10> wl1<9> wl1<8> wl1<7> wl1<6> wl1<5> wl1<4> wl1<3> wl1<2> wl1<1> wl1<0> sram_16_col
xi55 data_latched<20> data_read<20> prc_re1 sae1 sram_write1 vdd vss wl1<15> wl1<14> wl1<13> wl1<12> wl1<11> wl1<10> wl1<9> wl1<8> wl1<7> wl1<6> wl1<5> wl1<4> wl1<3> wl1<2> wl1<1> wl1<0> sram_16_col
xi54 data_latched<16> data_read<16> prc_re1 sae1 sram_write1 vdd vss wl1<15> wl1<14> wl1<13> wl1<12> wl1<11> wl1<10> wl1<9> wl1<8> wl1<7> wl1<6> wl1<5> wl1<4> wl1<3> wl1<2> wl1<1> wl1<0> sram_16_col
xi53 data_latched<18> data_read<18> prc_re1 sae1 sram_write1 vdd vss wl1<15> wl1<14> wl1<13> wl1<12> wl1<11> wl1<10> wl1<9> wl1<8> wl1<7> wl1<6> wl1<5> wl1<4> wl1<3> wl1<2> wl1<1> wl1<0> sram_16_col
xi52 data_latched<19> data_read<19> prc_re1 sae1 sram_write1 vdd vss wl1<15> wl1<14> wl1<13> wl1<12> wl1<11> wl1<10> wl1<9> wl1<8> wl1<7> wl1<6> wl1<5> wl1<4> wl1<3> wl1<2> wl1<1> wl1<0> sram_16_col
xi51 data_latched<17> data_read<17> prc_re1 sae1 sram_write1 vdd vss wl1<15> wl1<14> wl1<13> wl1<12> wl1<11> wl1<10> wl1<9> wl1<8> wl1<7> wl1<6> wl1<5> wl1<4> wl1<3> wl1<2> wl1<1> wl1<0> sram_16_col
xi50 data_latched<14> data_read<14> prc_re1 sae1 sram_write1 vdd vss wl1<15> wl1<14> wl1<13> wl1<12> wl1<11> wl1<10> wl1<9> wl1<8> wl1<7> wl1<6> wl1<5> wl1<4> wl1<3> wl1<2> wl1<1> wl1<0> sram_16_col
xi49 data_latched<15> data_read<15> prc_re1 sae1 sram_write1 vdd vss wl1<15> wl1<14> wl1<13> wl1<12> wl1<11> wl1<10> wl1<9> wl1<8> wl1<7> wl1<6> wl1<5> wl1<4> wl1<3> wl1<2> wl1<1> wl1<0> sram_16_col
xi48 data_latched<13> data_read<13> prc_re1 sae1 sram_write1 vdd vss wl1<15> wl1<14> wl1<13> wl1<12> wl1<11> wl1<10> wl1<9> wl1<8> wl1<7> wl1<6> wl1<5> wl1<4> wl1<3> wl1<2> wl1<1> wl1<0> sram_16_col
xi11 data_latched<9> data_read<9> prc_re0 sae0 sram_write0 vdd vss wl0<15> wl0<14> wl0<13> wl0<12> wl0<11> wl0<10> wl0<9> wl0<8> wl0<7> wl0<6> wl0<5> wl0<4> wl0<3> wl0<2> wl0<1> wl0<0> sram_16_col
xi10 data_latched<11> data_read<11> prc_re0 sae0 sram_write0 vdd vss wl0<15> wl0<14> wl0<13> wl0<12> wl0<11> wl0<10> wl0<9> wl0<8> wl0<7> wl0<6> wl0<5> wl0<4> wl0<3> wl0<2> wl0<1> wl0<0> sram_16_col
xi9 data_latched<10> data_read<10> prc_re0 sae0 sram_write0 vdd vss wl0<15> wl0<14> wl0<13> wl0<12> wl0<11> wl0<10> wl0<9> wl0<8> wl0<7> wl0<6> wl0<5> wl0<4> wl0<3> wl0<2> wl0<1> wl0<0> sram_16_col
xi8 data_latched<8> data_read<8> prc_re0 sae0 sram_write0 vdd vss wl0<15> wl0<14> wl0<13> wl0<12> wl0<11> wl0<10> wl0<9> wl0<8> wl0<7> wl0<6> wl0<5> wl0<4> wl0<3> wl0<2> wl0<1> wl0<0> sram_16_col
xi7 data_latched<4> data_read<4> prc_re0 sae0 sram_write0 vdd vss wl0<15> wl0<14> wl0<13> wl0<12> wl0<11> wl0<10> wl0<9> wl0<8> wl0<7> wl0<6> wl0<5> wl0<4> wl0<3> wl0<2> wl0<1> wl0<0> sram_16_col
xi6 data_latched<6> data_read<6> prc_re0 sae0 sram_write0 vdd vss wl0<15> wl0<14> wl0<13> wl0<12> wl0<11> wl0<10> wl0<9> wl0<8> wl0<7> wl0<6> wl0<5> wl0<4> wl0<3> wl0<2> wl0<1> wl0<0> sram_16_col
xi5 data_latched<7> data_read<7> prc_re0 sae0 sram_write0 vdd vss wl0<15> wl0<14> wl0<13> wl0<12> wl0<11> wl0<10> wl0<9> wl0<8> wl0<7> wl0<6> wl0<5> wl0<4> wl0<3> wl0<2> wl0<1> wl0<0> sram_16_col
xi4 data_latched<5> data_read<5> prc_re0 sae0 sram_write0 vdd vss wl0<15> wl0<14> wl0<13> wl0<12> wl0<11> wl0<10> wl0<9> wl0<8> wl0<7> wl0<6> wl0<5> wl0<4> wl0<3> wl0<2> wl0<1> wl0<0> sram_16_col
xi3 data_latched<2> data_read<2> prc_re0 sae0 sram_write0 vdd vss wl0<15> wl0<14> wl0<13> wl0<12> wl0<11> wl0<10> wl0<9> wl0<8> wl0<7> wl0<6> wl0<5> wl0<4> wl0<3> wl0<2> wl0<1> wl0<0> sram_16_col
xi2 data_latched<3> data_read<3> prc_re0 sae0 sram_write0 vdd vss wl0<15> wl0<14> wl0<13> wl0<12> wl0<11> wl0<10> wl0<9> wl0<8> wl0<7> wl0<6> wl0<5> wl0<4> wl0<3> wl0<2> wl0<1> wl0<0> sram_16_col
xi1 data_latched<1> data_read<1> prc_re0 sae0 sram_write0 vdd vss wl0<15> wl0<14> wl0<13> wl0<12> wl0<11> wl0<10> wl0<9> wl0<8> wl0<7> wl0<6> wl0<5> wl0<4> wl0<3> wl0<2> wl0<1> wl0<0> sram_16_col
xi0 data_latched<0> data_read<0> prc_re0 sae0 sram_write0 vdd vss wl0<15> wl0<14> wl0<13> wl0<12> wl0<11> wl0<10> wl0<9> wl0<8> wl0<7> wl0<6> wl0<5> wl0<4> wl0<3> wl0<2> wl0<1> wl0<0> sram_16_col
xi125<11> data<47> net0264<0> vdd vss buffer_wl
xi125<10> data<46> net0264<1> vdd vss buffer_wl
xi125<9> data<45> net0264<2> vdd vss buffer_wl
xi125<8> data<44> net0264<3> vdd vss buffer_wl
xi125<7> data<43> net0264<4> vdd vss buffer_wl
xi125<6> data<42> net0264<5> vdd vss buffer_wl
xi125<5> data<41> net0264<6> vdd vss buffer_wl
xi125<4> data<40> net0264<7> vdd vss buffer_wl
xi125<3> data<39> net0264<8> vdd vss buffer_wl
xi125<2> data<38> net0264<9> vdd vss buffer_wl
xi125<1> data<37> net0264<10> vdd vss buffer_wl
xi125<0> data<36> net0264<11> vdd vss buffer_wl
xi126<11> data<35> net0265<0> vdd vss buffer_wl
xi126<10> data<34> net0265<1> vdd vss buffer_wl
xi126<9> data<33> net0265<2> vdd vss buffer_wl
xi126<8> data<32> net0265<3> vdd vss buffer_wl
xi126<7> data<31> net0265<4> vdd vss buffer_wl
xi126<6> data<30> net0265<5> vdd vss buffer_wl
xi126<5> data<29> net0265<6> vdd vss buffer_wl
xi126<4> data<28> net0265<7> vdd vss buffer_wl
xi126<3> data<27> net0265<8> vdd vss buffer_wl
xi126<2> data<26> net0265<9> vdd vss buffer_wl
xi126<1> data<25> net0265<10> vdd vss buffer_wl
xi126<0> data<24> net0265<11> vdd vss buffer_wl
xi127<11> data<23> net0262<0> vdd vss buffer_wl
xi127<10> data<22> net0262<1> vdd vss buffer_wl
xi127<9> data<21> net0262<2> vdd vss buffer_wl
xi127<8> data<20> net0262<3> vdd vss buffer_wl
xi127<7> data<19> net0262<4> vdd vss buffer_wl
xi127<6> data<18> net0262<5> vdd vss buffer_wl
xi127<5> data<17> net0262<6> vdd vss buffer_wl
xi127<4> data<16> net0262<7> vdd vss buffer_wl
xi127<3> data<15> net0262<8> vdd vss buffer_wl
xi127<2> data<14> net0262<9> vdd vss buffer_wl
xi127<1> data<13> net0262<10> vdd vss buffer_wl
xi127<0> data<12> net0262<11> vdd vss buffer_wl
xi124<11> data<11> net0263<0> vdd vss buffer_wl
xi124<10> data<10> net0263<1> vdd vss buffer_wl
xi124<9> data<9> net0263<2> vdd vss buffer_wl
xi124<8> data<8> net0263<3> vdd vss buffer_wl
xi124<7> data<7> net0263<4> vdd vss buffer_wl
xi124<6> data<6> net0263<5> vdd vss buffer_wl
xi124<5> data<5> net0263<6> vdd vss buffer_wl
xi124<4> data<4> net0263<7> vdd vss buffer_wl
xi124<3> data<3> net0263<8> vdd vss buffer_wl
xi124<2> data<2> net0263<9> vdd vss buffer_wl
xi124<1> data<1> net0263<10> vdd vss buffer_wl
xi124<0> data<0> net0263<11> vdd vss buffer_wl
xbf0<15> net0240<0> wl0<15> vdd vss buffer_wl
xbf0<14> net0240<1> wl0<14> vdd vss buffer_wl
xbf0<13> net0240<2> wl0<13> vdd vss buffer_wl
xbf0<12> net0240<3> wl0<12> vdd vss buffer_wl
xbf0<11> net0240<4> wl0<11> vdd vss buffer_wl
xbf0<10> net0240<5> wl0<10> vdd vss buffer_wl
xbf0<9> net0240<6> wl0<9> vdd vss buffer_wl
xbf0<8> net0240<7> wl0<8> vdd vss buffer_wl
xbf0<7> net0240<8> wl0<7> vdd vss buffer_wl
xbf0<6> net0240<9> wl0<6> vdd vss buffer_wl
xbf0<5> net0240<10> wl0<5> vdd vss buffer_wl
xbf0<4> net0240<11> wl0<4> vdd vss buffer_wl
xbf0<3> net0240<12> wl0<3> vdd vss buffer_wl
xbf0<2> net0240<13> wl0<2> vdd vss buffer_wl
xbf0<1> net0240<14> wl0<1> vdd vss buffer_wl
xbf0<0> net0240<15> wl0<0> vdd vss buffer_wl
xbf1<15> net0240<0> wl1<15> vdd vss buffer_wl
xbf1<14> net0240<1> wl1<14> vdd vss buffer_wl
xbf1<13> net0240<2> wl1<13> vdd vss buffer_wl
xbf1<12> net0240<3> wl1<12> vdd vss buffer_wl
xbf1<11> net0240<4> wl1<11> vdd vss buffer_wl
xbf1<10> net0240<5> wl1<10> vdd vss buffer_wl
xbf1<9> net0240<6> wl1<9> vdd vss buffer_wl
xbf1<8> net0240<7> wl1<8> vdd vss buffer_wl
xbf1<7> net0240<8> wl1<7> vdd vss buffer_wl
xbf1<6> net0240<9> wl1<6> vdd vss buffer_wl
xbf1<5> net0240<10> wl1<5> vdd vss buffer_wl
xbf1<4> net0240<11> wl1<4> vdd vss buffer_wl
xbf1<3> net0240<12> wl1<3> vdd vss buffer_wl
xbf1<2> net0240<13> wl1<2> vdd vss buffer_wl
xbf1<1> net0240<14> wl1<1> vdd vss buffer_wl
xbf1<0> net0240<15> wl1<0> vdd vss buffer_wl
xbf2<15> net0240<0> wl2<15> vdd vss buffer_wl
xbf2<14> net0240<1> wl2<14> vdd vss buffer_wl
xbf2<13> net0240<2> wl2<13> vdd vss buffer_wl
xbf2<12> net0240<3> wl2<12> vdd vss buffer_wl
xbf2<11> net0240<4> wl2<11> vdd vss buffer_wl
xbf2<10> net0240<5> wl2<10> vdd vss buffer_wl
xbf2<9> net0240<6> wl2<9> vdd vss buffer_wl
xbf2<8> net0240<7> wl2<8> vdd vss buffer_wl
xbf2<7> net0240<8> wl2<7> vdd vss buffer_wl
xbf2<6> net0240<9> wl2<6> vdd vss buffer_wl
xbf2<5> net0240<10> wl2<5> vdd vss buffer_wl
xbf2<4> net0240<11> wl2<4> vdd vss buffer_wl
xbf2<3> net0240<12> wl2<3> vdd vss buffer_wl
xbf2<2> net0240<13> wl2<2> vdd vss buffer_wl
xbf2<1> net0240<14> wl2<1> vdd vss buffer_wl
xbf2<0> net0240<15> wl2<0> vdd vss buffer_wl
xbf3<15> net0240<0> wl3<15> vdd vss buffer_wl
xbf3<14> net0240<1> wl3<14> vdd vss buffer_wl
xbf3<13> net0240<2> wl3<13> vdd vss buffer_wl
xbf3<12> net0240<3> wl3<12> vdd vss buffer_wl
xbf3<11> net0240<4> wl3<11> vdd vss buffer_wl
xbf3<10> net0240<5> wl3<10> vdd vss buffer_wl
xbf3<9> net0240<6> wl3<9> vdd vss buffer_wl
xbf3<8> net0240<7> wl3<8> vdd vss buffer_wl
xbf3<7> net0240<8> wl3<7> vdd vss buffer_wl
xbf3<6> net0240<9> wl3<6> vdd vss buffer_wl
xbf3<5> net0240<10> wl3<5> vdd vss buffer_wl
xbf3<4> net0240<11> wl3<4> vdd vss buffer_wl
xbf3<3> net0240<12> wl3<3> vdd vss buffer_wl
xbf3<2> net0240<13> wl3<2> vdd vss buffer_wl
xbf3<1> net0240<14> wl3<1> vdd vss buffer_wl
xbf3<0> net0240<15> wl3<0> vdd vss buffer_wl
xi120 latch_en latch_en3 vdd vss buffer_wl
xi119 latch_en latch_en2 vdd vss buffer_wl
xi118 latch_en latch_en1 vdd vss buffer_wl
xi117 latch_en latch_en0 vdd vss buffer_wl
xi105 net084 sram_write3 vdd vss buffer_wl
xi104 net084 sram_write2 vdd vss buffer_wl
xi103 net084 sram_write1 vdd vss buffer_wl
xi102 net084 sram_write0 vdd vss buffer_wl
xi101 sram_write net084 vdd vss buffer_wl
xi100 net027 net0238 vdd vss buffer_wl
xi99 net027 net0239 vdd vss buffer_wl
xi98 net027 net0250 vdd vss buffer_wl
xi97 net027 net0237 vdd vss buffer_wl
xi96 sae net027 vdd vss buffer_wl
xi95 net03 net0233 vdd vss buffer_wl
xi94 net03 net0234 vdd vss buffer_wl
xi93 net03 net0235 vdd vss buffer_wl
xi92 net03 net0236 vdd vss buffer_wl
xi91 prc_re net03 vdd vss buffer_wl
xi88 addr<3> addr<2> addr<1> addr<0> net0240<0> net0240<1> net0240<2> net0240<3> net0240<4> net0240<5> net0240<6> net0240<7> net0240<8> net0240<9> net0240<10> net0240<11> net0240<12> net0240<13> net0240<14> net0240<15> vdd vss small_signal_sensing decoder_4_16_en
xi116 prc wen_n latch_en vdd vss nor2_decoder
xi89 small_signal_sensing ren_n sae_raw vdd vss nor2_decoder
m1 wen_n sram_write vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m52 net0103 prc vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m13 prc_n prc vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m12 prc_re prc_n net0294 vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m11 net0294 sram_read vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m2 ren_n sram_read net0293 vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m0 net0293 prc vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m129 small_signal_sensing_raw net0123 vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m130 small_signal_sensing small_signal_sensing_raw vss vss NMOS_VTL L=50e-9 W=300e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m128 net0135 net0133 vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m126 net0133 net0131 vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m121 net0131 net0122 vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m116 net0122 sae_raw vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m112 net074 net0135 vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m73 net0123 prc_n_delay_n net0292 vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m71 prc_n_delay_n prc_n_delay vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m72 net0292 prc vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m135 net0107 net0105 vss vss NMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m134 net0105 net0103 vss vss NMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m67 prc_n_delay net0107 vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m109 sae net074 vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m3 wen_n sram_write vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m132 small_signal_sensing small_signal_sensing_raw vdd vdd PMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m131 small_signal_sensing_raw net0123 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m16 prc_re sram_read vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m15 prc_re prc_n vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m14 prc_n prc vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m10 ren_n sram_read vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m9 ren_n prc vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m127 net0133 net0131 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m125 net0135 net0133 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m115 net074 net0135 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m113 net0122 sae_raw vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m111 sae net074 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m136 net0107 net0105 vdd vdd PMOS_VTL L=50e-9 W=800e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m122 net0131 net0122 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m75 net0123 prc vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m74 net0123 prc_n_delay_n vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m70 prc_n_delay_n prc_n_delay vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m59 net0103 prc vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m133 net0105 net0103 vdd vdd PMOS_VTL L=50e-9 W=400e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m66 prc_n_delay net0107 vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
v0 vdd 0 DC=700e-3
v1 vss 0 DC=0
xi113 net0238 sae3 vdd vss buffer_wl_2x
xi112 net0239 sae2 vdd vss buffer_wl_2x
xi111 net0250 sae1 vdd vss buffer_wl_2x
xi110 net0237 sae0 vdd vss buffer_wl_2x
xi109 net0233 prc_re3 vdd vss buffer_wl_2x
xi108 net0234 prc_re2 vdd vss buffer_wl_2x
xi107 net0235 prc_re1 vdd vss buffer_wl_2x
xi106 net0236 prc_re0 vdd vss buffer_wl_2x
xlatch2<11> net0265<0> data_latched<35> latch_en2 vdd vss latch_data_in_destage
xlatch2<10> net0265<1> data_latched<34> latch_en2 vdd vss latch_data_in_destage
xlatch2<9> net0265<2> data_latched<33> latch_en2 vdd vss latch_data_in_destage
xlatch2<8> net0265<3> data_latched<32> latch_en2 vdd vss latch_data_in_destage
xlatch2<7> net0265<4> data_latched<31> latch_en2 vdd vss latch_data_in_destage
xlatch2<6> net0265<5> data_latched<30> latch_en2 vdd vss latch_data_in_destage
xlatch2<5> net0265<6> data_latched<29> latch_en2 vdd vss latch_data_in_destage
xlatch2<4> net0265<7> data_latched<28> latch_en2 vdd vss latch_data_in_destage
xlatch2<3> net0265<8> data_latched<27> latch_en2 vdd vss latch_data_in_destage
xlatch2<2> net0265<9> data_latched<26> latch_en2 vdd vss latch_data_in_destage
xlatch2<1> net0265<10> data_latched<25> latch_en2 vdd vss latch_data_in_destage
xlatch2<0> net0265<11> data_latched<24> latch_en2 vdd vss latch_data_in_destage
xlatch3<11> net0264<0> data_latched<47> latch_en3 vdd vss latch_data_in_destage
xlatch3<10> net0264<1> data_latched<46> latch_en3 vdd vss latch_data_in_destage
xlatch3<9> net0264<2> data_latched<45> latch_en3 vdd vss latch_data_in_destage
xlatch3<8> net0264<3> data_latched<44> latch_en3 vdd vss latch_data_in_destage
xlatch3<7> net0264<4> data_latched<43> latch_en3 vdd vss latch_data_in_destage
xlatch3<6> net0264<5> data_latched<42> latch_en3 vdd vss latch_data_in_destage
xlatch3<5> net0264<6> data_latched<41> latch_en3 vdd vss latch_data_in_destage
xlatch3<4> net0264<7> data_latched<40> latch_en3 vdd vss latch_data_in_destage
xlatch3<3> net0264<8> data_latched<39> latch_en3 vdd vss latch_data_in_destage
xlatch3<2> net0264<9> data_latched<38> latch_en3 vdd vss latch_data_in_destage
xlatch3<1> net0264<10> data_latched<37> latch_en3 vdd vss latch_data_in_destage
xlatch3<0> net0264<11> data_latched<36> latch_en3 vdd vss latch_data_in_destage
xlatch1<11> net0262<0> data_latched<23> latch_en1 vdd vss latch_data_in_destage
xlatch1<10> net0262<1> data_latched<22> latch_en1 vdd vss latch_data_in_destage
xlatch1<9> net0262<2> data_latched<21> latch_en1 vdd vss latch_data_in_destage
xlatch1<8> net0262<3> data_latched<20> latch_en1 vdd vss latch_data_in_destage
xlatch1<7> net0262<4> data_latched<19> latch_en1 vdd vss latch_data_in_destage
xlatch1<6> net0262<5> data_latched<18> latch_en1 vdd vss latch_data_in_destage
xlatch1<5> net0262<6> data_latched<17> latch_en1 vdd vss latch_data_in_destage
xlatch1<4> net0262<7> data_latched<16> latch_en1 vdd vss latch_data_in_destage
xlatch1<3> net0262<8> data_latched<15> latch_en1 vdd vss latch_data_in_destage
xlatch1<2> net0262<9> data_latched<14> latch_en1 vdd vss latch_data_in_destage
xlatch1<1> net0262<10> data_latched<13> latch_en1 vdd vss latch_data_in_destage
xlatch1<0> net0262<11> data_latched<12> latch_en1 vdd vss latch_data_in_destage
xlatch0<11> net0263<0> data_latched<11> latch_en0 vdd vss latch_data_in_destage
xlatch0<10> net0263<1> data_latched<10> latch_en0 vdd vss latch_data_in_destage
xlatch0<9> net0263<2> data_latched<9> latch_en0 vdd vss latch_data_in_destage
xlatch0<8> net0263<3> data_latched<8> latch_en0 vdd vss latch_data_in_destage
xlatch0<7> net0263<4> data_latched<7> latch_en0 vdd vss latch_data_in_destage
xlatch0<6> net0263<5> data_latched<6> latch_en0 vdd vss latch_data_in_destage
xlatch0<5> net0263<6> data_latched<5> latch_en0 vdd vss latch_data_in_destage
xlatch0<4> net0263<7> data_latched<4> latch_en0 vdd vss latch_data_in_destage
xlatch0<3> net0263<8> data_latched<3> latch_en0 vdd vss latch_data_in_destage
xlatch0<2> net0263<9> data_latched<2> latch_en0 vdd vss latch_data_in_destage
xlatch0<1> net0263<10> data_latched<1> latch_en0 vdd vss latch_data_in_destage
xlatch0<0> net0263<11> data_latched<0> latch_en0 vdd vss latch_data_in_destage


.ends sram_array_25
