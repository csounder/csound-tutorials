# Chapter 24, CSD edition: changes and questions

Hans Mikelson, "Implementing the Gardner Reverbs in Csound." The text is taken from the printed book, and every sentence was compared with the print after the page was built. These are the changes.

## Changed in every instrument
- Header: `sr = 44100`, `ksmps = 1` as in the original, `nchnls = 2`, `0dbfs = 1`. `outs` is now `outch` or `outall`.
- `soundin.1` and `soundin.5` are now `soundin1.aif` and `soundin5.aif`. Please tell me what they are, and I will give them better names. The first is a drum. (The CD-ROM recordings used other sounds.)

## The modern versions
- The three kinds of allpass filter are now opcodes, `allpass`, `nested` and `nested2`, so each room takes only a few lines.
- 2405: the classic version has the complete orchestra of your class file. The modern version has the instruments its score uses (2, 17, 21, 27, 91 and 99), connected through an array in place of `zak`.

## Corrections to the text
| Where | Printed | Now |
|---|---|---|
| Small room | several sentences with no spaces between the words | spaced |
| Medium room | "the third delay precedes the overall feedback" | "the fourth delay" |
| Figure 24.6 | second output gain 0.5, feedback gain "gain" | 0.6 and 0.5, as in the code |
| Conclusion | instr 2405.orc | 2405.csd |

## Questions for Hans Mikelson
1. **Medium room:** `adel51` (delay 3, 15 ms, with the gain of .4) is computed but never used. The next line has `aout51 = aflt01+adel41`. Figure 24.8 says it should be `adel51`. I kept the code as it is, because that is the sound on the CD-ROM.
2. **Large room:** the outer delay of the double nested filter is .120 in the code. By the text, 120 ms should be the total, which leaves 14 ms for `adel91` after 76 and 30. In the other rooms the code follows the text. Which is right? I kept .120.

## New in this edition
- A graph of how fast a click dies away in the three rooms, measured from these instruments.

## Checks
- All 4 CSDs render in Csound 7 in both styles without clipping, and Classic and Modern are identical.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
