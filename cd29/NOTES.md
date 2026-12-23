# CD-ROM Chapter 29, CSD edition: changes and questions

Noel Bush, "Temporal Synthesis." The text comes from the HTML page of the 2000 CD-ROM, and the music from intract.orc and intract.sco.

## The CSDs
- 2901 is new: a miniature of the SubSub program in Csound. It reads the drawing of *tract*. I traced the line in the picture and put 64 points of it into two tables.
- 2902 to 2905 are the opening of *intract*: instr 1, instr 2 and instr 4 alone, and then together. The notes are the author's, with four decimals.
- The orchestra had 1243 lines. The model of the room was written out twice, in instr 2 and instr 4. It is one opcode here.
- The levels are 4 to 14 dB higher. The original score had notes of 38 to 50 dB, very soft for 16 bits.
- `balance` is `balance2`.

## Slips in the orchestra
The author's code calculated these values and then used others with nearly the same name. I used the ones that the comments describe. You can hardly hear the difference.
- The reflections of the second note of each pair used the distances of the first note.
- The west wall used the distance of the east wall, and the south wall the delay of the north wall.
- Instr 2: the second note's buzz had the first note's frequency.
- Instr 4: its reverb signal went to the reverb of instr 2, so instr 94 was silent.
- Instr 4: the wobble of the second note used p13 instead of p14.

## Corrections in the text
- Minus signs had become "±" in the definitions of U, P' and R'. I wrote the series again with subscripts.
- The formula for D(p) ended with D(r_u). It must be D(r_t), as the sentence after it says.
- "sub sub" is "subsub", and typing errors.

## Questions
- The whole piece lasts 18 minutes and has 8672 notes, 1.7 MB of score. The page has the first minute. Shall I add the complete CSD as a download?
- The C source of SubSub was on the CD-ROM as 17 HTML pages. Would you like them on the site too?

## Checks
- All CSDs render in both styles without clipping, and Classic and Modern are the same, sample for sample.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
