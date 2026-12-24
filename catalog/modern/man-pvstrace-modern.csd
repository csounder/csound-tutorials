<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-pvstrace-modern.csd: The Loudest Bins
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  kn:k = p4
  sig:a = diskin2:a("beats.wav", 1)
  fsig:f = pvsanal(sig, 1024, 256, 1024, 1)  // analyse it
  ftps:f = pvstrace(fsig, kn)                // keep kn bins
  tps:a = pvsynth(ftps)                      // synthesise it
  outs tps, tps

endin
</CsInstruments>
<CsScore>
i 1 0 2 5
i 1 + 2 10
i 1 + 2 20
i 1 + 2 40
i 1 + 2 80
i 1 + 2 160
e
</CsScore>
</CsoundSynthesizer>
