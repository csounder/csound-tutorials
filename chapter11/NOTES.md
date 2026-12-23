# Chapter 11, CSD edition: changes and questions

Rajmil Fischman, "A Survey of Classic Synthesis Techniques in Csound." The text is taken from the printed book. Every sentence was compared with the print after the page was built, and the changes below are the only ones apart from file names (`1101.orc` and `1101.sco` are now `1101.csd`), small punctuation, and a short section on how to use the page.

## Changed in every instrument
- Header: `sr = 44100`, `ksmps = 32`, `nchnls = 2`, `0dbfs = 1`. It was `kr = 4410`, `ksmps = 10`, mono or stereo.
- Amplitudes divided by 33333, so 10000 is 0.3.
- `out` is now `outall`, and `outs` is now `outch`.

## Corrections to the text
| Where | Printed | Now | Why |
|---|---|---|---|
| Before eq. 11.5 | carrier and modulator are fm and fc | fc and fm | the two were swapped |
| Eq. 11.6 | cos(fc+fm) - cos(fc-fm) | cos(fc-fm) - cos(fc+fm) | the sign was reversed |
| Before eq. 11.7 | fc *larger* than fm gives a negative number | *smaller* | |
| After fig. 11.8 | relative amplitude of 1, `a1` | 0.68, `a2` | the example is the second component |
| instr 1107 | `itfl` | `irfl` | the name used later |
| instr 1108 | identical to instr 1101 | instr 1102 | it has 1102's p-fields |
| 1110a list | 8 harmonic modulator | 5 harmonic | the table has 5 |
| instr 1111 | modulator is the *product* of carrier and c/m | carrier *divided by* c/m | the code is `kcar/kcmr` |
| Waveshaping | 16 bit range given as 2 to the 16th | range of -1 to 1 | the range was wrong, and is now 0dbfs = 1 |
| f 4 (fig. 11.34) | one zero-length segment missing | as in the original score | |
| Fig. 11.35 | T2 = 1-2x² | 2x²-1 | standard form of the polynomial |
| Eq. 11.11 | 3K³ - K² | 3K³ - K | follows from eq. 11.8 |
| After eq. 11.11 | fundamental 2.9, about 1/3 | 2, 1/2 | at K = 1, checked numerically |
| instr 1115 | `kidx`; index decays to zero | `kindx`; decays | the text itself ends at 1.2 |
| Granular | figure 11.47; `p3`, `lbfmin`, `klbf`, `hmaxfc` | figure 11.46; `p13`, `ilfbmin`, `klfb`, `2*ihmaxfc` | |
| Granular summary | "Cloud amplitude." and "Envelope." | "Cloud amplitude envelope" | one item had been split in two |

## Two scores now do what the text says
- **1114**: the text describes a 100 Hz carrier and a 212 Hz modulator. The score had 150 Hz, which gave 318 Hz. `p5` is now 100.
- **1114a**: the text describes an 80 Hz carrier each time, and a 6.154 Hz fundamental with no clear pitch for the second sound. The score gave a 1040 Hz carrier and a clear 80 Hz pitch. The second note is now `6.1538 13 19`, and the third is `80 1 .7071`.

## 1116, the granular instrument
- The grain envelope and grain amplitude run at the audio rate. At the new control rate, a 10 ms grain would have had audible steps.
- Each delay is at least one control period, the shortest that `deltapi` can read safely.

## Added
- `1109b`, amplitude modulation beside ring modulation, from Dr. Boulanger's class files, with a short introduction.

## Questions for the author
1. Are the two FM scores right as corrected?
2. In 1116 the "c/m ratio" is used as the *modulator* factor of `foscili`, which makes it m/c. It is unchanged. Is that intended?
3. In 1116 the text says the grain rate drives the random amplitude, but the code uses the grain *frequency* (`kgfreq`). It is unchanged.
4. The text cites Chowning (1973), and the references list the 1985 reprint. It is unchanged.

## Checks
- All 34 CSDs render in Csound 7 without clipping. The highest peak is 0.90.
- Classic and modern versions match (envelope and spectrum correlation 1.000).
- Classic versions match the originals at 0.99 or better, except the two corrected scores and 1116, whose grains are random. Its energy in each frequency band is close to the original's.
- The classic files compile in Csound 6.18.
- Every instrument played from the page in Chrome with no errors.
