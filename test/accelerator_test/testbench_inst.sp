** 2-Layer MLP ACCELERATOR
.PARAM period = 5n
.PARAM SRAM_PRC_LOW_DURATION = 1n

** CONFIG TOTAL_WEIGHT_NUM = 15
v20 tot_weight_num<0> 0 DC=vdd_val
v19 tot_weight_num<1> 0 DC=vdd_val
v18 tot_weight_num<2> 0 DC=vdd_val
v17 tot_weight_num<3> 0 DC=vdd_val

** CONFIG L1_WEIGHT_NUM = 9
v14 layer1_weight_num<0> 0 DC=vdd_val
v13 layer1_weight_num<1> 0 DC=0
v12 layer1_weight_num<2> 0 DC=0
v11 layer1_weight_num<3> 0 DC=vdd_val


** CONFIG L2_SCALE = 2
v9 l2_scale<0> 0 DC=0
v8 l2_scale<2> 0 DC=0
v7 l2_scale<1> 0 DC=vdd_val

** CONFIG L1_SCALE = 3
v6 l1_scale<0> 0 DC=vdd_val
v5 l1_scale<1> 0 DC=vdd_val
v4 l1_scale<2> 0 DC=0

** POWER SOURCE
v2 vdd! 0 DC=vdd_val

** RESET
v1 reset 0 PULSE 0 vdd_val 0 0 0 period 'period*128'
** CLOCK
v0 clk 0 PULSE 0 vdd_val 'period/8' 0 0 'period/2' period

** PRECHARGE. 
vprc prc 0 PULSE vdd_val 0 'period/8' 0 0 SRAM_PRC_LOW_DURATION period

** INSTANTIATE WEIGHT ROM
xweight sram_addr<0> sram_addr<1> sram_addr<2> sram_addr<3> weight<0> weight<1> weight<2> weight<3> weight<4> weight<5> weight<6> weight<7> weight<8> weight<9> weight<10>
+ weight<11> weight<12> weight<13> weight<14> weight<15> weight<16> weight<17> weight<18> weight<19> weight<20> weight<21> weight<22> weight<23> weight<24> weight<25> weight<26>
+ weight<27> weight<28> weight<29> weight<30> weight<31> weight<32> weight<33> weight<34> weight<35> weight<36> weight<37> weight<38> weight<39> weight<40> weight<41> weight<42>
+ weight<43> weight<44> weight<45> weight<46> weight<47> xrom_weight

** INSTANTIATE INPUT ROM
xinput 0 input<0> input<1> input<2> input<3> input<4> input<5> input<6> input<7> input<8> input<9> input<10> input<11> input<12> input<13> input<14>
+ input<15> input<16> input<17> input<18> input<19> input<20> input<21> input<22> input<23> input<24> input<25> input<26> input<27> input<28> input<29> input<30>
+ input<31> input<32> input<33> input<34> input<35> input<36> input<37> input<38> input<39> input<40> input<41> input<42> input<43> input<44> input<45> input<46>
+ input<47> input<48> input<49> input<50> input<51> input<52> input<53> input<54> input<55> input<56> input<57> input<58> input<59> input<60> input<61> input<62>
+ input<63> xrom_input

** Library name: mycell_backup
** Cell name: inst
** View name: schematic
xi2 buffer_block_addr<0> buffer_block_addr<1> buffer_block_addr<2> buffer_block_addr<3> buffer_flip buffer_init clk layer_sel layer1_weight_num<0> layer1_weight_num<1> layer1_weight_num<2> layer1_weight_num<3> reset sram_addr<0> sram_addr<1> sram_addr<2> sram_addr<3> sram_read sram_write start state<0> state<1> state<2> state<3> state<4> state<5> tot_weight_num<0> tot_weight_num<1> tot_weight_num<2> tot_weight_num<3> ACCELERATOR_CTRL
xi3<0> net016<0> net020<0> inverter
xi3<1> net016<1> net020<1> inverter
xi3<2> net016<2> net020<2> inverter
xi3<3> net016<3> net020<3> inverter
xi3<4> net016<4> net020<4> inverter
xi3<5> net016<5> net020<5> inverter
xi3<6> net016<6> net020<6> inverter
xi3<7> net016<7> net020<7> inverter
xi3<8> net016<8> net020<8> inverter
xi3<9> net016<9> net020<9> inverter
xi3<10> net016<10> net020<10> inverter
xi3<11> net016<11> net020<11> inverter
xi3<12> net016<12> net020<12> inverter
xi3<13> net016<13> net020<13> inverter
xi3<14> net016<14> net020<14> inverter
xi3<15> net016<15> net020<15> inverter
xi3<16> net016<16> net020<16> inverter
xi3<17> net016<17> net020<17> inverter
xi3<18> net016<18> net020<18> inverter
xi3<19> net016<19> net020<19> inverter
xi3<20> net016<20> net020<20> inverter
xi3<21> net016<21> net020<21> inverter
xi3<22> net016<22> net020<22> inverter
xi3<23> net016<23> net020<23> inverter
xi3<24> net016<24> net020<24> inverter
xi3<25> net016<25> net020<25> inverter
xi3<26> net016<26> net020<26> inverter
xi3<27> net016<27> net020<27> inverter
xi3<28> net016<28> net020<28> inverter
xi3<29> net016<29> net020<29> inverter
xi3<30> net016<30> net020<30> inverter
xi3<31> net016<31> net020<31> inverter
xi3<32> net016<32> net020<32> inverter
xi3<33> net016<33> net020<33> inverter
xi3<34> net016<34> net020<34> inverter
xi3<35> net016<35> net020<35> inverter
xi3<36> net016<36> net020<36> inverter
xi3<37> net016<37> net020<37> inverter
xi3<38> net016<38> net020<38> inverter
xi3<39> net016<39> net020<39> inverter
xi3<40> net016<40> net020<40> inverter
xi3<41> net016<41> net020<41> inverter
xi3<42> net016<42> net020<42> inverter
xi3<43> net016<43> net020<43> inverter
xi3<44> net016<44> net020<44> inverter
xi3<45> net016<45> net020<45> inverter
xi3<46> net016<46> net020<46> inverter
xi3<47> net016<47> net020<47> inverter
xi3<48> net016<48> net020<48> inverter
xi3<49> net016<49> net020<49> inverter
xi3<50> net016<50> net020<50> inverter
xi3<51> net016<51> net020<51> inverter
xi3<52> net016<52> net020<52> inverter
xi3<53> net016<53> net020<53> inverter
xi3<54> net016<54> net020<54> inverter
xi3<55> net016<55> net020<55> inverter
xi3<56> net016<56> net020<56> inverter
xi3<57> net016<57> net020<57> inverter
xi3<58> net016<58> net020<58> inverter
xi3<59> net016<59> net020<59> inverter
xi3<60> net016<60> net020<60> inverter
xi3<61> net016<61> net020<61> inverter
xi3<62> net016<62> net020<62> inverter
xi3<63> net016<63> net020<63> inverter
xi7 layer_sel relu_en inverter
xi6 net7 ready inverter
xi5 state<3> net7 inverter
c0<0> result<0> 0 40e-15
c0<1> result<1> 0 40e-15
c0<2> result<2> 0 40e-15
c0<3> result<3> 0 40e-15
c0<4> result<4> 0 40e-15
c0<5> result<5> 0 40e-15
c0<6> result<6> 0 40e-15
c0<7> result<7> 0 40e-15
c0<8> result<8> 0 40e-15
c0<9> result<9> 0 40e-15
c0<10> result<10> 0 40e-15
c0<11> result<11> 0 40e-15
c0<12> result<12> 0 40e-15
c0<13> result<13> 0 40e-15
c0<14> result<14> 0 40e-15
c0<15> result<15> 0 40e-15
c0<16> result<16> 0 40e-15
c0<17> result<17> 0 40e-15
c0<18> result<18> 0 40e-15
c0<19> result<19> 0 40e-15
c0<20> result<20> 0 40e-15
c0<21> result<21> 0 40e-15
c0<22> result<22> 0 40e-15
c0<23> result<23> 0 40e-15
c0<24> result<24> 0 40e-15
c0<25> result<25> 0 40e-15
c0<26> result<26> 0 40e-15
c0<27> result<27> 0 40e-15
c0<28> result<28> 0 40e-15
c0<29> result<29> 0 40e-15
c0<30> result<30> 0 40e-15
c0<31> result<31> 0 40e-15
c0<32> result<32> 0 40e-15
c0<33> result<33> 0 40e-15
c0<34> result<34> 0 40e-15
c0<35> result<35> 0 40e-15
c0<36> result<36> 0 40e-15
c0<37> result<37> 0 40e-15
c0<38> result<38> 0 40e-15
c0<39> result<39> 0 40e-15
c0<40> result<40> 0 40e-15
c0<41> result<41> 0 40e-15
c0<42> result<42> 0 40e-15
c0<43> result<43> 0 40e-15
c0<44> result<44> 0 40e-15
c0<45> result<45> 0 40e-15
c0<46> result<46> 0 40e-15
c0<47> result<47> 0 40e-15
c0<48> result<48> 0 40e-15
c0<49> result<49> 0 40e-15
c0<50> result<50> 0 40e-15
c0<51> result<51> 0 40e-15
c0<52> result<52> 0 40e-15
c0<53> result<53> 0 40e-15
c0<54> result<54> 0 40e-15
c0<55> result<55> 0 40e-15
c0<56> result<56> 0 40e-15
c0<57> result<57> 0 40e-15
c0<58> result<58> 0 40e-15
c0<59> result<59> 0 40e-15
c0<60> result<60> 0 40e-15
c0<61> result<61> 0 40e-15
c0<62> result<62> 0 40e-15
c0<63> result<63> 0 40e-15
xi4<0> net020<0> result<0> inverter_schematic size=2
xi4<1> net020<1> result<1> inverter_schematic size=2
xi4<2> net020<2> result<2> inverter_schematic size=2
xi4<3> net020<3> result<3> inverter_schematic size=2
xi4<4> net020<4> result<4> inverter_schematic size=2
xi4<5> net020<5> result<5> inverter_schematic size=2
xi4<6> net020<6> result<6> inverter_schematic size=2
xi4<7> net020<7> result<7> inverter_schematic size=2
xi4<8> net020<8> result<8> inverter_schematic size=2
xi4<9> net020<9> result<9> inverter_schematic size=2
xi4<10> net020<10> result<10> inverter_schematic size=2
xi4<11> net020<11> result<11> inverter_schematic size=2
xi4<12> net020<12> result<12> inverter_schematic size=2
xi4<13> net020<13> result<13> inverter_schematic size=2
xi4<14> net020<14> result<14> inverter_schematic size=2
xi4<15> net020<15> result<15> inverter_schematic size=2
xi4<16> net020<16> result<16> inverter_schematic size=2
xi4<17> net020<17> result<17> inverter_schematic size=2
xi4<18> net020<18> result<18> inverter_schematic size=2
xi4<19> net020<19> result<19> inverter_schematic size=2
xi4<20> net020<20> result<20> inverter_schematic size=2
xi4<21> net020<21> result<21> inverter_schematic size=2
xi4<22> net020<22> result<22> inverter_schematic size=2
xi4<23> net020<23> result<23> inverter_schematic size=2
xi4<24> net020<24> result<24> inverter_schematic size=2
xi4<25> net020<25> result<25> inverter_schematic size=2
xi4<26> net020<26> result<26> inverter_schematic size=2
xi4<27> net020<27> result<27> inverter_schematic size=2
xi4<28> net020<28> result<28> inverter_schematic size=2
xi4<29> net020<29> result<29> inverter_schematic size=2
xi4<30> net020<30> result<30> inverter_schematic size=2
xi4<31> net020<31> result<31> inverter_schematic size=2
xi4<32> net020<32> result<32> inverter_schematic size=2
xi4<33> net020<33> result<33> inverter_schematic size=2
xi4<34> net020<34> result<34> inverter_schematic size=2
xi4<35> net020<35> result<35> inverter_schematic size=2
xi4<36> net020<36> result<36> inverter_schematic size=2
xi4<37> net020<37> result<37> inverter_schematic size=2
xi4<38> net020<38> result<38> inverter_schematic size=2
xi4<39> net020<39> result<39> inverter_schematic size=2
xi4<40> net020<40> result<40> inverter_schematic size=2
xi4<41> net020<41> result<41> inverter_schematic size=2
xi4<42> net020<42> result<42> inverter_schematic size=2
xi4<43> net020<43> result<43> inverter_schematic size=2
xi4<44> net020<44> result<44> inverter_schematic size=2
xi4<45> net020<45> result<45> inverter_schematic size=2
xi4<46> net020<46> result<46> inverter_schematic size=2
xi4<47> net020<47> result<47> inverter_schematic size=2
xi4<48> net020<48> result<48> inverter_schematic size=2
xi4<49> net020<49> result<49> inverter_schematic size=2
xi4<50> net020<50> result<50> inverter_schematic size=2
xi4<51> net020<51> result<51> inverter_schematic size=2
xi4<52> net020<52> result<52> inverter_schematic size=2
xi4<53> net020<53> result<53> inverter_schematic size=2
xi4<54> net020<54> result<54> inverter_schematic size=2
xi4<55> net020<55> result<55> inverter_schematic size=2
xi4<56> net020<56> result<56> inverter_schematic size=2
xi4<57> net020<57> result<57> inverter_schematic size=2
xi4<58> net020<58> result<58> inverter_schematic size=2
xi4<59> net020<59> result<59> inverter_schematic size=2
xi4<60> net020<60> result<60> inverter_schematic size=2
xi4<61> net020<61> result<61> inverter_schematic size=2
xi4<62> net020<62> result<62> inverter_schematic size=2
xi4<63> net020<63> result<63> inverter_schematic size=2
xi11 net012 start inverter_schematic
xi10 ready net012 inverter_schematic
xi12<0> l1_scale<0> l2_scale<0> sh<0> layer_sel TG_mux2_1
xi12<1> l1_scale<1> l2_scale<1> sh<1> layer_sel TG_mux2_1
xi12<2> l1_scale<2> l2_scale<2> sh<2> layer_sel TG_mux2_1
xi0 clk qa<0> qa<1> qa<2> qa<3> buffer_flip buffer_init input<0> input<1> input<2> input<3> input<4> input<5> input<6> input<7> input<8> input<9> input<10> input<11> input<12> input<13> input<14> input<15> input<16> input<17> input<18> input<19> input<20> input<21> input<22> input<23> input<24> input<25> input<26> input<27> input<28> input<29> input<30> input<31> input<32> input<33> input<34> input<35> input<36> input<37> input<38> input<39> input<40> input<41> input<42> input<43> input<44> input<45> input<46> input<47> input<48> input<49> input<50> input<51> input<52> input<53> input<54> input<55> input<56> input<57> input<58> input<59> input<60> input<61> input<62> input<63> net016<0> net016<1> net016<2> net016<3> net016<4> net016<5> net016<6> net016<7> net016<8> net016<9> net016<10> net016<11> net016<12> net016<13> net016<14> net016<15> net016<16> net016<17> net016<18> net016<19> net016<20> net016<21> net016<22> net016<23> net016<24> net016<25> net016<26> net016<27> net016<28> net016<29> net016<30>
+net016<31> net016<32> net016<33> net016<34> net016<35> net016<36> net016<37> net016<38> net016<39> net016<40> net016<41> net016<42> net016<43> net016<44> net016<45> net016<46> net016<47> net016<48> net016<49> net016<50> net016<51> net016<52> net016<53> net016<54> net016<55> net016<56> net016<57> net016<58> net016<59> net016<60> net016<61> net016<62> net016<63> buffer_block_addr<0> buffer_block_addr<1> buffer_block_addr<2> buffer_block_addr<3> Buffer_4bit_16
.END

