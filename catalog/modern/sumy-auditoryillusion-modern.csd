<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// sumy-auditoryillusion-modern.csd: The Octave Illusion with a Score for Both Ears
// Sumy. From The Csound Catalog: Psychoacoustics: Rossing. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)  // SINE WAVE
Tab2@global:i = ftgen(2, 0, 512, 7, 1, 512, 1)  // PANNED RIGHT
Tab3@global:i = ftgen(3, 0, 512, 7, 0, 512, 0)  // PANNED LEFT

// an auditory illusion
// presenting certain tone sequences to both ears produces some interesting auditory illusions, in
// cluding the one demonstration, described by deutsch (1975).
// tones of 400 and 800HZ alternate in both ears in opposite phase; that is, when the left ear re
// ceives 400HZ, the right ear receives 800HZ. about 99% of listeners hear a single low-frequency
// tone in one ear and a high-frequency tone in the other ear. quite remarkably, when the head
// phones are reversed, most listeners hear the high tone and the low tone in the same ears as be
// fore (deutsch, 1974).
// right-handed subjects usually hear the high tone in their right ear and the low tone in their
// left ear, regardless of how the headphones are oriented. left-handed subjects, on the other hand
// are just as likely to hear the high tone in the right ear as in the left. this is because in
// right-handed people, the left hemisphere is dominant (and its primary auditory input is from
// the right ear), whereas in left-handed people, either hemisphere may be dominant. high tones are
// perceived as being heard at the ear that feeds the dominant hemisphere (deutsch, 1975).
// header

instr 1

  amp:i = ampdbfs(p4)  // p4 = amplitude in db
  freq:i = p5          // p5 = frequency
  // p6 = panning function for signal

  k1:k = linen:k(amp, 0.05, p3, 0.05)
  a1:a = oscili:a(k1, freq, 1)
  k2:k = oscili:k(1, p3, p6)
  kleft:k = sqrt(k2)
  kright:k = sqrt(1 - k2)
  aleft:a = a1 * kleft
  aright:a = a1 * kright
  outs aleft, aright
endin
</CsInstruments>
<CsScore>
// AN AUDITORY ILLUSION
//    p1      p2       p3    p4       p5         p6
//inst strt  dur amp ifreq panfunc
i 1    1.00  .25 -16 400   3
i 1    1.25  .25 -16 800   2
i 1    1.50  .25 -16 400   3
i 1    1.75  .25 -16 800   2
i 1    2.00  .25 -16 400   3
i 1    2.25  .25 -16 800   2
i 1    2.50  .25 -16 400   3
i 1    2.75  .25 -16 800   2
i 1    3.00  .25 -16 400   3
i 1    3.25  .25 -16 800   2
i 1    3.50  .25 -16 400   3
i 1    3.75  .25 -16 800   2
i 1    4.00  .25 -16 400   3
i 1    4.25  .25 -16 800   2
i 1    4.50  .25 -16 400   3
i 1    4.75  .25 -16 800   2
i 1    5.00  .25 -16 400   3
i 1    5.25  .25 -16 800   2
i 1    5.50  .25 -16 400   3
i 1    5.75  .25 -16 800   2
i 1    6.00  .25 -16 400   3
i 1    6.25  .25 -16 800   2
i 1    6.50  .25 -16 400   3
i 1    6.75  .25 -16 800   2
i 1    7.00  .25 -16 400   3
i 1    7.25  .25 -16 800   2
i 1    7.50  .25 -16 400   3
i 1    7.75  .25 -16 800   2
i 1    8.00  .25 -16 400   3
i 1    8.25  .25 -16 800   2
i 1    8.50  .25 -16 400   3
i 1    8.75  .25 -16 800   2
i 1    9.00  .25 -16 400   3
i 1    9.25  .25 -16 800   2
i 1    9.50  .25 -16 400   3
i 1    9.75  .25 -16 800   2
i 1    10.00 .25 -16 400   3
i 1    10.25 .25 -16 800   2
i 1    10.50 .25 -16 400   3
i 1    10.75 .25 -16 800   2
i 1    11.00 .25 -16 400   3
i 1    11.25 .25 -16 800   2
i 1    11.50 .25 -16 400   3
i 1    11.75 .25 -16 800   2
i 1    12.00 .25 -16 400   3
i 1    12.25 .25 -16 800   2
i 1    12.50 .25 -16 400   3
i 1    12.75 .25 -16 800   2
i 1    13.00 .25 -16 400   3
i 1    13.25 .25 -16 800   2
i 1    13.50 .25 -16 400   3
i 1    13.75 .25 -16 800   2
i 1    14.00 .25 -16 400   3
i 1    14.25 .25 -16 800   2
i 1    14.50 .25 -16 400   3
i 1    14.75 .25 -16 800   2
i 1    15.00 .25 -16 400   3
i 1    15.25 .25 -16 800   2
i 1    15.50 .25 -16 400   3
i 1    15.75 .25 -16 800   2
i 1    16.00 .25 -16 400   3
i 1    16.25 .25 -16 800   2
i 1    16.50 .25 -16 400   3
i 1    16.75 .25 -16 800   2
i 1    17.00 .25 -16 400   3
i 1    17.25 .25 -16 800   2
i 1    17.50 .25 -16 400   3
i 1    17.75 .25 -16 800   2
i 1    18.00 .25 -16 400   3
i 1    18.25 .25 -16 800   2
i 1    18.50 .25 -16 400   3
i 1    18.75 .25 -16 800   2
i 1    19.00 .25 -16 400   3
i 1    19.25 .25 -16 800   2
i 1    19.50 .25 -16 400   3
i 1    19.75 .25 -16 800   2
i 1    20.00 .25 -16 400   3
i 1    20.25 .25 -16 800   2
i 1    20.50 .25 -16 400   3
i 1    20.75 .25 -16 800   2
i 1    21.00 .25 -16 400   3
i 1    21.25 .25 -16 800   2
i 1    21.50 .25 -16 400   3
i 1    21.75 .25 -16 800   2
i 1    22.00 .25 -16 400   3
i 1    22.25 .25 -16 800   2
i 1    22.50 .25 -16 400   3
i 1    22.75 .25 -16 800   2
i 1    23.00 .25 -16 400   3
i 1    23.25 .25 -16 800   2
i 1    23.50 .25 -16 400   3
i 1    23.75 .25 -16 800   2
i 1    24.00 .25 -16 400   3
i 1    24.25 .25 -16 800   2
i 1    24.50 .25 -16 400   3
i 1    24.75 .25 -16 800   2
i 1    25.00 .25 -16 400   3
i 1    25.25 .25 -16 800   2
i 1    25.50 .25 -16 400   3
i 1    25.75 .25 -16 800   2
i 1    26.00 .25 -16 400   3
i 1    26.25 .25 -16 800   2
i 1    26.50 .25 -16 400   3
i 1    26.75 .25 -16 800   2
i 1    27.00 .25 -16 400   3
i 1    27.25 .25 -16 800   2
i 1    27.50 .25 -16 400   3
i 1    27.75 .25 -16 800   2
i 1    28.00 .25 -16 400   3
i 1    28.25 .25 -16 800   2
i 1    28.50 .25 -16 400   3
i 1    28.75 .25 -16 800   2
i 1    29.00 .25 -16 400   3
i 1    29.25 .25 -16 800   2
i 1    29.50 .25 -16 400   3
i 1    29.75 .25 -16 800   2
i 1    30.00 .25 -16 400   3
i 1    30.25 .25 -16 800   2
i 1    30.50 .25 -16 400   3
i 1    30.75 .25 -16 800   2
e
</CsScore>
</CsoundSynthesizer>
