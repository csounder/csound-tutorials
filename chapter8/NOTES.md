# Chapter 8, CSD edition: changes and questions

Andrew Horner and Lydia Ayers, "Contiguous-Group Wavetable Synthesis of the French Horn in Csound." The text is taken from the printed book, and every sentence was compared with the print after the page was built. These are the changes.

## Changed in the instrument
- Header: `sr = 44100`, `ksmps = 32`, `nchnls = 2`, `0dbfs = 1`. Amplitudes are divided by 33333, and `out` is now `outall`.
- The loudness of the notes follows your class file, which is louder and more even than the printed score.
- In the modern version every wavetable has a name that says its range and its group.

## Corrections to the text
| Where | Printed | Now |
|---|---|---|
| The Implementation | p4 = pitch, p5 = amplitude | p4 = amplitude, p5 = pitch, as in the code and in the rest of the text |
| The Implementation | ifiltcut | ifcut, as in the code |
| The Implementation | Since we know ..., so we can push | Since we know ..., we can push |
| Fig. 8.4 caption | continuous-group | contiguous-group |
| Titles | Strauss's', Til Eulenspiegels' | Strauss's, Til Eulenspiegel's |

## Figures
- The music notation in figures 8.1 and 8.7 is newly engraved from the printed figures.
- Figures 8.2 and 8.3 are drawn from the instrument's own tables and envelope.
- Figure 8.6 was calculated again with a million numbers. Every hundredth of the range received between 9,717 and 10,258 of them.
- A new picture shows the spectrum in each of the eight ranges.

## Question for Andrew Horner and Lydia Ayers
1. The table for the lowest range has no harmonic 17. Is that how the original tone was, or was it left out by accident?

## Checks
- The CSD renders in Csound 7 in both styles without clipping (highest peak 0.89), and Classic and Modern match (1.000).
- The classic version matches the class file (1.000).
- Both versions played from the page in Chrome with no errors, and the page fits a phone.
