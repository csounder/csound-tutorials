<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-cross-line-modern.csd: From Brahms to Hamlet
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  sig1:a = soundin("mu_brahms.aif")
  sig2:a = soundin("sp_hamlet.aif")

  fsig1:f = pvsanal(sig1, 8192, 4096, 1024, 0)
  fsig2:f = pvsanal(sig2, 8192, 4096, 1024, 0)

  kcross:k = line:k(0, p3, 1)

  // kcross randh 1, 5
  // kcross linseg 0,p3/4,1,p3/4,1,p3/4,0,p3/4,0

  fcross:f = pvscross(fsig1, fsig2, 1 - abs(kcross), abs(kcross))

  across:a = pvsynth(fcross)

  // printk2 kcross

  outall across

endin
</CsInstruments>
<CsScore>
i 1 0 14

e
</CsScore>
</CsoundSynthesizer>
