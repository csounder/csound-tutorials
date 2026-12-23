# Chapter 28, CSD edition: changes and questions

Richard Karpen, "Csound's Phase Vocoder and Extensions." The text is taken from the printed book, and every sentence was compared with the print after the page was built. These are the changes.

## Changed in every instrument
- Header: `sr = 44100`, `ksmps = 32`, `nchnls = 2`, `0dbfs = 1`. `out` is now `outall`.
- `.pvc` is now `.pvx`, in the code and in the text. The analysis files are the ones in your class folder, in the PVOC-EX format. They work unchanged in Csound 7.
- The class versions controlled the level with `rms` and `gain`. The printed instruments do not, so each instrument now has one fixed gain instead.

## The CSDs
- **2805** has the class instruments 2805, 2806 and 2807 as three notes (same pitch, up an octave, down an octave).
- **2801** plays the violin at its own speed, then twice and five times as slow. The class version had only the last one.
- **2814** has a second note with the lowpass-to-highpass functions that the text describes.
- **2810** reads `hellorcb.pvx`. The code in the book reads `bagpipe.pvc`, but the diagram and the CD-ROM use the voice.
- **2811**: the print has `expon` with five arguments. It is `expseg`, as in your class version.
- **2814 and 2815**: `ktableseg` is now called `tableseg`.
- **2821a** is your second version of 2821. Its comment said "transpose down a minor 3rd", but the code goes up. I corrected the comment.
- **2822**: `speech1.lpc` had 32-bit numbers and today's Csound rejects it. I rewrote it with 64-bit numbers, as in Chapter 27. The speech is 5 seconds long, not the 7.5 of the print, so the note now reads 5 seconds. The LPC filter became very loud in a few places, so I added a `balance`.

## Corrections to the text
| Where | Printed | Now |
|---|---|---|
| Introduction | "without effecting the pitch" | "affecting" |
| Pvanal | "by loosing crucial information" | "losing" |
| Pvanal | selections of 1024 samples "512–1536" and "768–1023" | 512–1535 and 768–1791 |
| Pvread | "Recall in figure 28.2" | figure 28.3, which has the bins |
| Pvread | "After 45 seconds" | 25, the length of the score |
| Vpvoc | "far more exacting the reson filters" | "than the" |
| Vpvoc | f 4 is called a bandreject filter | bandpass: it is 1 in the middle and .001 at both ends |
| Pvinterp | "chspch(8.03)" | cpspch |
| Pvinterp | "scale down the sax amplitudes": iamp2 = 2 | iamp2 = .5 |
| Conclusion | the title of the next part ran into the last sentence | removed |

## New in this edition
- Two figures: the four time-pointers, and the four spectral envelopes.

## Checks
- All 18 CSDs render in Csound 7 in both styles without clipping, and Classic and Modern are identical.
- They were compared with the recordings on the CD-ROM.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
