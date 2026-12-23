# CD-ROM Chapter 42, CSD edition: changes and questions

Derek Pierce (Beatsystem), "Composing Invade: Areas Where Nothing's Definite." The text comes from the HTML page of the 2000 CD-ROM. The orchestra, the score, the soundfile and the recording come from its folder of featured music.

## Question for you
- The CD-ROM has Derek's recording of the piece (invade.mp3, 3:00). Would you like it on the page, beside the CSD?

## The CSDs
- 4204 is the complete piece with its 3300 score lines. 4201 to 4203 are its three parts alone. 4202 and 4203 are shorter than in the piece.

## Corrections
- The score line of `granule` ends after the first of four pitches. Csound now needs the other three. With the values of the `granule` page of the author's folder (1, 1.42, .29 and 2), the piece agrees with his recording, so these are very probably the ones he used.
- The table is read with the sample rate of the soundfile.
- Amplitudes are divided by 32768 and raised by 1.4, close to the level of the recording.
- Text: the grains go from .3 to .002 seconds and the gaps from .2 to .002 seconds (the text said milliseconds). "Latest" was "lastest."

## Checks
- All CSDs render in both styles without clipping, and Classic and Modern are the same, sample for sample.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
