<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2809-modern.csd: Transposing with the Formants Preserved
// Richard Karpen. From The Csound Book, chapter 28. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 2809                                   // pitch change with preserved formants
  outall(pvoc(line:k(0, p3, p4), 2, "hellorcb.pvx", p5) * 0.66)
endin
</CsInstruments>
<CsScore>
// THE FORMANTS MOVE UP TOO
//ins   strt  dur   srcdur  warp
i 2809  0     2.27  2.27    0

// THE FORMANTS STAY WHERE THEY WERE
//ins   strt  dur   srcdur  warp
i 2809  2.5   2.27  2.27    1
</CsScore>
</CsoundSynthesizer>
