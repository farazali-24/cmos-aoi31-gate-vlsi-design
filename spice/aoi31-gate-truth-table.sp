* AOI31 gate transient simulation (cell gate_sch), f = NOT(A.B.C + D)
* PULSE(V1 V2 Tdelay Trise Tfall Twidth Tperiod)
* Periods double from A to D, so DCBA counts 0000 to 1111 (A = LSB, 1 ns per state).
* Paste into the SPICE code block of gate_sch{sch} or gate_sch{lay} in Electric.
* Update the .include path to point to your copy of cmosedu_models.txt.

VDD vdd 0 DC 1
VA A 0 PULSE(0 1 1n 10p 10p 1n 2n)
VB B 0 PULSE(0 1 2n 10p 10p 2n 4n)
VC C 0 PULSE(0 1 4n 10p 10p 4n 8n)
VD D 0 PULSE(0 1 8n 10p 10p 8n 16n)
.include cmosedu_models.txt
.tran 16n
