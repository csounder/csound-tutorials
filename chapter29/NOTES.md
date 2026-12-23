# Chapter 29, CSD edition: changes and questions

Michael A. Pocino, "Efficient Implementation of Analog Waveshaping in Csound." The text is taken from the printed book, and every sentence was compared with the print after the page was built. These are the changes.

## Question for you
- **How is his name spelled?** The chapter's first page and the preface have "Pocino." The table of contents and the page headers have "Pochino." I used **Pocino** everywhere.

## Changed in every instrument
- Header: `sr = 44100`, `ksmps = 32`, `nchnls = 2`, `0dbfs = 1`. Amplitudes are divided by 33333, and `out` is now `outall`.

## The CSDs
- **2901** plays the complete score from the CD-ROM. The book prints the first seven notes.
- **2902 and 2903** are mentioned in the text and are on the CD-ROM. They are now on the page too, with the author's comments.
- **2904** plays the guitar alone, then the sub-octave alone, then both. The two levels are now p4 and p5. The recording is `guitar.aif` from the class folder; the book calls it `guitar1.aif`. The table index was scaled for amplitudes up to 32768, so it is now `*6.5` where the print has `/5000`.
- In the modern style the comparator, the Schmitt trigger and the divide-by-two counter are three small opcodes that students can reuse.

## Corrections to the text
| Where | Printed | Now |
|---|---|---|
| Figure 29.4 | its first line is the function table that belongs to the example before it | moved back |
| Sub-octave | "much cleaner that the original" | "than" |
| Figure 29.8 | "compared to the original guitar" | "original guitar signal." |
| Figure 29.11 | "instr 3404" | 2904 |

## Figures
- The scanned plots 29.1, 29.3 and 29.7 to 29.10 were drawn again as sharp graphics. The guitar waveform was read off figure 29.1, and the other curves were computed from it with the chapter's method.

## Checks
- All 4 CSDs render in Csound 7 in both styles without clipping, and Classic and Modern are identical. They match your class versions.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
