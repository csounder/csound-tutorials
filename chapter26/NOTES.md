# Chapter 26, CSD edition: changes and questions

R. Erik Spjut, "Convolution in Csound: Traditional and Novel Applications." The text is taken from the printed book, and every sentence was compared with the print after the page was built. These are the changes.

## Changed in every instrument
- Header: `sr = 44100`, `ksmps = 32`, `nchnls = 2`, `0dbfs = 1`. `out` is now `outall`.
- **`convolve` is now `ftconv`.** `convolve` needs analysis files made with `cvanal`, and those only work on the kind of computer that made them. `ftconv` reads the impulse response straight from the soundfile, through a function table. It also answers after 23 milliseconds, not after the length of the impulse response.
- All the soundfiles come from the original 2000 CD-ROM. Several of the ones in the class folder were incomplete or had other names.

## The demos
- The class folder had parts of the demos 2603, 2605 and 2606, split into smaller files. They are now one CSD for each demo.
- **2607, 2608 and 2609** are described in the chapter but were not in the class folder or on the CD-ROM. I made them from the text, with the soundfiles the text names: smearing with middle C, talking through six instruments, and cross synthesis with Beethoven and Rossini.
- **2604** has a scale of .1. The score on the CD-ROM has .5, which is far too much reverb for this instrument.
- All the scaling factors were computed again, so that every note reaches the same level and none clips.

## Corrections to the text
| Where | Printed | Now |
|---|---|---|
| Cross Synthesis | "2608.orc and 2608.sco" | 2609 |
| The Mathematics | "signal b is at time tn is" | "signal b at time tn is" |
| Smearing | "The file middleC.aif and a440.aif, both have" | "The files" |
| File names | "fiveCycles- MidC.aif" and others broken by a hyphen | joined |

## New in this edition
- A picture of six impulse responses from this chapter.

## Checks
- All 10 CSDs render in Csound 7 in both styles without clipping, and Classic and Modern are identical.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
