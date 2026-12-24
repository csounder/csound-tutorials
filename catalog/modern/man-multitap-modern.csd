<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-multitap-modern.csd: Multitap Delay
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

ga1@global:a init 0

instr 1

  sig:a = diskin2:a("beats.wav", 1, 0)
  outs sig, sig

  ga1 = ga1 + sig
endin

instr 2

  sig:a = multitap(ga1, 1.2, 0.5, 1.4, 0.2)
  outs sig, sig

  ga1 = 0
endin
</CsInstruments>
<CsScore>
i 1 .5 .2  // short sound
i 2 0  3  // echoes
e
</CsScore>
</CsoundSynthesizer>
