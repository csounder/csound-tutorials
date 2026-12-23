# Chapter 27, CSD edition: changes and questions

Magdalena Klapper, "Working with Csound's ADSYN, LPREAD, and LPRESON Opcodes." The text is taken from the printed book, and every sentence was compared with the print after the page was built. These are the changes.

## Changed in every instrument
- Header: `sr = 44100`, `ksmps = 32`, `nchnls = 2`, `0dbfs = 1`. `out` is now `outall`.
- **The 31 instruments are now 9 CSDs.** Most of them were the same instrument with another analysis file or another setting. They are now notes of one CSD, and the score names the book's number beside each note: 2701 (with 2702, 2703), 2704, 2705 (to 2708), 2709 (to 2715), 2716 (to 2721), 2722 (to 2725), 2726 (with 2727), 2728 (with 2729), 2730 (with 2731).
- The file names, the source duration and the level are p-fields, so students can put in their own analysis files.
- Each note has its own gain, computed so that every note reaches the same level and none clips. The raw levels of LPC resynthesis differ by a factor of several hundred. Some of the class versions used `balance` or `rms`/`gain` for this.

## The .lpc files
Today's Csound rejects the original `.lpc` files with "invalid analysis data". They hold 32-bit numbers and Csound 7 is built with 64-bit numbers. I rewrote the same data with 64-bit numbers. These files are in the `samples` folder. The `.het` files work unchanged.

## Corrections to the text
| Where | Printed | Now |
|---|---|---|
| Hetro | "hetrodyne", "The specific setting ... are" | "heterodyne", "settings" |
| Heterodyne analysis | "datareduction" | "data reduction" |
| Lpreson | "formantshifted" | "formant-shifted" |
| Lpreson | "int(sr/ 2/kcps" | "int(sr/2/kcps)" |
| Figure 27.13 | "Setting for LPC resynthesis of gong1.aif" | "Settings", and gong2.aif, which is the sound on the CD-ROM |
| Lpreson | "resythesized" | "resynthesized" |
| Cross-Synthesis | "to control the filtering the sound" | "the filtering of the sound" |
| Cross-Synthesis | "glass.lpc" | "glass_1.lpc" |
| Conclusion | a sentence printed twice, the second time without its beginning | once |

## New in this edition
- A picture of the partials that `hetro` found in the voice (a3_2.het).

## Checks
- All 31 original instruments were rendered in Csound 7 and compared with the recordings on the CD-ROM.
- All 9 CSDs render in both styles without clipping, and Classic and Modern are identical.
- Every note played from the page in Chrome with no errors, and the page fits a phone.
