<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-delay2-modern.csd: One Tube with Six Resonances
// Garth Molyneux. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 5, 0.001, 512, 1, 1, 1)
Tab3@global:i = ftgen(3, 0, 8192, 9, 1, 1, 90)
Tab4@global:i = ftgen(4, 0, 513, 5, .01, 62, 1, 450, .001, 1, .001)

instr 1
  ipitch:i = cpspch(p5)
  dlt:i = 1 / ipitch
  knh:k init (sr * 0.4) / ipitch
  abuzz:a = buzz(p4, ipitch, knh, 3)
  amp:k = oscil1i(0.00, 1, p3, 4)
  raw:a = abuzz * amp
  sig:a init 0
  adelay:a = delay((raw + sig), dlt)
  flt1:a = reson(adelay, ipitch, (ipitch * 0.1), 1)
  flt2:a = reson(adelay, (ipitch * 2), (ipitch * 0.2), 1)
  flt3:a = reson(adelay, (ipitch * 3), (ipitch * 0.3), 1)
  flt4:a = reson(adelay, (ipitch * 4), (ipitch * 0.4), 1)
  flt5:a = reson(adelay, (ipitch * 5), (ipitch * 0.5), 1)
  flt6:a = reson(adelay, (ipitch * 6), (ipitch * 0.6), 1)
  fltbnk:a = flt1 + flt2 + flt3 + flt4 + flt5 + flt6
  bal:a = balance(fltbnk, abuzz)
  sig = envlpx:a(bal, 0.03, p3, 0.5, 2, 0.85, 0.01)
  outall sig
endin
</CsInstruments>
<CsScore>
i 1 0 5 1.51 8.00
e
</CsScore>
</CsoundSynthesizer>
