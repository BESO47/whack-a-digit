# Whack-a-Digit — Step-by-Step Guide to Run on Your FPGA Board

## 1. Project Architecture (All Parts Connected)

All files are inside `ARCHPROJECT/`:

- `whack_a_digit_top.vhd` — **Top-level entity** that wires every module together and connects to the physical FPGA pins.
- `clock_gen.vhd` — Divides the 50 MHz board clock into an exact 1 ms tick (`tick_1ms`).
- `btn_debounce.vhd` — Synchronizes and debounces the 4 push buttons (`S1`–`S4`, 20 ms debounce) and outputs clean 1-clock press pulses.
- `prng_lfsr.vhd` — 16-bit free-running LFSR generating random target positions (`0..3`) and random anti-cheat wait times (`500..1500 ms`).
- `game_fsm.vhd` — Complete Whack-a-Digit state machine:
  - `PLAY` menu + difficulty selection (`S1` cycles Easy 1.5 s / Medium 0.9 s / Hard 0.6 s / Extreme 0.4 s; `S2`/`S3`/`S4` starts)
  - Random anti-cheat wait (`0.5–1.5 s`, early press buzzes and resets wait timer)
  - 8 active rounds with millisecond reaction timer, hit/wrong-button/mash/timeout detection, and `0.65 s` feedback display
  - Game Over screen (`H-XX` score, `S1` toggles Fastest Hit Time or `----`, `S2`/`S3`/`S4` starts new game)
- `visual.vhd` — Your existing 7-segment display scanner, LED driver, and buzzer tone/chirp/chime generator (kept unchanged).
- `whack_a_digit.sdc` — 50 MHz timing constraints for Quartus TimeQuest.
- `visual.qpf` & `visual.qsf` — Quartus project files pre-configured for **Cyclone IV E / EP4CE6E22C8** with all pin assignments.

---

## 2. How to Compile & Upload in Quartus Tomorrow

1. **Open the project**:
   - Launch **Quartus II / Quartus Prime**.
   - Click **File → Open Project...** and select `ARCHPROJECT/visual.qpf`.
   - *(Everything is already configured: Device = `EP4CE6E22C8`, Top-Level Entity = `whack_a_digit_top`, all 6 `.vhd` files added, and all pins assigned.)*

2. **Compile the project**:
   - Click the blue **Start Compilation** play button (or press **Ctrl + L**).
   - Wait until all stages finish with green checkmarks (Analysis & Synthesis → Fitter → Assembler → Timing Analyzer).
   - This generates the bitstream file: `ARCHPROJECT/output_files/visual.sof`.

3. **Connect the FPGA board**:
   - Plug the **USB-Blaster** into your PC and the board's **JTAG** header, and power ON the board.

4. **Program the board**:
   - Open **Tools → Programmer**.
   - Click **Hardware Setup...** → select **USB-Blaster** → click **Close**.
   - Verify that `output_files/visual.sof` is listed and the **Program/Configure** checkbox is ticked. *(If empty, click **Add File...** and pick `ARCHPROJECT/output_files/visual.sof`.)*
   - Click **Start** — when the progress bar reaches **100% (Successful)**, the 7-segment display will immediately show **`PLAY`** with **2 LEDs** lit!

---

## 3. Pin Assignment Reference (`EP4CE6E22C8` / RZ-EasyFPGA A2.2)

These pins are already saved in `ARCHPROJECT/visual.qsf`. If your board revision has any different silkscreen pin numbers, you can adjust them in **Assignments → Pin Planner** and re-compile:

| Signal | Function | FPGA Pin | Active Level |
| :--- | :--- | :--- | :--- |
| `clk_50m` | 50 MHz Clock | `PIN_23` | Rising edge |
| `rst_n` | Reset Button (left side) | `PIN_25` | Active-Low |
| `btn_n[3]` | Button `S1` (Leftmost) | `PIN_88` | Active-Low |
| `btn_n[2]` | Button `S2` (2nd) | `PIN_89` | Active-Low |
| `btn_n[1]` | Button `S3` (3rd) | `PIN_90` | Active-Low |
| `btn_n[0]` | Button `S4` (Rightmost) | `PIN_91` | Active-Low |
| `led_n[3]` | LED 1 (Leftmost) | `PIN_87` | Active-Low |
| `led_n[2]` | LED 2 (2nd) | `PIN_86` | Active-Low |
| `led_n[1]` | LED 3 (3rd) | `PIN_85` | Active-Low |
| `led_n[0]` | LED 4 (Rightmost) | `PIN_84` | Active-Low |
| `dig_n[3]` | 7-Seg Digit 1 (Leftmost) | `PIN_133` | Active-Low |
| `dig_n[2]` | 7-Seg Digit 2 | `PIN_135` | Active-Low |
| `dig_n[1]` | 7-Seg Digit 3 | `PIN_136` | Active-Low |
| `dig_n[0]` | 7-Seg Digit 4 (Rightmost) | `PIN_137` | Active-Low |
| `seg_n[0]` | Segment A | `PIN_128` | Active-Low |
| `seg_n[1]` | Segment B | `PIN_121` | Active-Low |
| `seg_n[2]` | Segment C | `PIN_125` | Active-Low |
| `seg_n[3]` | Segment D | `PIN_129` | Active-Low |
| `seg_n[4]` | Segment E | `PIN_132` | Active-Low |
| `seg_n[5]` | Segment F | `PIN_126` | Active-Low |
| `seg_n[6]` | Segment G | `PIN_124` | Active-Low |
| `seg_n[7]` | Segment DP (Decimal Point) | `PIN_127` | Active-Low |
| `buzzer_n` | On-board Buzzer | `PIN_110` | Active-Low |

### Quick Troubleshooting Tips
- **If the digits look mirrored (e.g. `YALP` instead of `PLAY`)**: Swap `dig_n[3..0]` pins (`133, 135, 136, 137` ↔ `137, 136, 135, 133`) in Pin Planner and re-compile.
- **If the LEDs light up right-to-left**: Swap `led_n[3..0]` pins (`87, 86, 85, 84` ↔ `84, 85, 86, 87`) in Pin Planner and re-compile.
