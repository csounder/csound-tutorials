<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-powdel-modern.csd: Bent by a Delay
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

instr 1
  is:i = p4
  ak1:a = linseg:a(0, p3 / is, 1, p3 / is, 0)
  ak2:a = pow:a(ak1, 2)
  a1:a = oscil:a(0.61, 1000, 1)
  a2:a = vdelay(a1, ak2, 1.1)
  outall a2
endin
</CsInstruments>
<CsScore>
i 1 0 2 .5
</CsScore>
</CsoundSynthesizer>
