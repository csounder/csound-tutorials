# CD-ROM Chapter 18, CSD edition: changes and questions

Michael A. Casey, "NetSound: Structured Audio using Auditory Group Theory." The text comes from the HTML page of the 2000 CD-ROM.

## The CSDs
The .nsd files (manipulator, smashing, bouncing), their samples and the filter files are not in the material that I have. The class CSD (18_casey_netsound) has the three instruments but no notes.
- **1801**: the drum, filter sweep and waveguide bass instruments of figures 9 to 11, with p-fields in place of MIDI, a new four-bar score, and sounds from other chapters.
- **1802**: the tape transform and the structured transform of the theory section, with a sung vowel. New.
- **1803**: the sound-effects model of figures 12 to 17. The filters come from resonances that I measured in the glass of chapter 27.
- **1804**: the same model, bouncing, with zfilter2 changing material and size. New.

## Corrections
- The code that was in pictures is text now. In figure 11 wgpluck gets its excitation signal in the CSD, because the opcode needs it. In figure 16 the durations and gains were exchanged between the comments and the code, and I followed the comments. In figure 12 the third table was called f2.
- `zfilter` is `zfilter2` today. The iterated impulses use `mpulse` in place of an oscillator with an impulse table.
- Figure numbers, the sign for pi and the "not equal" sign that had become question marks, and typing errors.

## Checks
- All CSDs render in both styles without clipping, and Classic and Modern are the same, sample for sample.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.

## Questions for Dr. B
- You know Michael Casey well. He may still have manipulator.nsd and the glass filters. Shall we ask him?
