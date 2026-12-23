# Chapter 21, CSD edition: changes and questions

Barry Vercoe, "Understanding Csound's Spectral Data Types." The text is taken from the printed book, and every sentence was compared with the print after the page was built. These are the changes.

## Changed in every instrument
- Header: `sr = 44100`, `ksmps = 32`, `nchnls = 2`, `0dbfs = 1`. `out` is now `outall`, and `outs` is `outch`.
- The spectral opcodes expect the old amplitudes, so the sound going into `spectrum` is multiplied by 32768.

## 2101, the beat tracker: please listen to and check
- The class CSD plays the score but does not start the tracker: the score has no note for `instr 2101`, and function tables 4 and 5 are missing. Here the tracker works.
- There is no microphone on a web page, so a new instrument taps instead, at 120, up to 160 and down to 95 beats a minute. The tempo it hears follows within a few beats. A comment in the code says how to put a microphone back.
- The tables for loudness, threshold and half-time were not printed. The ones here are mine.
- The printed `tempest` line has one number too few (the feedback). It is now .2.
- `tempest` in Csound 7 reads past the end of its memory table, so with a normal table it finds no beat. A table with one value avoids this. This looks like a bug to report to the Csound developers (`tempeset` in `OOps/disprep.c`: the phase is multiplied by the table length twice).

## 2101a, the whole prelude (new)
- The score on the CD-ROM is Bach's Prelude in C-sharp Major, BWV 872, from Book II of The Well-Tempered Clavier. I named it from the notes and the bar count. Please confirm.
- It ran 540 seconds at 60 beats a minute. It is now 240, and 330 in the second part, so it lasts about two minutes.
- Two notes in the bass (beats 16 and 336) had no amplitude in the score, and that silenced the bass until the next amplitude. It is restored.
- Very short notes made the envelope overshoot, so its decay is now shorter on those notes.

## 2102, the harmonizer: please listen to and check
- It sings along with `sing.aif` from Chapter 1 in place of a microphone.
- `harmon4` is now a part of every Csound, so no accelerator card is needed.
- The delay is 1024 samples (.023 seconds) instead of .066, which was right for a sampling rate of 16 kHz.
- There was no CSD in the class folder. It was made from the book.

## 2102a, a voice-controlled synthesizer (new)
- Made from the author's suggestion in the text. It uses the Hamlet recording from Chapter 20.

## Corrections to the text
| Printed | Now |
|---|---|
| "different.Although", "Therefor", "intially", "fixedratio" | "different. Although", "Therefore,", "initially", "fixed-ratio" |
| `ifrqa`, `idsinrs` in the `spectrum` line | `ifrqs`, `idsines`, as in the text |
| `specaddm wsig` | `specaddm wsig1, wsig2` |
| f 3, f 4 and f 5 | f 13, f 14 and f 15, since the Bach score uses f 3 for its waveform |
| "B, Scharf" | "B. Scharf" |

## Checks
- All 4 CSDs render in Csound 7 in both styles without clipping, and Classic and Modern are identical.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
