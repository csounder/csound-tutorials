<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-vibrato-modern.csd: Natural Vibrato
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // sine wave

instr 1

  averageamp:k init 0.5
  averagefreq:k init 5
  randamountamp:k = line:k(p4, p3, p5)  // increase random amplitude of vibrato
  randamountfreq:k init 0.3
  ampminrate:k init 3
  ampmaxrate:k init 5
  cpsminrate:k init 3
  cpsmaxrate:k init 5
  vib:k = vibrato(averageamp, averagefreq, randamountamp, randamountfreq, ampminrate, ampmaxrate, cpsminrate, cpsmaxrate, 1)
  sig:a = poscil:a(0.8, 220 + vib, 1)   // add vibrato
  outs sig, sig

endin
</CsInstruments>
<CsScore>
i 1 0 15 .01 20

e
</CsScore>
</CsoundSynthesizer>
