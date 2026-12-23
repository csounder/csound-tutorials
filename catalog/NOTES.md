# The Csound Catalog, CSD edition: notes

The pilot is made from the 129 CSD files of "Selected Instruments" on the 2011 DVD. Five of them are the same instrument twice, and `bellfunc` is a tool that makes a table for `endless`, so 123 entries remain.

## What was done

- Every instrument has a classic and a modern (Csound 7) version with `sr = 44100`, `nchnls = 2`, `0dbfs = 1` and `outall` for mono. `ksmps` is 32 where the sound allows it. Where it does not, the original value stays, or `setksmps 1` is added.
- The amplitudes were divided by 32768, and the result was compared with a render of the original file. Instruments with random numbers cannot be compared exactly.
- All 246 CSD files were played in the browser version of Csound 7.0, and also in Csound 7.1 on the desktop. The classic versions also run in Csound 6.18.
- Corrections are described on the page of each instrument, under "What was changed".
- "Sounds like this" and the sound map come from measurements: brightness, spread, noisiness, pitch, attack, rhythm, movement, and the shape of the spectrum.

## Group 2: Risset, Dodge and Jerse, Amsterdam

150 instruments from Catalog 2.5: the rest of the Risset Catalog, the rest of the Dodge and Jerse collection, and the Amsterdam Catalog by John-Philipp Gather with his texts.

- Files with the same instrument under two names appear once. `bellfunc`, `88_01_1` and `88_01_2` only write a table, `risset.orc` holds several of the others, and the sample of `60_22_1c` is lost.
- When an amplitude could not be followed through the code, the numbers stay as they were, and the level is set at the output (`/32768`).
- The phase vocoder files (.pvc) were made again from the sounds of the Amsterdam Catalog.

## Design paths

Step-by-step courses in `build/`, written for this edition. Every step is a complete MIDI instrument in classic and modern style and was played in the browser in both. The sources are named at the end of each path. The recordings are from the Csound Catalog DVD.

## Questions for Dr. B

1. First names: Sumy, Brandt and Volkov are listed with their last names only.
2. Lost samples: `choir2.aif` (Stereo Delay) is replaced by another recording. `hamlet` and `mu_brahms` come from the sample folder of the DVD and may differ from those that Steven Cook used.
3. Who made `bachfug.csd` and `schedwhen.csd`? They are listed as "The Csound mailing list".
4. Four MP3 files do not match their instrument (Dodge 3.27, DX7 algorithms 2 and 5, Costello's Space), so their pages have no button for the original recording.
