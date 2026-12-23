# CD-ROM Chapter 34, CSD edition: changes and questions

John ffitch, "Composing with Chaos." The text comes from the HTML page of the 2000 CD-ROM. The scores and orchestras are from its folder music/featured/ffitch, and *Beast* from the 2011 DVD.

## Something to send to John ffitch
- *Henon* had two `e` lines in the middle of the score, so on the CD-ROM it stops after 36 seconds. 3405 plays all 500 notes, 3:20. Is that what he wants?
- Our C compiler and Csound 7 still make exactly his 500 pitches.

## The CSDs
- 3401 (the Hénon map, chaotic and periodic) and 3402 (the torus map) are new.
- 3403 is his C program in Csound: the instruments calculate the movement, with the tempo of the score.
- 3404 to 3407 are the four movements, with `t` and the `<` and `>` ramps calculated into seconds and numbers. The five or six instruments that were the same, or not used (`f3`, `f5`, `f8`, `f31`, `f32`, instruments 80 and 4 of Distance), are out.
- 3408 is *Stalactite* (*Drums and Different Canons #2*). In instrument 11, `ga1 + il + ir` added a constant to the reverb, and that is out.
- 3409 is *Beast*.

## Corrections
- The four listings were pictures. The program is now text, and it was compiled and run to check it. The references were a picture too.
- Two formulas for the cymbals had I and Θ exchanged. See the note on the page.
- Hénon's article is in volume 50, not 80. "Lorentz map" is now "Lorenz map".
- The tempo in the program is 440, and in the score 220.

## Checks
- All CSDs render in both styles without clipping, and Classic and Modern are the same, sample for sample.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
