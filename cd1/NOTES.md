# CD-ROM Chapter 1, CSD edition: changes and questions

Bill Alves, "Csound-based Microtonal Synthesis and Control with MIDI." The text and the block diagrams come from the HTML pages of the 2000 CD-ROM.

## The CSDs
- The chapter has only the lines that compute the pitch. Your class version (alves_01.csd) played them as plain sines, and its score used only two of the instruments. Here every instrument is complete, has a sound with enough harmonics to hear the tuning, and has a score of its own.
- **201 to 209, 2306**: the code is the author's. The scores with music from the chapter are his. The scales and chords that show the other tunings are mine.
- **204** has the two tuning tables of the chapter, and compares a meantone chord with the equal-tempered one.
- **207** has three copies of the instrument, because each voice needs its own reference.
- **208** stretches the octaves around middle C. The printed formula stretches from octave 0, which also raises every note by more than a semitone.
- **210 and 212** were for a MIDI keyboard. They now play from the score, and `midinoteonkey` lets them play from a keyboard too. **211** needs a MIDI controller, so it is shown but not playable.
- **phimonics** and **highway70** (part 5, complete) are from the CD-ROM. `highway70` keeps a large control period (256 samples, the original had 300), because its `balance` opcodes overshoot with a small one.

## Question for you
- *Highway 70* has seven parts, with 10 MB of samples. I put part 5 on the page. Do you want all seven?

## Corrections to the text
- Words that had lost the space between them, and small typing errors.
- "a subset of 2TET" is now 22TET. The multipliers in the table are steps of 22-tone equal temperament.
- "improvised significantly" is now "improved."
- The figures were numbered 2.1 to 2.19 (one of them 23.10). They are now 1.1 to 1.19, the number of the chapter on the CD-ROM.
- Two references were listed twice.

## Checks
- All 12 CSDs render in Csound 7 in both styles without clipping, and have the same peak and RMS level in both.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
