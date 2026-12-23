<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2801-modern.csd: Resynthesis with Dynamic Time Scaling
// Richard Karpen. From The Csound Book, chapter 28. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 2801                                   // pvoc resynthesis with dynamic time scaling
  outall(pvoc(line:k(0, p3, 1), 1, "violin.pvx") * 0.67)
endin
</CsInstruments>
<CsScore>
// THE ORIGINAL SPEED
//ins   strt  dur
i 2801  0     1

// TWICE AS SLOW
//ins   strt  dur
i 2801  1.4   2

// FIVE TIMES AS SLOW
//ins   strt  dur
i 2801  3.8   5
</CsScore>
</CsoundSynthesizer>
