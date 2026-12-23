# Chapter 18, CSD edition: changes and questions

Martin Dupras, "Using Global Csound Instruments for Meta-Parameter Control." The text is taken from the printed book, and every sentence was compared with the print after the page was built. These are the changes.

## Changed in every instrument
- Header: `sr = 44100`, `ksmps = 32`, `nchnls = 2`, `0dbfs = 1`. `out` is now `outall`.
- Amplitudes are divided by 33333, so 10000 is now 0.3.
- The CSDs have the numbers of your class files (1801 to 1812). The instruments inside keep the numbers of the book, so 1807.csd holds instruments 1816 and 1817.

## Please listen to and check
- **1807 and 1808** choose other random pitches than the CD-ROM, because the random numbers are read once per control period and `ksmps` is now 32, not 10. The spread is the same.
- **1812, the feedback instrument,** depends on the length of the control period. `setksmps 8` keeps it close to the original (0.98), and the feedback is a local variable now.
- **1808a is new:** the probability mask of figure 18.17 as a set of three instruments that you can hear.

## Corrections to the text
| Where | Printed | Now |
|---|---|---|
| Feedback | a global variable is delayed by one sample | by one control period, `ksmps` samples |
| Context-sensitive instruments | the loudness of the instr 1821 | of instr 1821 |
| Fig. 18.20 caption | instrument that use | instruments that use |

## Questions for Martin Dupras
1. In 1820 and 1821 the modulator factor of `foscil` is `p5*igm`. That argument is already multiplied by the frequency, so the modulator runs at 125 × 202 = 25000 Hz. Did you mean `igm` alone? I left it, because that is the sound on the CD-ROM.
2. Table 2 of 1805 and 1806 has only two points of a sine, 0 and 1 after scaling, so it makes a square wave with an offset. Was that the plan?

## Checks
- All 13 CSDs render in Csound 7 in both styles without clipping, and Classic and Modern match (1.000).
- Apart from the random ones, all of them match your class files (0.98 or better).
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
