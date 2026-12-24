<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-delay7-modern.csd: Six Tubes, Four Notes
// Garth Molyneux. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 5, 0.001, 512, 1, 1, 1)
Tab3@global:i = ftgen(3, 0, 8192, 9, 1, 1, 90)
Tab4@global:i = ftgen(4, 0, 513, 5, 0.05, 512, 1, 1, 1)

instr 1
  ipitch:i = cpspch(p5)
  dlt:i = 1 / ipitch
  knh:k init (sr * 0.4) / ipitch
  abuzz:a = buzz(p4, ipitch, knh, 3)
  amp:k = oscil1i(0.00, 1, p3, 4)
  raw:a = abuzz * amp
  sig1:a init 0
  sig2:a init 0
  sig3:a init 0
  sig4:a init 0
  sig5:a init 0
  sig6:a init 0
  adelay1:a = delay((raw + sig1), dlt)
  delay2:a = delay((raw + sig2), (dlt / 2))
  delay3:a = delay((raw + sig3), (dlt / 3))
  delay4:a = delay((raw + sig4), (dlt / 4))
  delay5:a = delay((raw + sig5), (dlt / 5))
  delay6:a = delay((raw + sig6), (dlt / 6))
  flt1:a = reson(adelay1, ipitch, (ipitch * 0.1), 1)
  flt2:a = reson(delay2, (ipitch * 2), (ipitch * 0.15), 1)
  flt3:a = reson(delay3, (ipitch * 3), (ipitch * 0.20), 1)
  flt4:a = reson(delay4, (ipitch * 4), (ipitch * 0.25), 1)
  flt5:a = reson(delay5, (ipitch * 5), (ipitch * 0.30), 1)
  flt6:a = reson(delay6, (ipitch * 6), (ipitch * 0.35), 1)
  bal1:a = balance(flt1, (abuzz / 6))
  bal2:a = balance(flt2, (abuzz / 6))
  bal3:a = balance(flt3, (abuzz / 6))
  bal4:a = balance(flt4, (abuzz / 6))
  bal5:a = balance(flt5, (abuzz / 6))
  bal6:a = balance(flt6, (abuzz / 6))
  sig1 = envlpx:a(bal1, 0.6, p3, 0.5, 2, 0.75, 0.01)
  sig2 = envlpx:a(bal2, 0.5, p3, 0.5, 2, 0.65, 0.01)
  sig3 = envlpx:a(bal3, 0.4, p3, 0.5, 2, 0.55, 0.01)
  sig4 = envlpx:a(bal4, 0.3, p3, 0.5, 2, 0.45, 0.01)
  sig5 = envlpx:a(bal5, 0.2, p3, 0.5, 2, 0.35, 0.01)
  sig6 = envlpx:a(bal6, 0.1, p3, 0.5, 2, 0.25, 0.01)
  sig:a = sig1 + sig2 + sig3 + sig4 + sig5 + sig6
  outall sig
endin
</CsInstruments>
<CsScore>
i 1 0  4 5.34 6.00
i 1 5  4 5.34 7.00
i 1 10 4 5.34 8.00
i 1 15 4 5.34 9.00i1 20 4 50000 10.00
e
</CsScore>
</CsoundSynthesizer>
