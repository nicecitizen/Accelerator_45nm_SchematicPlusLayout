** Library name: mycell_backup
** Cell name: quantization_test
** View name: schematic

**include <local path of your Quantization.sp>

** Instantiate your SRAM module here
*   The SRAM module is used to store the weight of the neural network.
*	The following content describes the pins needed in SRAM module and the corresponding internal signals they should be connected to
*	Format:
*		<module_pin_name> -> <testbench_signal_name> : <description>
*		"->" means connect to
*
*	Your SRAM module should have the following pins
*	Output:
*       b<3:0> -> qa<47:0>: The result of quantization
*	Inputs:
*       a<9:0> -> mac_out<9:0>: output of MAC
*       sh<2:0> -> sh<2:0>: Shift Count
*       relu_en -> relu_en: Relu enable signal

** Here is an example of the instance. The order of signals may vary with your design.
** Please connect the signals correctly. (Do not modify the instance name when you instantiate your module)

xi13 mac_out<9> mac_out<8> mac_out<7> mac_out<6> mac_out<5> mac_out<4> mac_out<3> mac_out<2> mac_out<1> mac_out<0> qa<3> qa<2> qa<1> qa<0> relu_en sh<2> sh<1> sh<0> quantization

