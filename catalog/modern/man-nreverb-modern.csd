<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-nreverb-modern.csd: Reverb with Tuned Combs
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gout@global:a init 0

instr 1
  a1:a = oscili:a(0.5, 440)
  outs a1, a1

  gout = gout + a1
endin

instr 99

  a2:a = nreverb(gout, 2, 0.3)
  outs a2 * 0.15, a2 * 0.15  // volume of reverb

  gout = 0
endin
</CsInstruments>
<CsScore>
i 1  0 .5
i 1  1 .5
i 1  2 .5
i 1  3 .5
i 1  4 .5
i 99 0 9
e
</CsScore>
</CsoundSynthesizer>
