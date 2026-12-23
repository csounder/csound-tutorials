<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2818-modern.csd: PVINTERP: from Marimba to Violin
// Richard Karpen. From The Csound Book, chapter 28. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 2818                                   // interpolates between two files
  time:k = line(0, p3, 1)
  interp:k = line(0, p3, 1)
  pvbufread time, "violin.pvx"
  outall(pvinterp(time, 1, "marimba.pvx", 1, 1, 1, 2, interp, interp) * 0.43)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur
i 2818  0     5
</CsScore>
</CsoundSynthesizer>
