<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-valpass-modern.csd: All-Pass That Moves
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  rvt:k = 1.5
  lpt:k = line:k(p4, p3, p5)
  maxlpt:i = 0.1

  a1:a = diskin2:a("fox.wav", 1)
  a1 = valpass(a1, rvt, lpt, maxlpt)
  a2:a = valpass(a1, rvt, lpt * 0.5, maxlpt)
  outs a1, a2

endin
</CsInstruments>
<CsScore>
i 1 0 5 .01 .2
e
</CsScore>
</CsoundSynthesizer>
