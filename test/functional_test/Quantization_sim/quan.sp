** Generated for: hspiceD
** Generated on: Dec 19 20:12:44 2025
** Design library name: prj
** Design cell name: quantization
** Design view name: schematic


.TEMP 25.0
.OPTION
+    ARTIST=2
+    INGOLD=2
+    PARHIER=LOCAL
+    PSF=2

** Library name: prj
** Cell name: logshifter
** View name: schematic
.subckt logshifter vdd vss a<9> a<8> a<7> a<6> a<5> a<4> a<3> a<2> a<1> a<0> b<3> b<2> b<1> b<0> sh<2> sh<1> sh<0>
m117 b<3> sh<0> net31 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m114 a<8> sh_n<0> net31 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m108 a<8> sh<0> net30 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m106 net31 sh<1> net39 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m105 a<7> sh<0> net24 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m103 net24 sh_n<1> net39 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m102 a<6> sh_n<0> net24 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m99 a<7> sh_n<0> net30 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m97 net30 sh<1> net38 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m96 a<6> sh<0> net26 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m94 net24 sh<1> net37 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m93 a<5> sh<0> net29 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m91 net29 sh_n<1> net37 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m90 a<4> sh_n<0> net29 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m88 net26 sh_n<1> net38 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m87 a<5> sh_n<0> net26 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m85 net26 sh<1> net36 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m84 a<4> sh<0> net28 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m83 net39 sh<2> b<2> vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m82 net29 sh<1> net35 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m81 a<3> sh<0> net23 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m80 net35 sh_n<2> b<2> vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m79 net23 sh_n<1> net35 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m78 a<2> sh_n<0> net23 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m76 net28 sh_n<1> net36 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m75 a<3> sh_n<0> net28 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m74 net38 sh<2> b<1> vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m73 net28 sh<1> net34 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m72 a<2> sh<0> net25 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m68 net37 sh<2> b<0> vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m67 net23 sh<1> net33 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m66 a<1> sh<0> net27 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m65 net33 sh_n<2> b<0> vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m64 net27 sh_n<1> net33 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m63 a<0> sh_n<0> net27 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m71 net34 sh_n<2> b<1> vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m70 net25 sh_n<1> net34 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m69 a<1> sh_n<0> net25 vss NMOS_VTL L=50e-9 W=600e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m160<2> b<3> net083<0> vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m160<1> b<3> net083<1> vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m160<0> b<3> net083<2> vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m159<2> net083<0> a<9> vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m159<1> net083<1> a<9> vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m159<0> net083<2> a<9> vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
minv_nmos<2> sh_n<2> sh<2> vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
minv_nmos<1> sh_n<1> sh<1> vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
minv_nmos<0> sh_n<0> sh<0> vss vss NMOS_VTL L=50e-9 W=100e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m1<2> b<3> net083<0> vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m1<1> b<3> net083<1> vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m1<0> b<3> net083<2> vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m0<2> net083<0> a<9> vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m0<1> net083<1> a<9> vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m0<0> net083<2> a<9> vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
minv_pmos<2> sh_n<2> sh<2> vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
minv_pmos<1> sh_n<1> sh<1> vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
minv_pmos<0> sh_n<0> sh<0> vdd vdd PMOS_VTL L=50e-9 W=200e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
.ends logshifter
** End of subcircuit definition.

** Library name: prj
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
** Cell name: quantization
** View name: schematic
.subckt quantization vdd vss relu_en a<0> a<1> a<2> a<3> a<4> a<5> a<6> a<7> a<8> a<9> b<3> b<2> b<1> b<0> sh<2> sh<1> sh<0>
xi0 vdd vss buffered_in<9> buffered_in<8> buffered_in<7> buffered_in<6> buffered_in<5> buffered_in<4> buffered_in<3> buffered_in<2> buffered_in<1> buffered_in<0> shifter_out<3> shifter_out<2> shifter_out<1> shifter_out<0> sh<2> sh<1> sh<0> logshifter
xrelu<3> net14<0> vss relu_out<3> relu_en vdd vss mux
xrelu<2> net14<1> vss relu_out<2> relu_en vdd vss mux
xrelu<1> net14<2> vss relu_out<1> relu_en vdd vss mux
xrelu<0> net14<3> vss relu_out<0> relu_en vdd vss mux
xbf_mid<3> shifter_out<3> net14<0> vdd vss buffer_wl
xbf_mid<2> shifter_out<2> net14<1> vdd vss buffer_wl
xbf_mid<1> shifter_out<1> net14<2> vdd vss buffer_wl
xbf_mid<0> shifter_out<0> net14<3> vdd vss buffer_wl
xbf_in<9> a<9> buffered_in<9> vdd vss buffer_wl
xbf_in<8> a<8> buffered_in<8> vdd vss buffer_wl
xbf_in<7> a<7> buffered_in<7> vdd vss buffer_wl
xbf_in<6> a<6> buffered_in<6> vdd vss buffer_wl
xbf_in<5> a<5> buffered_in<5> vdd vss buffer_wl
xbf_in<4> a<4> buffered_in<4> vdd vss buffer_wl
xbf_in<3> a<3> buffered_in<3> vdd vss buffer_wl
xbf_in<2> a<2> buffered_in<2> vdd vss buffer_wl
xbf_in<1> a<1> buffered_in<1> vdd vss buffer_wl
xbf_in<0> a<0> buffered_in<0> vdd vss buffer_wl
xbf_out<3> relu_out<3> b<3> vdd vss buffer_wl
xbf_out<2> relu_out<2> b<2> vdd vss buffer_wl
xbf_out<1> relu_out<1> b<1> vdd vss buffer_wl
xbf_out<0> relu_out<0> b<0> vdd vss buffer_wl
.ends quantization
