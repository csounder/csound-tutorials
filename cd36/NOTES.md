# CD-ROM Chapter 36, CSD edition: changes and questions

Matt Ingalls, "Composing with Csound on the Macintosh." The text comes from the HTML page of the 2000 CD-ROM. The chapter had no code. The score generator is from the folder 36_Matt_Ingalls of the 2011 DVD.

## Questions for you
- The text says that the score generator is "described in detail in the appendix." We do not have an appendix. Does Matt Ingalls have it, or one of the two *f(Ear)* pieces?

## The CSDs
- 3601 is schottstaedt.csd with its generated score. Amplitudes are 1.8 times the original.
- 3602 joins scogen.csd (which wrote a score file) and the string instrument. It also has a seed, and notes that can end with the gesture. In his file these were still "[todo]".
- 3603 (grains, with an exponential distribution) and 3604 (`quantize`) are new. They follow the author's description of these features.

## Something in scogen.csd
- `tablei` read tables of two points with an index from 0 to 1, so it reached only the middle of each line. The tables of 3602 have the values that he heard (density .8 to .405, pitch 8 to 6 and 8 to 10), not the ones in his score (.8 to .01, 8 to 4 and 8 to 12).

## Checks
- All CSDs render in both styles without clipping, and Classic and Modern are the same, sample for sample.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
