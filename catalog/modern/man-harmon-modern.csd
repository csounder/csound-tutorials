<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-harmon-modern.csd: Harmonizer
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  aout:a = diskin2:a("sing.wav", 1)

  estfrq:k = p4                                // different estimated frequency
  maxvar:k = 0.1
  imode:i = 1
  minfrq:i = 100
  prd:i = 0.02

  sig:a = harmon(aout, estfrq, maxvar, estfrq * 0.5, estfrq * 4, imode, minfrq, prd)
  outs (sig + aout) * 0.6, (sig + aout) * 0.6  // mix dry&wet signal

endin
</CsInstruments>
<CsScore>
i 1 0 2.7 100
i 1 + .   200
i 1 + .   500
e
</CsScore>
</CsoundSynthesizer>
