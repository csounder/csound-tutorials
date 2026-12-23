# Chapter 14, CSD edition: changes and questions

Michael Clarke, "FOF and FOG Synthesis in Csound." The text is taken from the printed book, and every sentence was compared with the print after the page was built. These are the changes.

## Changed in every instrument
- Header: `sr = 44100`, `ksmps = 32`, `nchnls = 2`, `0dbfs = 1`. `out` is now `outall`.
- Amplitudes are divided by 33333, so 15000 is now 0.45.
- A comment line above each `fof` and `fog` names its arguments, because there are so many of them.

## Please listen to and check
- **1417, five vowels, is new.** The section on vocal imitation describes this instrument but gives no code for it. I made one with the tenor formant data of the Csound Reference Manual. If you or Michael Clarke have the original vocal instrument, it can take its place.
- **1414** plays the printed score (original pitch and speed). Your class file plays it an octave higher, and that note is now part of 1414a.
- **1414a** has your five speeds from the class file, and I added the octave higher and an octave lower.
- **1408:** your class file has a typing mistake, `1 5000`, that stops it from running. It is 15000, as in the book.
- **1406:** the two examples play at 0.3, the 10000 of the text. Your class file has 17000.
- **1413** clipped at the printed level, so it is .4 and not .45.

## Corrections to the text
| Where | Printed | Now |
|---|---|---|
| Fig. 14.2 caption | fna, fub, ktand, krise | ifna, ifnb, kband, kris |
| xamp | therefore effect the overall amplitude | affect |
| xfund | "Since FOF synthesis produces ... grains." (not a sentence) | joined to the next one |
| FOG envelope | grains overlap by .001 seconds (three times) | .01 seconds, as in fig. 14.10 |
| FOG envelope | kdens | xdens, the name used in the chapter |
| Fig. 14.10 caption | continuos | continuous |
| Several places | Barrie`re, 9. 9, 14.6. will, 1984).A | spelling and spacing fixed |

## New in this edition
- `1417.csd` and the spectra of its vowels.

## Checks
- All 17 CSDs render in Csound 7 in both styles without clipping, and Classic and Modern match (1.000).
- Every one that is also in your class folder matches it (1.000), except 1414 for the reason above, and 1408, which could not run.
- The soundfile is a little longer than its table, so Csound prints a warning that it is cut. That is the same as in the book.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
