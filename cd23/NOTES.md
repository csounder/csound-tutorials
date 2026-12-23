# CD-ROM Chapter 23, CSD edition: changes and questions

Richard W. E. Furse, "Spatialization: Stereo and Ambisonic." The text comes from the two HTML pages of the 2000 CD-ROM (the chapter and the page of the Space program).

## The CSDs
The chapter had only code fragments. The CSDs put them, and the author's released orchestras, to work.
- 2301: level, Doppler shift and air filtering, added one at a time (new, from the fragments).
- 2302: the three microphone responses (new, from the fragments).
- 2303, 2304: the stereo orchestra of the Space program with the author's test scripts test.spc and rtest.spc. A short Python script worked out the reflections that the C program would have written into the score. The two test sounds were made with the author's plux.orc and rnz.orc.
- 2305: the Ambisonic orchestra of the Space program, with the chapter's rotation of the sound field, decoded to two channels.

## Corrections
- The decoder's `outq` line sent front right to the front left speaker (`afr,abl,abr,afr`). It is `afl,abl,abr,afr`.
- The microphone code calculated `kcosangletomike` and then used `kcosmikesoundangle`. It now has one name.
- The Greek theta was printed as q. Typing errors ("Acoiustic", "Fursecan").

## Questions
- The Space program itself (C, lex and yacc, for Linux) is not on the page. Its README says it is copyright Richard Furse, 1996. Its web address is no longer his. Do you want to offer the original archive as a download?

## Checks
- All CSDs render in both styles without clipping, and Classic and Modern are the same, sample for sample.
- Every CSD played from the page in Chrome with no errors, and the page fits a phone.
