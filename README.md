# 8051 DC motor control in Proteus

An AT89C51 controls an L293D motor driver. The supplied HEX firmware reads direction buttons and generates two pulse widths using Timer0 in 16-bit mode.

[Open the Proteus project](dc_motor_interface_8051.pdsprj) · [Download the HEX image](asmbly.hex) · [Read the reconstructed assembly](asmbly.asm)

## Choose the firmware first

The Proteus archive contains a separate `main.asm` that uses P1.6/P1.7 for direction, P2.0 for enable and software delay loops. It does **not** correspond to the standalone [asmbly.hex](asmbly.hex). Rebuilding the embedded project can therefore change the behavior. The listing in [asmbly.asm](asmbly.asm) was reconstructed from that HEX image to make its actual instructions inspectable.

## Run the Timer0 version

1. Save the project and HEX file locally. Open the project in Proteus and inspect the AT89C51 properties.
2. Select `asmbly.hex` as the program file. Check the schematic against the pin table below before running. Use a copy if you need to change wiring.
3. Run the simulation. Monitor P1.0 with the virtual oscilloscope and P3.0/P3.1 with logic probes.
4. Select one direction and hold a speed input low. Compare both pulse widths, then assert stop.

## Standalone HEX pin map

| Signal | Function |
| --- | --- |
| P1.1 low, P1.2 high | P3.0 high, P3.1 low |
| P1.1 high, P1.2 low | P3.0 low, P3.1 high |
| P1.1 and P1.2 equal | Both direction outputs low |
| P2.0 low | Force P1.0 low on the next poll |
| P2.1 low | Short high interval on P1.0 |
| P2.5 low | Long high interval on P1.0 |

Stop has priority. If both speed inputs are low, the shorter interval wins. The firmware polls the buttons between pulses.

## Timer values

| Interval | TH0:TL0 | Counts to overflow |
| --- | --- | ---: |
| Short high | `FFDA` | 38 |
| Long high | `FEB3` | 333 |
| Common low | `FF47` | 185 |

Each count is computed from 65,536 minus the loaded timer value. Polling and instruction overhead also affect the measured waveform. Use the configured oscillator frequency and a scope trace before reporting duty cycle or motor speed.

![Motor controller project demonstration](demo.jpeg)
