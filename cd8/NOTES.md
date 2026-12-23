# CD-ROM Chapter 8, CSD edition: changes and questions

Michael Gogins, "Creating and Using a Platform-Independent Graphical User Interface for Csound in Java." The text and figures come from the HTML pages of the 2000 CD-ROM.

## The CSDs
Score Manager itself was a Java program and cannot run in a browser. Its data file, *Template.osc*, has a Bach score with an arrangement and a library of 53 instruments. I made two CSDs from it:
- **801**: the complete Bach score (1808 notes) with the author's arrangement: Plucked String, FM Low Index, Guitar and Guitar. The voices are panned; in the original all were in the center.
- **802**: one phrase on fifteen of the instruments.

In the instruments, amplitudes are scaled to 0dbfs = 1. `balance` is now `balance2` where it overshot. The noise in the FM string, and the end of the harpsichord's envelope, were absolute 16-bit values and are scaled too. The other 38 instruments are not on the page. Some need samples that are not on the disc, and the "Cook" models used the author's own plugin opcodes, which Csound now has under other names (`wgflute`, `mandol`, `fmrhode` and so on).

**Question:** shall I convert the rest of the library too? Most of the instruments could play.

## Corrections to the text
- Instructions for running the applets on Windows in 1997 are gone. The three listings of *LogMuse* are the same as in CD-ROM Chapter 7, so they are only there.
- Figures and listings are numbered 8.1, 8.2 and so on. Long listings open with a click.
- Typing errors.

## Checks
- Both CSDs render in both styles without clipping, and Classic and Modern are the same, sample for sample.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
