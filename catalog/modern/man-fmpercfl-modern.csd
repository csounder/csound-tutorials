<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-fmpercfl-modern.csd: FM Flute with a Hit
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)

instr 1

  freq:k = 220
  kc1:k = 5
  vdepth:k = 0.01
  vrate:k = 6

  kc2:k = line:k(5, p3, p4)
  sig:a = fmpercfl(0.5, freq, kc1, kc2, vdepth, vrate)
  outs sig * 3.4, sig * 3.4
endin
</CsInstruments>
<CsScore>
// sine wave.

i 1 0 4 5
i 1 5 8 .1

e
</CsScore>
</CsoundSynthesizer>
