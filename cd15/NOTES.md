# CD-ROM Chapter 15, CSD edition: changes and questions

Pedro A. G. Batista, "An Introduction to Sound Synthesis with Wavelet Packets." The text comes from the HTML pages of the 2000 CD-ROM, and the CSDs from the author's orchestras.

## The CSDs
- **1501** (wpt): three tone bursts in place of one. The first uses the filter and sequence of the text, the second those of the original file, the third the Coifman 12 filter.
- **1502** (wsynth): the author's score. The flag that asks for a new table was cleared only at i-time in the original, so the whole table was calculated again in every control period. It is a k-rate variable now, and the table is calculated only when something changes. The sound is the same.
- **1503** (fwt): plays the original sound first and then the sound after the two transforms. ksmps is 512, the size of the window (it was 490).
- **1504** (denoiser): plays the noisy sound first and then the denoised one. ksmps is 8192, the size of the window (it was 7350). Sigma 18000 is 0.55 with 0dbfs = 1.

## Corrections
- The first number of the Coifman 12 filter was 1.15875967387. It is .0115875967387. The sum of the coefficients is then 1, and the filter is orthogonal (I calculated both).
- One index in the Mathematica listing (j in place of i in the Sum) and capital letters in the C listing.
- `itablew` is `tableiw`. The Modern versions use `tablew`, the present name.
- Typing errors, figure numbers and captions. I left out Wickerhauser's 1993 telephone number and email address.

## Checks
- All CSDs render in both styles without clipping, and Classic and Modern are the same, sample for sample.
- In 1503 the sound after the round trip equals the original (largest difference 4e-18).
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
