# Chapter 13, CSD edition: changes and questions

Allan S. C. Lee, "Granular Synthesis in Csound." The text is taken from the printed book, and every sentence was compared with the print after the page was built. These are the changes.

## Changed in every instrument
- Header: `sr = 44100`, `ksmps = 32`, `nchnls = 2`, `0dbfs = 1`. `out` is now `outall`, and `outs` is `outch`.
- Amplitudes are divided by 33333, so 3500 is now 0.105.

## Please listen to and check
- **1304, the quad instrument**, was not in your class folder, so I made it from the book, with the sine tone score of 1301. A browser plays two channels, so the four clouds are mixed in pairs. A comment in the code gives the line for four speakers.
- **1305, the singing voice**, was not in your class folder either. The score is figure 13.14, the instrument is the stereo one, and `female.aif` came from the 2000 CD-ROM. It clipped at the printed levels, so it is 2 dB softer.
- The page carries the three soundfiles (`sine220.aif`, `seashore.aif`, `female.aif`), about 1.8 MB, so it takes a little longer to load the first time.

## Corrections to the text
| Where | Printed | Now |
|---|---|---|
| Definition of granule | a comma missing after igsize_os | added |
| Fig. 13.2 | table size in # of bytes | in samples |
| Fig. 13.3 caption | idel | idec |
| Working examples | a different values | different values |
| Seashore | for eight seconds of output, it only needs four seconds | for sixteen seconds (4 / 0.25) |
| References | Roads 1998, Truax 1998 (*CMJ* 12(2)) | 1988, as cited in the text |
| Several places | canbe, grains.Also, synthesis.A, 0. 5 | spacing fixed |
| Sine tone, Fig. 13.14 | which score goes with which orchestra | rewritten for CSD files |

## New in this edition
- A picture of half a second of each note of 1301, and a short note on newer granular opcodes.

## Checks
- All 6 CSDs render in Csound 7 in both styles without clipping, and Classic and Modern match (1.000).
- 1301, 1302, 1303 and 1306 match your class files (1.000).
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
