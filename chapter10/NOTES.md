# Chapter 10, CSD edition: changes and questions

Hans Mikelson, "Modeling 'Classic' Electronic Keyboard Instruments in Csound." The text is taken from the printed book, and every sentence was compared with the print after the page was built. These are the changes.

## Changed in every instrument
- Header: `sr = 44100`, `ksmps = 32`, `nchnls = 2`, `0dbfs = 1`. `out` is now `outall`, and `outs1`/`outs2` are now `outch`.
- Amplitudes are divided by 33333. The numbers inside the distortion stages were scaled to match, so they distort exactly as much as before.
- `setksmps 1` replaces `kr = sr` in the filter instruments, which need one control period for each sample.

## Please listen to and check
- **1002, all ten filter instruments.** Your original ran with `ksmps = 10`, so its filters took steps of ten samples, and that is the sound on the 2000 CD-ROM. I kept that sound. One line at the top, `gistep init 10`, brings the filters back to the way the equations describe them if you change it to 1.
- **1005, 1006 and 1011** are single instruments taken from 1002, with short scores of my own, so that each kind of filter plays beside the text that explains it. They use steps of one sample.
- The scores for `1014` give a second cutoff and resonance (50 and 10), but the instrument reads those two numbers as the amplitudes of the 2nd and 3rd triangle waves, so they are almost silent. I left it that way.

## Corrections to the text
| Where | Printed | Now |
|---|---|---|
| Rotating speaker | the fast scoop rate is 7 cycles/sec² | 7 Hz |
| Rotating speaker | code fragments with different numbers and names from figure 10.3 | the lines that the CSD really uses |
| Fig. 10.3 | `gaorgn`, `asubfnd`, `afnd`, and a different `ikey` formula | your class file, which plays |
| Equations 10.8, 10.9 | e with a positive exponent | negative, for a delay |
| Difference equation | D(DY)/D(Dt) | Δ(ΔY)/Δt² |
| Conclusion | a oscillator-sync | an oscillator-sync |

## New in this edition
- Pictures of the speaker tables, the filter's response, the path of the organ, and the TB-303 instrument.
- A note about the opcodes Hans Mikelson later wrote for Csound: `rezzy`, `tbvcf`, `moogvcf` and `vco`.

## Question for Hans Mikelson
1. Did you mean the filters in 1002 to run at `ksmps = 10`, or should they be at `ksmps = 1` like 1007?

## Checks
- All 6 CSDs render in Csound 7 in both styles without clipping, and Classic and Modern match (1.000).
- 1001, 1002 and 1007 match your class files (0.99 and above), and 1001 and 1002 were also compared with the recordings on the 2000 CD-ROM.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
