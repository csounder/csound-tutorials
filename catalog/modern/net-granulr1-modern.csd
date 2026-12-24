<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-granulr1-modern.csd: Clouds That Thicken
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 20, 1)
Tab3@global:i = ftgen(3, 0, 8192, 7, 1, 8192, -1)

instr 1
  fqc:i = p5
  dnsenv:k = linseg:k(10, p3 / 2, 100, p3 / 2, 10)
  durenv:k = linseg:k(0.04, p3 / 2, 0.4, p3 / 2, 0.04)
  ampenv:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0)

  rand1:k = rand:k(30)
  dens:k = dnsenv + rand1 / 3

  // xamp  xpitch  xdens  kampoff  kpitchoff  kgdur    igfn  iwfn imgdur
  outl:a = grain(p4, fqc, dens, 200, 210, durenv, p6, 2, 1)
  outr:a = grain(p4, fqc, dens, 200, 190, durenv, p6, 2, 1)
  outs (outl * ampenv) / 68267, (outr * ampenv) / 68267
endin
</CsInstruments>
<CsScore>
//  Start Dur Amp  Pitch Table
i 1 0     8   3000 440   1
i 1 0     8   2000 1100  1
i 1 4     8   4000 220   3
i 1 4     8   4000 1220  3
i 1 8     8   4000 1260  3
i 1 8     8   4000 60    1
</CsScore>
</CsoundSynthesizer>
