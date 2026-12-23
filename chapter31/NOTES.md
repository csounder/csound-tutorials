# Chapter 31, CSD edition: changes and questions

John ffitch, "Extending Csound." The chapter is about the C code of Csound, and the book has no instruments for it. The text is taken from the printed book, and every sentence was compared with the print after the page was built.

## New in this edition
- **A section called "Adding an Opcode Today."** Since the book, you can write an opcode in Csound itself, or in C as a plugin that Csound loads. The section does both with `chaos`, the imaginary opcode of the chapter.
- **3101** plays `cpsxpch`, the first example of the chapter, in three equal-tempered scales.
- **3102** plays `nlfilt`, the second example.
- **3103** is `chaos` as a user-defined opcode: the logistic map, with the arguments that the chapter gives it.
- **chaos.c** is the same opcode as a plugin. I compiled it and ran it with Csound 7.1 on Linux. Its output is identical to 3103, sample for sample. I could not test it on a Mac.
- These examples are my work, not John ffitch's, and the page says that they are new. He may want to look at them.

## Corrections to the text
| Where | Printed | Now |
|---|---|---|
| Header file | "vector of length ksamps" | ksmps |
| Header file | `float *ar /* The output */` | with the missing semicolon |
| The code | `int nsamps = ksmps;` but `--nsmps` | nsmps in both places |
| Utilities | "Hetrodyne", "coma-separated" | "Heterodyne", "comma-separated" |

The list of source files is the one of 1999. A note on the page says so and links to the current sources.

## Checks
- The 3 CSDs render in both styles without clipping, and Classic and Modern are identical.
- They played from the page in Chrome with no errors, and the page fits a phone.
