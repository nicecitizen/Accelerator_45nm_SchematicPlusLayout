** Library name: mycell
** Cell name: inverter
** View name: schematic
.subckt inverter a z
m0 z a vdd! vdd! PMOS_VTL L=50e-9 W=180e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m1 z a 0 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
.ends inverter
** End of subcircuit definition.

** Library name: mycell
** Cell name: latch
** View name: schematic
.subckt latch clk clk_inv d q
xi2 q net11 inverter
xi1 net10 q inverter
xi0 d net4 inverter
m3 net11 clk_inv net10 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m0 net4 clk net10 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m2 net11 clk net10 vdd! PMOS_VTL L=50e-9 W=180e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m1 net4 clk_inv net10 vdd! PMOS_VTL L=50e-9 W=180e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
.ends latch
** End of subcircuit definition.

** Library name: mycell
** Cell name: register
** View name: schematic
.subckt register clk d q
xi2 clk net6 net8 q latch
xi0 net6 clk d net8 latch
xi1 clk net6 inverter
.ends register
** End of subcircuit definition.

** Library name: mycell
** Cell name: TG_mux2_1
** View name: schematic
.subckt TG_mux2_1 a0 a1 out sel
xi2 sel sel_inv inverter
m1 a1 sel_inv out vdd! PMOS_VTL L=50e-9 W=180e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m0 a0 sel out vdd! PMOS_VTL L=50e-9 W=180e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m3 a1 sel out 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m2 a0 sel_inv out 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
.ends TG_mux2_1
** End of subcircuit definition.

** Library name: mycell
** Cell name: register_sync_reset
** View name: schematic
.subckt register_sync_reset clk d q reset
xi0 d 0 net15 reset TG_mux2_1
xi1 clk net15 q register
.ends register_sync_reset
** End of subcircuit definition.

** Library name: mycell
** Cell name: NOR
** View name: schematic
.subckt NOR a b z
m4 z b 0 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m0 z a 0 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m2 z b net11 vdd! PMOS_VTL L=50e-9 W=360e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m1 net11 a vdd! vdd! PMOS_VTL L=50e-9 W=360e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
.ends NOR
** End of subcircuit definition.

** Library name: mycell
** Cell name: xor
** View name: schematic
.subckt xor a a_inv b b_inv f
m3 f a net17 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m2 net17 b_inv vdd! vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m1 net19 b vdd! vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m0 f a_inv net19 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m7 net16 b 0 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m6 f a net16 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m5 net15 a_inv 0 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m4 f b_inv net15 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
.ends xor
** End of subcircuit definition.

** Library name: mycell
** Cell name: half_adder
** View name: schematic
.subckt half_adder a b cout s
xi1 b net12 inverter size=1
xi0 a net11 inverter size=1
xi2 net11 net12 cout NOR
xi3 a net11 b net12 s xor
.ends half_adder
** End of subcircuit definition.

** Library name: mycell
** Cell name: INC_4bit
** View name: schematic
.subckt INC_4bit a<0> a<1> a<2> a<3> of z<0> z<1> z<2> z<3>
xi0 a<0> z<0> inverter size=1
xi3 a<3> net8 of z<3> half_adder
xi2 a<2> net7 net8 z<2> half_adder
xi1 a<1> a<0> net7 z<1> half_adder
.ends INC_4bit
** End of subcircuit definition.

** Library name: mycell
** Cell name: NOR3
** View name: schematic
.subckt NOR3 a b c f
m0 net013 a vdd! vdd! PMOS_VTL L=50e-9 W=180e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m1 net014 b net013 vdd! PMOS_VTL L=50e-9 W=180e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m2 f c net014 vdd! PMOS_VTL L=50e-9 W=180e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m3 f a 0 0 NMOS_VTL L=50e-9 W=270e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m5 f c 0 0 NMOS_VTL L=50e-9 W=270e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m4 f b 0 0 NMOS_VTL L=50e-9 W=270e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
.ends NOR3
** End of subcircuit definition.

** Library name: mycell
** Cell name: NAND
** View name: schematic
.subckt NAND a b z
m1 z b vdd! vdd! PMOS_VTL L=50e-9 W=180e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m0 z a vdd! vdd! PMOS_VTL L=50e-9 W=180e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m3 net6 b 0 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m2 z a net6 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
.ends NAND
** End of subcircuit definition.

** Library name: mycell
** Cell name: Comparator_4bit
** View name: schematic
.subckt Comparator_4bit a<0> a<1> a<2> a<3> b<0> b<1> b<2> b<3> out
xi3 a<3> a_inv<3> b<3> b_inv<3> net25 xor
xi2 a<2> a_inv<2> b<2> b_inv<2> net26 xor
xi1 a<1> a_inv<1> b<1> b_inv<1> net27 xor
xi0 a<0> a_inv<0> b<0> b_inv<0> net28 xor
xi4<0> a<0> a_inv<0> inverter size=1
xi4<1> a<1> a_inv<1> inverter size=1
xi4<2> a<2> a_inv<2> inverter size=1
xi4<3> a<3> a_inv<3> inverter size=1
xi5<0> b<0> b_inv<0> inverter size=1
xi5<1> b<1> b_inv<1> inverter size=1
xi5<2> b<2> b_inv<2> inverter size=1
xi5<3> b<3> b_inv<3> inverter size=1
xi7 net26 net25 net_08 NOR
xi6 net28 net27 net_09 NOR
xi8 net_09 net_08 net010 NAND
xi9 net010 out inverter_schematic
.ends Comparator_4bit
** End of subcircuit definition.

** Library name: mycell
** Cell name: ACCELERATOR_CTRL
** View name: schematic
.subckt ACCELERATOR_CTRL buffer_block_addr<0> buffer_block_addr<1> buffer_block_addr<2> buffer_block_addr<3> buffer_flip buffer_init clk layer layer1_weight_num<0> layer1_weight_num<1> layer1_weight_num<2> layer1_weight_num<3> reset sram_addr<0> sram_addr<1> sram_addr<2> sram_addr<3> sram_read sram_write start state<0> state<1> state<2> state<3> state<4> state<5> tot_weight_num<0> tot_weight_num<1> tot_weight_num<2> tot_weight_num<3>
xi0 clk reset state<5> register
xi57<0> clk net039<0> buffer_block_addr<0> blk_addr_reset register_sync_reset
xi57<1> clk net039<1> buffer_block_addr<1> blk_addr_reset register_sync_reset
xi57<2> clk net039<2> buffer_block_addr<2> blk_addr_reset register_sync_reset
xi57<3> clk net039<3> buffer_block_addr<3> blk_addr_reset register_sync_reset
xi3<0> clk net9<0> sram_addr<0> weight_addr_reset register_sync_reset
xi3<1> clk net9<1> sram_addr<1> weight_addr_reset register_sync_reset
xi3<2> clk net9<2> sram_addr<2> weight_addr_reset register_sync_reset
xi3<3> clk net9<3> sram_addr<3> weight_addr_reset register_sync_reset
xi1<0> clk next_state<0> state<0> reset register_sync_reset
xi1<1> clk next_state<1> state<1> reset register_sync_reset
xi1<2> clk next_state<2> state<2> reset register_sync_reset
xi1<3> clk next_state<3> state<3> reset register_sync_reset
xi1<4> clk next_state<4> state<4> reset register_sync_reset
xi58 buffer_block_addr<0> buffer_block_addr<1> buffer_block_addr<2> buffer_block_addr<3> net016 net039<0> net039<1> net039<2> net039<3> INC_4bit
xi2 sram_addr<0> sram_addr<1> sram_addr<2> sram_addr<3> net13 net9<0> net9<1> net9<2> net9<3> INC_4bit
xi41 net09 net019 net08 net018 NOR3
xi5 state<0> state<1> state<4> weight_addr_reset NOR3
xi9 sram_addr<0> sram_addr<1> sram_addr<2> sram_addr<3> tot_weight_num<0> tot_weight_num<1> tot_weight_num<2> tot_weight_num<3> weight_addr_exceed Comparator_4bit
xi8 sram_addr<0> sram_addr<1> sram_addr<2> sram_addr<3> layer1_weight_num<0> layer1_weight_num<1> layer1_weight_num<2> layer1_weight_num<3> layer1_addr_exceed Comparator_4bit
xi55 layer1_addr_exceed weight_addr_exceed net03 NOR
xi54 net03 net012 buffer_flip NOR
xi45 net015 state<5> net014 NOR
xi30 net026 state<2> net025 NOR
xi20 net011 net010 net029 NOR
xi56 net03 sram_read blk_addr_reset NAND
xi43 weight_addr_exceed_inv state<4> net017 NAND
xi39 weight_addr_exceed state<0> net020 NAND
xi37 weight_addr_exceed state<4> net021 NAND
xi35 net023 state<3> net022 NAND
xi32 state<3> start net024 NAND
xi28 net028 state<1> net027 NAND
xi24 state<1> layer1_addr_exceed net030 NAND
xi21 state<0> weight_addr_exceed_inv net031 NAND
xi53 sram_read net012 inverter size=1
xi52 net052 sram_read inverter size=1
xi48 net013 buffer_init inverter size=1
xi47 state<2> net013 inverter size=1
xi46 net014 next_state<4> inverter size=1
xi44 net017 net015 inverter size=1
xi42 net018 next_state<3> inverter size=1
xi40 net020 net08 inverter size=1
xi38 net021 net019 inverter size=1
xi36 net022 net09 inverter size=1
xi34 start net023 inverter size=1
xi33 net024 next_state<2> inverter size=1
xi31 net025 next_state<1> inverter size=1
xi29 net027 net026 inverter size=1
xi27 layer1_addr_exceed net028 inverter size=1
xi26 net029 next_state<0> inverter size=1
xi25 net030 net010 inverter size=1
xi23 net031 net011 inverter size=1
xi22 weight_addr_exceed weight_addr_exceed_inv inverter size=1
xi19 net032 layer inverter size=1
xi18 state<0> net032 inverter size=1
xi17 net04 sram_write inverter size=1
xi14 state<4> net04 inverter size=1
xi51 state<0> state<1> net052 NOR
.ends ACCELERATOR_CTRL
** End of subcircuit definition.

** Library name: mycell
** Cell name: relu
** View name: schematic
.subckt relu a<3> a<2> a<1> a<0> b<3> b<2> b<1> b<0> en
xi0 a<3> en net9 NAND
xi1 net9 net8 inverter size=1
xi2<0> a<3> 0 b<3> net8 TG_mux2_1
xi2<1> a<2> 0 b<2> net8 TG_mux2_1
xi2<2> a<1> 0 b<1> net8 TG_mux2_1
xi2<3> a<0> 0 b<0> net8 TG_mux2_1
.ends relu
** End of subcircuit definition.

** Library name: mycell_backup
** Cell name: inverter
** View name: schematic
.subckt inverter_schematic a z
m0 z a vdd! vdd! PMOS_VTL L=50e-9 W=180e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m1 z a 0 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
.ends inverter_schematic
** End of subcircuit definition.

** Library name: mycell_backup
** Cell name: shift
** View name: schematic
.subckt shift a<9> a<8> a<7> a<6> a<5> a<4> a<3> a<2> a<1> a<0> b<9> b<8> b<7> b<6> b<5> b<4> b<3> b<2> b<1> b<0> sh<2> sh<1> sh<0>
m113 b<0> sh<2> net0154 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m112 b<0> sh_inv<2> net0150 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m111 net0150 sh_inv<1> net0100 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m110 net0150 sh<1> net0102 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m109 net0100 sh_inv<0> a<0> 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m108 net0100 sh<0> a<1> 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m107 net0101 sh<0> a<2> 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m106 net0101 sh_inv<0> a<1> 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m105 net0151 sh<1> net0103 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m104 net0151 sh_inv<1> net0101 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m103 b<1> sh_inv<2> net0151 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m102 b<1> sh<2> net0155 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m89 b<2> sh<2> net0156 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m88 b<2> sh_inv<2> net0152 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m87 net0152 sh_inv<1> net0102 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m86 net0152 sh<1> net0104 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m85 net0102 sh_inv<0> a<2> 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m84 net0102 sh<0> a<3> 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m83 net0103 sh<0> a<4> 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m82 net0103 sh_inv<0> a<3> 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m81 net0153 sh<1> net0105 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m80 net0153 sh_inv<1> net0103 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m79 b<3> sh_inv<2> net0153 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m78 b<3> sh<2> net0157 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m65 b<4> sh<2> net0158 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m64 b<4> sh_inv<2> net0154 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m63 net0154 sh_inv<1> net0104 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m62 net0154 sh<1> net0106 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m61 net0104 sh_inv<0> a<4> 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m60 net0104 sh<0> a<5> 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m59 net0105 sh<0> a<6> 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m58 net0105 sh_inv<0> a<5> 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m57 net0155 sh<1> net0107 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m56 net0155 sh_inv<1> net0105 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m55 b<5> sh_inv<2> net0155 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m54 b<5> sh<2> net14 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m41 b<6> sh<2> net14 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m40 b<6> sh_inv<2> net0156 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m39 net0156 sh_inv<1> net0106 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m38 net0156 sh<1> net0108 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m37 net0106 sh_inv<0> a<6> 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m36 net0106 sh<0> a<7> 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m35 net0107 sh<0> a<8> 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m34 net0107 sh_inv<0> a<7> 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m33 net0157 sh<1> net9 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m32 net0157 sh_inv<1> net0107 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m31 b<7> sh_inv<2> net0157 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m30 b<7> sh<2> net14 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m17 b<8> sh<2> net14 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m16 b<8> sh_inv<2> net0158 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m15 net0158 sh_inv<1> net0108 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m14 net0158 sh<1> net9 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m13 net0108 sh_inv<0> a<8> 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m12 net0108 sh<0> a<9> 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m5 b<9> sh<2> net14 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m4 b<9> sh_inv<2> net14 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m3 net14 sh_inv<1> net9 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m2 net14 sh<1> net9 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m1 net9 sh_inv<0> a<9> 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m0 net9 sh<0> a<9> 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m119 b<0> sh<2> net0150 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m118 b<0> sh_inv<2> net0154 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m117 net0150 sh<1> net0100 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m116 net0150 sh_inv<1> net0102 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m115 net0100 sh<0> a<0> vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m114 net0100 sh_inv<0> a<1> vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m101 net0101 sh_inv<0> a<2> vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m100 net0101 sh<0> a<1> vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m99 net0151 sh_inv<1> net0103 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m98 net0151 sh<1> net0101 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m97 b<1> sh_inv<2> net0155 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m96 b<1> sh<2> net0151 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m95 b<2> sh<2> net0152 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m94 b<2> sh_inv<2> net0156 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m93 net0152 sh<1> net0102 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m92 net0152 sh_inv<1> net0104 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m91 net0102 sh<0> a<2> vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m90 net0102 sh_inv<0> a<3> vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m77 net0103 sh_inv<0> a<4> vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m76 net0103 sh<0> a<3> vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m75 net0153 sh_inv<1> net0105 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m74 net0153 sh<1> net0103 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m73 b<3> sh_inv<2> net0157 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m72 b<3> sh<2> net0153 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m71 b<4> sh<2> net0154 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m70 b<4> sh_inv<2> net0158 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m69 net0154 sh<1> net0104 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m68 net0154 sh_inv<1> net0106 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m67 net0104 sh<0> a<4> vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m66 net0104 sh_inv<0> a<5> vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m53 net0105 sh_inv<0> a<6> vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m52 net0105 sh<0> a<5> vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m51 net0155 sh_inv<1> net0107 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m50 net0155 sh<1> net0105 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m49 b<5> sh_inv<2> net14 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m48 b<5> sh<2> net0155 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m47 b<6> sh<2> net0156 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m46 b<6> sh_inv<2> net14 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m45 net0156 sh<1> net0106 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m44 net0156 sh_inv<1> net0108 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m43 net0106 sh<0> a<6> vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m42 net0106 sh_inv<0> a<7> vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m29 net0107 sh_inv<0> a<8> vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m28 net0107 sh<0> a<7> vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m27 net0157 sh_inv<1> net9 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m26 net0157 sh<1> net0107 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m25 b<7> sh_inv<2> net14 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m24 b<7> sh<2> net0157 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m23 b<8> sh<2> net0158 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m22 b<8> sh_inv<2> net14 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m21 net0158 sh<1> net0108 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m20 net0158 sh_inv<1> net9 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m19 net0108 sh<0> a<8> vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m18 net0108 sh_inv<0> a<9> vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m11 b<9> sh<2> net14 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m10 b<9> sh_inv<2> net14 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m9 net14 sh<1> net9 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m8 net14 sh_inv<1> net9 vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m7 net9 sh<0> a<9> vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m6 net9 sh_inv<0> a<9> vdd! PMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
xi0<2> sh<2> sh_inv<2> inverter_schematic
xi0<1> sh<1> sh_inv<1> inverter_schematic
xi0<0> sh<0> sh_inv<0> inverter_schematic
.ends shift
** End of subcircuit definition.

** Library name: mycell_backup
** Cell name: quantization
** View name: schematic
.subckt quantization a<9> a<8> a<7> a<6> a<5> a<4> a<3> a<2> a<1> a<0> b<3> b<2> b<1> b<0> relu_en sh<2> sh<1> sh<0>
xi0 shift_out<3> shift_out<2> shift_out<1> shift_out<0> b<3> b<2> b<1> b<0> relu_en relu
xi2 a<9> a<8> a<7> a<6> a<5> a<4> a<3> a<2> a<1> a<0> shift_out<9> shift_out<8> shift_out<7> shift_out<6> shift_out<5> shift_out<4> shift_out<3> shift_out<2> shift_out<1> shift_out<0> sh<2> sh<1> sh<0> shift
.ends quantization
** End of subcircuit definition.

** Library name: mycell
** Cell name: REG_4bit
** View name: schematic
.subckt REG_4bit clk d<0> d<1> d<2> d<3> en q<0> q<1> q<2> q<3>
xi3 q<3> d<3> out<3> en TG_mux2_1
xi2 q<2> d<2> out<2> en TG_mux2_1
xi1 q<1> d<1> out<1> en TG_mux2_1
xi0 q<0> d<0> out<0> en TG_mux2_1
xi7 clk out<3> q<3> register
xi6 clk out<2> q<2> register
xi5 clk out<1> q<1> register
xi4 clk out<0> q<0> register
.ends REG_4bit
** End of subcircuit definition.

** Library name: mycell_backup
** Cell name: latch
** View name: schematic
.subckt latch_schematic clk clk_inv d q
m3 net11 clk_inv net10 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m0 net4 clk net10 0 NMOS_VTL L=50e-9 W=90e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m2 net11 clk net10 vdd! PMOS_VTL L=50e-9 W=180e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
m1 net4 clk_inv net10 vdd! PMOS_VTL L=50e-9 W=180e-9 AD=9.45e-15 AS=9.45e-15 PD=300e-9 PS=300e-9 M=1
xi2 q net11 inverter_schematic
xi1 net10 q inverter_schematic
xi0 d net4 inverter_schematic
.ends latch_schematic
** End of subcircuit definition.

** Library name: mycell_backup
** Cell name: register
** View name: schematic
.subckt register_schematic clk d q
xi2 clk net6 net8 q latch_schematic
xi0 net6 clk d net8 latch_schematic
xi1 clk net6 inverter_schematic
.ends register_schematic
** End of subcircuit definition.

** Library name: mycell_backup
** Cell name: REG_4bit
** View name: schematic
.subckt REG_4bit_schematic clk d<0> d<1> d<2> d<3> en q<0> q<1> q<2> q<3>
xi3 q<3> d<3> out<3> en TG_mux2_1
xi2 q<2> d<2> out<2> en TG_mux2_1
xi1 q<1> d<1> out<1> en TG_mux2_1
xi0 q<0> d<0> out<0> en TG_mux2_1
xi7 clk out<3> q<3> register_schematic
xi6 clk out<2> q<2> register_schematic
xi5 clk out<1> q<1> register_schematic
xi4 clk out<0> q<0> register_schematic
.ends REG_4bit_schematic
** End of subcircuit definition.

** Library name: mycell_backup
** Cell name: Decoder_4bit
** View name: schematic
.subckt Decoder_4bit in<0> in<1> in<2> in<3> out<0> out<1> out<2> out<3> out<4> out<5> out<6> out<7> out<8> out<9> out<10> out<11> out<12> out<13> out<14> out<15>
xi58 c1 d1 net_039 NAND
xi57 a1 b1 net_040 NAND
xi56 a0 b1 net_042 NAND
xi55 c1 d1 net_041 NAND
xi52 c1 d1 net_035 NAND
xi51 a1 b0 net_036 NAND
xi49 c1 d1 net_037 NAND
xi48 a0 b0 net_038 NAND
xi47 a0 b0 net_030 NAND
xi46 c0 d1 net_029 NAND
xi44 a1 b0 net_028 NAND
xi43 c0 d1 net_027 NAND
xi40 c0 d1 net_033 NAND
xi39 a0 b1 net_034 NAND
xi38 a1 b1 net_032 NAND
xi37 c0 d1 net_031 NAND
xi34 c1 d0 net_023 NAND
xi33 a1 b1 net_024 NAND
xi32 a0 b1 net_026 NAND
xi31 c1 d0 net_025 NAND
xi28 c1 d0 net_019 NAND
xi27 a1 b0 net_020 NAND
xi25 c1 d0 net_021 NAND
xi24 a0 b0 net_022 NAND
xi22 c0 d0 net_015 NAND
xi21 a1 b1 net_016 NAND
xi20 a0 b1 net_018 NAND
xi19 c0 d0 net_017 NAND
xi16 c0 d0 net_011 NAND
xi15 a1 b0 net_012 NAND
xi13 c0 d0 net_013 NAND
xi12 a0 b0 net_014 NAND
xi59 net_040 net_039 out<15> NOR
xi54 net_042 net_041 out<14> NOR
xi53 net_036 net_035 out<13> NOR
xi50 net_038 net_037 out<12> NOR
xi45 net_030 net_029 out<8> NOR
xi42 net_028 net_027 out<9> NOR
xi41 net_034 net_033 out<10> NOR
xi36 net_032 net_031 out<11> NOR
xi35 net_024 net_023 out<7> NOR
xi30 net_026 net_025 out<6> NOR
xi29 net_020 net_019 out<5> NOR
xi26 net_022 net_021 out<4> NOR
xi23 net_016 net_015 out<3> NOR
xi18 net_018 net_017 out<2> NOR
xi17 net_012 net_011 out<1> NOR
xi14 net_014 net_013 out<0> NOR
xi11 d1 d0 inverter_schematic size=4
xi10 net3 d1 inverter_schematic size=4
xi9 in<3> net3 inverter_schematic size=1
xi8 in<2> net4 inverter_schematic size=1
xi7 net4 c1 inverter_schematic size=4
xi6 c1 c0 inverter_schematic size=4
xi5 b1 b0 inverter_schematic size=4
xi4 net13 b1 inverter_schematic size=4
xi3 in<1> net13 inverter_schematic size=1
xi2 a1 a0 inverter_schematic size=4
xi1 net16 a1 inverter_schematic size=4
xi0 in<0> net16 inverter_schematic size=1
.ends Decoder_4bit
** End of subcircuit definition.

** Library name: mycell_backup
** Cell name: register_sync_reset
** View name: schematic
.subckt register_sync_reset_schematic clk d q reset
xi1 clk net15 q register_schematic
xi0 d 0 net15 reset TG_mux2_1
.ends register_sync_reset_schematic
** End of subcircuit definition.

** Library name: mycell_backup
** Cell name: Buffer_4bit_16
** View name: schematic
.subckt Buffer_4bit_16 clk data<0> data<1> data<2> data<3> flip init init_data<0> init_data<1> init_data<2> init_data<3> init_data<4> init_data<5> init_data<6> init_data<7> init_data<8> init_data<9> init_data<10> init_data<11> init_data<12> init_data<13> init_data<14> init_data<15> init_data<16> init_data<17> init_data<18> init_data<19> init_data<20> init_data<21> init_data<22> init_data<23> init_data<24> init_data<25> init_data<26> init_data<27> init_data<28> init_data<29> init_data<30> init_data<31> init_data<32> init_data<33> init_data<34> init_data<35> init_data<36> init_data<37> init_data<38> init_data<39> init_data<40> init_data<41> init_data<42> init_data<43> init_data<44> init_data<45> init_data<46> init_data<47> init_data<48> init_data<49> init_data<50> init_data<51> init_data<52> init_data<53> init_data<54> init_data<55> init_data<56> init_data<57> init_data<58> init_data<59> init_data<60> init_data<61> init_data<62> init_data<63> out<0> out<1> out<2> out<3> out<4> out<5> out<6> out<7> out<8>
+out<9> out<10> out<11> out<12> out<13> out<14> out<15> out<16> out<17> out<18> out<19> out<20> out<21> out<22> out<23> out<24> out<25> out<26> out<27> out<28> out<29> out<30> out<31> out<32> out<33> out<34> out<35> out<36> out<37> out<38> out<39> out<40> out<41> out<42> out<43> out<44> out<45> out<46> out<47> out<48> out<49> out<50> out<51> out<52> out<53> out<54> out<55> out<56> out<57> out<58> out<59> out<60> out<61> out<62> out<63> write_block<0> write_block<1> write_block<2> write_block<3>
xi25<0> net034<0> net039<0> inverter size=1
xi25<1> net034<1> net039<1> inverter size=1
xi25<2> net034<2> net039<2> inverter size=1
xi25<3> net034<3> net039<3> inverter size=1
xi25<4> net034<4> net039<4> inverter size=1
xi25<5> net034<5> net039<5> inverter size=1
xi25<6> net034<6> net039<6> inverter size=1
xi25<7> net034<7> net039<7> inverter size=1
xi25<8> net034<8> net039<8> inverter size=1
xi25<9> net034<9> net039<9> inverter size=1
xi25<10> net034<10> net039<10> inverter size=1
xi25<11> net034<11> net039<11> inverter size=1
xi25<12> net034<12> net039<12> inverter size=1
xi25<13> net034<13> net039<13> inverter size=1
xi25<14> net034<14> net039<14> inverter size=1
xi25<15> net034<15> net039<15> inverter size=1
xi94 clk net078<0> net078<1> net078<2> net078<3> en0<15> net0109<0> net0109<1> net0109<2> net0109<3> REG_4bit
xi92 clk data_buf<0> data_buf<1> data_buf<2> data_buf<3> en1<15> net0108<0> net0108<1> net0108<2> net0108<3> REG_4bit
xi89 clk data_buf<0> data_buf<1> data_buf<2> data_buf<3> en1<14> net0110<0> net0110<1> net0110<2> net0110<3> REG_4bit
xi87 clk net079<0> net079<1> net079<2> net079<3> en0<14> net0111<0> net0111<1> net0111<2> net0111<3> REG_4bit
xi86 clk net080<0> net080<1> net080<2> net080<3> en0<13> net0113<0> net0113<1> net0113<2> net0113<3> REG_4bit
xi84 clk data_buf<0> data_buf<1> data_buf<2> data_buf<3> en1<13> net0112<0> net0112<1> net0112<2> net0112<3> REG_4bit
xi81 clk data_buf<0> data_buf<1> data_buf<2> data_buf<3> en1<12> net0114<0> net0114<1> net0114<2> net0114<3> REG_4bit
xi68 clk data_buf<0> data_buf<1> data_buf<2> data_buf<3> en1<9> net0120<0> net0120<1> net0120<2> net0120<3> REG_4bit
xi65 clk data_buf<0> data_buf<1> data_buf<2> data_buf<3> en1<8> net0122<0> net0122<1> net0122<2> net0122<3> REG_4bit
xi63 clk net084<0> net084<1> net084<2> net084<3> en0<8> net0123<0> net0123<1> net0123<2> net0123<3> REG_4bit
xi62 clk net087<0> net087<1> net087<2> net087<3> en0<7> net0125<0> net0125<1> net0125<2> net0125<3> REG_4bit
xi60 clk data_buf<0> data_buf<1> data_buf<2> data_buf<3> en1<7> net0124<0> net0124<1> net0124<2> net0124<3> REG_4bit
xi57 clk data_buf<0> data_buf<1> data_buf<2> data_buf<3> en1<6> net099<0> net099<1> net099<2> net099<3> REG_4bit
xi55 clk net090<0> net090<1> net090<2> net090<3> en0<6> net0100<0> net0100<1> net0100<2> net0100<3> REG_4bit
xi54 clk net085<0> net085<1> net085<2> net085<3> en0<5> net0102<0> net0102<1> net0102<2> net0102<3> REG_4bit
xi52 clk data_buf<0> data_buf<1> data_buf<2> data_buf<3> en1<5> net0101<0> net0101<1> net0101<2> net0101<3> REG_4bit
xi79 clk net081<0> net081<1> net081<2> net081<3> en0<12> net0115<0> net0115<1> net0115<2> net0115<3> REG_4bit
xi78 clk net082<0> net082<1> net082<2> net082<3> en0<11> net0117<0> net0117<1> net0117<2> net0117<3> REG_4bit
xi76 clk data_buf<0> data_buf<1> data_buf<2> data_buf<3> en1<11> net0116<0> net0116<1> net0116<2> net0116<3> REG_4bit
xi73 clk data_buf<0> data_buf<1> data_buf<2> data_buf<3> en1<10> net0118<0> net0118<1> net0118<2> net0118<3> REG_4bit
xi71 clk net083<0> net083<1> net083<2> net083<3> en0<10> net0119<0> net0119<1> net0119<2> net0119<3> REG_4bit
xi70 clk net086<0> net086<1> net086<2> net086<3> en0<9> net0121<0> net0121<1> net0121<2> net0121<3> REG_4bit
xi69<0> net0121<0> net0120<0> out<36> write0 TG_mux2_1
xi69<1> net0121<1> net0120<1> out<37> write0 TG_mux2_1
xi69<2> net0121<2> net0120<2> out<38> write0 TG_mux2_1
xi69<3> net0121<3> net0120<3> out<39> write0 TG_mux2_1
xi93<0> net0109<0> net0108<0> out<60> write0 TG_mux2_1
xi93<1> net0109<1> net0108<1> out<61> write0 TG_mux2_1
xi93<2> net0109<2> net0108<2> out<62> write0 TG_mux2_1
xi93<3> net0109<3> net0108<3> out<63> write0 TG_mux2_1
xi91<0> data_buf<0> init_data<60> net078<0> init TG_mux2_1
xi91<1> data_buf<1> init_data<61> net078<1> init TG_mux2_1
xi91<2> data_buf<2> init_data<62> net078<2> init TG_mux2_1
xi91<3> data_buf<3> init_data<63> net078<3> init TG_mux2_1
xi90<0> data_buf<0> init_data<56> net079<0> init TG_mux2_1
xi90<1> data_buf<1> init_data<57> net079<1> init TG_mux2_1
xi90<2> data_buf<2> init_data<58> net079<2> init TG_mux2_1
xi90<3> data_buf<3> init_data<59> net079<3> init TG_mux2_1
xi88<0> net0111<0> net0110<0> out<56> write0 TG_mux2_1
xi88<1> net0111<1> net0110<1> out<57> write0 TG_mux2_1
xi88<2> net0111<2> net0110<2> out<58> write0 TG_mux2_1
xi88<3> net0111<3> net0110<3> out<59> write0 TG_mux2_1
xi85<0> net0113<0> net0112<0> out<52> write0 TG_mux2_1
xi85<1> net0113<1> net0112<1> out<53> write0 TG_mux2_1
xi85<2> net0113<2> net0112<2> out<54> write0 TG_mux2_1
xi85<3> net0113<3> net0112<3> out<55> write0 TG_mux2_1
xi83<0> data_buf<0> init_data<52> net080<0> init TG_mux2_1
xi83<1> data_buf<1> init_data<53> net080<1> init TG_mux2_1
xi83<2> data_buf<2> init_data<54> net080<2> init TG_mux2_1
xi83<3> data_buf<3> init_data<55> net080<3> init TG_mux2_1
xi82<0> data_buf<0> init_data<48> net081<0> init TG_mux2_1
xi82<1> data_buf<1> init_data<49> net081<1> init TG_mux2_1
xi82<2> data_buf<2> init_data<50> net081<2> init TG_mux2_1
xi82<3> data_buf<3> init_data<51> net081<3> init TG_mux2_1
xi67<0> data_buf<0> init_data<36> net086<0> init TG_mux2_1
xi67<1> data_buf<1> init_data<37> net086<1> init TG_mux2_1
xi67<2> data_buf<2> init_data<38> net086<2> init TG_mux2_1
xi67<3> data_buf<3> init_data<39> net086<3> init TG_mux2_1
xi66<0> data_buf<0> init_data<32> net084<0> init TG_mux2_1
xi66<1> data_buf<1> init_data<33> net084<1> init TG_mux2_1
xi66<2> data_buf<2> init_data<34> net084<2> init TG_mux2_1
xi66<3> data_buf<3> init_data<35> net084<3> init TG_mux2_1
xi64<0> net0123<0> net0122<0> out<32> write0 TG_mux2_1
xi64<1> net0123<1> net0122<1> out<33> write0 TG_mux2_1
xi64<2> net0123<2> net0122<2> out<34> write0 TG_mux2_1
xi64<3> net0123<3> net0122<3> out<35> write0 TG_mux2_1
xi61<0> net0125<0> net0124<0> out<28> write0 TG_mux2_1
xi61<1> net0125<1> net0124<1> out<29> write0 TG_mux2_1
xi61<2> net0125<2> net0124<2> out<30> write0 TG_mux2_1
xi61<3> net0125<3> net0124<3> out<31> write0 TG_mux2_1
xi59<0> data_buf<0> init_data<28> net087<0> init TG_mux2_1
xi59<1> data_buf<1> init_data<29> net087<1> init TG_mux2_1
xi59<2> data_buf<2> init_data<30> net087<2> init TG_mux2_1
xi59<3> data_buf<3> init_data<31> net087<3> init TG_mux2_1
xi58<0> data_buf<0> init_data<24> net090<0> init TG_mux2_1
xi58<1> data_buf<1> init_data<25> net090<1> init TG_mux2_1
xi58<2> data_buf<2> init_data<26> net090<2> init TG_mux2_1
xi58<3> data_buf<3> init_data<27> net090<3> init TG_mux2_1
xi56<0> net0100<0> net099<0> out<24> write0 TG_mux2_1
xi56<1> net0100<1> net099<1> out<25> write0 TG_mux2_1
xi56<2> net0100<2> net099<2> out<26> write0 TG_mux2_1
xi56<3> net0100<3> net099<3> out<27> write0 TG_mux2_1
xi53<0> net0102<0> net0101<0> out<20> write0 TG_mux2_1
xi53<1> net0102<1> net0101<1> out<21> write0 TG_mux2_1
xi53<2> net0102<2> net0101<2> out<22> write0 TG_mux2_1
xi53<3> net0102<3> net0101<3> out<23> write0 TG_mux2_1
xi51<0> data_buf<0> init_data<20> net085<0> init TG_mux2_1
xi51<1> data_buf<1> init_data<21> net085<1> init TG_mux2_1
xi51<2> data_buf<2> init_data<22> net085<2> init TG_mux2_1
xi51<3> data_buf<3> init_data<23> net085<3> init TG_mux2_1
xi80<0> net0115<0> net0114<0> out<48> write0 TG_mux2_1
xi80<1> net0115<1> net0114<1> out<49> write0 TG_mux2_1
xi80<2> net0115<2> net0114<2> out<50> write0 TG_mux2_1
xi80<3> net0115<3> net0114<3> out<51> write0 TG_mux2_1
xi77<0> net0117<0> net0116<0> out<44> write0 TG_mux2_1
xi77<1> net0117<1> net0116<1> out<45> write0 TG_mux2_1
xi77<2> net0117<2> net0116<2> out<46> write0 TG_mux2_1
xi77<3> net0117<3> net0116<3> out<47> write0 TG_mux2_1
xi75<0> data_buf<0> init_data<44> net082<0> init TG_mux2_1
xi75<1> data_buf<1> init_data<45> net082<1> init TG_mux2_1
xi75<2> data_buf<2> init_data<46> net082<2> init TG_mux2_1
xi75<3> data_buf<3> init_data<47> net082<3> init TG_mux2_1
xi74<0> data_buf<0> init_data<40> net083<0> init TG_mux2_1
xi74<1> data_buf<1> init_data<41> net083<1> init TG_mux2_1
xi74<2> data_buf<2> init_data<42> net083<2> init TG_mux2_1
xi74<3> data_buf<3> init_data<43> net083<3> init TG_mux2_1
xi72<0> net0119<0> net0118<0> out<40> write0 TG_mux2_1
xi72<1> net0119<1> net0118<1> out<41> write0 TG_mux2_1
xi72<2> net0119<2> net0118<2> out<42> write0 TG_mux2_1
xi72<3> net0119<3> net0118<3> out<43> write0 TG_mux2_1
xi32 clk net088<0> net088<1> net088<2> net088<3> en0<0> net052<0> net052<1> net052<2> net052<3> REG_4bit
xi50 clk net091<0> net091<1> net091<2> net091<3> en0<4> net0104<0> net0104<1> net0104<2> net0104<3> REG_4bit
xi48 clk data_buf<0> data_buf<1> data_buf<2> data_buf<3> en1<4> net0103<0> net0103<1> net0103<2> net0103<3> REG_4bit
xi46 clk net077<0> net077<1> net077<2> net077<3> en0<3> net0106<0> net0106<1> net0106<2> net0106<3> REG_4bit
xi44 clk data_buf<0> data_buf<1> data_buf<2> data_buf<3> en1<3> net0105<0> net0105<1> net0105<2> net0105<3> REG_4bit
xi41 clk data_buf<0> data_buf<1> data_buf<2> data_buf<3> en1<2> net097<0> net097<1> net097<2> net097<3> REG_4bit
xi39 clk net075<0> net075<1> net075<2> net075<3> en0<2> net098<0> net098<1> net098<2> net098<3> REG_4bit
xi38 clk net076<0> net076<1> net076<2> net076<3> en0<1> net096<0> net096<1> net096<2> net096<3> REG_4bit
xi36 clk data_buf<0> data_buf<1> data_buf<2> data_buf<3> en1<1> net095<0> net095<1> net095<2> net095<3> REG_4bit
xi33 clk data_buf<0> data_buf<1> data_buf<2> data_buf<3> en1<0> net051<0> net051<1> net051<2> net051<3> REG_4bit
xi14 write_block<0> write_block<1> write_block<2> write_block<3> net030<0> net030<1> net030<2> net030<3> net030<4> net030<5> net030<6> net030<7> net030<8> net030<9> net030<10> net030<11> net030<12> net030<13> net030<14> net030<15> Decoder_4bit
xi23<0> net030<0> write1 net035<0> NAND
xi23<1> net030<1> write1 net035<1> NAND
xi23<2> net030<2> write1 net035<2> NAND
xi23<3> net030<3> write1 net035<3> NAND
xi23<4> net030<4> write1 net035<4> NAND
xi23<5> net030<5> write1 net035<5> NAND
xi23<6> net030<6> write1 net035<6> NAND
xi23<7> net030<7> write1 net035<7> NAND
xi23<8> net030<8> write1 net035<8> NAND
xi23<9> net030<9> write1 net035<9> NAND
xi23<10> net030<10> write1 net035<10> NAND
xi23<11> net030<11> write1 net035<11> NAND
xi23<12> net030<12> write1 net035<12> NAND
xi23<13> net030<13> write1 net035<13> NAND
xi23<14> net030<14> write1 net035<14> NAND
xi23<15> net030<15> write1 net035<15> NAND
xi22<0> net030<0> write0 net034<0> NAND
xi22<1> net030<1> write0 net034<1> NAND
xi22<2> net030<2> write0 net034<2> NAND
xi22<3> net030<3> write0 net034<3> NAND
xi22<4> net030<4> write0 net034<4> NAND
xi22<5> net030<5> write0 net034<5> NAND
xi22<6> net030<6> write0 net034<6> NAND
xi22<7> net030<7> write0 net034<7> NAND
xi22<8> net030<8> write0 net034<8> NAND
xi22<9> net030<9> write0 net034<9> NAND
xi22<10> net030<10> write0 net034<10> NAND
xi22<11> net030<11> write0 net034<11> NAND
xi22<12> net030<12> write0 net034<12> NAND
xi22<13> net030<13> write0 net034<13> NAND
xi22<14> net030<14> write0 net034<14> NAND
xi22<15> net030<15> write0 net034<15> NAND
xi20 net08 net016 net012 flip TG_mux2_1
xi49<0> net0104<0> net0103<0> out<16> write0 TG_mux2_1
xi49<1> net0104<1> net0103<1> out<17> write0 TG_mux2_1
xi49<2> net0104<2> net0103<2> out<18> write0 TG_mux2_1
xi49<3> net0104<3> net0103<3> out<19> write0 TG_mux2_1
xi47<0> data_buf<0> init_data<16> net091<0> init TG_mux2_1
xi47<1> data_buf<1> init_data<17> net091<1> init TG_mux2_1
xi47<2> data_buf<2> init_data<18> net091<2> init TG_mux2_1
xi47<3> data_buf<3> init_data<19> net091<3> init TG_mux2_1
xi45<0> net0106<0> net0105<0> out<12> write0 TG_mux2_1
xi45<1> net0106<1> net0105<1> out<13> write0 TG_mux2_1
xi45<2> net0106<2> net0105<2> out<14> write0 TG_mux2_1
xi45<3> net0106<3> net0105<3> out<15> write0 TG_mux2_1
xi43<0> data_buf<0> init_data<12> net077<0> init TG_mux2_1
xi43<1> data_buf<1> init_data<13> net077<1> init TG_mux2_1
xi43<2> data_buf<2> init_data<14> net077<2> init TG_mux2_1
xi43<3> data_buf<3> init_data<15> net077<3> init TG_mux2_1
xi42<0> data_buf<0> init_data<8> net075<0> init TG_mux2_1
xi42<1> data_buf<1> init_data<9> net075<1> init TG_mux2_1
xi42<2> data_buf<2> init_data<10> net075<2> init TG_mux2_1
xi42<3> data_buf<3> init_data<11> net075<3> init TG_mux2_1
xi40<0> net098<0> net097<0> out<8> write0 TG_mux2_1
xi40<1> net098<1> net097<1> out<9> write0 TG_mux2_1
xi40<2> net098<2> net097<2> out<10> write0 TG_mux2_1
xi40<3> net098<3> net097<3> out<11> write0 TG_mux2_1
xi37<0> net096<0> net095<0> out<4> write0 TG_mux2_1
xi37<1> net096<1> net095<1> out<5> write0 TG_mux2_1
xi37<2> net096<2> net095<2> out<6> write0 TG_mux2_1
xi37<3> net096<3> net095<3> out<7> write0 TG_mux2_1
xi34<0> net052<0> net051<0> out<0> write0 TG_mux2_1
xi34<1> net052<1> net051<1> out<1> write0 TG_mux2_1
xi34<2> net052<2> net051<2> out<2> write0 TG_mux2_1
xi34<3> net052<3> net051<3> out<3> write0 TG_mux2_1
xi35<0> data_buf<0> init_data<4> net076<0> init TG_mux2_1
xi35<1> data_buf<1> init_data<5> net076<1> init TG_mux2_1
xi35<2> data_buf<2> init_data<6> net076<2> init TG_mux2_1
xi35<3> data_buf<3> init_data<7> net076<3> init TG_mux2_1
xi31<0> data_buf<0> init_data<0> net088<0> init TG_mux2_1
xi31<1> data_buf<1> init_data<1> net088<1> init TG_mux2_1
xi31<2> data_buf<2> init_data<2> net088<2> init TG_mux2_1
xi31<3> data_buf<3> init_data<3> net088<3> init TG_mux2_1
xi26<0> net039<0> vdd! en0<0> init_buf TG_mux2_1
xi26<1> net039<1> vdd! en0<1> init_buf TG_mux2_1
xi26<2> net039<2> vdd! en0<2> init_buf TG_mux2_1
xi26<3> net039<3> vdd! en0<3> init_buf TG_mux2_1
xi26<4> net039<4> vdd! en0<4> init_buf TG_mux2_1
xi26<5> net039<5> vdd! en0<5> init_buf TG_mux2_1
xi26<6> net039<6> vdd! en0<6> init_buf TG_mux2_1
xi26<7> net039<7> vdd! en0<7> init_buf TG_mux2_1
xi26<8> net039<8> vdd! en0<8> init_buf TG_mux2_1
xi26<9> net039<9> vdd! en0<9> init_buf TG_mux2_1
xi26<10> net039<10> vdd! en0<10> init_buf TG_mux2_1
xi26<11> net039<11> vdd! en0<11> init_buf TG_mux2_1
xi26<12> net039<12> vdd! en0<12> init_buf TG_mux2_1
xi26<13> net039<13> vdd! en0<13> init_buf TG_mux2_1
xi26<14> net039<14> vdd! en0<14> init_buf TG_mux2_1
xi26<15> net039<15> vdd! en0<15> init_buf TG_mux2_1
xi21 clk net012 net08 init register_sync_reset
xi24<0> net035<0> en1<0> inverter size=1
xi24<1> net035<1> en1<1> inverter size=1
xi24<2> net035<2> en1<2> inverter size=1
xi24<3> net035<3> en1<3> inverter size=1
xi24<4> net035<4> en1<4> inverter size=1
xi24<5> net035<5> en1<5> inverter size=1
xi24<6> net035<6> en1<6> inverter size=1
xi24<7> net035<7> en1<7> inverter size=1
xi24<8> net035<8> en1<8> inverter size=1
xi24<9> net035<9> en1<9> inverter size=1
xi24<10> net035<10> en1<10> inverter size=1
xi24<11> net035<11> en1<11> inverter size=1
xi24<12> net035<12> en1<12> inverter size=1
xi24<13> net035<13> en1<13> inverter size=1
xi24<14> net035<14> en1<14> inverter size=1
xi24<15> net035<15> en1<15> inverter size=1
xi19 net08 net016 inverter size=1
xi18 write1 write0 inverter size=32
xi17 net017 write1 inverter size=16
xi16 net018 net017 inverter size=4
xi15 net08 net018 inverter size=1
xi7 net05 init_buf inverter size=16
xi6 net06 net05 inverter size=16
xi5 net07 net06 inverter size=4
xi4 init net07 inverter size=1
xi3<0> net015<0> data_buf<0> inverter size=16
xi3<1> net015<1> data_buf<1> inverter size=16
xi3<2> net015<2> data_buf<2> inverter size=16
xi3<3> net015<3> data_buf<3> inverter size=16
xi2<0> net014<0> net015<0> inverter size=4
xi2<1> net014<1> net015<1> inverter size=4
xi2<2> net014<2> net015<2> inverter size=4
xi2<3> net014<3> net015<3> inverter size=4
xi0<0> data<0> net5<0> inverter size=1
xi0<1> data<1> net5<1> inverter size=1
xi0<2> data<2> net5<2> inverter size=1
xi0<3> data<3> net5<3> inverter size=1
xi1<0> net5<0> net014<0> inverter size=1
xi1<1> net5<1> net014<1> inverter size=1
xi1<2> net5<2> net014<2> inverter size=1
xi1<3> net5<3> net014<3> inverter size=1
.ends Buffer_4bit_16
** End of subcircuit definition.


