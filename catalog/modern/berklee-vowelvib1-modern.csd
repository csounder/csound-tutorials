<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-vowelvib1-modern.csd: Drawn Vowels
// Jennifer DeGruttola. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)  // SINE WAVE

instr 1  // vowels using GEN 10
  re1:i = p21
  del1:i = p20 * p3
  sus:i = p3 * (del1 + re1)
  iamp:i = ampdb(p4)
  fundamp:i = ampdb(p4)
  fundpitch:i = (p5)

  form1amp:i = ampdb(p6)
  form1pitch:i = (p7)

  form2amp:i = ampdb(p4) - ampdb(p8)
  form2pitch:i = (p9)

  form3amp:i = ampdb(p4) - ampdb(p10)
  form3pitch:i = (p11)

  form4amp:i = ampdb(p4) - ampdb(p12)
  form4pitch:i = (p13)

  form5amp:i = ampdb(p4) - ampdb(p14)
  form5pitch:i = (p15)

  k3:k = linseg:k(0, del1, p19, sus, p18, re1, 0)
  k2:k = oscil:k(k3, p18, 1)
  kamp:k = iamp * 0.2
  k1:k = linen:k(1, p16, p3, p17)

  fund:a = oscili:a(fundamp, fundpitch, 1)
  form1:a = oscili:a(form1amp, form1pitch + k2, 1)
  form2:a = oscili:a(form2amp, form2pitch + k2, 1)
  form3:a = oscili:a(form3amp, form3pitch + k2, 1)
  form4:a = oscili:a(form4amp, form4pitch + k2, 1)
  form5:a = oscili:a(form5amp, form5pitch + k2, 1)

  avoice:a = (fund + form1 + form2 + form3 + form4 + form5) * 0.2
  sig:a = avoice * k1
  outall sig / 2521
endin
</CsInstruments>
<CsScore>
// ins st dur  amp  frq   p6  p7    p8  p9    p10  p11  p12 p13   p14 p15  atk rel vibrt vibdp vdel vrl
i 1 0  3.5 65 220 65 650 8  1100 13 2860 12 3300 19 4500 .09 .7 5 14 .7 .3
i 1 4  3.5 65 220 65 500 9  1750 10 2450 14 3350 23 5000 .09 .7 5 14 .7 .3
i 1 8  3.5 65 220 65 330 14 2000 11 2800 10 3650 19 5000 .09 .7 5 14 .7 .3 i1 12 3.5 65 220 65 400
    12 840 26 2800 24 3250 31 4500 .09 .7 5 14 .7 .3
i 1 16 3.5 65 220 65 280 18 650  48 2200 50 3450 52 4500 .09 .7 5 14 .7 .3
</CsScore>
</CsoundSynthesizer>
