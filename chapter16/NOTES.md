# Chapter 16, CSD edition: changes and questions

John ffitch, "A Look at Random Numbers, Noise, and Chaos with Csound." The text is taken from the printed book, and every sentence was compared with the print after the page was built. These are the changes.

## Changed in every instrument
- Header: `sr = 44100`, `ksmps = 32`, `nchnls = 2`, `0dbfs = 1`. `out` is now `outall`, and `outs` is `outch`.
- Amplitudes are divided by 33333, so 30000 is now 0.9.

## Please listen to and check
- **1602** draws new random values 5512 times a second (`setksmps 8`), close to the 4410 of the original, because the blur depends on that rate.
- **1604** follows the book: the strike lasts .1 second. Your class file has .5 second. It is 2 dB softer, because the start of the strike clipped. The noise band was centered on `iamp`, the amplitude, which happened to be 5000, so I wrote 5000 there.
- **1605** has the three notes of the book. The CD-ROM and class file play one 90-second note. The tone on the CD-ROM is near 735 Hz because its steps were ten samples long, and I kept that. One number at the top changes it.

## New in this edition
- **1606:** nine distributions as streams of notes. **1607:** white, pink, brown and blue noise. **1605a:** the Duffing equation at a chosen pitch. **1608:** the van der Pol equation as an oscillator.
- The figures of the distributions show the curve of the book over a count of 60000 values from the real opcode in Csound 7.

## Corrections to the text
| Where | Printed | Now |
|---|---|---|
| White noise | an energy of 1000/√2 | an RMS level of 1000/√3 (for a uniform distribution) |
| Normal curve | exp(−x²)/sqrt(2π) | exp(−x²/2)/sqrt(2π) |
| Poisson | exp(λ)(λⁿ)/n | exp(−λ)λⁿ/n! |
| Equation 16.4 | no parentheses | (15625 Xₙ₋₁ + 1) mod 2¹⁶ |
| Fig. 16.17, the C code | the braces do not match, and the array is never cleared | fixed |
| Fig. 16.18 | e⁵a⁵ cos(3ct); an extra parenthesis; "equation 16.6" | e²a⁵; removed; equation 16.5 |
| Equation 16.8, van der Pol | y″ + ey′(1 − y) + y = 0 | y″ − ey′(1 − y²) + y = 0 |
| Several places | shows a heads, Weilbull, give an approximation | fixed |

I checked the frequency series (16.6) by solving the equation numerically, and it is right as printed.

## Questions for John ffitch
1. 1603 reads its pitch with `cpspch` and 1604 with `cpsoct`, though the diagram of 1604 shows CPSPCH. That puts the second bell about eight semitones lower. Is that on purpose? I left it.
2. In 1605, x takes the value of y instead of moving toward it (`axnew = ay`). It still oscillates, with a period of six steps. 1605a uses the usual step, x = x + h*y. Is that what you meant?
3. The argument of `exprand` is the average in Csound 7, not the upper limit that the text describes. I added a note.

## Checks
- All 9 CSDs render in Csound 7 in both styles without clipping, and Classic and Modern match (1.000, except 1606, which is different every time on purpose).
- 1601 to 1604 match your class files (0.99 or better).
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
