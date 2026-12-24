<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-eflw-modern.csd: Envelope Follower
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 32768, 1, "dl_break1.aif", 0, 1, 1)
Tab3@global:i = ftgen(3, 0, 1024, 7, -.5, 24, .5, 1000, -.5)

instr 1
  k1:k = line:k(0, p3, 30000)
  a1:a = oscil:a(k1, 1 / 1.3113, 2)
  // a1  oscil k1, 1000, 3
  ak1:a = follow(a1, 0.02)
  ak1 = tone(ak1, 10)
  a2:a = oscil:a(ak1, 1000, 3)
  outall a2 / 32768
endin
</CsInstruments>
<CsScore>
i 1 0 2
</CsScore>
</CsoundSynthesizer>
