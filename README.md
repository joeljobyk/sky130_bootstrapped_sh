# Sky130 Bootstrapped Sample-and-Hold with Output Buffer

**Chipalooza Challenge #4 (Chip Foundry Sky130)** — An open-source bootstrapped track-and-hold (sample-and-hold) circuit paired with a two-stage PMOS-input Miller OTA unity-gain output buffer, designed and verified in **Xschem** and **ngspice** using the **SKY130A** PDK.

---

## Architecture Overview

The design splits into two power domains to cover the full **0.2 V – 1.4 V** analog signal swing cleanly without clipping or overstressing thin-oxide gates:

1. **Bootstrapped Sample-and-Hold (`boot_sh_1v8`, `VDD1 = 1.8 V`):**
   * Uses a classic gate-voltage bootstrapping network (`C1 = 1.0 pF`) to hold the sampling switch gate-to-source voltage ($V_{GS}$) nearly constant across the input swing, keeping on-resistance flat.
   * Thick-oxide 5 V devices (`g5v0d10v5`, `L = 0.5 µm`) are used on all nodes exposed to the boosted gate voltage.
   * Includes a half-size dummy NMOS (`XNM_dum`, `W = 5.0 µm`) driven by `CLK_bar` alongside `XNM16` (`W = 10.0 µm`) to suppress clock-feedthrough and charge-injection pedestal errors on the hold capacitor (`C2 = 1.0 pF`).
   * Internal CMOS clock inverter generates complementary `CLK_bar`.
2. **Unity-Gain Output Buffer (`buff_block` / `miller_buffer`, `VDD = 3.3 V`):**
   * Two-stage PMOS-input Miller OTA built with **5 V (`g5v0d10v5`)** devices so the input common-mode range covers **0.2 V – 1.4 V** cleanly.
   * Diff-pair bulk (`B`) pins are tied to the tail node (`ntail`) to eliminate body-effect threshold shift.
   * Miller compensation uses real SKY130 PDK passive devices: `sky130_fd_pr__res_high_po_0p69` (`~1.001 kΩ`) and `sky130_fd_pr__cap_mim_m3_1` (`~3.5 pF`, 4 matched unit cells).
   * Drives a heavy **10 pF || 100 kΩ** output load with zero overshoot and zero undershoot.

> **Design Note for Reviewers:** The bootstrapped S&H core draws only **0.21 µA** on the **1.8 V** rail (`VDD1`). The Miller output buffer uses the **3.3 V** analog supply (`VDD`) at **591 µA** average to maintain rail-to-rail linearity and clean zero-overshoot settling into 10 pF.

---

## Repository Structure

```text
sky130_bootstrapped_sh/
├── LICENSE                # Apache License 2.0
├── README.md              # Design documentation, sizing tables & verified results
├── xschem/                # Editable Xschem schematics (.sch) and symbols (.sym)
├── spice/                 # Runnable ngspice simulation & plot-export scripts (.spice)
└── images/                # Exported vector schematics and waveform plots (.svg)
```

---

## Transistor & Component Sizing

### 1. Bootstrapped S&H (`boot_sh_1v8`, `VDD1 = 1.8 V`)

| Device | SKY130 Model | `W` (µm) | `L` (µm) | `mult` | Notes |
| :--- | :--- | :---: | :---: | :---: | :--- |
| `XNM16` | `nfet_g5v0d10v5` | `10.0` | `0.50` | `1` | Main sampling switch |
| `XNM_dum` | `nfet_g5v0d10v5` | `5.0` | `0.50` | `1` | Half-size dummy cancellation switch (`G = CLK_bar`) |
| `XPM0` | `pfet_g5v0d10v5` | `12.0` | `0.50` | `1` | Bootstrap precharge/isolate (`B = vp`) |
| `XPM2` | `pfet_g5v0d10v5` | `8.0` | `0.50` | `1` | Gate boost pass switch (`B = vp`) |
| `XPM1` | `pfet_g5v0d10v5` | `3.0` | `0.50` | `1` | Pull-up reset switch |
| `XNM17` | `nfet_g5v0d10v5` | `6.0` | `0.50` | `1` | Cascode discharge device |
| `XPM5` | `pfet_01v8` | `12.0` | `0.15` | `1` | Transmission gate PMOS |
| `XNM18` | `nfet_01v8` | `6.0` | `0.15` | `1` | Transmission gate NMOS |
| `XNM14` | `nfet_01v8` | `6.0` | `0.15` | `1` | Bottom-plate discharge NMOS |
| `XPM3` | `pfet_01v8` | `3.0` | `0.15` | `1` | Control inverter PMOS |
| `XNM15` | `nfet_01v8` | `2.0` | `0.15` | `1` | Control inverter NMOS |
| `XNM19` | `nfet_01v8` | `4.0` | `0.15` | `1` | Discharge enable NMOS |
| `XMP` / `XMN` | `pfet_01v8` / `nfet_01v8` | `2.0` / `1.0` | `0.15` | `1` | Internal `CLK` → `CLK_bar` inverter |
| `C1` | Ideal / MIM (layout) | — | — | — | `1.0 pF` bootstrap capacitor |
| `C2` | Ideal / MIM (layout) | — | — | — | `1.0 pF` hold capacitor |

### 2. Miller Output Buffer (`miller_buffer`, `VDD = 3.3 V`)

*(All transistors use 5 V `g5v0d10v5` devices. Device names match `final_schematic.sch`.)*

| Device | SKY130 Model | `W` (µm) | `L` (µm) | `mult` | Role |
| :--- | :--- | :---: | :---: | :---: | :--- |
| `Iref` | `isource` | — | — | — | `20 µA` bias reference current sink |
| `XM6` | `pfet_g5v0d10v5` | `12.0` | `1.0` | `1` | Diode-connected bias transistor (`20 µA`) |
| `XM5` | `pfet_g5v0d10v5` | `12.0` | `1.0` | `5` | Stage-1 tail current source (`100 µA`) |
| `XM7` | `pfet_g5v0d10v5` | `12.0` | `1.0` | `22` | Stage-2 active load (`440 µA`) |
| `XM1` | `pfet_g5v0d10v5` | `32.0` | `0.5` | `1` | Diff-pair inverting input (`G = VOUT`, `B = ntail`) |
| `XM2` | `pfet_g5v0d10v5` | `32.0` | `0.5` | `1` | Diff-pair non-inverting input (`G = Vsample`, `B = ntail`) |
| `XM3` | `nfet_g5v0d10v5` | `10.0` | `1.0` | `1` | Diode-connected active load (`B = 0`) |
| `XM4` | `nfet_g5v0d10v5` | `10.0` | `1.0` | `1` | Mirror active load (`B = 0`) |
| `XM8` | `nfet_g5v0d10v5` | `80.0` | `0.5` | `1` | Stage-2 common-source driver (`B = 0`) |
| `XR3` | `res_high_po_0p69` | `0.69` | `1.24` | `1` | `~1.001 kΩ` nulling resistor (`B = 0`) |
| `XC4` | `cap_mim_m3_1` | `20.7` | `20.7` | `MF=4` | `~3.5 pF` Miller compensation cap (4 unit cells) |
| `C3` / `R2` | Testbench load | — | — | — | `10 pF` \|\| `100 kΩ` |

---

## Verified Simulation Results (`final_schematic.spice`)

| Parameter | Proposal Target | Simulated Result | Notes |
| :--- | :---: | :---: | :--- |
| **Input / Output Range** | `0.2 – 1.4 V` | **`0.2 – 1.4 V`** | Clean flat tracking |
| **S&H Current (`1.8 V`, `VDD1`)** | — | **`0.21 µA`** avg | `tt`, `27 °C` |
| **Buffer Current (`3.3 V`, `VDD`)** | `150` typ / `300` max µA | **`591 µA`** avg | `3.3 V` analog supply, zero-overshoot drive |
| **5 µs Hold Droop (`0.1 MHz`, `27 °C`)** | `0.1` typ / `0.5` max mV | **`0.020 mV`** | Identical on `Vsample` and `VOUT` |
| **5 µs Hold Droop (`0.1 MHz`, `110 °C`)** | `0.5` max mV | **`0.163 mV`** (`Vsample`) / **`0.164 mV`** (`VOUT`) | Well within max spec at `110 °C` |
| **Error near LOW (`0.2 V`, `tt / 27 °C`)** | `±2` typ / `±10` max mV | **`−1.14 mV`** (`Vsample`) / **`−7.94 mV`** (`VOUT`) | Passes |
| **Error near HIGH (`1.4 V`, `tt / 27 °C`)** | `±2` typ / `±10` max mV | **`−8.77 mV`** (`Vsample`) / **`−12.95 mV`** (`VOUT`) | Minor post-review tuning candidate |
| **THD (`100 kHz` sine, `1 MHz` clk)** | `60` min / `70` typ dB | *Pending sampled-FFT* | Raw staircase `fourier` shows `6.32%` due to inherent `900 kHz` sampling image |

### PVT Corner Verification (`vpeak` for `1.4 V` peak input)

| Corner | Temperature | `vpeak` (`VOUT`) |
| :---: | :---: | :---: |
| `tt` | `27 °C` | **`1.3958 V`** |
| `ff` | `27 °C` | **`1.3940 V`** |
| `ss` | `27 °C` | **`1.3974 V`** |
| `sf` | `27 °C` | **`1.3942 V`** |
| `fs` | `27 °C` | **`1.3976 V`** |
| `tt` | `110 °C` | **`1.3943 V`** |
| `ss` | `110 °C` | **`1.3961 V`** |
| `ff` | `110 °C` | **`1.3923 V`** |

Total `vpeak` spread across all 8 corners and temperatures (`27 °C` to `110 °C`) is **`5.3 mV`**.

---

## Schematics & Waveforms

### Combined Transistor-Level Schematic

### Full S&H + Buffer Output (`100 kHz` Sine, `1 MHz` Clock)

### Clock vs. Input vs. Buffered Output

### Standalone Blocks

| Bootstrapped S&H (`1.8 V`) | Miller Buffer (`3.3 V`) |
| :---: | :---: |
|  |  |
|  |  |

---

## Reproducing the Simulations

All simulations were run with **ngspice** inside **IIC-OSIC-TOOLS** with the **SKY130A** PDK (`$PDK_ROOT/sky130A/libs.tech/ngspice/sky130.lib.spice`):

```bash
cd spice
ngspice boot_sh_1v8_run.spice       # Standalone bootstrapped S&H
ngspice miller_buffer_run.spice     # Standalone Miller buffer (PDK R & MIM cap)
ngspice final_schematic_run.spice   # Combined S&H + buffer transient simulation
```

To export SVG waveform plots:

```bash
ngspice -b boot_sh_1v8_export.spice
ngspice -b save_buffer_plot.spice
ngspice -b final_schematic_save_plots.spice
```

---

## Upcoming Milestones (Layout & Sign-Off)

* \[ \] Tune Stage-1/Stage-2 sizing if needed to bring `1.4 V` error inside `±10 mV` across corners
* \[ \] Add coherent **sampled-point FFT** script for true THD verification (`1 MHz` input, `10 MHz` clock)
* \[ \] Custom layout in **Magic / KLayout** (isolated N-well for `XM1`/`XM2`, unit-matched `XM5`/`XM6`/`XM7` array with dummies)
* \[ \] **DRC**, **LVS**, and **PEX** post-layout simulation

---

## License

This project is licensed under the **Apache License 2.0** — see [LICENSE](https://www.google.com/search?q=LICENSE) for details.
