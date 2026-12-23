# CD-ROM Chapter 2, CSD edition: changes and questions

Michael Berry, "Real-time Synthesis in Csound with MIDI Control." The text and the diagrams come from the HTML pages of the 2000 CD-ROM.

## The CSDs
- **303 to 307**, the five MIDI instruments, now play from the score, so they can be heard on the page. They are also ready for a keyboard: `midinoteonkey`, `midicontrolchange` and `midipitchbend` take the values from MIDI if a key started the note. I could not test them with a real keyboard. The scores are mine.
- **301 and 302**: `xyin` is replaced by two envelopes that move like a mouse. The line with `xyin` is still in the file, as a comment.
- **308** passes live audio from input to output. It is shown but not playable on the page.
- In the class versions, function tables 3 and 4 were copies of 1 and 2, and table 2 is a `fof` attack, not a waveform. The four waveforms are now sine, triangle, square and sawtooth.
- **307**: the attack of the second oscillator was computed from the scaled amplitude (`128-iveloc`). It now uses the velocity, as the text explains. The filter now follows the text too (200 to 2200 Hz).
- **voiceswind** is the complete composition *Voices = Wind* (1995), ten minutes long. Its numeric labels are now names, because Csound 7 does not accept numbers.

## Corrections to the text
- The instrument numbers in the text were often wrong ("instrument 301" for 303, "302" for 304, "4" for 306).
- "16536 points" is 16384. "22050 kHz" and "44100 kHz" are Hz.
- The figures were numbered 3.1 to 3.12, and 3.12 was used twice. They are now 2.1 to 2.13.
- A few typing errors.
- A note says which of the speed rules no longer matter.

## Checks
- All 8 CSDs render in both styles without clipping, and Classic and Modern have the same levels. The composition was compared sample for sample.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
