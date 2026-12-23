# Chapter 4, CSD edition: changes and questions

Paris Smaragdis, "Optimizing Your Csound Instruments." The text is taken from the printed book, and every sentence was compared with the print after the page was built. These are the changes.

## Changed in every instrument
- Header: `sr = 44100`, `ksmps = 32`, `nchnls = 2`, `0dbfs = 1`. Amplitudes are divided by 33333, and `out` is now `outall`.

## New in this edition
- **Every tip was timed in Csound 7**, and the results are in a new section, "Measured Today." The control rate, the sampling rate, k-rate vibrato, precomputed FM and `foscili` still give real gains.
- **One tip has turned around.** The table in 411 now runs about twice as fast as the `sin` function in 410. Three others (multiply instead of divide, reuse variables, `linseg` for `expseg`) no longer make a real difference. "Csound today" notes say so. The author's text is unchanged.
- **416a** is one answer to the closing assignment. It makes the same sound and runs about 1.9 times as fast.

## Please listen to and check
- **401 to 403** are played by your MIDI file, which works in the browser. The three files were identical, so there is now one, `midi401.mid`.
- **409:** the class file plays a two second recording of the FM sound 440 times a second, which is noise. The table now holds one cycle of 408, worked out in the orchestra, and the two instruments match.
- **411:** the score uses an index in table positions and the table wraps, so 411 makes the same sound as 410. In the class file the negative half of the wave was lost.
- **414, 415:** the square root leaves a large DC offset. A `dcblock` at the end removes it, and `p4`, which was not used, now sets the level.
- **416:** the class file has `a 3*a3` where the book has `a3*a3`, so it did not run.
- **402_1** (two MIDI channels at once) is in the class folder and not in the book, so it is not included.

## Corrections to the text
| Where | Printed | Now |
|---|---|---|
| Optimize the Rates | lower that | lower than |
| Interpolating opcodes | can start from to 8% | can start from 8% |
| Fig. 4.6 caption | instr 405, and an efficient | instr 405, an efficient |
| Precompute | make full use the inputs | make full use of the inputs |
| Multiplication | figure 4.13 | figures 4.13 and 4.14 |
| Soundfiles | have to go though | have to go through |

## Questions for Paris Smaragdis
1. Would you like to revise the tips that no longer hold, or leave the 1998 text with the notes beside it?
2. Is 416a the kind of answer you had in mind?

## Checks
- All 17 CSDs render in Csound 7 in both styles without clipping, and Classic and Modern match (1.000).
- 401 and 403, 410 and 411, and 416 and 416a make the same waveform. 408 and 409 have the same spectrum.
- Every instrument played from the page in Chrome with no errors, and the page fits a phone.
