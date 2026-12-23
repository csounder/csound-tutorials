# CD-ROM Chapter 35, CSD edition: changes and questions

Arthur B. Hunkins, "Via Creativa/Via Transformativa, Gifts, Lux Hominum, Et Vitam Venturi III." The text comes from the HTML page of the 2000 CD-ROM, and the pieces from music/featured/hunkins.

## The CSDs
- 3501, 3502, 3503 and 3505 are the four complete pieces, with the scores of the CD-ROM. I compared the loudness of each with the MP3 of the CD-ROM. *Via Creativa* and *Gifts* are the same (correlation .9999), and *Et Vitam* .96, because of its random modulation. In *Lux Hominum* the notes and spectra are the same, but the loudness changes in another way when two tones of nearly the same frequency meet.
- 3503 plays for 16 minutes.
- 3504 (the twelve colors) and 3507 (a random *Et Vitam*, made by Csound with the rules of vitam.s11) are new. 3506 is vitamt.orc, with bells of three seconds, not five.
- The four orchestras are at 44100 Hz. The page versions of two of them had 8000.

## Changes in the code
- `i0` notes gave a value to a global variable in the header. Csound does not do that now, so 90 Hz (*Gifts*) and 400 Hz (*Et Vitam*) are written there.
- *Gifts*: the global reverb signals are now cleared.
- *Lux Hominum*: a DC offset is removed from instruments 2 and 15. The tempo of 40 is calculated into seconds.
- "In Vitam Venturi" in the text is now "Et Vitam Venturi". The last paragraph has two sentences from the author's page about Score-11.

## Checks
- All CSDs render in both styles without clipping, and Classic and Modern are the same, sample for sample.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
