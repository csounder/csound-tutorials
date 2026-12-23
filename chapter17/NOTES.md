# Chapter 17, CSD edition: changes and questions

Russell Pinkston, "Constrained Random Event Generation and Retriggering in Csound." The text is taken from the printed book, and every sentence was compared with the print after the page was built. These are the changes.

## Changed in every instrument
- Header: `sr = 44100`, `ksmps = 32`, `nchnls = 2`, `0dbfs = 1`. `out` is now `outall`, and `outs` is `outch`.
- Amplitudes are divided by 33333, so 20000 is now 0.6.
- The label `continue` is a reserved word in Csound 7, and the original files do not run because of it. It is now `sound`. The labels `end` and `exit` are now `done` and `leave`.

## Please listen to and check
- **1706, the music machine**, makes a different piece from the one on the CD-ROM. The random numbers are read once per control period, and `ksmps` is now 32, not 10. It is the same machine with the same tables, and it is the same piece every time. The popcorn (1704) and the pops of 1705 also fall in different places.
- **1703** plays at the 10000 of the book (0.3). Your class file has 20000.
- **1705:** your class file has a typing mistake, `i amp1`, that stops it from running. It is `iamp1`, as in the book. The swell of part 1 started from an amplitude of 1, so it now starts from .00003.
- **1704a is new:** popcorn made with `schedule`, where each pop is its own note and pops can overlap.

## Corrections to the text
| Where | Printed | Now |
|---|---|---|
| Retriggering | krate | k-rate |
| Notes on 1703 | the karg function | the i( ) function |
| Popcorn | p6 is the longest gap and p5 the shortest | the other way around, as in the score |
| Notes on 1704 | 50+100+irnd | 50+100*irnd |
| 1706, table 5 | 9. .045 (two numbers) | 9.045 |

## Checks
- All 7 CSDs render in Csound 7 in both styles without clipping, and Classic and Modern match (1.000, except 1704a, which is different every time on purpose).
- 1705 was compared with the recording on the CD-ROM, and its shape and levels match.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
