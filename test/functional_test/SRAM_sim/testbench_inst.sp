** SRAM functional test

** SRAM precharge
v7 prc 0 PULSE vdd_val 0 0 0 0 SRAM_PRC_LOW_DURATION period

** test
xdata data<0> data<1> data<2> data<3> data<4> data<5> data<6> data<7> data<8> data<9> data<10>
+ data<11> data<12> data<13> data<14> data<15> data<16> data<17> data<18> data<19> data<20> data<21> data<22> data<23> data<24> data<25> data<26>
+ data<27> data<28> data<29> data<30> data<31> data<32> data<33> data<34> data<35> data<36> data<37> data<38> data<39> data<40> data<41> data<42>
+ data<43> data<44> data<45> data<46> data<47> input_src vdd_val=vdd_val period=period

** Library name: mycells45
** Cell name: SRAM_48bit_16_test
** View name: schematic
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
v6 sram_write 0 PULSE 0 vdd_val 0 0 0 'period*16' 'period*32'
v5 sram_read 0 PULSE vdd_val 0 0 0 0 'period*16' 'period*32'
v3 addr<3> 0 PULSE vdd_val 0 0 0 0 'period*8' 'period*16'
v2 addr<2> 0 PULSE vdd_val 0 0 0 0 'period*4' 'period*8'
v1 addr<1> 0 PULSE vdd_val 0 0 0 0 'period*2' 'period*4'
v0 addr<0> 0 PULSE vdd_val 0 0 0 0 'period*1' 'period*2'
v8 vdd! 0 DC=vdd_val
