# Chapter 15, CSD edition: changes and questions

Per Byrne Villez, "Processing Samples with Csound's FOF Opcode." The text is taken from the printed book, and every sentence was compared with the print after the page was built. These are the changes.

## Changed in every instrument
- Header: `sr = 44100`, `ksmps = 32`, `nchnls = 2`, `0dbfs = 1`. `out` is now `outall`, and `outs` is `outch`.
- Amplitudes are divided by 33333, so 10000 is now 0.3.

## Please listen to and check
- **1503, the tambura**, clipped where its eight notes overlap, so it is 2 dB softer.
- **1509, the choir:** the text describes jitter at 104 to 122 Hz with a depth of .03, but the orchestra on the CD-ROM and in your class folder has 20, 9 and .8 Hz with a depth of .01. I kept 1509 as it is and added **1509a** with the numbers of the text.
- **1509b, the analog choir:** the text asks the reader to compare the choir with "the same instrument" playing the analog wave, and names 1504. But 1504 is the filter sweep. I made 1509b, which is the choir with `analog.aif`.
- **1512:** its instrument was numbered 1513 in the class file. It is now 1512.

## Corrections to the text
| Where | Printed | Now |
|---|---|---|
| Syntax list | xfnd | xfund |
| Syntax list, koct | "3.7 is an octave and a fifth down" | a value in between partly fades out the next set of grains |
| Syntax list, ifmode | "causing the formant frequency." (unfinished) | "to move in steps" |
| Soundin, skiptime | in milliseconds | in seconds (.01 is 10 milliseconds) |
| Tambura | doubled to 65536 Hz | 65536 (samples) |
| Choir, code | rand, for k50 | randi |
| Octaviation | perceived in the score at 149 Hz | specified |
| Singer, code | ksing2 ends with 249 | 2495, as in the class file |
| Normalization | maximum output is 32000 | 1, and kconst is .87 |
| Normalization | divide 1 over | divide 1 by |
| Reverb, code | ar1+ar | ar1+ar10 |
| Reverb | specified by p2; "a third ... ar (100*.03)" | p3; a small part, ar100*.03 |
| References | Rodet, Potard, Barrière, no year | 1984 |

## Questions for Per Byrne Villez
1. In 1503 the jitter is calculated (`kf0`) but the two `fof` lines use `ksing`, without it. Was that on purpose? I left it.
2. In 1512 the five formant levels are decibels below the loudest, with the minus sign taken off, and they are used directly as weights. That makes the weakest formant (45.1) the loudest. Was that on purpose? I left it, because that is the sound on the CD-ROM.

## Checks
- All 14 CSDs render in Csound 7 in both styles without clipping, and Classic and Modern match (1.000).
- All 12 class files match (0.99 or better), and 1505 to 1512 were also compared with the recordings on the 2000 CD-ROM.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
