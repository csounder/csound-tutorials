<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2808-modern.csd: A Time-Varying Transposition
// Richard Karpen. From The Csound Book, chapter 28. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 2808                                   // the pitch rises two octaves
  outall(pvoc(line:k(0, p3, p4), line:k(0.5, p3, 2), "hellorcb.pvx") * 0.53)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  srcdur
i 2808  0     5    2.27
</CsScore>
</CsoundSynthesizer>
