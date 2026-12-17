
# CMOS AOI31 Logic Gate VLSI Design

A transistor-level CMOS design of the 4-input combinational function **f = NOT(A·B·C + D)**, which is an AND-OR-INVERT (AOI31) gate. It was designed in a 50 nm short-channel process with a 1 V supply. The project covers each stage of the full-custom design flow: transistor characterisation, schematic capture, physical layout, DRC/ERC/NCC verification, and SPICE simulation of the schematic and the extracted layout.

Designed in **Electric VLSI 9.08** and simulated in **LTspice XVII** with the `N_50n` and `P_50n` BSIM4 models.

---

## Demo / Images

### Gate Layout

<img src="docs/aoi31-gate-layout.png" width="500" alt="Electric layout of the AOI31 gate with shared vertical polysilicon gates, PMOS row above NMOS row and metal-2 strap">

### Gate Schematic

<img src="docs/aoi31-gate-schematic.png" width="500" alt="Transistor-level schematic of f = NOT(ABC + D) in Electric with PMOS pull-up and NMOS pull-down networks">

### Layout Simulation — All 16 Input Combinations

<img src="docs/aoi31-gate-layout-sim.png" width="500" alt="LTspice transient simulation of the extracted layout showing inputs A to D and output over 16 ns">

### NMOS IDS–VDS Characteristics

<img src="docs/nmos-ids-vds-schematic-sim.png" width="500" alt="LTspice IDS-VDS curves of the 20/2 NMOS for VGS from 0 to 1 V">

All 22 schematics, layouts, simulation plots, netlists and verification logs are in the [documentation folder](docs/README.md).

---

## Design Specification

| Parameter | Value |
|---|---|
| Logic function | f = NOT(A·B·C + D) |
| Process | 50 nm short-channel (scale factor 50 nm) |
| Supply voltage | 1 V |
| NMOS size | L = 0.1 µm, W = 1 µm (drawn 20/2), model `N_50n` |
| PMOS size | L = 0.1 µm, W = 2 µm (drawn 40/2), model `P_50n` |
| Transistor count | 8 (4 NMOS, 4 PMOS) |

### Transistor Sizing

Electric takes transistor dimensions as drawn sizes in units of the scale factor:

```text
Drawn size = Physical size ÷ 0.05 µm

NMOS: L = 0.1 ÷ 0.05 = 2,  W = 1 ÷ 0.05 = 20   → 20/2
PMOS: L = 0.1 ÷ 0.05 = 2,  W = 2 ÷ 0.05 = 40   → 40/2
```

The PMOS is twice as wide as the NMOS because, in this process, hole current per unit width is roughly half the electron current (about 300 µA/µm vs 600 µA/µm). Doubling the width roughly balances the pull-up and pull-down strengths.

---

## How It Works

### 1. Pull-Down Network (NMOS)

The pull-down network implements the complement of the output:

```text
NOT f = A·B·C + D
```

An AND becomes series transistors and an OR becomes parallel transistors. NMOS A, B and C are in series between the output and ground, and NMOS D sits in parallel with that stack.

### 2. Pull-Up Network (PMOS)

The pull-up network is the dual of the pull-down network (series ↔ parallel), from De Morgan's theorem:

```text
f = NOT(A·B·C + D) = (NOT A + NOT B + NOT C) · NOT D
```

PMOS A, B and C are in parallel, and that group is in series with PMOS D between VDD and the output.

### 3. Netlist

| Device | Drain | Gate | Source | Role |
|---|---|---|---|---|
| Mnmos@4 | out | A | net@41 | Series stack, top |
| Mnmos@7 | net@41 | B | net@12 | Series stack, middle |
| Mnmos@8 | net@12 | C | gnd | Series stack, bottom |
| Mnmos@9 | out | D | gnd | Parallel with stack |
| Mpmos@5 | vdd | D | net@3 | Series with parallel group |
| Mpmos@6, @7, @8 | net@3 | A, B, C | out | Parallel group |

### 4. Layout

The layout follows the style of a standard-cell NAND:

- **Power rails:** an N-well contact strip at the top (`vdd`) and a P-well contact strip at the bottom (`gnd`)
- **Shared gates:** four vertical polysilicon gates in the order D, A, B, C. Each one runs through both rows, so every input drives one NMOS and one PMOS
- **Shared diffusion:** adjacent transistors share source/drain contacts, giving one continuous diffusion per row (five contacts for four transistors) and a smaller cell
- **NMOS row:** `gnd | D | out | A | n1 | B | n2 | C | gnd`
- **PMOS row:** `vdd | D | x | A | out | B | x | C | out`
- **Routing:** a metal-2 strap joins the two internal `x` nodes and crosses over the metal-1 `out` wire running between the rows
- **Inputs:** metal-1 to poly contacts below the NMOS row, so no poly crosses a power rail
- **Well contacts:** an extra P-well contact to the right of the NMOS row, needed to pass the well check

---

## Design Flow

### 1. Transistor Characterisation

I built single-transistor test cells (`nmos_iv`, `pmos_iv`) and swept them in LTspice to confirm the device models and sizes before designing the gate.

### 2. Gate Schematic

I drew the 8-transistor gate as `gate_sch{sch}` and checked its connectivity against the netlist Electric generated.

### 3. Schematic Simulation

I drove the inputs with pulse sources whose periods double from A to D, so that they count through all 16 input combinations in 16 ns.

### 4. Physical Layout

I drew layout views for both test transistors and the full gate, each with the same export names as its schematic.

### 5. Layout Verification and Simulation

Every layout passed DRC, the ERC well check and NCC against its schematic. I then re-simulated the extracted layout netlists and compared them with the schematic results.

---

## Verification Results

| Cell | DRC | ERC Well Check | NCC (Schematic vs Layout) |
|---|---|---|---|
| `nmos_iv` | 0 errors, 0 warnings | No well errors | Exports, topologies and sizes match |
| `pmos_iv` | 0 errors, 0 warnings | No well errors | Exports, topologies and sizes match |
| `gate_sch` | 0 errors, 0 warnings | No well errors | Exports, topologies and sizes match |

---

## Simulation Results

### Transistor Characteristics (VDS or VSD = 1 V)

| Gate Voltage (V) | 0 | 0.2 | 0.4 | 0.6 | 0.8 | 1.0 |
|---|---|---|---|---|---|---|
| NMOS IDS (µA) | ≈ 0 | ≈ 0 | ≈ 11 | ≈ 71 | ≈ 151 | ≈ 228 |
| PMOS ISD (µA) | ≈ 0 | ≈ 0 | ≈ 10 | ≈ 60 | ≈ 129 | ≈ 197 |

The layout simulations reproduced the schematic values, which confirms that the layouts realise the same 20/2 NMOS and 40/2 PMOS.

### Gate Truth Table

Both the schematic and the extracted layout gave the correct output for all 16 input combinations:

| D C B A | f | | D C B A | f |
|---|---|---|---|---|
| 0000 | 1 | | 1000 | 0 |
| 0001 | 1 | | 1001 | 0 |
| 0010 | 1 | | 1010 | 0 |
| 0011 | 1 | | 1011 | 0 |
| 0100 | 1 | | 1100 | 0 |
| 0101 | 1 | | 1101 | 0 |
| 0110 | 1 | | 1110 | 0 |
| 0111 | 0 | | 1111 | 0 |

The output goes low at 7 ns, when A = B = C = 1, and stays low from 8 ns to 16 ns while D = 1.

---

## Software

### Development Environment

- Electric VLSI 9.08
- LTspice XVII
- CMOSedu 50 nm BSIM4 models (`cmosedu_models.txt`)

### Project Files

| File | Description |
|---|---|
| `electric/cmos-aoi31-gate.jelib` | Electric library with the schematic and layout views of all three cells |
| `spice/nmos-iv.sp` | SPICE code for the NMOS IDS–VDS sweep |
| `spice/pmos-iv.sp` | SPICE code for the PMOS ISD–VSD sweep |
| `spice/aoi31-gate-truth-table.sp` | SPICE code for the 16-combination transient simulation |
| `docs/README.md` | All schematics, layouts, simulation plots, netlists and verification logs |

---

## Build & Run

### 1. Open the Design

1. Install Electric VLSI and LTspice
2. Open `electric/cmos-aoi31-gate.jelib` in Electric (File → Open Library)
3. Set the technology to `mocmos`, then open a cell such as `gate_sch{lay}`

### 2. Set Up the Models

1. Download `cmosedu_models.txt` from CMOSedu.com
2. Update the `.include` path in each cell's SPICE code to point to your copy

### 3. Verify

1. Run DRC with **F5**
2. Run the well check with **Tools → ERC → Check Wells**
3. Run NCC with **Tools → NCC → Schematic and Layout Views of Cell in Current Window**

### 4. Simulate

1. Run **Tools → Simulation (Spice) → Write Spice Deck** from a schematic or layout view
2. Open the generated deck in LTspice and run it
3. Plot `V(out)` with `V(a)`–`V(d)`, or `Id(...)` for the transistor test cells

---

## Results / Notes

### Successful Implementation

- Complementary 8-transistor AOI31 gate with correct logic for all 16 inputs
- Clean DRC, ERC and NCC on every layout
- Layout simulations that match the schematic simulations

### Observations

- Small spikes appear on `out` at input transitions. They come from capacitive coupling through the gate–drain capacitance into the unloaded output, die away in under 1 ns and never change the logic level
- LTspice reports PMOS drain current as negative in the layout deck, because current is measured into the drain node. `−Id(Mpmos@0)` was plotted to get ISD

### Limitations

- The output was simulated unloaded, so propagation delay under a realistic fan-out load was not measured
- Rise and fall times, power and noise margins were not characterised
- Only one sizing was evaluated; the series NMOS stack was not upsized to compensate for its higher resistance

### Future Improvements

- Add a load capacitance and measure tpHL, tpLH, rise and fall times
- Size the three-transistor series NMOS stack for equal worst-case pull-down strength
- Run a DC sweep to find the switching threshold and noise margins
- Compare against an equivalent gate built from standard NAND/NOR cells

---

## What I Learned

- Converting physical transistor dimensions into drawn sizes for a scalable process
- Deriving complementary pull-up and pull-down networks with series/parallel duality and De Morgan's theorem
- Reading NMOS and PMOS I–V characteristics: cut-off, linear region, saturation and channel-length modulation
- Drawing compact layouts with shared diffusion, shared poly gates, well contacts and multi-layer metal routing
- Verifying layouts with DRC, ERC well checks and NCC (layout-versus-schematic)
- Writing SPICE stimulus with nested DC sweeps and pulse sources for exhaustive truth-table testing
- Comparing schematic and post-layout simulation results

---

## Credits

Developed as part of an Electrical and Electronic Engineering VLSI design project.

**Software:**
- Electric VLSI 9.08
- LTspice XVII
- CMOSedu 50 nm BSIM4 models

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE) for details.
