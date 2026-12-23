# CD-ROM Chapter 30, CSD edition: changes and questions

Kim Cascone, "Recontextualizing Ambient Music with Csound." The text comes from the HTML page of the 2000 CD-ROM, and the piece from bluecube.orc and bluecube.sco.

## The CSDs
- 3001 to 3004 and 3006 have one instrument each, with the global reverb. 3010 is the whole of *blueCube*.
- 3005 is the author's test of `reson`, with two more bandwidths. White noise comes from `rand` (it was `randh` at 20000 Hz).
- 3007 is the noise-band glissando that the author commented out, with its 34 notes. Its panning oscillator went from -20 to 20, and here it goes from 0 to 1.
- 3008 and 3009 are two instruments of the piece that the text does not describe.
- *blueCube* is 6 dB louder than the original, and the single instruments are 12 to 22 dB louder.
- 3002, 3009 and 3010 have a `ksmps` of 10, for the short clock pulses of `samphold`.

## Corrections
- The constant power panning had no parentheses, and used 0 to 1 as an angle. See the note on the page. In the original the FM birds with pan 0 were in the middle, and those with pan 1 were out of phase.
- Dodge and Jerse were "Dodge and Thomas," and typing errors.

## Checks
- All CSDs render in both styles without clipping, and Classic and Modern are the same, sample for sample.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
