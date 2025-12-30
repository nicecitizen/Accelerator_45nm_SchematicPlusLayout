** Combined module consists of your SRAM and your MAC module

** Include Combined module netlist
.INCLUDE "Combined.sp"

***********************************
* Set period time here 
***********************************
.PARAM
+ period = 3n
***********************************
*  Set prc low duration here
***********************************
.PARAM 
+ SRAM_PRC_LOW_DURATION = 'period/5'

** Please instantiate your TOP module here
*	The following content describes the pins needed in TOP module and the corresponding internal signals they should be connected to
*	Format:
*		<module_pin_name> -> <testbench_signal_name> : <description>
*		"->" means connect to
*
*	Your top module should have the following pins
*	Output:
*       mac_out<9:0> -> mac_out<9:0>: The output result of MAC module
*	Inputs:
*       PRC -> prc: SRAM precharge signal
*       sram_addr<4:0> -> sram_addr<3:0>: SRAM read/write address
*       sram_read -> sram_read: SRAM read enable signal
*       sram_write -> sram_write: SRAM write enable signal
*       weight_input<47:0> -> weight<47:0>: SRAM write data
*       MULTIPLICAND<63:0> -> result<63:0>: MAC 16*4bit multiplicand

** Here is an example of the instance. The order of signals may vary with your design.
** Please connect the signals correctly. (Do not modify the instance name when you instantiate your module)
xisram_mac mac_out<9> mac_out<8> mac_out<7> mac_out<6> mac_out<5> mac_out<4> mac_out<3> mac_out<2> mac_out<1> mac_out<0> prc result<63> result<62> result<61> result<60> result<59> result<58> result<57> result<56> result<55> result<54> result<53> result<52> result<51> result<50> result<49> result<48> result<47> result<46> result<45> result<44>
+result<43> result<42> result<41> result<40> result<39> result<38> result<37> result<36> result<35> result<34> result<33> result<32> result<31> result<30> result<29> result<28> result<27> result<26> result<25> result<24> result<23> result<22> result<21> result<20> result<19> result<18> result<17> result<16> result<15> result<14> result<13>
+result<12> result<11> result<10> result<9> result<8> result<7> result<6> result<5> result<4> result<3> result<2> result<1> result<0> sram_addr<3> sram_addr<2> sram_addr<1> sram_addr<0> sram_read sram_write weight<47> weight<46> weight<45> weight<44> weight<43> weight<42> weight<41> weight<40>
+weight<39> weight<38> weight<37> weight<36> weight<35> weight<34> weight<33> weight<32> weight<31> weight<30> weight<29> weight<28> weight<27> weight<26> weight<25> weight<24> weight<23> weight<22> weight<21> weight<20>
+weight<19> weight<18> weight<17> weight<16> weight<15> weight<14> weight<13> weight<12> weight<11> weight<10> weight<9> weight<8> weight<7> weight<6> weight<5> weight<4> weight<3> weight<2> weight<1> weight<0> combined
