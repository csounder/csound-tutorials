# CD-ROM Chapter 12, CSD edition: changes and questions

Mark Ballora, Bruce Pennycook and Leon Glass, "Audification of Heart Rhythms in Csound." The text and the figures come from the HTML pages of the 2000 CD-ROM.

## The CSDs
- The heart data are the authors' own. I took the 3552 values from the score of *cardioambi_stereo.csd* in the class folder and put them in a text file, *hrv.txt*. An instrument schedules the notes from it, in place of thousands of score lines.
- **1201**: the third version, with all four streams. Encoding and decoding were two separate CSDs; now they are one. The four loudspeaker signals are folded to stereo, with the rear at 60 percent. The line for four channels is in a comment.
- In the original score each stream used its own copy of the data, with small differences. Here all four read the same table.
- The limits between the four waveforms were given as durations for each stream (.008, .017, .037...). They are now one set of limits on the heart values: .8, .95 and 1.1 seconds.
- **1202**: the same data at four speeds. Mine.
- **1203**: the first version, which the text describes but the CD-ROM did not include. I made it from the description, with 3552 beats in place of 8192.

**Question:** Mark Ballora died in 2019. Would you like to add a line in his memory?

## Corrections to the text
- The angles in the text had broken symbols (`\F(3π,4)`). They are "3π/4 radians, or 2.3562" again.
- Some dashes had become question marks.
- Figures are numbered 12.1 and so on. A few typing errors.

## Checks
- All CSDs render in both styles without clipping, and Classic and Modern are the same, sample for sample.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
