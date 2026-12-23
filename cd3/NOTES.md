# CD-ROM Chapter 3, CSD edition: changes and questions

Gabriel Maldonado, "MIDI Instrument Designs for Real Time Performance." The text and the diagrams come from the HTML pages of the 2000 CD-ROM.

## The CSDs
- All the instruments play from the score, so they can be heard on the page. They are also ready for a keyboard, through `midinoteonkey` and `midicontrolchange`. I could not test them with a real keyboard. The scores are mine.
- **402 and 403**: with one 7-bit controller value from the score there is no need for `midic14`, so the range is computed in the instrument. The range is the author's, from -4 to +4 octaves. In 403 table 2 bends the scale of the wheel.
- **404**: the table numbers differ between the CD-ROM text and the class version (5, 10 and 11 were missing). I made the three missing tables. The ring modulation was scaled for 16-bit amplitudes and is rescaled.
- **406** was the number of two instruments. The second one is 4061 here.
- **407, 409, 410, 411** send MIDI to an external synthesizer. On the page a small instrument, 500, stands in for the synthesizer. The MIDI OUT line is in each file as a comment. 408 does the same as 407 with a simpler opcode, so its listing is in the text and 407 uses that method.
- **411**: `limit` and `wrap` are used as printed.

## Corrections to the text
- Figures 4.1 to 4.22 are now 3.1 to 3.22.
- Typing errors, and "instrument 412" is 411.
- The text refers twice to an appendix of opcode syntax. The CD-ROM page does not have it, so they now name the Csound Reference Manual.
- A note gives the present names of the opcodes (`ctrl7`, `ctrl14`, `noteondur`, `midion`, `outkc`), and says that controller opcodes no longer crash Csound when a score starts the instrument.

## Checks
- All 10 CSDs render in both styles without clipping. Classic and Modern are the same, sample for sample.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
