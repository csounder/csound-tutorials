# CD-ROM Chapter 39, CSD edition: changes and questions

Jon Christopher Nelson, "Granular Strategies." The text, figures and code come from the HTML page of the 2000 CD-ROM. The envelopes, the phase quadrature instrument and the etude come from the DVD-ROM of 2011.

## Question for you
- Would Jon like to add his own sound for *a whisper of rain* (the 1.572 second sample)? Our example uses a voice.

## The CSDs
- 3901 to 3904 are the instruments and scores of the text. 3902 and 3903 use a spoken voice, because the author's soundin.1 is not on the discs.
- 3903 has the random envelopes of note 4, with the author's envelopes 1 to 20.
- 3904 plays his thirteen grains twice: as written, then a hundred times slower.
- 3905 is new: Grain Maker written in Csound. All the faders of the control panel (Figure 4) are p-fields. Only the Rand Master gate is left out. 3906 uses it with the values given for *a whisper of rain*.
- 3907 (phase quadrature) and 3908 (the etude) are from the DVD-ROM.

## Corrections
- instr 2: `krate` is 0 at the first init pass, so the first grain now has a duration of .1 second and starts at the base octave. Without this, Csound 7 stops with a division by zero.
- instr 1 of Grain Maker uses the sample rate of the soundfile (`ftsr`), not `sr`.
- Table sizes of 513 are 1024 where the envelope was given as segments.
- 3907: the amplitude `.0011` is .5, for `0dbfs = 1`.
- 3908: amplitudes are divided by 32768 and by 1.75, because the sum went over full scale. The very small values that start each `expseg` are scaled too, so the attacks keep their shape. The seed 10 of `rand` is now .5: a seed above 1 is taken from the clock, and each performance was a little different.
- Note number (4) moved to the paragraph about random envelopes. Spelling: excerpts, initial.

## Checks
- All CSDs render in both styles without clipping, and Classic and Modern are the same, sample for sample.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
