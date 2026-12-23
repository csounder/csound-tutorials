# CD-ROM Chapter 33, CSD edition: changes and questions

Brian Evans, "Composing Fractal Music with Csound." The text comes from the eleven HTML pages of the 2000 CD-ROM, now one page, and the scores from the DVD folder 33_Brian_Evans.

## The CSDs
- 3301 is example1, with the author's score.
- 3302 to 3305 are his Scores 1 to 4. On the CD-ROM each had four score files, and here instrument 1 calculates the notes. All 3135 notes have the same pitch as in his files, and start within .01 second of them.
- The voices were mono files. They now have four places in stereo.
- 3306 takes the place of the JavaScript page "Create a Score!". The two views are new.
- 3307 is new. It does what "Final Thoughts" suggests: one line for pitch, one for dynamics, one for the FM index.
- 3308 is chowningfm.csd of the DVD. The `<` ramps are now numbers.

## Corrections
- The second program added time only when a number repeated. It now adds it for every point, as the text says.
- Score 3: event length .25, not .125, for voices 1 and 3.
- `yNex`, `MaxInteration`, `Lamda` and typing errors in the text. P.H. Richter and A. Craig in the references.

## Not changed
- The scale of Score 3 jumps an octave before its last row (9.06, then 10.07). It is in the author's score files too, so it is in the music.

## Checks
- All CSDs render in both styles without clipping, and Classic and Modern are the same, sample for sample.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
