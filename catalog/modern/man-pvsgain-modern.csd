<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pvsgain-modern.csd: Gain for a Spectrum
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  kgain:k = p4
  sig:a = diskin2:a("drumsMlp.wav", 1)
  fsig:f = pvsanal(sig, 1024, 256, 1024, 1)  // analyse it
  ftps:f = pvsgain(fsig, kgain)              // amplify it
  tps:a = pvsynth(ftps)                      // synthesise it
  outs tps, tps

endin
</CsInstruments>
<CsScore>
i 1 0 2 .5
i 1 + 2 1

e
</CsScore>
</CsoundSynthesizer>
