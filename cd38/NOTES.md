# CD-ROM Chapter 38, CSD edition: changes and questions

James Mobberley, "The Csound SuperSampler/Sequencer." The text and the code come from the HTML page of the 2000 CD-ROM.

## Question for you
- The files soundin.2, .3 and .5 in the DVD folder 38_James_Mobberley are spoken words, with other durations than in the chapter, so they are not the author's piano sounds. Does he have the originals (a tap, a staccato C1, a plucked C6)? Or a recording of the piece for Barry Hannigan?

## The CSDs
- 3801 is sampenv.orc with piano1.sco. The three sounds are new, with the author's durations. The low C is made from the "SY Grand" piano of the DVD samples, and the tap is Wood.wav.
- 3802 to 3805 play the examples of the text: pitches, envelopes, overlapping hairpins and panning.
- 3806 is new: the "fifty piano attacks" of the first paragraph, made with `event_i` and `loscil`.

## Corrections
- The order of `p5` and `p6` in the text and in the examples (last pitch, then divisions of the octave).
- The text said that `p11` reverses the sound. It is `p12`.
- `gotonoclick`, `gototaper` and so on had no space, and two statements were on one line with a colon. The long comments are shorter.
- The basic volume is .12 (3000 was .09).

## Checks
- All CSDs render in both styles without clipping, and Classic and Modern are the same, sample for sample.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
