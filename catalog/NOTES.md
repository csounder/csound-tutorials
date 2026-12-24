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

## Group 3: Steven Cook

All 119 files of the Cook Collection in Catalog 2.5 were compared with each other and with the pilot. 70 new instruments are added, 23 were in the pilot already, and the rest are doubles, which are named on the page of their twin.

- Most effects read `Sample1` and `Sample2`, which are not in the collection. They read recordings from the DVD here, and the two stereo ones read `beat1` from Catalog 3.0.
- `b2/inv2.py` finds what is new in a collection, `b2prep.py` prepares the files, `meta4.txt` has the titles and texts.

## Group 4: Hans Mikelson, first half

71 instruments from the Mikelson Collection of Catalog 2.5: oscillators and filters, drums, physical models, fractals and attractors, grains and industrial loops. `slidflut` stands for `physical1` too, which has the same instrument. Instruments that need sound files, and the large multi-effects patches, follow in the second half.

## Group 5: Hans Mikelson, second half

87 more from the Mikelson Collection. `mikfix.py` holds the repairs that many old files need: variables with the names of opcodes, labels that are only a number, delay lines that are written before their taps are read, and recordings from the DVD in place of missing sound files. What did not work is in the folder `Bugs`, with the reason.

## Design paths

Step-by-step courses in `build/`, written for this edition. Every step is a complete MIDI instrument in classic and modern style and was played in the browser in both. The sources are named at the end of each path. The recordings are from the Csound Catalog DVD.

## Questions for Dr. B

1. First names: Sumy, Brandt and Volkov are listed with their last names only.
2. Lost samples: `choir2.aif` (Stereo Delay) is replaced by another recording. `hamlet` and `mu_brahms` come from the sample folder of the DVD and may differ from those that Steven Cook used.
3. Who made `bachfug.csd` and `schedwhen.csd`? They are listed as "The Csound mailing list".
4. Four MP3 files do not match their instrument (Dodge 3.27, DX7 algorithms 2 and 5, Costello's Space), so their pages have no button for the original recording.

## Block diagrams of the design paths
`build/blk.py` draws them from the classic code of each step (Graphviz). `python3 prev.py out.png subtractive:5 drums` makes a sheet to look at. A block is yellow when it is new or its knobs changed since the last step. The same graphs are in `paths.json` as text (`block_diagram`), for Dr.C.

## Donate button
`donate.js` at the root of the site has the button, the text and the PayPal link. All pages and the web apps load this one file. Run `python3 ../book/donate.py` after any script that writes pages. `webapps_donate.py` adds it to the web apps.

## Groups 6 and 7: DX7, Smaragdis, Comajuncosas, Varga, Lyon, Pavan, Sumy

- `b2/dx7.py` reads the operator tables of all DX7 scores and writes their texts. 71 voices are new.
- `b2/inv3.py` looks through a collection with subfolders, drops doubles and runs every file.
- `anyfix.py` holds the repairs, `autogain.py` sets the level.
- `b2/gain_auto.json` has the levels that `autogain.py` found.

## Berklee students (135)
Author from the folder name or the comments (b2/by.json). Repairs in anyfix.py, section `berklee`. E-mail addresses and a student number were removed from the comments.

## MIT (78), Glasgow (15), Washington (6), LSU (6), BGSU (4)
Repairs in anyfix.py. A home address and a phone number of 1988 were removed from the comments of magfm.

## Internet collections (147) and Csound Book authors (75)
Repairs in anyfix.py. E-mail addresses, phone numbers and mail headers are removed from the comments of all entries (scrub in b2prep.py). Files in the folder Various have no name of an author; they say "Unknown author".

## Catalog 3.0 (from 24 December 2026)
`/tmp/sim.json` lists every file of Catalog 3.0 with its nearest relative (4-token overlap of the orchestra; .85 and more counts as the same). `b3/inv30.py KEY PREFIX` runs the new ones, `b3/prep.py KEY` writes `orig/` (macros written out, repairs in `b3/fix30.py`, notes in `b3/fixnotes.json`, short names in `b3/alias.json`), `b3/run.sh ids` verifies and renders in the browser, `b3/panels.sh ids` tests the panels (silent ones go to `b3/nolive.json`). Files written for 0dbfs = 1 are in `b3/unit.json`: only the output level changes. User-defined opcodes are converted to the new style of Csound 7. Listening paths: `b3/paths.json`. `b3/landing.py` writes `library/index.html` and counts everything itself. Logos: `brand/`, and inside `donate.js` for all other pages and web apps.
Groups: mathews (8), hist (6), syn (first 72), floss (137; the examples that only print numbers, need live input or more than two speakers are left out).
