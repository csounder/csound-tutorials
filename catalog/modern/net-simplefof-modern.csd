<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-simplefof-modern.csd: FOF, Argument by Argument
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)

instr 1
  amp:i = p4
  frq:i = p5
  form:i = p6
  oct:i = p7
  band:i = p8
  ris:i = p9
  dur:i = p10
  dec:i = p11
  olaps:i = p12
  fna:i = 1
  fnb:i = 2
  // ar            fof       xamp, xfund, xform, koct, kband, kris, kdur, kdec, iolaps
  sig:a = fof(amp, frq, form, oct, band, ris, dur, dec, olaps, fna, fnb, p3)
  outall sig
endin

instr 2
  amp:i = p4
  ifrq:i = p5
  iform:i = p6
  ioct:i = p7
  iband:i = p8
  iris:i = p9
  idur:i = p10
  idec:i = p11
  olaps:i = p12
  fna:i = 1
  fnb:i = 2
  atk:i = p13
  rel:i = p14
  frq2:i = p15
  form2:i = p16
  oct2:i = p17
  band2:i = p18
  ris2:i = p19
  dur2:i = p20
  dec2:i = p21
  env:k = linen:k(amp, atk, p3, rel)
  kfrq:k = line:k(ifrq, p3, frq2)
  kform:k = line:k(iform, p3, form2)
  koct:k = line:k(ioct, p3, oct2)
  kband:k = line:k(iband, p3, band2)
  kris:k = line:k(iris, p3, ris2)
  kdur:k = line:k(idur, p3, dur2)
  kdec:k = line:k(idec, p3, dec2)
  // ar            fof       xamp, xfund, xform, koct, kband, kris, kdur, kdec, iolaps
  sig:a = fof(env, kfrq, kform, koct, kband, kris, kdur, kdec, olaps, fna, fnb, p3)
  outall sig
endin
</CsInstruments>
<CsScore>
// iamp = p4
// ifrq = p5
// iform = p6
// ioct = p7
// iband = p8
// iris = p9
// idur = p10
// idec = p11
// iolaps = p12
// ifna = 1
// ifnb = 2
// iatk = p13
// irel = p14
// ifrq2 = p15
// iform2 = p16
// ioct2 = p17
// iband2 = p18
// iris2 = p19
// idur2 = p20
// idec2 = p21

// ar   fof xamp, xfund, xform, koct, kband, kris, kdur, kdec,iolaps
i 1 0 3 .305 200 650 0 40  .003 .02 .007 5
i 1 4 3 .305 50  650 0 200 .003 .02 .007 20
i 1 8 3 .305 400 950 0 300 .003 .02 .007 40
s
i 1 0 3 .305 100 1150 0 20  .003 .002 .007 5
i 1 4 3 .305 40  750  0 400 .003 .002 .007 30
i 1 8 3 .305 800 2850 0 300 .003 .002 .007 80
s
// ar   fof xamp, xfund, xform, koct, kband, kris, kdur, kdec,iolaps
i 2 0 8 .305 200 650 0 40 .003 .02 .007 30 .3 .5 100 1900 0 200 .003 .01 .001
s
i 2 0 5 .305 90 350 0 20 .003 .02 .07 100 .5 .7 600 300 0 500 .001 .01 .01
s
i 2 0 3 .153 500 1350 0 200 .003 .8 .01 400 .4 .1 50 500 1 100 .002 .05 .001
s
i 2 0 5 .000305 60 1950 0 400 .001 .08 .01 100 .7 .8 40 1000 0 200 .02 .05 .01
</CsScore>
</CsoundSynthesizer>
