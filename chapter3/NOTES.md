# Chapter 3, CSD edition: changes and questions

John ffitch, "What Happens When You Run a Csound Program." The text is taken from the printed book, and every sentence was compared with the print after the page was built. These are the changes.

## How the 1998 listings are handled
Figures 3.3 to 3.7 show what Csound 3.48 printed, and the text discusses them line by line, so they stay as printed. Under them, the same music runs in Csound 7 with its console open, and short notes explain what is different.

The listings use an older numbering. The files here follow your class files:

| In the listings | Here | Instruments |
|---|---|---|
| 303.orc (fig. 3.5) | 302.csd | 303 |
| 304.orc (fig. 3.6) | 303.csd | 304, 305 |
| 305.orc (fig. 3.7) | 305.csd, 305a.csd | 307 to 310 |

## Changed in every instrument
- Header: `sr = 44100`, `ksmps = 32`, `nchnls = 2`, `0dbfs = 1`. Amplitudes are scaled to match, `out` is now `outall`, and `outs` is now `outch`.
- The `-d` flag leaves out the text drawings of the tables, so the messages are easy to read.

## Please check
- **301:** the class file has `1    1.6*p4` where the book has `11.6*p4`, and Csound 7 will not run it. This version follows the book.
- **304:** the text says two notes of 20000 give 102972 samples out of range, but the class file has only one note, so there is no warning. I put the second note back. With your original amplitudes Csound 7 counts 102964, so this is almost certainly the score ffitch used. At 0.6 each, the count is 98572, and the text now says so.
- **305 and 305a:** figure 3.7 is about two mistakes in the score, and your class file has them corrected. `305a` has the mistakes and `305` is your corrected score.
- **301 and 305:** `gauss` runs at the control rate, so its roughness depends on `ksmps`. A factor of `sqrt(10/ksmps)` keeps the sound of the original.
- **303:** the revised `fmbell` and `fmrhode` now give 14 samples out of range. In 1998 it was 1223.

## New in this edition
- "Six Mistakes to Mend": six short broken CSDs, in both styles, with the real Csound 7 messages.
- A third column in the list of messages with the Csound 7 wording. Of the 75 messages, 31 read the same today, 20 are worded differently, and 24 are gone.
- Three figures, each marked as new: the stages of a run, the score in beats and in seconds, and two notes going out of range.

## Corrections to the text
| Where | Printed | Now |
|---|---|---|
| Score Compilation | accelerations and declarations | accelerations and decelerations |
| Fig. 3.3, one row | 9.99 | 9.98 (beat 18 is at 9.98 seconds) |
| Fig. 3.4 caption | during compilation | during performance |
| Information Messages | M is the mean amplitude | M is the maximum amplitude, as in the fig. 3.4 caption |
| Warning Messages | 2^16 or 32,768 | 2^15, or 32,768 |
| Fig. 3.6 caption | Note the error message | Note the warning message |
| List of messages | "larger that", "shorter that", "more that" | than |
| List of messages | The names file | The named file |
| Spelling | manuaappendix, "it is it is", "better understanding the" | corrected |

In the printed list of messages, about ten explanations had been joined to the wrong message. I matched each one to its own.

## Questions for Dr. B
1. In 305, one note of instr 309 has an amplitude of 33 (now 0.001), so it is almost silent. Was an amplitude left out?
2. Do the Csound 7 column and the "Csound today" notes read the way you would want?

## Checks
- The six working CSDs render in Csound 7, and Classic and Modern match (1.000). `303` and `304` go over full scale on purpose.
- Each of the six broken CSDs fails in the way its text says, in both styles.
- Everything was played from the page in Chrome, and the page fits a phone.
