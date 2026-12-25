<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-spectra-cross-modern.csd: Brahms Becomes a Voice
// Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  sig1:a = soundin("mu_brahms.aif")
  // asig2  soundin "sp_hamlet.aif"
  sig2:a = diskin2:a("hamlet.aif", 0.85, 0, 1)
  fsig1:f = pvsanal(sig1, 1024, 256, 1024, 0)
  fsig2:f = pvsanal(sig2, 1024, 256, 1024, 0)
  // kcross line 1, p3, 0
  kcross:k = linseg:k(0, p3 / 4, 1, p3 / 4, 1, p3 / 4, 0, p3 / 4, 0)
  // kcross randh 1, 3
  // printk2 abs(kcross)
  fcross:f = pvscross(fsig1, fsig2, 1 - abs(kcross), abs(kcross))
  across:a = pvsynth(fcross)
  outs across, across
endin
</CsInstruments>
<CsScore>
i 1 0 20.1
</CsScore>
</CsoundSynthesizer>
