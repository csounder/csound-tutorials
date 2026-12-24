<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-adsrexp-modern.csd: Exponential ADSR with Moving Times
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab5@global:i = ftgen(5, 0, 8193, 10, 1, .5, .33, .25, .2, .17, .14, .12)  // A bright tone
Tab1@global:i = ftgen(1, 0, 8193, -7, 0, 8192, 1)  // Ramp
Tab2@global:i = ftgen(2, 0, 8193, -5, 1, 6144, 1, 2048, .0001)  // DSR(Sustain=1)
Tab3@global:i = ftgen(3, 0, 8193, -5, 1, 2048, .0001, 6144, .0001)  // A
Tab4@global:i = ftgen(4, 0, 8193, -5, 1, 2048, 1, 2048, .0001, 4096, .0001)  // DSR(Sustain=0)

instr 1                              // Exponential ADSR envelope with k-rate times

  levl:i = p4                        // Output level
  katk:k = (p5 < 0.001 ? 0.001 : p5) // Attack time >1ms
  dec:k = (p6 < 0.001 ? 0.001 : p6)  // Decay time >1ms
  susl:k init p7                     // Sustain level
  rel:k = (p8 < 0.001 ? 0.001 : p8)  // Release time >1ms
  sus:k = p3 - katk - dec - rel

  rate:k = 1 / (katk + dec + sus + rel)

  k1:k = katk
  k2:k = k1 + dec
  k3:k = k2 + sus
  k4:k = k3 + rel

  ramp:a = oscili:a(k4, rate, 1)

  a1:a = limit:a(ramp, 0, k1)
  a2:a = limit:a(ramp, k1, k2)
  a3:a = limit:a(ramp, k2, k3)
  a4:a = limit:a(ramp, k3, k4)

  ramp = 0.25 * (a1 * (1 / katk) + (a2 - k1) * (1 / dec) + (a3 - k2) * (1 / sus) + (a4 - k3) * (1 / rel))

  dsr1:a = tablei:a(ramp, 2, 1)
  aatk:a = tablei:a(ramp, 3, 1)
  dsr2:a = tablei:a(ramp, 4, 1)

  dsr3:a = dsr1 * susl + dsr2 * (1 - susl)
  beep:a = oscili:a(1, 220, 5)       // a tone, so that the envelope can be heard
  outall beep * (dsr3 - aatk) * levl

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl AtkT DecT SusL RelT
i 1 0.00 1.00 1.00 0.25 0.25 0.00 0.25
i 1 1.00 1.00 1.00 0.00 0.50 0.75 0.25
i 1 2.00 1.00 1.00 0.00 0.75 0.00 0.25
e
</CsScore>
</CsoundSynthesizer>
