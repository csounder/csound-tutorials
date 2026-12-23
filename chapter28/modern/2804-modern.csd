<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2804-modern.csd: Preserving the Attack
// Richard Karpen. From The Csound Book, chapter 28. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 2804                                   // the attack and the end keep their speed
  time:k = linseg(0, 0.1, 0.1, p3 - 0.2, p4 - 0.1, 0.1, p4)
  outall(pvoc(time, 1, "marimba.pvx") * 0.68)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  srcdur
i 2804  0     5    1
i 2804  5     7    1
i 2804  12    2    1
i 2804  14    .5   1
</CsScore>
</CsoundSynthesizer>
