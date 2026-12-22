<div align="center">

# ⚡ Sky130 Bootstrapped Sample-and-Hold + Zero-Overshoot Buffer

### A 0.2 V – 1.4 V track-and-hold that stays linear, quiet and fast — drawn, simulated and verified 100 % open-source.

[![Chipalooza](https://img.shields.io/badge/Chipalooza-Challenge%20%234-8A2BE2?style=for-the-badge)](https://github.com/joeljobyk/sky130_bootstrapped_sh)
[![PDK](https://img.shields.io/badge/PDK-SKY130A-0A7E8C?style=for-the-badge)](https://github.com/google/skywater-pdk)
[![Simulator](https://img.shields.io/badge/Simulator-ngspice-F5A623?style=for-the-badge)](https://ngspice.sourceforge.io/)
[![Schematic](https://img.shields.io/badge/Schematic-Xschem-2E8B57?style=for-the-badge)](https://xschem.sourceforge.io/)
[![License](https://img.shields.io/badge/License-Apache%202.0-blue?style=for-the-badge)](LICENSE)

<br>

<img src="images/final_out_plot.svg" alt="Full S&H plus buffer: 100 kHz sine sampled at 1 MHz" width="88%">

<sub><b>The whole story in one picture:</b> a 100 kHz sine (smooth trace) is sampled at 1 MHz by the bootstrapped switch and re-driven by the Miller buffer (staircase) — flat tracking from 0.2 V to 1.4 V.</sub>

</div>

---

## At a Glance

<div align="center">

| 🔋 S&H core current | 📉 5 µs hold droop | 🎯 Signal range | 🌊 Buffer overshoot |
| :---: | :---: | :---: | :---: |
| **0.21 µA** @ 1.8 V | **0.020 mV** (27 °C) | **0.2 – 1.4 V** | **0** / **0** (over / under) |

</div>

* **Two supply domains, one clean signal chain** — a 1.8 V bootstrapped sampler feeding a 3.3 V Miller OTA buffer.
* **Gate-voltage bootstrapping** keeps `V_GS` of the sampling switch nearly constant, so on-resistance stays flat across the whole input swing.
* **Half-size dummy switch** cancels clock-feedthrough / charge-injection pedestal at the hold capacitor.
* **Real PDK passives** (`res_high_po_0p69`, `cap_mim_m3_1`) in the compensation network — not ideal parts.
* **Everything reproducible**: Xschem schematics, ngspice decks and plot-export scripts are all in the repo.

---

## Table of Contents

1. [Architecture](#architecture)
2. [How the Bootstrap Works](#how-the-bootstrap-works)
3. [Schematics](#schematics)
4. [Simulations & Plots](#simulations--plots)
5. [Results Scorecard](#results-scorecard)
6. [PVT Corner Verification](#pvt-corner-verification)
7. [Transistor & Component Sizing](#transistor--component-sizing)
8. [Repository Structure](#repository-structure)
9. [Reproduce Everything](#reproduce-everything)
10. [Roadmap](#roadmap)
11. [Notes for Reviewers](#notes-for-reviewers)
12. [License](#license)

---

## Architecture

The design is split into two power domains so the full **0.2 V – 1.4 V** analog swing is covered without clipping and without over-stressing thin-oxide gates.

```mermaid
flowchart LR
    VIN(["VIN<br/>0.2 – 1.4 V sine"]) --> SH
    CLK(["CLK<br/>1 MHz, 0 – 1.8 V"]) --> SH
    subgraph D1["1.8 V domain  (VDD1)"]
        SH["Bootstrapped S&H<br/><b>boot_sh_1v8</b><br/>XNM16 + dummy + C2"]
    end
    SH -- "Vsample" --> BUF
    subgraph D2["3.3 V domain  (VDD)"]
        BUF["Two-stage Miller OTA<br/><b>miller_buffer</b><br/>unity-gain follower"]
    end
    BUF --> VOUT(["VOUT"])
    VOUT --> LOAD["10 pF ∥ 100 kΩ"]
```

### 1 · Bootstrapped Sample-and-Hold (`boot_sh_1v8`, `VDD1 = 1.8 V`)

* Classic gate-bootstrapping network (`C1 = 1.0 pF`) holds the sampling switch's gate-to-source voltage nearly constant across the input swing, keeping on-resistance flat.
* Thick-oxide 5 V devices (`g5v0d10v5`, `L = 0.5 µm`) are used on every node exposed to the boosted gate voltage.
* Half-size dummy NMOS (`XNM_dum`, `W = 5.0 µm`) driven by `CLK_bar` sits beside `XNM16` (`W = 10.0 µm`) to suppress clock-feedthrough and charge-injection pedestal on the hold capacitor (`C2 = 1.0 pF`).
* An internal CMOS inverter generates the complementary `CLK_bar`.

### 2 · Unity-Gain Output Buffer (`buff_block` / `miller_buffer`, `VDD = 3.3 V`)

* Two-stage PMOS-input Miller OTA built from **5 V (`g5v0d10v5`)** devices, so the input common-mode range covers **0.2 V – 1.4 V** cleanly.
* Diff-pair bulk pins are tied to the tail node (`ntail`) to remove body-effect threshold shift.
* Miller compensation uses real PDK devices: `sky130_fd_pr__res_high_po_0p69` (≈ 1.001 kΩ) and `sky130_fd_pr__cap_mim_m3_1` (≈ 3.5 pF, 4 matched unit cells).
* Drives a heavy **10 pF ∥ 100 kΩ** load with **zero overshoot and zero undershoot**.

> **Design note:** the S&H core draws only **0.21 µA** on the 1.8 V rail. The Miller buffer uses the 3.3 V analog supply at **591 µA** average — the price paid for clean, zero-overshoot settling into 10 pF.

---

## How the Bootstrap Works

The sampler runs a two-phase cycle controlled by `CLK` / `CLK_bar` (derived from the netlist):

| Phase | Clock | What happens | Result |
| :--- | :---: | :--- | :--- |
| **Pre-charge / Hold** | `CLK = 0` | `XNM14` discharges the bottom plate (`vm → 0`); `XNM19` + `XNM17` pull the switch gate `vg` low; `XPM0` turns on and charges `vp → VDD`; `XPM1` keeps `XPM2` off | `C1` holds ≈ **VDD** across it; `XNM16` is **off** → the sample is held on `C2` |
| **Track / Bootstrap** | `CLK = 1` | The transmission gate (`XPM5` / `XNM18`) puts `VIN` on the bottom plate (`vm = VIN`); `XPM3` / `XNM15` hand `VIN` to `XPM2`'s gate, so `XPM2` connects `vp` to `vg` | Gate rides at **≈ VIN + VDD**, so `V_GS` of `XNM16` stays ~constant → flat `R_on` |

The plot below shows the boosted gate node (`net3`, upper trace) climbing together with the input while the clock toggles:

<p align="center">
  <img src="images/vg_plot.svg" alt="Boosted gate voltage tracks the input" width="85%"><br>
  <sub><b>Gate boost.</b> The switch-gate node follows VIN with an almost constant offset — the signature of a working bootstrap.</sub>
</p>

---

## Schematics

Every schematic is an editable **Xschem** source in [`xschem/`](xschem/) and an exported vector image in [`images/`](images/).

### Combined Transistor-Level Schematic (S&H + Buffer)

<p align="center">
  <img src="images/final_schematic.svg" alt="Combined transistor-level schematic of the S&H and the Miller buffer" width="100%"><br>
  <sub><code>xschem/final.sch</code> — the full chain exactly as simulated.</sub>
</p>

### Top-Level Hook-Up (Symbols & Sources)

<p align="center">
  <img src="images/final_circuit_symbol.svg" alt="Top-level symbol view with supplies, clock and input source" width="90%"><br>
  <sub><code>xschem/final_symbol.sch</code> — <code>boot_sh_1v8</code> → <code>buff_block</code>, with <code>VDD1 = 1.8 V</code>, <code>VDD = 3.3 V</code>, the 1 MHz clock and the 100 kHz sine source.</sub>
</p>

### Standalone Blocks

<table>
  <tr>
    <th align="center">Bootstrapped S&amp;H (1.8 V)</th>
    <th align="center">Miller Buffer (3.3 V)</th>
  </tr>
  <tr>
    <td align="center"><img src="images/boot_sh_1v8.svg" alt="Bootstrapped S&H schematic" width="100%"><br><sub><code>xschem/boot_sh_1v8.sch</code></sub></td>
    <td align="center"><img src="images/miller_buffer_sch.svg" alt="Miller buffer schematic" width="100%"><br><sub><code>xschem/buff_block.sch</code></sub></td>
  </tr>
</table>

---

## Simulations & Plots

All results are **ngspice transient runs** on the **SKY130A** PDK (`tt`, 27 °C unless stated). Stimulus: **100 kHz sine** (`0.8 V ± 0.6 V`) sampled by a **1 MHz, 0–1.8 V clock**.

### 1 · Full Chain: Input vs Sampled vs Buffered Output

<p align="center">
  <img src="images/final_out_plot.svg" alt="VIN, Vsample and VOUT for the full S&H plus buffer" width="90%"><br>
  <sub><b>What to look for:</b> <code>v(vin)</code> (smooth) vs <code>v(vsample)</code> and <code>v(vout)</code> (staircase). The buffer reproduces the held sample with no visible overshoot across the entire 0.2 – 1.4 V range.</sub>
</p>

### 2 · Clock vs Input vs Buffered Output

<p align="center">
  <img src="images/final_clk_plot.svg" alt="Clock, input and buffered output on one plot" width="90%"><br>
  <sub><b>What to look for:</b> each 1 MHz clock edge (red) updates one step of the output staircase (gold) — clean, evenly spaced acquisition.</sub>
</p>

### 3 · Standalone S&H Output

<p align="center">
  <img src="images/vout_plot.svg" alt="Standalone bootstrapped S&H, input vs output" width="90%"><br>
  <sub><b>What to look for:</b> the 1.8 V sampler on its own already tracks the full 0.2 – 1.4 V swing — the buffer is only there to drive the load.</sub>
</p>

### 4 · Buffer Large-Signal Step (0.2 V ⇄ 1.4 V)

<p align="center">
  <img src="images/miller_buffer_plot.svg" alt="Miller buffer tracking a 0.2 V to 1.4 V pulse" width="90%"><br>
  <sub><b>What to look for:</b> a hard 0.2 → 1.4 V pulse into <b>10 pF ∥ 100 kΩ</b> settles with <b>no overshoot and no undershoot</b> on either edge — the reason for the large <code>Cc</code> + <code>Rz</code> compensation.</sub>
</p>

---

## Results Scorecard

Simulated with `spice/final_schematic_run.spice` (`tt`, 27 °C unless noted).

| Parameter | Proposal target | Simulated result | Status |
| :--- | :---: | :---: | :---: |
| **Input / output range** | `0.2 – 1.4 V` | **`0.2 – 1.4 V`** — clean, flat tracking | ✅ |
| **S&H current** (`1.8 V`, `VDD1`) | — | **`0.21 µA`** avg | ✅ |
| **Buffer current** (`3.3 V`, `VDD`) | `150` typ / `300` max µA | **`591 µA`** avg | ⚠️ above target — deliberate trade for zero-overshoot drive into 10 pF |
| **5 µs hold droop** (27 °C) | `0.1` typ / `0.5` max mV | **`0.020 mV`** (identical on `Vsample` and `VOUT`) | ✅ |
| **5 µs hold droop** (110 °C) | `0.5` max mV | **`0.163 mV`** (`Vsample`) / **`0.164 mV`** (`VOUT`) | ✅ |
| **Error near LOW** (`0.2 V`) | `±2` typ / `±10` max mV | **`−1.14 mV`** (`Vsample`) / **`−7.94 mV`** (`VOUT`) | ✅ inside max |
| **Error near HIGH** (`1.4 V`) | `±2` typ / `±10` max mV | **`−8.77 mV`** (`Vsample`) / **`−12.95 mV`** (`VOUT`) | ⚠️ `Vsample` inside max; `VOUT` ≈ 3 mV outside — tuning candidate |
| **THD** (100 kHz sine, 1 MHz clk) | `60` min / `70` typ dB | *pending sampled-point FFT* | 🕒 raw staircase `fourier` reports `6.32 %` because of the inherent 900 kHz sampling image |

> ✅ meets spec · ⚠️ outside a target or only partly inside · 🕒 pending — all values come straight from the ngspice runs in [`spice/`](spice/).

---

## PVT Corner Verification

Peak of `VOUT` for a **1.4 V** peak input across process and temperature:

| Corner | 27 °C | 110 °C |
| :---: | :---: | :---: |
| `tt` | **1.3958 V** | **1.3943 V** |
| `ff` | **1.3940 V** | **1.3923 V** |
| `ss` | **1.3974 V** | **1.3961 V** |
| `sf` | **1.3942 V** | — |
| `fs` | **1.3976 V** | — |

Total `vpeak` spread over all 8 runs: **5.3 mV** (1.3923 V → 1.3976 V).

---

## Transistor & Component Sizing

<details open>
<summary><b>1 · Bootstrapped S&amp;H</b> (<code>boot_sh_1v8</code>, <code>VDD1 = 1.8 V</code>)</summary>

<br>

| Device | SKY130 Model | `W` (µm) | `L` (µm) | `mult` | Notes |
| :--- | :--- | :---: | :---: | :---: | :--- |
| `XNM16` | `nfet_g5v0d10v5` | `10.0` | `0.50` | `1` | Main sampling switch |
| `XNM_dum` | `nfet_g5v0d10v5` | `5.0` | `0.50` | `1` | Half-size dummy cancellation switch (`G = CLK_bar`) |
| `XPM0` | `pfet_g5v0d10v5` | `12.0` | `0.50` | `1` | Bootstrap precharge/isolate (`B = vp`) |
| `XPM2` | `pfet_g5v0d10v5` | `8.0` | `0.50` | `1` | Gate boost pass switch (`B = vp`) |
| `XPM1` | `pfet_g5v0d10v5` | `3.0` | `0.50` | `1` | Pull-up reset switch |
| `XNM17` | `nfet_g5v0d10v5` | `6.0` | `0.50` | `1` | Cascode discharge device |
| `XPM5` | `pfet_01v8` | `12.0` | `0.15` | `1` | Transmission-gate PMOS |
| `XNM18` | `nfet_01v8` | `6.0` | `0.15` | `1` | Transmission-gate NMOS |
| `XNM14` | `nfet_01v8` | `6.0` | `0.15` | `1` | Bottom-plate discharge NMOS |
| `XPM3` | `pfet_01v8` | `3.0` | `0.15` | `1` | Control inverter PMOS |
| `XNM15` | `nfet_01v8` | `2.0` | `0.15` | `1` | Control inverter NMOS |
| `XNM19` | `nfet_01v8` | `4.0` | `0.15` | `1` | Discharge-enable NMOS |
| `XMP` / `XMN` | `pfet_01v8` / `nfet_01v8` | `2.0` / `1.0` | `0.15` | `1` | Internal `CLK` → `CLK_bar` inverter |
| `C1` | Ideal / MIM (layout) | — | — | — | `1.0 pF` bootstrap capacitor |
| `C2` | Ideal / MIM (layout) | — | — | — | `1.0 pF` hold capacitor |

</details>

<details open>
<summary><b>2 · Miller Output Buffer</b> (<code>miller_buffer</code>, <code>VDD = 3.3 V</code>)</summary>

<br>

*All transistors are 5 V `g5v0d10v5` devices. Device names match `xschem/final.sch`.*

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
| `XR3` | `res_high_po_0p69` | `0.69` | `1.24` | `1` | ≈ `1.001 kΩ` nulling resistor (`B = 0`) |
| `XC4` | `cap_mim_m3_1` | `20.7` | `20.7` | `MF = 4` | ≈ `3.5 pF` Miller compensation cap (4 unit cells) |
| `C3` / `R2` | Testbench load | — | — | — | `10 pF` ∥ `100 kΩ` |

</details>

---

## Repository Structure

```text
sky130_bootstrapped_sh/
├── LICENSE                # Apache License 2.0
├── README.md              # You are here
├── xschem/                # Editable schematics
│   ├── boot_sh_1v8.sch    #   bootstrapped S&H
│   ├── buff_block.sch     #   Miller buffer
│   ├── final.sch          #   combined S&H + buffer
│   └── final_symbol.sch   #   top-level symbol view
├── spice/                 # Runnable ngspice decks
│   ├── boot_sh_1v8_run.spice / _export.spice
│   ├── miller_buffer_run.spice / save_buffer_plot.spice
│   ├── buffer_accurate_tb.spice
│   └── final_schematic_run.spice / _save_plots.spice
└── images/                # Exported SVG schematics & waveform plots
```

---

## Reproduce Everything

Simulations were run with **ngspice** inside **IIC-OSIC-TOOLS** using the **SKY130A** PDK (`sky130.lib.spice`):

```bash
git clone https://github.com/joeljobyk/sky130_bootstrapped_sh
cd sky130_bootstrapped_sh/spice

ngspice boot_sh_1v8_run.spice        # standalone bootstrapped S&H
ngspice miller_buffer_run.spice      # standalone Miller buffer (PDK R & MIM cap)
ngspice buffer_accurate_tb.spice     # buffer testbench with ideal Rz / Cc
ngspice final_schematic_run.spice    # combined S&H + buffer transient
```

Re-export the SVG plots:

```bash
ngspice -b boot_sh_1v8_export.spice          # vout_plot.svg, vg_plot.svg
ngspice -b save_buffer_plot.spice            # miller_buffer_plot.svg
ngspice -b final_schematic_save_plots.spice  # final_out_plot.svg, final_clk_plot.svg
```

> The decks reference `/foss/pdks/sky130A/...` and `/foss/designs/chipalooza_sh/` (the IIC-OSIC-TOOLS layout). Adjust those paths if you run elsewhere.

Open the schematics with `xschem xschem/final.sch`.

---

## Roadmap

- [x] Bootstrapped S&H, transistor-level, simulated across 8 PVT runs
- [x] Zero-overshoot Miller buffer with real PDK resistor and MIM capacitor
- [x] Combined S&H + buffer schematic, plots and scripts published
- [ ] Tune stage-1 / stage-2 sizing to bring the `1.4 V` error inside `±10 mV` on `VOUT` and reduce buffer current toward the `300 µA` target
- [ ] Add a coherent **sampled-point FFT** script for true THD (`1 MHz` input, `10 MHz` clock)
- [ ] Custom layout in **Magic / KLayout** (isolated N-well for `XM1` / `XM2`, unit-matched `XM5` / `XM6` / `XM7` array with dummies)
- [ ] **DRC**, **LVS** and **PEX** post-layout simulation

---

## Notes for Reviewers

* **Honest status:** the scorecard flags the two places where the design misses a target (buffer current, `VOUT` error at `1.4 V`) and the one check still pending (THD). Nothing is hidden behind averages.
* **Why 5 V devices in the buffer?** They give the PMOS-input stage the headroom to cover `0.2 – 1.4 V` common-mode on a 3.3 V rail without losing the input pair.
* **Why a dummy switch?** `XNM_dum` (half of `XNM16`, driven by `CLK_bar`) is a cheap, first-order cancellation of charge injection; it is the main lever on pedestal error.
* **Everything open:** Xschem + ngspice + SKY130A — no proprietary tools anywhere in the flow.

---

## License

Released under the **Apache License 2.0** — see [`LICENSE`](LICENSE).

<div align="center">

Designed by [@joeljobyk](https://github.com/joeljobyk) for **Chipalooza Challenge #4** · ⭐ if you like open-source analog design

</div>
