# CD-ROM Chapter 21, CSD edition: changes and questions

Josep M. Comajuncosas, "Wave-terrain Synthesis." The text comes from the HTML page of the 2000 CD-ROM, and every CSD from the author's orchestra of the same name.

## The CSDs
- 2101 to 2110 are wts1 to wts10, and 2111 to 2113 are example1 to example3. ksmps is 1, as in the originals.
- The classic versions make one table in every control period with reinit, as the author did. The modern ones make them in one loop. The tables are the same.
- **2106** plays the interpolated signal. The original calculated it but played the one without interpolation.
- **2112**: GEN21 does not scale its values to 1 any more. A second table with GEN18 does it.
- **2111**: the long notes last 18 seconds in place of 25.
- I left out `igoto end`, which the author needed for his version of Csound.

## Corrections
- Two parentheses and the letter t in the formulas, and many typing errors.

## Checks
- All CSDs render in both styles without clipping, and Classic and Modern are the same, sample for sample.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
