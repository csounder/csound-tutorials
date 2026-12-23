# CD-ROM Chapter 17, CSD edition: changes and questions

Fabio P. Bertolotti, "Tools for Heterodyne Data Manipulation." The text comes from the HTML page of the 2000 CD-ROM.

## The tools
The four programs (hetroPlot, hetroEdit, hetroMix, hetroReduce) and the sounds are not in the material that I have, and the address in your README (csounds.com/csoundbook/extras) is not a source I could use. I wrote the analysis, edit, mix and reduce again as one Python program, `hetro_tools.py`, from the author's equations. The whole program is on the page. It made all the .het files, from the violin, brass and cello of the book. hetroPlot is not included.

The author does not say how hetroReduce makes the negative values of the supplement positive. Mine takes the absolute value.

## The CSDs
- **1701**: a sound, its base, the three parts of the supplement, and all together. New.
- **1702**: the hybrid of the text, brass and violin at middle C in place of trumpet and violin at F4.
- **1703**: hetroMix: the average, and even partials from one sound with odd ones from the other.
- **1704**: the author's orchestra, with a cello (175 Hz) and a violin (261.6 Hz) in place of mysound_Cs4 and mysound_F5.

## Corrections to the text
- The letters and symbols that were small pictures are text again.
- The second sound of the example was called F4, F5 and "311 Hz" in different places. It is F5, 698.4 Hz, everywhere, because the numbers of the example need that.
- The smoothing option of hetroReduce is -s in its description and was -r in the example. It is -s now.
- "hetroPlot" where hetroReduce was meant, the file names in the violin and horn example, and a few typing errors.

## Checks
- All CSDs render in both styles without clipping, and Classic and Modern are the same, sample for sample.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.

## Question for Dr. B
- Do you still have Fabio Bertolotti's C programs, or the "extras" folder? Then I will add them.
