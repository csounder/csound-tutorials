# Chapter 23, CSD edition: changes and questions

Eric Lyon, "An Introduction to Reverberation Design with Csound." The text is taken from the printed book, and every sentence was compared with the print after the page was built. These are the changes.

## Changed in every instrument
- Header: `sr = 44100`, `ksmps = 32`, `nchnls = 2`, `0dbfs = 1`. `out` is now `outall`, and `outs` is `outch`.
- Amplitudes of the noise are divided by 33333.

## Please listen to and check
- **2316, the strange reverb:** the print and the class file have `alpass asum, 3, 085`, an 85-second delay line. I took it for a lost decimal point, and it is now `.085`. The difference is small: a slightly longer tail.
- **2312, 2313, 2314:** Csound 7 stops at the stray spaces in `. 95`, `. 5` and `. 888` (they are in the print too), so these class files did not run. Fixed.
- In those three, the wandering delay times change on every sample instead of once in every control period, so `kdel1` is now `adel1`.

## Questions for Eric Lyon
1. In 2311/2312, `afeed1 = afeed1+gifeed*aleft` comes after `deltapi`, but `delayw` writes only `aleft`. So nothing is fed back into the delay, although the names suggest it. Was `delayw afeed1` intended? I kept it as printed.
2. In 2311/2312 the wandering delay is computed but not heard until 2313. Was that intended for this first stage? I kept it, and a comment says so.

## Corrections to the text
| Where | Printed | Now |
|---|---|---|
| Doppler shift | "Familiar as the change of perceived pitch ..." (no verb) | "This is familiar as ..." |
| House reverb | "with soundfile reading orchestra" | "with the soundfile reading orchestra" |
| Allpass Models | "in a acoustic space" | "in an acoustic space" |
| Figure 23.10 | "delays following by a tone filter" | "delays, followed by a tone filter" |
| 2309 | roll-off in p6 | p5, as in the score |
| References | Begault, R. | Begault, D. R. |

## Checks
- All 12 CSDs render in Csound 7 in both styles without clipping, and Classic and Modern match (1.000).
- They match every class file that runs. (Correlation 0.997 or better.)
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
