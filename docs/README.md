# CMOS AOI31 Logic Gate VLSI Design — Documentation

Every schematic, layout, simulation plot, netlist and verification log from the design, in the order of the design flow.

Screenshots come from Electric VLSI 9.08 and LTspice XVII.

---

## 1. NMOS Characterisation

### NMOS Test Schematic

<img src="nmos-iv-schematic.png" width="500" alt="NMOS Test Schematic">

`nmos_iv{sch}`: the 20/2 NMOS with model `N_50n`, `G` and `D` exports and the ground symbol. DRC: 0 errors, 0 warnings.

### NMOS Schematic with SPICE Code

<img src="nmos-iv-schematic-spice.png" width="500" alt="NMOS Schematic with SPICE Code">

The `nmos_iv` schematic with the nested DC sweep: VDS 0–1 V in 1 mV steps, VGS 0–1 V in 0.2 V steps.

### NMOS IDS–VDS Simulation (Schematic)

<img src="nmos-ids-vds-schematic-sim.png" width="500" alt="NMOS IDS–VDS Simulation (Schematic)">

`Id(Mnmos@0)` for VGS = 0, 0.2, 0.4, 0.6, 0.8 and 1 V. IDS reaches about 228 µA at VGS = VDS = 1 V.

---

## 2. PMOS Characterisation

### PMOS Test Schematic

<img src="pmos-iv-schematic.png" width="500" alt="PMOS Test Schematic">

`pmos_iv{sch}`: the 40/2 PMOS with model `P_50n`, source on `vdd`, and `G` and `D` exports. DRC: 0 errors, 0 warnings.

### PMOS Schematic with SPICE Code

<img src="pmos-iv-schematic-spice.png" width="500" alt="PMOS Schematic with SPICE Code">

The `pmos_iv` schematic with VSG and VSD sources referenced to `vdd`, following the PMOS sign convention.

### PMOS ISD–VSD Simulation (Schematic)

<img src="pmos-isd-vsd-schematic-sim.png" width="500" alt="PMOS ISD–VSD Simulation (Schematic)">

ISD for VSG = 0 to 1 V in 0.2 V steps. ISD reaches about 197 µA at VSG = VSD = 1 V.

---

## 3. AOI31 Gate Schematic

### Gate Schematic

<img src="aoi31-gate-schematic.png" width="500" alt="Gate Schematic">

`gate_sch{sch}`: the PMOS pull-up network above the NMOS pull-down network, with the transient SPICE code. DRC: 0 errors, 0 warnings.

### Generated Netlist

<img src="aoi31-gate-schematic-netlist.png" width="500" alt="Generated Netlist">

The SPICE netlist Electric wrote for `gate_sch{sch}`, confirming the connections and transistor sizes.

### Schematic SPICE Deck

<img src="aoi31-gate-schematic-spice-deck.png" width="500" alt="Schematic SPICE Deck">

The full SPICE deck with the netlist and the pulse-source stimulus for all 16 input combinations.

### Schematic Transient Simulation

<img src="aoi31-gate-schematic-sim.png" width="500" alt="Schematic Transient Simulation">

V(a), V(b), V(c), V(d) and V(out) over 16 ns, 1 ns per input state. The output is low only when A·B·C = 1 or D = 1.

---

## 4. NMOS Layout

### NMOS Layout

<img src="nmos-iv-layout.png" width="500" alt="NMOS Layout">

`nmos_iv{lay}`: the 20/2 NMOS with a vertical poly gate and a P-well contact exported as `gnd`, plus the `G` and `D` metal-2 exports.

### NMOS Layout Verification

<img src="nmos-iv-layout-checks.png" width="500" alt="NMOS Layout Verification">

Well check: no well errors. NCC against `nmos_iv{sch}`: exports, topologies and sizes match.

### NMOS IDS–VDS Simulation (Layout)

<img src="nmos-ids-vds-layout-sim.png" width="500" alt="NMOS IDS–VDS Simulation (Layout)">

Post-layout IDS–VDS curves, matching the schematic simulation.

### NMOS Layout SPICE Deck

<img src="nmos-iv-layout-spice-deck.png" width="500" alt="NMOS Layout SPICE Deck">

The SPICE deck extracted from the layout, with the AS/AD/PS/PD diffusion parameters.

---

## 5. PMOS Layout

### PMOS Layout

<img src="pmos-iv-layout.png" width="500" alt="PMOS Layout">

`pmos_iv{lay}`: the 40/2 PMOS with an N-well contact exported as `vdd`. DRC: 0 errors, 0 warnings.

### PMOS Layout Verification

<img src="pmos-iv-layout-checks.png" width="500" alt="PMOS Layout Verification">

DRC, the ERC well check and NCC against `pmos_iv{sch}` all pass.

### PMOS ISD–VSD Simulation (Layout)

<img src="pmos-isd-vsd-layout-sim.png" width="500" alt="PMOS ISD–VSD Simulation (Layout)">

`−Id(Mpmos@0)` (= ISD) from the layout deck, reaching about 197 µA at VSG = VSD = 1 V and matching the schematic.

### PMOS Layout SPICE Deck

<img src="pmos-iv-layout-spice-deck.png" width="500" alt="PMOS Layout SPICE Deck">

The SPICE deck extracted from the layout, with the AS/AD/PS/PD diffusion parameters.

---

## 6. AOI31 Gate Layout

### Gate Layout

<img src="aoi31-gate-layout.png" width="500" alt="Gate Layout">

`gate_sch{lay}`: the N-well `vdd` strip at the top, the P-well `gnd` strip at the bottom, four shared vertical poly gates (D, A, B, C), the metal-2 `x` strap and the metal-1 `out` wire between the rows.

### Gate Layout Verification

<img src="aoi31-gate-layout-checks.png" width="500" alt="Gate Layout Verification">

DRC: 0 errors, 0 warnings (19 networks). Well check: no errors. NCC against `gate_sch{sch}`: exports, topologies and sizes match.

### Layout Transient Simulation

<img src="aoi31-gate-layout-sim.png" width="500" alt="Layout Transient Simulation">

Post-layout simulation over 16 ns. The output is high from 0 to 7 ns and low from 7 to 16 ns, matching the schematic.

### Gate Layout SPICE Deck

<img src="aoi31-gate-layout-spice-deck.png" width="500" alt="Gate Layout SPICE Deck">

The eight extracted transistors with AS/AD/PS/PD values and the transient stimulus.

---

[← Back to main README](../README.md)
