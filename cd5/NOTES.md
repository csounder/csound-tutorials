# CD-ROM Chapter 5, CSD edition: changes and questions

Gabriel Maldonado, "Implementing MIDI Opcodes in Csound." The text comes from the HTML pages of the 2000 CD-ROM.

## The CSDs
The chapter is about C, and had no instruments. I wrote two CSDs that do the same steps with user-defined opcodes:
- **601**: `midic7` and `midic14`, with the same slider in 7 and in 14 bits, and with a table without and with interpolation.
- **602**: `moscil`, playing an instrument in place of an external synthesizer.

The C sources are the author's and are not changed. They belong to the Csound of 1997 and do not compile today. A note says so, and points to the two working plugins in Chapter 32.

**Question:** would you like a third plugin here, a modern C version of one of these MIDI opcodes?

## Corrections to the text
- The numbered source lines had run together in some of the listings. They are separated and indented again.
- Typing errors. The minimum and maximum were given in the wrong order twice, and "OSCIL structure" is MOSCIL.

## Checks
- Both CSDs render in both styles without clipping, and Classic and Modern are the same, sample for sample.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
