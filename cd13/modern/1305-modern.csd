<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1305-modern.csd: Metric
// Stephen Barrass. From The Csound Book, CD-ROM chapter 13. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  cps:i = cpsoct(6 + p4)
  aout:a = pluck(0.3, cps, cps, 0, 1)
  outall aout
endin
</CsInstruments>
<CsScore>
// TWO EQUAL STEPS OF HALF AN OCTAVE
//ins  strt  dur  octave
i 1    0     1    0
i 1    1     1    0.5
i 1    2     1    1
i 1    3     1    0
i 1    4     1    0.5
i 1    5     1    1
i 1    6     1    0
i 1    7     1    0.5
i 1    8     1    1
</CsScore>
</CsoundSynthesizer>
