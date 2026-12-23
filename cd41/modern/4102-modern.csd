<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 4102-modern.csd: From Speech to Whisper
// Ileana Perez Velazquez. From The Csound Book, CD-ROM chapter 41. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 1024, 9, 1, 1, 0)  // SINE

instr 1                                              // speech from an LPC analysis
  // p4, p5 where in the analysis the note starts and ends
  // p6 transposition, p7 amplitude
  // p8 threshold: above this error the frame is noise
  time:k = line:k(p4, p3, p5)
  rmsr:k, rmso:k, err:k, cps:k lpread time, "talk.lpc", 32
  if err > p8 kgoto noise
  pch:k = (cps > 60 ? cps : 110) * p6
  sig:a = buzz(rmsr * 20, pch, int(16000 / pch), 1)  // a pulse for the vowels
  kgoto filt
noise:
  sig = rand:a(rmsr)                                 // a noise for the consonants
filt:
  aout:a = lpreson(sig)                              // both go through the filter
  aout = gain(aout, rmso)
  env:a = linseg:a(0, 0.06, 1, p3 - 0.07, 1, 0.01, 0)
  outall aout * env * p7 / 32768
endin
</CsInstruments>
<CsScore>
// ORIGINAL SPEED
//ins  strt  dur  from  to  trans  amp  thresh
i 1    0     6    0     6   1      .16  .3

// SLOWER, THE SAME PITCH
//ins  strt  dur  from  to  trans  amp  thresh
i 1    6.5   15   0     6   1      .42  .3

// THRESHOLD 0: ALL NOISE, A WHISPER
//ins  strt  dur  from  to  trans  amp  thresh
i 1    22    15   0     6   1      .6   0

// AN OCTAVE LOWER
//ins  strt  dur  from  to  trans  amp  thresh
i 1    37.5  15   0     6   .5     .2   .3
</CsScore>
</CsoundSynthesizer>
