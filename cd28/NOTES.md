# CD-ROM Chapter 28, CSD edition: changes and questions

Riccardo Bianchini, "Composing with Csound: Howl and Macchu Picchu." The text comes from the author's 21 small HTML pages on the 2000 CD-ROM (now one page), and the pieces from the class folder.

## The CSDs
- 2801: *Macchu Picchu*, the introduction. The class CSD had `ksmps` 1, and this has 32.
- 2802 to 2805: *Howl*, the four sections of the score, one CSD each. `ksmps` is 10, because the voice instrument needs exactly 10 ms to skip to its place in a sample. Section 3 is 4 dB lower than the score, so that it does not clip.
- 2806 to 2809: *I dannati della terra*, sections 1, 5, 6 and 12. In the class CSD all four started together at time 0.
- Amplitudes in dB for 16 bits are 90 dB lower in the orchestra: `ampdb(p4-90)`.
- "Random position" was `randh` with a seed of -1, which does not give a new place for every note. It is `random` now.
- The sound files are FLAC, and the voice has a sampling rate of 22050. That makes the page 3 MB instead of 10.

## Filled in, please check
- The *Howl* score has notes for instruments 7 and 17, and there is no such instrument in the orchestra. They play with instrument 2 (flou), which has the same p-fields and is never used in the score. Without them there are 20 seconds of silence in part 3.
- The trumpet analysis tr1b.het was not on the CD-ROM. Section 6 and section 12 use the brass analysis of CD-ROM Chapter 17.

## Corrections
- *I dannati*, instrument 4: the sum had `a7` twice and never `a6`.
- *I dannati*, instrument 3: a condition tested p13 twice (`p13!=0 && p13==0`). It is p12 and p13.
- English spelling, lightly. The author's own way of writing is as it was.
- I left out one line of the biography with the names and ages of his children.

## Questions
- The voice recordings in *Howl* are of lines from Allen Ginsberg's poem. The poem is still under copyright. Is it all right with you to have them online?
- Do you know what became of the full recordings of the three pieces?

## Checks
- All CSDs render in both styles without clipping, and Classic and Modern are the same, sample for sample.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
