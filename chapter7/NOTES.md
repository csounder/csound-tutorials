# Chapter 7, CSD edition: changes and questions

Richard W. Dobson, "Designing Legato Instruments in Csound." The text is taken from the printed book, and every sentence was compared with the print after the page was built. These are the changes.

## Changed in every instrument
- Header: `sr = 44100`, `ksmps = 32`, `nchnls = 2`, `0dbfs = 1`. Amplitudes and swells are divided by 33333, and `out` is now `outall`.
- The tied notes, `pp5`, `np4` and negative durations all work in Csound 7, in both styles.

## Please listen to and check
- **705:** in the class file, `(p9>0.?irise:iatt)` stops Csound 7 with a syntax error, because it reads `?irise:iatt` as a typed variable. Spaces around the `?` and the `:` are all it needs.
- **705, vibrato phase:** the printed code sets up a phase for tied notes (`i2`) and never uses it. I took the unused lines out, and the sound is the same.
- **Modern versions:** most of the `goto` lines are now `if ... then ... endif`.

## New in this edition
- Two drawings of the amplitude, taken from the sound of 704 and 705, with the notes marked.

## Corrections to the text
| Where | Printed | Now |
|---|---|---|
| Fig. 7.2 | OVERALL ENVELOPE with no semicolon | a comment, as intended |
| Fig. 7.9 | if idovib = 0 | if idovib == 0 |
| Completing the Model | there can be a few performers who have not | there can be few performers who have not |
| Completing the Model | pseudo-reasons this or that note | pseudo-reasons why this or that note |

## Question for Richard Dobson
1. The closing exercise suggests modeling a recorded performance. Would you like to add a second version of the melody, played the way you would play it today?

## Checks
- All 5 CSDs render in Csound 7 in both styles without clipping, and Classic and Modern match (1.000).
- Classic versions match the class files (1.000).
- Every instrument played from the page in Chrome with no errors, and the page fits a phone.
