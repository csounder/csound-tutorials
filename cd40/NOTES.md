# CD-ROM Chapter 40, CSD edition: changes and questions

Luca Pavan, "On Composing The Impossible Planet." The text and the figures come from the HTML page of the 2000 CD-ROM. The orchestra, the score and the voice come from the DVD-ROM of 2011.

## Question for you
- The CD-ROM has only a very short MP3 of the piece. Does Luca have the original recording, to compare with 4004?

## The CSDs
- 4001 to 4003 build the instrument in the three steps of the text: wind, filters, rotation. Their scores are new.
- 4004 is the complete piece, with the author's 106 notes.

## Corrections
- `p16`, the direction of the rotation, was tested in instr 99, which has no `p16`, so all the sounds turned the same way. It is now in instr 1, as the text describes it.
- `balance2` is used in place of `balance`.
- `sndwarp` stops with an error when the stretch is 0. Its smallest value is now .01.
- Amplitudes of the piece are multiplied by .24, because the sum was over full scale.
- Text: "is shown below", "44,100 Hz", and the name of the opcode, `sndwarp`.

## Checks
- All CSDs render in both styles without clipping, and Classic and Modern are the same, sample for sample.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
