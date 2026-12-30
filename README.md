<<<<<<< HEAD
# ALD_NPU (8-Neuron Dual-Core Zynq NPU)

8-Neuron Neural Processing Unit (NPU) accelerator for the **Advanced Logic Design** Exam Project, targeting the **Xilinx Zynq-7000 (`xc7z020clg484-1` / Digilent ZedBoard)**.

The system pairs **two 4-neuron VHDL AXI4-Lite IP cores** (`npu_4n_0` + `npu_4n_1` = **8 physical hardware neurons**) with a **dual-core Cortex-A9 bare-metal AMP C FSM** running across both Zynq cores (`ps7_cortexa9_0` + `ps7_cortexa9_1`).

---

## Hardware Architecture Overview

Each `npu_4n` peripheral implements 4 parallel neurons (`NUM_NEURONS = 4`), instantiated twice in [NPU_Block_Design.bd](file:///C:/Users/david/NPU-Advanced-Logic-Design/vivado/NPU/NPU.srcs/sources_1/bd/NPU_Block_Design/NPU_Block_Design.bd) behind a 2-master AXI SmartConnect (`axi_smc`, `NUM_MI = 2`) on `M_AXI_GP0`:

* **`npu_4n_0` (`0x43C0_0000`, 64 KB)** — Neurons `0..3`, driven by **Core 0 (`ps7_cortexa9_0`)**
* **`npu_4n_1` (`0x43C1_0000`, 64 KB)** — Neurons `4..7`, driven by **Core 1 (`ps7_cortexa9_1`)**

Inside each neuron:
1. **Multiply-Accumulate (`mac.vhd`)**:
   - Multiplies an 8-bit signed weight (`W`, `int8`) by an 8-bit signed input activation (`X`, `int8`) using a dedicated `DSP48E1` slice (`MREG = 1`, `PREG = 1`).
   - Accumulates the 16-bit product into a 32-bit signed accumulator (`acc`, `int32`), or loads a 32-bit signed bias (`B`, `int32`) when `LOAD_B = '1'`.
2. **Rectified Linear Unit (`relu.vhd`)**:
   - Clamps negative 32-bit signed accumulator results (`MSB = '1'`) to `0`, passing positive values unchanged (`O = max(0, acc)`).
3. **Neuron Wrapper (`neuron.vhd`)**:
   - Connects the `mac` unit (`pre_act`) to the `relu` activation unit (`O`).
4. **AXI4-Lite Slave Interface (`npu_4n_slave_lite_v1_0_npu_4n.vhd` / `npu_4n.vhd`)**:
   - Broadcasts the 8-bit input `X` to all 4 neurons and unpacks a 32-bit weight word (`WPACK`) into four 8-bit weights (`W0..W3`), triggering a single-cycle MAC step across all 4 neurons simultaneously upon writing `WPACK`.
   - Holds off `BVALID` until the DSP48E1 pipeline settles so post-ReLU results (`RES0..RES3`) are immediately readable after `NPU_4N_Step()`.

### Implemented Vivado 2025.2 Metrics (`impl_1` Routed @ 100.000 MHz)
* **Timing:** `WNS = +1.899 ns`, `WHS = +0.062 ns`, `WPWS = +4.020 ns` (`0` failing endpoints across `4131` setup/hold endpoints)
* **Utilization:** `8 DSP48E1` slices (`4` in `npu_4n_0` + `4` in `npu_4n_1`), `1140` Slice LUTs (`2.14%`), `1430` Slice Registers (`1.34%`), `0` latches

---

## AXI4-Lite Register Map (`npu_4n_0`: `0x43C0_0000`, `npu_4n_1`: `0x43C1_0000`)

| Offset | Register Name | Access | Width | Description |
| :---: | :--- | :---: | :---: | :--- |
| `0x00` | `CTRL` (`slv_reg0`) | R/W | 32-bit | Bit `[0]`: `N_RST` (`0` = synchronous reset of all 4 neurons, `1` = enable). |
| `0x04` | `X_INPUT` (`slv_reg1`) | R/W | 32-bit | Bits `[7:0]`: Signed 8-bit input activation `X` shared by all 4 neurons. |
| `0x08` | `WPACK` (`slv_reg2`) | R/W | 32-bit | Packed signed 8-bit weights `{W3[31:24], W2[23:16], W1[15:8], W0[7:0]}`. Writing triggers 1 MAC cycle on all 4 neurons. |
| `0x0C` | `SCRATCH` (`slv_reg3`) | R/W | 32-bit | Reserved / general-purpose scratch register. |
| `0x10` | `BIAS0` (`slv_reg4`) | R/W | 32-bit | Signed 32-bit bias `B0` for Neuron 0. Writing loads `B0` into Neuron 0's accumulator. |
| `0x14` | `BIAS1` (`slv_reg5`) | R/W | 32-bit | Signed 32-bit bias `B1` for Neuron 1. Writing loads `B1` into Neuron 1's accumulator. |
| `0x18` | `BIAS2` (`slv_reg6`) | R/W | 32-bit | Signed 32-bit bias `B2` for Neuron 2. Writing loads `B2` into Neuron 2's accumulator. |
| `0x1C` | `BIAS3` (`slv_reg7`) | R/W | 32-bit | Signed 32-bit bias `B3` for Neuron 3. Writing loads `B3` into Neuron 3's accumulator. |
| `0x20` | `RES0` | RO | 32-bit | Post-ReLU 32-bit signed output `O0` of Neuron 0. |
| `0x24` | `RES1` | RO | 32-bit | Post-ReLU 32-bit signed output `O1` of Neuron 1. |
| `0x28` | `RES2` | RO | 32-bit | Post-ReLU 32-bit signed output `O2` of Neuron 2. |
| `0x2C` | `RES3` | RO | 32-bit | Post-ReLU 32-bit signed output `O3` of Neuron 3. |

---

## Dual-Core Bare-Metal AMP Software & C FSM

### AMP DDR Memory Map (ZedBoard 512 MB DDR3)

| Region | Base Address | Size | Purpose |
| :--- | :---: | :---: | :--- |
| **Core 0 DDR (`npu_cpu0`)** | `0x0010_0000` | `0x0FF0_0000` (255 MB) | Code/data/stack for `ps7_cortexa9_0` (`npu_4n_0` + UART1 console + master dispatcher). |
| **Core 1 DDR (`npu_cpu1`)** | `0x1000_0000` | `0x0FF0_0000` (255 MB) | Code/data/stack for `ps7_cortexa9_1` (compiled with `-DUSE_AMP=1`, `stdin/stdout = none`). |
| **Shared IPC (`NPU_IPC`)** | `0x1FF0_0000` | `0x0010_0000` (1 MB) | Non-cacheable (`NORM_NONCACHE`) `npu_ipc_t` control block for Core 0 ↔ Core 1 handshakes and Neuron `4..7` parameters/results. |

### Per-Core Hardware Control FSM (`sw/common/npu_fsm.c`)

Both Core 0 and Core 1 execute the same explicit state machine (`npu_fsm_tick()` / `npu_fsm_run_blocking()`) against their dedicated AXI4-Lite peripheral:

```text
NPU_FSM_IDLE ──(npu_fsm_start)──▶ NPU_FSM_RESET ──▶ NPU_FSM_LOAD_BIAS ──▶ NPU_FSM_STREAM_MAC ──▶ NPU_FSM_READ_OUT ──▶ NPU_FSM_DONE
                                    (Reset +         (Write BIAS0..3)     (Stream X + WPACK       (Read RES0..3)
                                     Enable)                               for k = 0..num_inputs-1)
```

* **Core 0 (`sw/cpu0/main_cpu0.c`)** initializes `NPU_IPC`, wakes Core 1 via `0xFFFFFFF0`, triggers Core 1 via sequence-numbered IPC jobs (`job_seq` / `done_seq` + `SEV`), runs `npu_4n_0` (`N0..N3`) in parallel, merges all 8 outputs, and verifies two full 8-neuron layers against a pure-C golden reference over UART1 (`115200` baud).
* **Core 1 (`sw/cpu1/main_cpu1.c`)** runs silent (`stdin`/`stdout = none`, `-DUSE_AMP=1` so L2CC/SCU init is skipped), polls `NPU_IPC`, and executes `npu_fsm` against `npu_4n_1` (`N4..N7`) in lockstep with Core 0.

---

## Building & Launching in Vitis Unified IDE (2025.2)

> **Prerequisite:** Building bare-metal Cortex-A9 ELFs requires the **Vitis Embedded Development** components (`arm-none-eabi-gcc` and Zynq platform emulation files) to be installed alongside Vivado via the AMD Unified Installer (a Vitis-for-HLS-only installation lacks `arm-none-eabi-gcc` and `data/emulation/platforms/zynq`).

### Option A: Automated Build & FPGA Launch Scripts
Once Vitis Embedded Development is installed, run from the repository root:
```bat
sw\build_vitis.bat
```
This checks the toolchain prerequisites, builds `npu_8n_platform` from `npu_4n/hw/npu_4n.xsa`, configures `standalone_ps7_cortexa9_1` with `-DUSE_AMP=1` and `none` UART, partitions the DDR linker scripts for `npu_cpu0` (`0x00100000`) and `npu_cpu1` (`0x10000000`), imports `sw/`, and compiles both ELFs (`npu_cpu0/build/*.elf` and `npu_cpu1/build/*.elf`).

To program the ZedBoard bitstream (`npu_4n/hw/sdt/npu_4n.bit`), run `ps7_init`, and launch both ELFs on Core 0 and Core 1 over JTAG (with a UART terminal open at `115200 8N1`):
```bat
sw\run_zedboard.bat
```
(Under the hood this executes `xsdb` with `sw/run_zedboard.tcl`.)

### Option B: Manual Vitis Unified IDE Steps
1. **Create Platform (`npu_8n_platform`)** from `npu_4n/hw/npu_4n.xsa` (`os = standalone`, `cpu = ps7_cortexa9_0`).
2. **Add Core 1 Domain (`standalone_ps7_cortexa9_1`)** on `ps7_cortexa9_1`:
   * Append `-DUSE_AMP=1` to processor `proc_extra_compiler_flags`.
   * Set `standalone_stdin = none` and `standalone_stdout = none`.
   * Build `npu_8n_platform`.
3. **Create Application `npu_cpu0`** on `standalone_ps7_cortexa9_0` (`empty_application`):
   * Import `sw/common/*` and `sw/cpu0/main_cpu0.c` into `src/`.
   * In `lscript.ld`, set DDR base address to `0x00100000` and size to `0x0FF00000`.
4. **Create Application `npu_cpu1`** on `standalone_ps7_cortexa9_1` (`empty_application`):
   * Import `sw/common/*` and `sw/cpu1/main_cpu1.c` into `src/`.
   * In `lscript.ld`, set DDR base address to `0x10000000` and size to `0x0FF00000`.
5. **Run on ZedBoard (JTAG)**:
   * Build both applications, connect a UART terminal (`115200 8N1`) to the ZedBoard USB-UART port, program the bitstream (`npu_4n.bit`), run `ps7_init`, and launch `npu_cpu0.elf` on `ps7_cortexa9_0` and `npu_cpu1.elf` on `ps7_cortexa9_1` in the same launch configuration.

---

## Repository Structure

```text
NPU-Advanced-Logic-Design/
├── npu_4n/
│   └── hw/
│       ├── npu_4n.xsa                     # Exported Vivado 8-neuron hardware handoff (bitstream + design)
│       └── sdt/                           # System Device Tree & bare-metal BSP driver sources (npu_4n_0 + npu_4n_1)
├── sw/
│   ├── build_vitis.bat                    # One-click Windows wrapper checking prerequisites & launching build_vitis_workspace.py
│   ├── build_vitis_workspace.py           # Vitis 2025.2 Python script to create & build dual-core platform + ELFs
│   ├── run_zedboard.bat                   # One-click Windows XSDB JTAG launcher for ZedBoard
│   ├── run_zedboard.tcl                   # XSDB script: programs bitstream, runs ps7_init, downloads & starts CPU0/CPU1 ELFs
│   ├── common/
│   │   ├── npu_4n.h / npu_4n.c            # Low-level AXI4-Lite driver APIs
│   │   ├── npu_dualcore_ipc.h             # Dual-core AMP memory map, base addresses, and shared IPC struct
│   │   └── npu_fsm.h / npu_fsm.c          # Hardware-control FSM & silent 4-neuron self-test
│   ├── cpu0/
│   │   └── main_cpu0.c                    # Core 0 master coordinator (npu_4n_0, UART1, 8-neuron golden verifier)
│   └── cpu1/
│       └── main_cpu1.c                    # Core 1 AMP worker (npu_4n_1, shared IPC job loop)
├── vivado/
│   ├── ip_repo/
│   │   └── npu_4n_1_0/                    # Packaged AXI4-Lite NPU IP core (xilinx.com:user:npu_4n:1.0)
│   │       ├── hdl/                       # AXI4-Lite wrapper & register/trigger logic
│   │       ├── src/                       # Core VHDL entities (mac.vhd, relu.vhd, neuron.vhd)
│   │       └── drivers/                   # Standalone C driver packaged with the IP
│   └── NPU/
│       ├── NPU.xpr                        # Main Vivado 2025.2 project (ZedBoard xc7z020clg484-1)
│       └── NPU.srcs/sources_1/
│           ├── bd/NPU_Block_Design/       # Zynq PS7 + SmartConnect (2x MI) + npu_4n_0 + npu_4n_1
│           └── new/                       # Core VHDL sources & standalone AXI-Lite wrapper (npu_top.vhd)
└── antigravity_report.md                  # Initial 4-neuron project & RTL audit report
```
=======
# Introduction
Neural Processing Unit created for the Advanced Logica Design Exam Project

# Architecture
The NPU will be divided into Control Unit (CU) and Datapath.
The CU will be the ARM CPU built-in in the FPGA board while the Datapath will be designed by us.

## Control Unit
The ARM CPU executes a C program to control all the aspects of the NPU,

## Datapath
We will be using Multiplier Accumulator (MACs) blocks on the FPGA (ZedBoard Zinq 7000) to perform the neuron calculations.

### First Test
The first test consists of instantiating a single neuron and checking wether the NPU is working properly.

### Second Test
Done the first step the NPU will be scaled to 16 hardware neurons.

### Potential Final Step
The final step that may be achieved is to code this in order to be extremely flexible. Given a set of constants like number of neurons and weight, bias size the FPGA fabric should adapt and simulate the new network.

# Goal
The goal is to obtain a fully working NPU that can "run" a small neural network capable of predicting a letter given a word or a sentence.
>>>>>>> f01c4f5109f162f5625a6498466478f49ed40aff
