** SRAM module

** Include SRAM netlist
.INCLUDE "SRAM.sp"

***********************************
* Set period time here 
***********************************
.PARAM
+ period =0.4n
***********************************
*  Set prc low duration here
***********************************
.PARAM 
+ SRAM_PRC_LOW_DURATION = 'period/4'

** Instantiate your SRAM module here
*   The SRAM module is used to store the weight of the neural network.
*	The following content describes the pins needed in SRAM module and the corresponding internal signals they should be connected to
*	Format:
*		<module_pin_name> -> <testbench_signal_name> : <description>
*		"->" means connect to
*
*	Your SRAM module should have the following pins
*	Output:
*       READ_DATA<47:0> -> data_read<47:0>: The data read from SRAM
*	Inputs:
*       PRC -> prc: SRAM precharge signal
*       ADDR<3:0> -> addr<3:0>: SRAM read/write address
*       REN -> sram_read: SRAM read enable signal
*       WEN -> sram_write: SRAM write enable signal
*       WRITE_DATA<191:0> -> data<47:0>: SRAM write data

** Here is an example of the instance. The order of signals may vary with your design.
** Please connect the signals correctly. (Do not modify the instance name when you instantiate your module)
xisram 
+ addr<3> addr<2> addr<1> addr<0>
+ prc
+ data_read<47> data_read<46> data_read<45> data_read<44> data_read<43> data_read<42> data_read<41> data_read<40> data_read<39> data_read<38> data_read<37> data_read<36> data_read<35> data_read<34> data_read<33> data_read<32> data_read<31> data_read<30> data_read<29> data_read<28> data_read<27> data_read<26> data_read<25> data_read<24> data_read<23> data_read<22> data_read<21> data_read<20> data_read<19> data_read<18> data_read<17> data_read<16> data_read<15> data_read<14> data_read<13> data_read<12> data_read<11> data_read<10> data_read<9> data_read<8> data_read<7> data_read<6> data_read<5> data_read<4> data_read<3> data_read<2> data_read<1> data_read<0> 
+ sram_read sram_write
+ data<47> data<46> data<45> data<44> data<43> data<42> data<41> data<40> data<39> data<38> data<37> data<36> data<35> data<34> data<33> data<32> data<31> data<30> data<29> data<28> data<27> data<26> data<25> data<24> data<23> data<22> data<21> data<20> data<19> data<18> data<17> data<16> data<15>
+data<14> data<13> data<12> data<11> data<10> data<9> data<8> data<7> data<6> data<5> data<4> data<3> data<2> data<1> data<0> sram_array_25
