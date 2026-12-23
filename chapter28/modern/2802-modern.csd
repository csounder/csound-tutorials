<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2802-modern.csd: Reading Backward
// Richard Karpen. From The Csound Book, chapter 28. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 2802                                   // the time-pointer runs backward
  outall(pvoc(line:k(p4, p3, 0), 1, "hellorcb.pvx") * 0.64)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  srcdur
i 2802  0     5    2.27
</CsScore>
</CsoundSynthesizer>
