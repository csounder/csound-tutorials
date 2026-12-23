# Chapter 12, CSD edition: changes and questions

Russell Pinkston, "FM Synthesis in Csound." The text is taken from the printed book, and every sentence was compared with the print after the page was built. These are the changes.

## Changed in every instrument
- Header: `sr = 44100`, `ksmps = 32`, `nchnls = 2`, `0dbfs = 1`. `out` is now `outall`.
- Amplitudes are divided by 33333, so 20000 is now 0.6.
- 1202 and 1203: the dots that repeat a value in the score are written out, so each note can be read on one line.

## Please listen to and check
- **1204a is new.** The text suggests building the stack again with classic FM as an exercise. This is an answer to it, with the same score, and a picture compares the two spectra.
- **1205, the DX7:** the label `continue` is now a reserved word in Csound 7, so it became `carryon`. The feedback loop now runs one sample at a time (`setksmps 1`), as in the synthesizer. The vibrato delay of 0 in most notes stops the envelope from starting in Csound 7, so a delay of 0 is read as .001 second.
- Because of `ihold`, each new DX7 note cuts off the one before it. That is also what is heard on the 2000 CD-ROM, so I kept it, and the modern version does the same.

## Corrections to the text
| Where | Printed | Now |
|---|---|---|
| Below equation 12.1 | w (for the frequency symbols) | ω, as in the equation |
| Simple FM | it would far more convenient | it would be far more convenient |
| Fig. 12.11 caption | iturnoff | turnoff |

## New in this edition
- `1204a.csd`, the two spectra, and a drawing of DX7 algorithm 16.

## Questions
1. The text says that all 32 DX7 algorithms are on the CD-ROM. I found only algorithm 16 in the book's instrument folders. If you have the others, I can add them.
2. For Russell Pinkston: should the DX7 notes overlap, or should each note cut off the last one, as now?

## Checks
- All 6 CSDs render in Csound 7 in both styles without clipping. Classic and Modern match (1.000 for five of them, 0.99 for the DX7, whose feedback is chaotic).
- 1201 to 1205 match your class files, and 1205 was compared with the recording on the CD-ROM.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
