# Chapter 5, CSD edition: changes and questions

John ffitch, "Using Csound's Macro Language Extensions." The text is taken from the printed book, and every sentence was compared with the print after the page was built. These are the changes.

## Changed in every instrument
- Header: `sr = 44100`, `ksmps = 32`, `nchnls = 2`, `0dbfs = 1`. Amplitudes are divided by about 33333, `out` is now `outall`, and `outs` is now `outch`.
- The scores keep their macros, repeats, marks and expressions, since they are the subject of the chapter. Csound 7 runs all of them.

## Please listen to and check
- **501 to 504** follow your class files, whose notes and numbers differ a little from the book. The expanded listings (figures 5.2 and 5.7) match them.
- **512** now has the `$REVERB.` macro of figure 5.18 in it. The class file had the macro already written out.
- **513 is new:** the class folder has no file for figure 5.20, so I made one from the book's listing, with the score of 512.
- **512 and 513:** `turnon 599` never ends when a CSD is rendered to a file, so the score starts the reverb. The long silences are shorter.
- **514, the instrument library:** the class file used a flute, a bassoon and a guitar. The book uses a clarinet, so 514 now does too. All six library files are included, in both styles.
  - `my_fx` had two unused effects that both cleared the wrong variable, so only the reverb is kept.
  - In Csound 7 the clarinet hardly sounds when its breath envelope starts at zero. The breath is now steady, and the envelope comes after `wgclar`.

## New in this edition
- Three drawings of the scores: the canon (511a), relative starting times (511b) and the phase music (511c).
- "Csound today" notes on named instruments, score loops and user-defined opcodes.

## Corrections to the text
| Where | Printed | Now |
|---|---|---|
| Fig. 5.1 caption | p4, p5 and p6 | p6, p7 and p8 |
| Fig. 5.7, amplitudes | 3000, 4000 | the same amplitudes as the score |
| Fig. 5.16, sorted score | several numbers run together, and a second section 10% too long | sorted again, and checked against Csound |
| Fig. 5.17 | two copies, at normal speed and 1.2 | the class score, with three copies at 1, 1.5 and 2.5 |
| Fig. 5.19 | ga = garvb+a1 | garvb = garvb+a1 |
| Fig. 5.19 caption | figure 5.15 | figure 5.18 |
| Fig. 5.21 caption | figure 5.17 | figure 5.20 |
| Spelling | simply macros, score to like, subsequent chorus, note-on sets, phaseshifting | corrected |

## Question for John ffitch
1. Is there anything you would add about score macros in Csound 7?

## Checks
- All 16 CSDs render in Csound 7 in both styles without clipping, and Classic and Modern match (1.000).
- Classic versions match the class files, apart from the changes above.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
