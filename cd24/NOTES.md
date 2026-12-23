# CD-ROM Chapter 24, CSD edition: changes and questions

Themis Katsianos, "Designing Digital Butterworth and Chebyshev Filters." The text comes from the HTML page of the 2000 CD-ROM, and the CSDs from the class folder.

## The CSDs
- 2401 to 2404 are the author's Butter3rdLow, Butter5thHigh, Cheby2ndPass and Cheby2ndReject. `ksmps` is 1, because the output of one sample is needed for the next.
- 2405 is new. It turns Tables 1 to 5 into function tables and calculates a filter of any order from 1 to 5.
- The author's test sound, *All of Me* by the McGill Swing Band (McGill Records), was not in the folder for this chapter, and it is a commercial recording. The page uses a four-second swing loop that I made in Csound. The gains in the scores are a little lower to suit it.

## Corrections
- Band-reject filter: the printed `ib1` used `ivar` where equation (19) has 1.965267. The filter was wrong by 26 dB near 11 kHz. The author's CSD was right.
- Table 6, order 4: the factors were those for a ripple of 2 dB. The new ones multiply out to row 4 of Table 5.
- Equation (10): p → -p in equation (4) is z → -z in equation (5).
- Equation (A.7): the sign of the first term was minus. With a plus it gives the numbers in Tables 5 and 6.
- Table 6, order 1: 1.965267 is 1.9652267, as in Table 5. (The instruments use 1.965267. The difference is too small to hear.)
- All the equations were small pictures, and four of them were blank. They are text now.
- I checked Tables 1, 2, 3 and 5 and the coefficients of all four instruments against SciPy.

## Checks
- All CSDs render in both styles without clipping, and Classic and Modern are the same, sample for sample.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
