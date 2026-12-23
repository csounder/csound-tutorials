<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-fig3_26-modern.csd: Risset Drum by Dimeo
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 5, 1, 512, .004)
Tab2@global:i = ftgen(2, 0, 512, 5, 1, 512, .00012)
Tab3@global:i = ftgen(3, 0, 512, 9, 1, 1, 0)
Tab4@global:i = ftgen(4, 0, 512, 9, 10, 1, 0, 16, 1.5, 0, 22, 2, 0, 23, 1.5, 0)

// FIG3_26         Drum Instrument based on Risset  (Dodge p. 93-94)
// Coded by Thomas Dimeo
// Brooklyn College Computer Music Studio
instr 1
  i1:i = 1 / p3
  i2:i = cpspch(p5)
  i3:i = p4 / 2
  i4:i = p4 / 6
  i5:i = p4 / 2.5

  k1:k = oscili:k(i3, i1, 2)
  a1:a = randi:a(k1, 400)
  a1 = oscili:a(a1, 500, 3)
  a2:a = oscili:a(i4, i1, 2)
  a2 = oscili:a(a2, i2 / 10, 4)
  a3:a = oscili:a(i5, i1, 1)
  a3 = oscili:a(a3, i2, 3)
  outall a1 + a2 + a3
endin
</CsInstruments>
<CsScore>
//  FIG3_26         Score for Drum Instrument based on Risset
// exponential decay 1
// exponential decay 2
// sine
// inharmonic
//  FIG3_26             p4       p5
//                      amp      pch
i 1 0.00 0.25 .732 5.00
i 1 0.25 0.25 .732 5.00
i 1 0.50 0.25 .732 5.00
i 1 0.75 0.25 .732 5.00
i 1 1.00 0.25 .732 6.00
i 1 1.25 0.25 .732 6.00
i 1 1.50 0.25 .732 6.00
i 1 1.75 0.25 .732 6.00
i 1 2.00 0.25 .732 7.00
i 1 2.25 0.25 .732 7.00
i 1 2.50 0.25 .732 7.00
i 1 2.75 0.25 .732 7.00
i 1 3.00 0.25 .732 8.00
i 1 3.25 0.25 .732 8.00
i 1 3.50 0.25 .732 8.00
i 1 3.75 0.25 .732 8.00
i 1 4.00 0.25 .732 9.00
i 1 4.25 0.25 .732 9.00
i 1 4.50 0.25 .732 9.00
i 1 4.75 0.25 .732 9.00
i 1 5.00 0.25 .732 10.00
i 1 5.25 0.25 .732 10.00
i 1 5.50 0.25 .732 10.00
i 1 5.75 0.25 .732 10.00
e
</CsScore>
</CsoundSynthesizer>
