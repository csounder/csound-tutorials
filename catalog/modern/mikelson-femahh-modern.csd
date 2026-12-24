<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-femahh-modern.csd: Aah from Three Formants
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)

// voices
// synthesis:    FOF(45)
// summed FOF generators(33)
// coded:        3/27/96 hans mikelson

instr 1
  // male aaaaah
  dur:i = p3
  ifq:i = p4
  k1:k = oscil:k(2, 4, 1)                         // vibrato
  k2:k = linseg:k(0, dur * 0.5, 0, dur * 0.5, 1)  // octaviation coefficient

  // xamp  xfund xform koct kband kris kdur kdec iolaps ifna ifnb   idur
  // base amplitude of 20000

  a1:a = fof(0.305, ifq + k1, 370, k2, 200, 0.003, 0.017, 0.005, 20, 1, 19, dur, 0, 1)
  a2:a = fof(0.153, ifq + k1, 3200, k2, 200, 0.003, 0.017, 0.005, 20, 1, 19, dur, 0, 1)
  a3:a = fof(0.122, ifq + k1, 3730, k2, 200, 0.003, 0.017, 0.005, 20, 1, 19, dur, 0, 1)

  a7:a = (a1 + a2 + a3) * p5 / 10

  a8:a = tone(a7, 5000)
  outall a7

endin
</CsInstruments>
<CsScore>
// ACCCI: 45_33_1.SC
// coded: jpg 3/94
// GEN FUNCTIONS
t 0 240
// SCORE

//istart idur ifq ivol (1-10)
i 1      0    10  115  5

e
</CsScore>
</CsoundSynthesizer>
