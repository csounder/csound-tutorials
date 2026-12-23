# CD-ROM Chapter 6, CSD edition: changes and questions

Archer Endrich, "An Introduction to Cscore." The text comes from the HTML pages of the 2000 CD-ROM. The class folder for this chapter was empty.

## The CSDs
The chapter is about C programs that write scores. There were no orchestras, except for the mention of one that is lost (`in13text.orc`). I made nine CSDs, one for each program that makes music.
- **Classic and Modern are different on purpose in this chapter.** Classic has the score that the C program would write, note by note. Modern has the program translated into a Csound instrument, and its score holds only the "command line."
- The input score, the time cues and the command lines are mine. The algorithms are the author's.
- **cs11cue**: the C program tests the block counter (`i`) where the text says that each block has its own crescendo and diminuendo. I followed the text.
- **cs13text**: `for(i = 0; i > numev; i++)` never runs. It is `<` in the CSD. The C source on the page is not changed.
- **cs14ptls**: the author's default amplitude of 15000 would clip where five notes overlap, so it is lower.

**Question:** is this use of Classic and Modern good for you, or would you like the algorithms in classic syntax too?

## The text
- Sections 5A, 5B and 5C are now 6A, 6B and 6C, to match the chapter number.
- The C listings had lost their indentation. It is back, and line breaks are repaired.
- The five long C sources are in panels that open with a click.
- The CD-ROM had the notes for the five applications twice, in Part 2 and in Part 3. The page has them once.
- "Scaling ratios less than zero" is less than one.
- Typing errors.

## Checks
- All CSDs render without clipping. The notes of Classic and Modern were compared one by one: the same times, durations, amplitudes and frequencies. A few notes start one control cycle apart (0.7 ms), because of rounding.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
