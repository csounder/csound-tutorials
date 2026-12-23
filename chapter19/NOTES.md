# Chapter 19, CSD edition: changes and questions

Hans Mikelson, "Mathematical Modeling with Csound: From Waveguides to Chaos." The text is taken from the printed book, and every sentence was compared with the print after the page was built. These are the changes.

## Changed in every instrument
- Header: `sr = 44100`, `ksmps = 32`, `nchnls = 2`, `0dbfs = 1`. `out` is now `outall`, and `outs` is `outch`.
- Amplitudes are divided by 33333.
- **Tuning.** These instruments feed their output back into themselves, and it comes back one control period late, so the old `ksmps = 10` was part of the tuning. The bass, flute and clarinet now have `setksmps 8` and the drums keep 32, and the lengths of their delay lines were corrected to match. They are in tune with your class files.
- **Lorenz, Rossler and the planet** still take one step every ten samples, exactly as before, so they follow the same paths and sound the same.

## Please listen to and check
- **1908, Lorenz,** clipped at the original levels, so it is 2.5 dB softer.
- **1904, the drums:** the modern version makes the same sound with two delay lines instead of twelve, because the four corners of the drum always move together. The page explains why.

## Corrections to the text
| Where | Printed | Now |
|---|---|---|
| Lorenz | the variable h | ah, its name in the code |
| Lorenz | unstable when h is somewhat larger than .1 | .02 (I tried it with the values in the text and in the score) |
| Lorenz | historic values | historical values |
| Bass, code fragments | names that differ from figure 19.2 | the lines the CSD uses |

## Questions for Hans Mikelson
1. In 1903 the signal `abellreed`, the delay from the bell back to the reed, is calculated but never used. The reed gets `arefilt`, which has not been delayed. Was that on purpose? I left it, because that is the sound on the CD-ROM.
2. In 1905 and 1907 the nodes B, C and D are all computed from the lines that arrive at A. As it happens this changes nothing, but did you mean each node to have its own three lines?

## New in this edition
- A picture of the paths of the three systems.

## Checks
- All 7 CSDs render in Csound 7 in both styles without clipping, and Classic and Modern match (1.000).
- All 7 match your class files: 1.000 for the three chaotic systems and 0.98 or better for the waveguides.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
