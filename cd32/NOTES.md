# CD-ROM Chapter 32, CSD edition: changes and questions

Robert L. Cooper, "Composing with Digital Editing Systems and Csound." The text and the code come from the HTML page of the 2000 CD-ROM. There were no separate sound or code files.

## Questions for you
- Do you have a recording of *Cymbolic*, or his two cymbal samples?
- Was one sentence never finished? "... for most of the section of Cymbolic at ....... (minutes/seconds)". The dots are gone here.

## The CSDs
- 3201 to 3208 are Examples 1 to 8. Amplitudes are now p-fields, divided by 32768 and then changed a little.
- The cymbals are made from Cymbal.aif and dr_crash1.aif of the 2011 DVD, plus 700 decaying sine waves each, to have a sound of six seconds. The buzz of Example 2 is new.
- Example 6 had no score. This one is new, and so are the extra notes in 3202 and 3204.
- 3209 is new: eight layers of Example 7 with a volume graph, as in the author's pictures.

## Corrections
- Example 4: the text and the score disagree about the order of the numbers. See the note on the page.
- Example 5: the comment "p4=amplitude" belongs to `p5`.
- Example 8: `balance` had its two inputs exchanged, so the filter was not heard.
- Examples 7 and 8: the `expseg` was broken over two lines.
- Example 1: the reverberated cymbal fades in during the first tenth of a second, because `balance` made a very loud click there, before the reverb had started.
- About twenty typing errors in the text.

## Checks
- All CSDs render in both styles without clipping, and Classic and Modern are the same, sample for sample.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
