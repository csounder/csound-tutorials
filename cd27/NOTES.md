# CD-ROM Chapter 27, CSD edition: changes and questions

Erez Webman, "The Design of Equalizers and Compressors for Studio Use." The text comes from the HTML page of the 2000 CD-ROM, and the CSDs from the class folder.

## The CSDs
- 2701 frequency response, 2702 graphic equalizer, 2703 narrow equalizer, 2704 simple compressor, 2705 improved follower, 2706 look-ahead: the instruments of the text. The scores add settings to compare.
- 2701 prints the level in dB and plays the sweep. The original wrote the level itself into a sound file.
- 2707 (transfer functions in tables) and 2708 (de-esser with a side chain) are new. The text describes them and gives settings, but no code. The de-esser's threshold is -20 dB. It takes about 9 dB from the sibilants of this voice, and half a dB from the rest.
- 2709 is the author's webcompress.csd from the class folder, a compressor for every band. The chapter does not mention it.
- The class CSD of the equalizer had lost the 160 Hz band. It was at the end of a comment line. It is back.
- Sounds: five seconds of Guitar.aif (left channel) and six seconds of speech1.aif (6 dB louder), both from the class folder.

## Corrections
- 2706: the author's program looked for the highest of ten peaks and skipped the first, `gklap0`. There is a note on the page.
- The page referred to its figures as "first," "second," "thirteenthc." They are "Figure 27.1" and so on now.
- Two picture files on the CD-ROM were the wrong ones. fig02.gif has the responses of three filters (it is now beside the paragraph about them), and fig12.gif is a second copy of Figure 18. I calculated and drew Figures 27.2 and 27.12 again from their captions and the code in the text.
- The highest point of the test signals is at 1.2 seconds, not 1.4.
- Typing errors.

## Questions
- compressToot.txt, in the class folder, is a letter by the author with a friendly introduction to compressors. Shall I add it to the page?
- Do you know the names of the guitarist and the speaker in the two samples?

## Checks
- All CSDs render in both styles without clipping, and Classic and Modern are the same, sample for sample.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
