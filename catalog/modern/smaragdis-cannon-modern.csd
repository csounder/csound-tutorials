<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-cannon-modern.csd: Six Kinds of Chance
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 21, 1)
Tab2@global:i = ftgen(2, 0, 1024, 21, 2, 1)
Tab3@global:i = ftgen(3, 0, 1024, 21, 3, 1)
Tab4@global:i = ftgen(4, 0, 1024, 21, 4, 1)
Tab5@global:i = ftgen(5, 0, 1024, 21, 5, 1)
Tab6@global:i = ftgen(6, 0, 1024, 21, 6, 1)
Tab7@global:i = ftgen(7, 0, 1024, 21, 7, 1)
Tab8@global:i = ftgen(8, 0, 1024, 21, 8, 1)
Tab9@global:i = ftgen(9, 0, 1024, 21, 9, 1, 1, 2)
Tab10@global:i = ftgen(10, 0, 1024, 21, 10, 1, 2)
Tab11@global:i = ftgen(11, 0, 1024, 21, 11, 1)

instr 5
  a1:a = linrand:a(20000)
  outall a1 / 40960
endin

instr 4
  a1:a = trirand:a(20000)
  outall a1 / 40960
endin

instr 3
  a1:a = gauss:a(20000)
  outall a1 / 40960
endin

instr 2
  a1:a = weibull:a(250, 0.5)
  outall a1 / 40960
endin

instr 1
  a1:a = betarand:a(20000, 0.5, 0.5)
  outall a1 / 40960
endin
</CsInstruments>
<CsScore>
i 1 0 2
s
i 2 1 2
s
i 3 1 2
s
i 4 1 2
s
i 5 1 2
e
</CsScore>
</CsoundSynthesizer>
