# Chapter 9, CSD edition: changes and questions

Brian Evans, "FM Synthesis and Morphing in Csound: from Percussion to Brass." The text is taken from the printed book, and every sentence was compared with the print after the page was built. These are the changes.

## Changed in every instrument
- Header: `sr = 44100`, `ksmps = 32`, `nchnls = 2`, `0dbfs = 1`. `out` is now `outall`.
- Levels keep their dB scale. `ampdb(p4)` is now `ampdbfs(p4-96)`, so 96 is full scale. The notes are about 6 dB softer than before.
- Your class file plays the trumpet, the drums and the morph one after the other. They are now three CSDs, `901`, `901a` and `901b`, so that each one plays beside its own part of the text.

## Please listen to and check
- **901a, the drums:** your class file uses an index of 5 for these. The text says 25, and the morph begins at 25, so I used 25. They are brighter than the ones in your class file. Change the 25 back to 5 if you like that sound better.
- **901b:** the durations were calculated again from the formula in the class file, which fixes one mistyped value (.2225, now .2250).
- **902 is new:** the one-line `foscili` instrument of figure 9.7, made into a CSD that plays.

## Corrections to the text
| Where | Printed | Now |
|---|---|---|
| Fig. 9.1 caption | greater that | greater than |
| FM in Csound | 300 (m = 3*c) | 300 (m = 3), since 3 times the common frequency of 100 is 300 |
| Chowning's Drum | c/m is roughly 1/1.45 | roughly 1.45/1 (80 to 55) |
| Fig. 9.7 caption | A FM synthesizer | An FM synthesizer |
| Introduction, Conclusion | these instrument, ideas, instrument and | instruments |

## New in this edition
- A picture of the spectrum of the morph over time.

## Question for Brian Evans
1. Is an index of 25 right for the three separate drums?

## Checks
- All 4 CSDs render in Csound 7 in both styles without clipping, and Classic and Modern match (1.000).
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
