<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-bassdrum-modern.csd: Bass Drum in a Fifth of a Second
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1, 0)  // basic wave table ( sine wave )

// bass drum

instr 1

  // some values to start with

  mixt:i = 0.005
  igain:i = p4

  // low osc ADSR

  lat1:i = p5
  lat2:i = p6
  lat3:i = p7
  lav1:i = p8

  // low osc freq

  lfv1:i = p9
  lft1:i = p10
  lfv2:i = p11
  lfv3:i = p12

  // noize osc ADSR

  nat1:i = p13
  nav1:i = p14
  nat2:i = p15

  // noiz osc freq

  nfv1:i = 16

  // low osc

  lamp:a = linseg:a(0, lat1, 1, lat2, 1, lat3, lav1, p3 - lat1 - lat2 - lat3, 0)
  lfrq:a = expseg:a(lfv1, lft1, lfv2, p3 - lft1, lfv3)
  low:a = oscil:a(lamp * igain, lfrq, 1)

  // noize osc

  namp:a = linseg:a(0, nat1, nav1, nat2, 0, p3, 0)
  nfrq:a = nfv1

  nrnd:a = rand:a(namp)
  noiz:a = oscil:a(nrnd * igain, nfrq, 1)

  // generate output

  outall low + noiz
endin
</CsInstruments>
<CsScore>
// BASSDRUM SCORE

// PARAMETERS

//  inum  start duration  gain ilat1 ilat2 ilat3 ilav1 ilfv1 ilft1 ilfv2 ilfv3 inat1 inav1 inat2 infv1

i 1 0 0.15 .61 0.005 0.01 0.01 0.4 200 0.07 30 25 0.005 0.8 0.005 100
e
</CsScore>
</CsoundSynthesizer>
