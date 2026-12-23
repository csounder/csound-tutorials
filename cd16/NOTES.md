# CD-ROM Chapter 16, CSD edition: changes and questions

Pedro A. G. Batista, neural networks in Csound. The text comes from the fifteen HTML pages of the 2000 CD-ROM, and the CSDs from the author's orchestras.

## A missing line in the original
In the back-propagation for the hidden layer, `idedw` is calculated but never written to the zak space. The weights between the input and the hidden layer were never trained. The line `ziw idedw, (i_dedw)+ineui*ihsz+ineuj` is now in the listing and in every CSD with RProp, and a note on the page explains it.

I tested it with the author's encoder, 10-5-10, 40 trials each:
| | solutions within 1000 epochs | median epochs |
|---|---|---|
| original, first step 2 | 21 of 40 | 214 |
| with the line, first step 0.1 | 40 of 40 | 21 |

## The CSDs
- **1601** (gray): the author's conversion between binary and Gray code, now with a tone for each bit.
- **1602** (perceptr): the associative memory. It takes every tenth sample, one in each control period, writes the answer to a table and plays it afterwards. The original ran at the sampling rate. Second answer: to the first sound with 10 percent noise.
- **1603** (bpxor): the exclusive-or. It was silent. The outputs are kept in tables every 20 epochs and played as four gliding tones. Allowed error 0.2 (it was 0.4).
- **1604** (encoder): 10-5-10 in place of 10-6-10, first step 0.1. It was silent. The hidden cells and the outputs play notes.
- **1605** (rptest): 16 trials with 2, 4, 8 and 16 hidden cells, one note for each. `int(rnd(istps))` in place of `int(rnd(istps-1))`, which never gave the largest value.
- **1606** (coding1, 2, 3): the three encodings in one instrument, with the error of the net added, so that you hear what the author describes.
- **1607** (morpher): two patterns and a stimulus, with the author's sounds. It learns while the source sounds play. Hidden layer of 4 cells (the table had 8). The correlation with the author's own sound of 1998 is 0.76.
- **1608**: the author's three source sounds and his result.
- custom and morpher1 to 3 are not separate CSDs. Their code is the same net as in 1607, with the encodings of 1606.
- The modern versions have the net as a few small opcodes with arrays.

## Corrections to the text
- Many apostrophes that were lost ("dont", "its"), some plurals and typing errors, and one parenthesis too many in the listing for exp(-inet).
- The links between the fifteen pages are gone, because everything is on one page.

## Checks
- All CSDs render in both styles without clipping, and Classic and Modern are the same, sample for sample.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.

## Question for Dr. B
- Would you like to tell Pedro Batista about the missing line? I don't have an address for him.
