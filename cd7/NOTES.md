# CD-ROM Chapter 7, CSD edition: changes and questions

Michael Gogins, "Algorithmic Score Generators." The text and figures come from the HTML pages of the 2000 CD-ROM, and the scores and orchestras from its folders.

## The CSDs
The generators were Java applets that no longer run. Each one is now an instrument (`instr 100`) in a CSD:
- **701**: the logistic equation with c = .5, .75, .9 and .95 (scores 7.1 to 7.4).
- **702**: the logistic map, with 120 steps in place of 1000 and faster notes, so it lasts 36 seconds.
- **703**: *c965*. I compared it with the author's score file: all 1000 notes are the same.
- **704**: the phase canon. The grammar is interpreted in Csound: 660 notes, as in the author's score. The original used samples that are not on the disc, so the author's plucked string and marimba play it. The notes are half again as long, because they are very short.
- **705**: *MinMuse1* with five iterations in place of seven, and faster. The full version lasts more than 18 minutes. The author's program ignores the words `advance`, `intrument` and `dyanmics` (the first was never written, the others are misspelled), and so does the CSD. "Dynamics" adds, although the text says it multiplies. The decibels are scaled to a narrow range, as the author's Score Manager did. A plucked string replaces the sampled bass.
- **706**: *Fractal021*, the author's complete score and orchestra. One of the two nested delay lines was never written to, and is gone.

The second fractal piece, *Fract013* (8680 notes, up to about 60 at once), is not on the page.

**Question:** would you like *Fract013* too? It may be too heavy for a phone.

## Corrections to the text
- The paragraphs about running the applets are gone, and a note explains the change.
- Figures, scores and listings are numbered 7.1, 7.2 and so on.
- The Java, BASIC and C sources and the two long lists of references open with a click.
- Typing errors, and "Cell12" is Cell2.

## Checks
- All CSDs render in both styles without clipping. Classic and Modern are the same, sample for sample.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
