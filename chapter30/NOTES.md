# Chapter 30, CSD edition: changes and questions

Hans Mikelson, "Modeling a Multieffects Processor in Csound." The text is taken from the printed book, and every sentence was compared with the print after the page was built. These are the changes.

## Questions for Hans Mikelson
1. **The noise gate (3010).** The text says that the gate opens just before the playing begins, because the signal that is measured is delayed. But if the measured signal is late, the gate opens late. To open early, the audio should be delayed and the level measured directly, as in the compressor. I left the instrument and the text as they are.
2. **The talk-box (3017).** The amplitudes of the formants are in table 12, but the instrument reads the frequency table for both. It also uses `dbamp` where `ampdb` seems to be meant. I kept the sound of the CD-ROM version.
3. **The compressor and limiter curves.** With these tables, a very loud input becomes softer than a medium one. The new figure shows it. Is that intended?

## Changed in every instrument
- Header: `sr = 44100`, `ksmps = 32`, `nchnls = 2`, `0dbfs = 1`. Amplitudes are divided by 33333, and the constants that depended on 32768 were scaled with them (`/30000` is `*1.1`, `/60000` is `*.55`, `*15000` is `*.45`). `outs` is now `outch`.
- Each CSD has only the instruments it needs. The mixer 3099 and the string 3002 are the same everywhere.

## Changed in single instruments
- **3099** is new as an example of its own: one chord, with each string on its own mixer channel. The class files 3001 and 3099 were copies of 3011.
- **3013 and 3014, distortion**: the slope was measured between control blocks, so it depended on `ksmps`. It is now always measured over 10 samples, which is what your files did. The delay is two control blocks longer, because the tap could overtake the input. The waveshaping table is now p10, so both tables of the text can play.
- **3030 and 3037, flanger and phase shifter**: these keep `ksmps = 10`. Their feedback goes through the control block, and the sound changes with another value.
- **3020 and 3022, vibrato and pitch shifter**: the oscillator that moves the delay runs at audio rate now, which removes a faint stepping noise.
- **3024, ring modulator**: the second half was silent or nearly so in the class version, because of a typing error in the score ("6.02s"). It plays now.
- **3011**: the mixer gain is 10% lower, because the original clipped.
- Tables that were defined again in the middle of a score have their own numbers now. All sections of a score are on one time line.

## Corrections to the text
| Where | Printed | Now |
|---|---|---|
| Zak | "num-a-rate and num-k-rate" | isizea and isizek, as in the line above it |
| Zak | "ichannel" | kndx, as in the line above it |
| Zak | "cleared every sample period" | every control period |
| Figures 30.2 and 30.4 | the two diagrams were exchanged | each one now fits its instrument |
| Figure 30.23 | feedback taken after the mix | taken after the delay, as in the code |
| Wah-Wah | "could be take several steps further" | "taken" |

## New in this edition
- A figure with the curves of the compressor, the limiter and the noise gate.
- Seven instruments from the CD-ROM that the book does not print: 3009, 3014, 3017, 3019, 3024, 3037 and the submix 3050.

## Checks
- All 22 CSDs render in Csound 7 in both styles without clipping, and Classic and Modern are identical.
- They were compared with your class versions, and six of them with the CD-ROM recordings.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
