<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// flx-loudest-partials-modern.csd: Only the Loudest Bands
// Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr Simple
  Sig:a = diskin:a("fox.wav")
  fSig:f = pvsanal(Sig, 1024, 256, 1024, 1)
  fTrace:f = pvstrace(fSig, p4)
  Trace:a = pvsynth(fTrace)
  outs Trace, Trace
endin
</CsInstruments>
<CsScore>
i "Simple" 0 3 1
i .        + . 2
i .        + . 4
i .        + . 8
i .        + . 16
</CsScore>
</CsoundSynthesizer>
