# Chapter 20, CSD edition: changes and questions

R. Erik Spjut, "An Introduction to Signal Processing with Csound." The text is taken from the printed book, and every sentence was compared with the print after the page was built. These are the changes.

## Changed in every instrument
- Header: `sr = 44100`, `ksmps = 32`, `nchnls = 2`, `0dbfs = 1`. `out` is now `outall`.
- Amplitudes are divided by 33333, and 32767 has become 0.98.

## Please listen to and check
- **2007 and 2008, 2013, 2014 use `ftconv` in place of `convolve`.** The printed instruments need an analysis file made with `cvanal`, and that file only works on the kind of computer that made it. `ftconv` reads the same impulse response straight from a soundfile in a table.
- **2014** printed its input as a soundfile you had to record from 2013 first. Now the scrambler and the descrambler play at the same time, so you hear the restored voice.
- **2006 and 2010** wrote an impulse of size 1 out of 32768, so they were silent. Now you can hear the click.
- **2010** has `setksmps 1`. Its equation needs the output of the previous sample, and the printed code took it from the previous control period.
- **2005:** the fade-out now ends with the note. In the book it began when the note was over.
- 2009 was not in the class folder. It was made from the book.

## Corrections to the text
| Where | Printed | Now |
|---|---|---|
| First Fourier series equation | 20.22 (used twice) | 20.21 |
| Square and triangle wave series | k = 1 to infinity | k = 1, 3, 5, ... since the even terms are zero |
| Text on complex variables | r = √(a² + b²) | √(x² + y²) |
| Sawtooth for Mathematica | y = −(2x + 1) | −(2x − 1), as in the code below it |
| Mathematica code | a bracket missing after `{F,0,1}`, and wrong quotation marks | added, corrected |
| Built-in filters | "at the end of the chapter (see figure 20.50). I have included" | "At the end of the chapter (see figure 20.50), I have included" |
| Comments in 2006, 2009, 2010 | 2^14 (8192) | 2^13 (8192) |
| Figure 20.48 | "which descrambles a previously scrambled." | "a previously scrambled soundfile." |

## Figures
- The curves in figures 20.9 to 20.14, 20.34, 20.35, 20.39, 20.40 and 20.50 were computed again, the filters by playing an impulse through each opcode in Csound 7. Gains are now in true decibels, where 0 means unchanged. The print used arbitrary units.
- In figure 20.50 the phase of some filters differs from the print at high frequencies. The printed test sent its impulse one sample late, which adds up to 180 degrees. Figure 20.35 keeps the printed form and explains it.
- New: the responses of the two filters built from scratch, 2009 and 2010.

## Checks
- All 13 CSDs render in Csound 7 in both styles without clipping, and Classic and Modern match.
- They were compared with the class files and with the recordings on the 2000 CD-ROM. 2010 is meant to differ, as described above.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
