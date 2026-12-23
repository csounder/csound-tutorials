<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2803-modern.csd: An Exponential Time-Pointer
// Richard Karpen. From The Csound Book, chapter 28. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 2803                                   // an exponential time-pointer
  outall(pvoc(expon:k(p4 * 0.2, p3, p4), 1, "hellorcb.pvx") * 0.73)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  srcdur
i 2803  0     6    2.27
</CsScore>
</CsoundSynthesizer>
