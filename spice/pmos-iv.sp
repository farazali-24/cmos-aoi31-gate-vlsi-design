* PMOS ISD-VSD characterisation (cell pmos_iv)
* 40/2 PMOS (W = 2 um, L = 0.1 um), model P_50n, source and body on vdd
* VSG and VSD are referenced to vdd, so each source value equals V_SG and V_SD directly.
* Paste into the SPICE code block of pmos_iv{sch} or pmos_iv{lay} in Electric.
* Update the .include path to point to your copy of cmosedu_models.txt.

VDD vdd 0 DC 1
VSG vdd G DC 0
VSD vdd D DC 0
.include cmosedu_models.txt
.dc VSD 0 1 1m VSG 0 1 0.2
