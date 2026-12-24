<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-fmvoice-modern.csd: FM Voice
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1

  freq:k = 110
  vowel:k = p4  // p4 = vowel (0 - 64)
  tilt:k = p5
  vibamt:k = 0.005
  vibrate:k = 6

  sig:a = fmvoice(0.5, freq, vowel, tilt, vibamt, vibrate)
  outs sig * 2.1, sig * 2.1

endin
</CsInstruments>
<CsScore>
// sine wave.

i 1 0 1 1  0  // tilt=0
i 1 1 1 >  .
i 1 2 1 >  .
i 1 3 1 >  .
i 1 4 1 >  .
i 1 5 1 >  .
i 1 6 1 >  .
i 1 7 1 12 .

i 1 10 1 1  90  // tilt=90
i 1 11 1 >  .
i 1 12 1 >  .
i 1 13 1 >  .
i 1 14 1 >  .
i 1 15 1 >  .
i 1 16 1 >  .
i 1 17 1 12 .

e
</CsScore>
</CsoundSynthesizer>
