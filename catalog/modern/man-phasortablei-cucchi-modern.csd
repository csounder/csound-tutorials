<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-phasortablei-cucchi-modern.csd: Phasor and Table
// Stefano Cucchi. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8, -2, 3, 4, 5, 6, 7, 8, 9, 10)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1)  // contents of f4 dont matter
Tab3@global:i = ftgen(3, 0, 4096, 9, 1, 1, 90)
Tab4@global:i = ftgen(4, 0, 4096, 10, 1, 0.35, 0, 1, 0.653)
Tab5@global:i = ftgen(5, 0, 4096, 7, -1, 2000, 1, 2096, -1)
Tab6@global:i = ftgen(6, 0, 4096, 10, 1, 1, 1)
Tab7@global:i = ftgen(7, 0, 4096, 10, 0, 0, 0, 1)
Tab8@global:i = ftgen(8, 0, 4096, 10, 0, 0, 1)
Tab9@global:i = ftgen(9, 0, 4096, 10, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1)
Tab10@global:i = ftgen(10, 0, 4096, 10, 1)

instr 1

  amp1:k = 1.321
  cps1:k = 0.067
  rand1:k = randi:k(amp1, cps1, 2)

  amp2:k = 1.061
  cps2:k = 0.0514
  rand2:k = randi:k(amp2, cps2, 3)

  amp3:k = 0.92
  cps3:k = 0.0865
  rand3:k = randi:k(amp3, cps3, 4)

  amp4:k = 1.412
  cps4:k = 0.135
  rand4:k = randi:k(amp3, cps3, 5)

  rand5:k = randi:k(0.31, 0.13)
  rand6:k = randi:k(0.21, 0.132)
  rand7:k = randi:k(0.298, 0.23)
  rand8:k = randi:k(0.287, 0.15)

  // ;;;morphing
  ftndx:k = linseg:k(p8, p3 * 0.2, p9, p3 * 0.4, p10, p3 * 0.2, p11, p3 * 0.2, p12)
  resfn:i = 2
  ftfn:i = 1
  ftmorf ftndx, ftfn, resfn

  // ; p5 = frequenza carrier
  // ; p6 = frequenza modulator
  envelopemod:k = linseg:k(0, 3, p4, p3 - 6, p4, 6, 0)
  modulator1:a = oscil:a(envelopemod + rand5, p5 + rand1, 2)

  carf1:a = phasor:a((p6 + 10 * rand7))
  ifn:i = 3
  xmode:i = 1
  xoff:i = 0
  iwrap:i = 1
  carrier1:a = tablei:a(carf1 + modulator1 + 42 * rand2, ifn, xmode, xoff, iwrap)

  modulator2:a = oscil:a(envelopemod + rand6, p5 + rand5, 2)
  carf2:a = phasor:a((p6 + 15 * rand8))
  ifn = 3
  xmode = 1
  xoff = 0
  iwrap = 1
  carrier2:a = tablei:a(carf2 + modulator2 + 38 * rand4, ifn, xmode, xoff, iwrap)

  modulator3:a = oscil:a(envelopemod + rand3, p5 + rand6, 2)
  carf3:a = phasor:a((p6 + 15 * rand7))
  ifn = 3
  xmode = 1
  xoff = 0
  iwrap = 1
  carrier3:a = tablei:a(carf3 + modulator3 + 28 * rand2, ifn, xmode, xoff, iwrap)

  modulator4:a = oscil:a(envelopemod + rand6, p5 + rand7, 2)
  carf4:a = phasor:a((p6 + 13 * rand5))
  ifn = 3
  xmode = 1
  xoff = 0
  iwrap = 1
  carrier4:a = tablei:a(carf4 + modulator4 + (22 * rand8), ifn, xmode, xoff, iwrap)

  genenvelop:k = expseg:k(0.001, 1.8, p7, p3 - 3.6, p7, 1.8, 0.0001)
  outch 1, carrier1 * genenvelop * 2
  outch 2, carrier2 * genenvelop * 2
  outch 1, carrier3 * genenvelop * 0.3
  outch 2, carrier4 * genenvelop * 0.3

endin
</CsInstruments>
<CsScore>
i 1 0  30 0.03 300  200  0.123 0 5 7 6 2
i 1 15 10 0.09 9000 3000 0.039 7 0 1 2 3

e
</CsScore>
</CsoundSynthesizer>
