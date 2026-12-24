<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-samphold-modern.csd: Sample and Hold
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  kx:k = line:k(-1, p3, 1)      // between -1 and +1
  trig:k = metro(1)             // triggers 1 time per second
  val:k = samphold:k(kx, trig)  // change value whenever ktrig = 1
  sig:a = diskin2:a("flute.aiff", 1 + val, 0, 1)
  outs sig, sig

endin
</CsInstruments>
<CsScore>
i 1 0 11
e
</CsScore>
</CsoundSynthesizer>
