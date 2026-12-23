# Chapter 2, CSD edition: changes and questions

Jon Christopher Nelson, "Understanding Csound's Function Table GEN Routines." The text is taken from the printed book, and every sentence was compared with the print after the page was built. File names aside (`201.orc` and `201.sco` are now `201.csd`), these are the changes.

## Changed in every instrument
- Header: `sr = 44100`, `ksmps = 32`, `nchnls = 2`, `0dbfs = 1`.
- Amplitudes divided by 33333, so 20000 is 0.6. `out` is now `outall`.

## Please listen to and check
- **206 had a dangerous burst.** In Csound 7 the original file starts with a spike millions of times over full scale. The middle point of the GEN13 table is a hair away from zero, so its GEN4 normalizer begins with an enormous gain. One added line limits that gain to 200, which only affects the first instant.
- **206, odd and even were swapped.** In GEN13 and GEN14 the first strength is harmonic 0 (DC). The tables labeled "odd" make DC and harmonics 2, 4, 6. The one labeled "even" makes 1, 3, 5, 7. I measured the output to be sure. The labels are corrected, the numbers are untouched, and a short paragraph explains it.
- **208, two versions.** The printed listing runs the AM modulator at `adev` (index times modulating frequency). The text, the diagram and the class file use the modulating frequency itself. `208` follows the text, and `208a` is the printed version.

## Other changes to instruments
- 202, 203: tables 3 and 4 follow the book (3 is the sawtooth, 4 the square). The class files had them the other way round, which changes the order of two notes. Tables the score never plays were left out.
- 207, 208: envelopes start at the same relative level as before.
- 207, modern only: the five sets of tables have their own numbers, and an extra p-field, `p8`, chooses one.
- 210: the table indexes run at the audio rate. The original needed `kr = sr`.

## Corrections to the text
| Where | Printed | Now |
|---|---|---|
| Fig. 2.3 | "great.snd" | the soundfile used in the chapter, speech1.aiff |
| GEN11 | "Although f 14 above ... summing sines" | f 5, the pulse made with GEN10 |
| GEN7 | figure 2.18 | figure 2.19 |
| GEN4 | instr 205, figure 2.27 | figure 2.26 |
| Fig. 2.29 caption | odd, even | even, odd, as above |
| Fig. 2.37 caption | figure 2.37 | figure 2.36 |
| Fig. 2.42, Kaiser | `7 1.75` | `7 1 .75` (the text gives p7 a value between 0 and 1) |
| Spelling | Guassian, thought, musicians, Road's | Gaussian, through, musician's, Roads's |

## Figures
Csound built every table in the chapter from the printed f-statements, and the pictures are plots of the values it stored. The random tables will differ from the ones in the book. The four wave terrains are my choice of table pairs.

## Questions for the author
1. In 206, are the corrected labels what you meant, or should the numbers change so that the sound matches the printed words?
2. Those same tables put a strong DC offset in the output. Should the instrument remove it?
3. In 208, `atab` goes into table 37 unscaled, though the table spans 0 to 40 over 1024 points. It is unchanged. Is that intended?

## Checks
- All 22 CSDs render in Csound 7 without clipping. The highest peak is 0.99.
- Classic and modern versions match (1.000).
- Classic versions match the originals at 0.99 or better, apart from the changes above.
- Every instrument played from the page in Chrome with no errors.
