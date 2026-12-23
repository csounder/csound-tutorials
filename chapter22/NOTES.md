# Chapter 22, CSD edition: changes and questions

Russell Pinkston, "Using Csound to Understand Delay Lines and Their Applications." The text is taken from the printed book, and every sentence was compared with the print after the page was built. These are the changes.

## Changed in every instrument
- Header: `sr = 44100`, `nchnls = 2`, `0dbfs = 1`. `ksmps` is 32, except in 2205 and 2208, where it is 1, as the text asks when there is feedback.
- Amplitudes are divided by 33333. `out` is now `outall`, and `outs` is `outch`.
- `soundin.890`, `891` and `892` are now `cello.aif`, `timpani.aif` and `bass.aif`.

## Please listen to and check
- **2208, the harmonizer: a correction.** The text says that the LFO needs `krate` in place of `irate`, but both `phasor` lines in the print and in the class file still use `irate`, so the LFO had no effect. They now use `krate`, and the bass at the end is flanged as its score comment promises.
- 2208 clipped, so it is 2 dB softer. In the class file it does not run in Csound 7, because `continue` is now a reserved word. The label is now `nolfo`.
- **2204:** the print calls the times of `vdelay` seconds. They are milliseconds, which is why the vibrato is gentle. The code comment is corrected and a sentence on the page says so.
- **2205** lasts 5.5 seconds, not 8, since the recording is 5 seconds long. The recording on the CD-ROM used a different voice.

## Corrections to the text
| Where | Printed | Now |
|---|---|---|
| Variable delay lines | "as the delay time increases ... the pitch rises" | "as the delay time decreases" |
| Figure 22.6 | instr 2605, 2606 | instr 2205, 2206 |
| Flanging | "the other machines supply reels" | "machine's" |
| Harmonizer Notes | "The addition on an LFO" | "of an LFO" |
| Figure 22.2 | words run together | spaced |

## New in this edition
- A picture of the two taps in the pitch shifter, and how they take turns.

## Checks
- All 6 CSDs render in Csound 7 in both styles without clipping, and Classic and Modern match.
- They match your class files, apart from the changes above. (2207 and 2208 were compared with the CD-ROM recordings.)
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
