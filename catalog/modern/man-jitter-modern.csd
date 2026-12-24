<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-jitter-modern.csd: Jitter
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  amp:k init p4
  cpsmin:k init 4
  cpsmax:k init 8

  kj2:k = jitter(amp, cpsmin, cpsmax)
  aout:a = pluck(1, 200 + kj2, 1000, 0, 1)
  aout = dcblock(aout)  // remove DC
  outs aout * 0.88, aout * 0.88

endin
</CsInstruments>
<CsScore>
i 1 0  15 2  // a bit jitter
i 1 8  15 10  // some more
i 1 16 15 20  // lots more
e
</CsScore>
</CsoundSynthesizer>
