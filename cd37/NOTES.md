# CD-ROM Chapter 37, CSD edition: changes and questions

Magdalena Klapper, "Composing with Csound: adesą TN." The text and diagrams come from the 2000 CD-ROM. The orchestras, scores and letters are from the folders 37_Magdalena_Klapper and 13_Samples of the 2011 DVD. (Her gongs and the letter T, SOUNDIN.65 to 99, were in the samples folder.)

## Questions for you
- Only the score of the first part of *adesą TN* was published. Does Magdalena Klapper-Rybicka have the second part, or a recording? She could also tell us which letters are her favorites.
- The title is "adeson TN" in the table of contents, because the character ą was not available. On the page it is *adesą TN*, as in her logo.

## The CSDs
- 3701 to 3704 are sections of the first part. 3709 is all of it, and 3710 is the complete *Collage*.
- 3705 to 3708 play the instruments of the second part (4, 8 and 10), and instrument 5, with new scores. The heterodyne analyses for `adsyn` are new. SOUNDIN.94 is probably one of the heart recordings.
- The letters are cut to the length of the tables in her score, and saved as FLAC.
- The CSDs have a level (`gigain`), because the original sums were sometimes larger than full scale, or very quiet.

## Corrections
- Instrument 5 used the frequency as its amplitude.
- Instrument 9 had `iamp*aout=afiltr`, which is not Csound. It is now `aout = afiltr`. (The score never goes there.)
- *Collage*: one note began at "74/0". It is now 74.0.
- *Collage* had a sample rate of 30000 Hz. The noise generator has a factor of .56, for the different gain of `reson`.
- The author's English: about 35 small errors.

## Left out
- Instruments 3, 7, 12 and 98, which the first part does not use, and the page with descriptions of opcodes, which was copied from the Csound manual.

## Checks
- All CSDs render in both styles without clipping, and Classic and Modern are the same, sample for sample.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
