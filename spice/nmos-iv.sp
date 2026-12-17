* NMOS IDS-VDS characterisation (cell nmos_iv)
* 20/2 NMOS (W = 1 um, L = 0.1 um), model N_50n, source on gnd
* Paste into the SPICE code block of nmos_iv{sch} or nmos_iv{lay} in Electric.
* Update the .include path to point to your copy of cmosedu_models.txt.

VDS D 0 DC 0
VGS G 0 DC 0
.include cmosedu_models.txt
.dc VDS 0 1 1m VGS 0 1 0.2
