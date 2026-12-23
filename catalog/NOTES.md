# The Csound Catalog, CSD edition: notes on the pilot

The pilot is made from the 129 CSD files of "Selected Instruments" on the 2011 DVD. Five of them are the same instrument twice, and `bellfunc` is a tool that makes a table for `endless`, so 123 entries remain.

## What was done

- Every instrument has a classic and a modern (Csound 7) version with `sr = 44100`, `nchnls = 2`, `0dbfs = 1` and `outall` for mono. `ksmps` is 32 where the sound allows it. Where it does not, the original value stays, or `setksmps 1` is added.
- The amplitudes were divided by 32768, and the result was compared with a render of the original file. Instruments with random numbers cannot be compared exactly.
- All 246 CSD files were played in the browser version of Csound 7.0, and also in Csound 7.1 on the desktop. The classic versions also run in Csound 6.18.
- Corrections are described on the page of each instrument, under "What was changed".
- "Sounds like this" and the sound map come from measurements: brightness, spread, noisiness, pitch, attack, rhythm, movement, and the shape of the spectrum.

## Questions for Dr. B

1. First names: Pavan, Sumy, Varo, Brandt and Volkov are listed with their last names only.
2. Lost samples: `choir2.aif` (Stereo Delay) is replaced by another recording. `hamlet` and `mu_brahms` come from the sample folder of the DVD and may differ from those that Steven Cook used.
3. Who made `bachfug.csd` and `schedwhen.csd`? They are listed as "The Csound mailing list".
4. Four MP3 files do not match their instrument (Dodge 3.27, DX7 algorithms 2 and 5, Costello's Space), so their pages have no button for the original recording.
