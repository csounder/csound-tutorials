# CD-ROM Chapter 25, CSD edition: changes and questions

Hans Mikelson, "Terrain Mapping Synthesis." The text comes from the HTML page of the 2000 CD-ROM, and the code from terrain.orc and terrain.sco (terrain.csd in the class folder).

## The CSDs
- 2501 to 2505 have one of the author's instruments each, with its part of the score. The levels are 2.5 to 3 times higher where the instrument plays alone.
- 2506 is the whole composition, 497 notes. Every carried value, `+` and ramp (`<`) of the score is written out as a number. I checked them against the sorted score that Csound itself makes.
- Instrument 14, a second hollow lead with a slower fade, is never played in the score, so it is not in 2506.
- `ksmps` is 32 (it was 2), and `balance` is `balance2`.

## Corrections
- Equation (1) has the "+ 1" that the code has. Without it the square root is of a negative number over part of the surface.
- Equation (6) has the square root that the code has. The picture of figure 7 still shows the formula without it.
- The equations and matrices are text now. (10.a) to (10.f) are in the order of the plane numbers in the code: xy, xz, yz, xw, yw, zw.
- Typing errors.

## Not on the page
- povplot.pl and rose.lgo, the Perl and Logo programs that made the pictures.

## Checks
- All CSDs render in both styles without clipping, and Classic and Modern are the same, sample for sample.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
