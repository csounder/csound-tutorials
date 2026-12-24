<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-grantoot1-modern.csd: Granule Toot 1: One, Five, Forty Voices
// Pease. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 524288, 9, 11888, 1, 0)  // A sine of 1000 Hz

// GRANTOOT1.orc

instr 1
  dur:i = p3
  iam:i = p4    // xamp
  ivo:i = p5    // ivoice ;SUCCESIVE EVENTS HAVE MORE STREAMS: 1, 5, 40
  ira:i = 1     // iratio
  imo:i = 1     // imode
  ith:i = 0     // ithd
  ifn:i = 2     // ifn
  ips:i = 1     // ipshift
  igs:i = 0     // igskip
  gOS:i = 0     // igskip_os
  ile:i = 2     // ilenght
  kga:k = 0.05  // kgap
  gOS = 30      // igap_os
  kgs:k = 0.005 // kgsize
  gsOS:i = 30   // igsize_os
  iat:i = 20    // iatt
  ide:i = 20    // idec
  ise:i = 0.39  // iseed
  // ip1      =         1                   ;ipitch1
  // ip2      =         1.42
  // ip3      =         .29
  // ip4      =         4
  ife:i = 0     // ifenv

  a1:a = granule(iam, ivo, ira, imo, ith, ifn, ips, igs, gOS, ile, kga, gOS, kgs, gsOS, iat, ide, ise, 1, ife)
  a2:a = granule(iam, ivo, ira, imo, ith, ifn, ips, igs, gOS, ile, kga, gOS, kgs, gsOS, iat, ide, ise + 0.17, 1, ife)
  env2:a = linseg:a(0, 0.01, 1, dur - 0.02, 1, 0.01, 0) // amplitude envelope
  outs a1 * env2, a2 * env2
endin
</CsInstruments>
<CsScore>
i 1 0  5 .61   1
i 1 6  5 .244  5
i 1 12 5 .0763 40
</CsScore>
</CsoundSynthesizer>
