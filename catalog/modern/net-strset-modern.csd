<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-strset-modern.csd: Names for Sound Files
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

// strset.orc

strset 1, "hellorcb.aif"
strset 2, "oboe.aif"

instr 1
  seed p7
  k1:k = gauss:k(p5)
  k2:k = gauss:k(p6)
  env:a = linseg:a(1, p3 - 0.05, 1, 0.05, 0, 0.01, 0)
  a1:a = oscili:a(p4 / 2, 333, 1)
  a2:a = oscili:a(p4 / 2, 333 + k1, 1)
  a3:a = oscili:a(p4 / 2, 333 + k2, 1)
  a4:a = soundin(p8)
  mix:a = (a4 * (a1 + a2 + a3)) * env
  mix = balance(mix, a4)
  outall (mix) * 0.44

endin
</CsInstruments>
<CsScore>
// strset.sco

i 1 0 2 1000 3000 5 10000 1
i 1 4 2 1000 3000 5 10000 2
</CsScore>
</CsoundSynthesizer>
