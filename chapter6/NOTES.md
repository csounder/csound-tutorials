# Chapter 6, CSD edition: changes and questions

Stephen David Beck, "Designing Acoustically Viable Instruments in Csound." The text is taken from the printed book, and every sentence was compared with the print after the page was built. These are the changes.

## Changed in every instrument
- Header: `sr = 44100`, `ksmps = 32`, `nchnls = 2`, `0dbfs = 1`. `out` is now `outall`.
- Levels in dB keep their 0 to 96 scale, which the lookup tables depend on. `ampdb(p4)` is now `ampdbfs(p4-96)`, so 96 is full scale. The notes are about 6 dB softer than before.

## Please listen to and check
- **602 and 603 are mine.** The text says that 601.orc has three instruments with more and more extreme Q, but the class file has only the first. I made the other two with Q values of 15 and 10, and 50 and 40. If you have the originals, I will use them.
- **604:** the score is the one in your class file. The printed one begins at 40 dB and ends at 91.

## New in this edition
- The response of the two filters in 601, 602 and 603, and the five tables of figure 6.10 drawn as curves.

## Corrections to the text
| Where | Printed | Now |
|---|---|---|
| Definition of viability | principle concern | principal concern |
| Fig. 6.5 caption | uses ampdb(p4) to index | uses p4 to index (the code uses the level itself) |
| Fig. 6.7 to 6.9 captions | a FM instrument | an FM instrument |
| Spacing | andA#, orAM, amplitudeattack | corrected |

## Questions for Stephen David Beck
1. What Q values did you use in the second and third instruments of 601.orc?
2. The introduction to "Real-time Instruments Using MIDI" has no example. Would you like to add a MIDI version of 607?

## Checks
- All 6 CSDs render in Csound 7 in both styles without clipping, and Classic and Modern match (1.000).
- Classic versions match the class files (1.000), apart from the level.
- Every instrument played from the page in Chrome with no errors, and the page fits a phone.
