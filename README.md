SRAM Key features
- Globally, four 16*12 Col SRAM bank, and a pre-decoder style NOR2+NAND2 4-16 decoder with negative enable signal
- A Col contains: SA, WL Driver, BL Driver, Output Latch
-	Use inverter delay chains, NAND and NOR gate to generate multiple internal timing control signals
-	Buffer progressively (1x to 8x) and heavily in long signal line, FO4 structure widely used
-	Bitline Swing During Read < 200 mV, supporting by 5T OTA-based SA, sense time < 60 ps
-	Extremely Fast: Presim operating ups to 5GHz, Postsim operating ups to 1.53GHz (period = 0.65 ns)
-	Precharge minimum requires 100ps ( we use it to generate timing signal ), in accelerator test, we recommend 600ps to ensure data (provided by TA’s netlist) setup correctness. 

<img width="3588" height="3258" alt="sram_layout" src="https://github.com/user-attachments/assets/506d5e64-8f65-4f99-bd38-166117dc9429" />

TL;DR: Layout's VDD railings need further optimizations, if you care about AREA, or use R+CC+C mode to run PEX.
