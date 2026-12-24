<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-fmbell-modern.csd: FM Bell
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)

instr 1

  amp:k = p4
  freq:k = 880
  kc1:k = p5
  kc2:k = p6
  vdepth:k = 0.005
  vrate:k = 6

  sig:a = fmbell(amp, freq, kc1, kc2, vdepth, vrate)
  outs sig, sig
endin

instr 2

  amp:k = p4
  freq:k = 880
  kc1:k = p5
  kc2:k = p6
  vdepth:k = 0.005
  vrate:k = 6

  sig:a = fmbell(amp, freq, kc1, kc2, vdepth, vrate, 1, 1, 1, 1, 1, p7)
  outs sig, sig
endin
</CsInstruments>
<CsScore>
// sine wave.

i 1 0 3 .2 5  5
i 1 + 4 .3 .5 1
s
i 2 0 12 .2 5  5 16
i 2 + 12 .3 .5 1 12

e
</CsScore>
</CsoundSynthesizer>
