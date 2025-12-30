** Multiplication & Addition Module

** Include VMA netlist
.INCLUDE "MAC.sp"

***********************************
* Set period time here 
***********************************
.PARAM
+ period = 5n

** Instantiate your MAC module here
*   The MAC module does vector inner product of two 64d vectors. The multiplier(i.e. weight) and multiplicand(i.e. input) is 
*   quantized to 3bit and 4bit signed integer respectively. The output is a single 12bit signed integer.
*	The following content describes the pins needed in MAC module and the corresponding internal signals they should be connected to
*	Format:
*		<module_pin_name> -> <testbench_signal_name> : <description>
*		"->" means connect to
*
*	Your top module should have the following pins
*	Output:
*       result<9:0> -> result<9:0>: The output result of MAC module
*	Inputs:
*       MULTIPLIER<47:0> -> multiplier<47:0>: The 16*3bit multiplier
*       MULTIPLICAND<63:0> -> multiplicand<63:0>: The 16*4bit multiplicand

** Here is an example of the instance. The order of signals may vary with your design.
** Please connect the signals correctly. (Do not modify the instance name when you instantiate your module)
ximac multiplicand<63> multiplicand<62> multiplicand<61> multiplicand<60> multiplicand<59> multiplicand<58> multiplicand<57> multiplicand<56> multiplicand<55> multiplicand<54> multiplicand<53> multiplicand<52> multiplicand<51> multiplicand<50> multiplicand<49> multiplicand<48> multiplicand<47> multiplicand<46> multiplicand<45> multiplicand<44> multiplicand<43> multiplicand<42> multiplicand<41> multiplicand<40> multiplicand<39> multiplicand<38> multiplicand<37> multiplicand<36> multiplicand<35> multiplicand<34> multiplicand<33> multiplicand<32> multiplicand<31> multiplicand<30> multiplicand<29> multiplicand<28> multiplicand<27> multiplicand<26> multiplicand<25> multiplicand<24> multiplicand<23> multiplicand<22> multiplicand<21> multiplicand<20> multiplicand<19> multiplicand<18> multiplicand<17> multiplicand<16> multiplicand<15> multiplicand<14> multiplicand<13> multiplicand<12> multiplicand<11> multiplicand<10> multiplicand<9> multiplicand<8> multiplicand<7> multiplicand<6> multiplicand<5> multiplicand<4>
+multiplicand<3> multiplicand<2> multiplicand<1> multiplicand<0> multiplier<47> multiplier<46> multiplier<45> multiplier<44> multiplier<43> multiplier<42> multiplier<41> multiplier<40> multiplier<39> multiplier<38> multiplier<37> multiplier<36> multiplier<35> multiplier<34> multiplier<33> multiplier<32> multiplier<31> multiplier<30> multiplier<29> multiplier<28> multiplier<27> multiplier<26> multiplier<25> multiplier<24> multiplier<23> multiplier<22> multiplier<21> multiplier<20> multiplier<19> multiplier<18> multiplier<17> multiplier<16> multiplier<15> multiplier<14> multiplier<13> multiplier<12> multiplier<11> multiplier<10> multiplier<9> multiplier<8> multiplier<7> multiplier<6> multiplier<5> multiplier<4> multiplier<3> multiplier<2> multiplier<1> multiplier<0> result<9> result<8> result<7> result<6> result<5> result<4> result<3> result<2> result<1> result<0> proj_mac
