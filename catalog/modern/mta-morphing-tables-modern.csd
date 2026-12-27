<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-morphing-tables-modern.csd: mta-morphing-tables
// From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8, -2, 3, 4, 5, 6, 7, 8, 9, 10)
Tab2@global:i = ftgen(2, 0, 4097, 10, 1)  // contents of f4 dont matter
Tab3@global:i = ftgen(3, 0, 4097, 10, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1)
Tab4@global:i = ftgen(4, 0, 4097, 10, 1, 0, 1)
Tab5@global:i = ftgen(5, 0, 4097, 10, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 1)
Tab6@global:i = ftgen(6, 0, 4097, -7, 1, 2000, 1, 10, -1, 2000, -1, 87, 1)
Tab7@global:i = ftgen(7, 0, 4097, 10, 1, 1, 1, 1, 1, 1, 0, 0, 1, 0, 1, 0, 1, 1)
Tab8@global:i = ftgen(8, 0, 4097, 10, 1, 1, 1, 0, 1, 1, 0, 0, 0, 1, 0, 1, 1)
Tab9@global:i = ftgen(9, 0, 4097, -7, 1, 2000, -1, 10, 1, 2000, -1, 87, 1)
Tab10@global:i = ftgen(10, 0, 4097, 10, 1, 0, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 1, 1, 1, 1, 1)

grevL@global:a init 0
grevR@global:a init 0

instr 1

  genenvelop:k = linseg:k(0, 0.3, 0.3, p3 - 0.6, 0.2, 0.3, 0)

  ftndx1:k = linseg:k(0, p3, 7)
  resfn1:i = 2
  ftfn1:i = 1
  ftmorf ftndx1, ftfn1, resfn1
  suono1:a = oscili:a(0.5, p4, 2)
  outch 1, suono1 * genenvelop

  ftndx2:k = linseg:k(7, p3 * 0.5, 0, p3 * 0.5, 7)
  resfn2:i = 2
  ftfn2:i = 1
  ftmorf ftndx2, ftfn2, resfn2
  suono2:a = oscili:a(0.5, p5, 2)
  outch 2, suono2 * genenvelop

  ftndx3:k = linseg:k(0, p3 * 0.2, 7, p3 * 0.8, 0)
  resfn3:i = 2
  ftfn3:i = 1
  ftmorf ftndx3, ftfn3, resfn3
  suono3:a = oscili:a(0.5, p6, 2)
  outch 1, suono3 * genenvelop

  ftndx4:k = linseg:k(3, p3 * 0.2, 7, p3 * 0.8, 0)
  resfn4:i = 2
  ftfn4:i = 1
  ftmorf ftndx4, ftfn4, resfn4
  suono4:a = oscili:a(0.5, p7, 2)
  outch 2, suono4 * genenvelop

  grevL = grevL + (suono1 + suono3) * genenvelop
  grevR = grevR + (suono2 + suono4) * genenvelop

endin

instr 10

  revL:a = reverb2(grevL, 2.4, 0.4)
  revR:a = reverb2(grevR, 2.2, 0.8)

  outch 1, revR * 0.2
  outch 2, revL * 0.2

  clear grevL
  clear grevR

endin
</CsInstruments>
<CsScore>
i 1  0 20 57 57.2 57.7 58.1
i 10 0 25

e 3
</CsScore>
</CsoundSynthesizer>
