<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-grantoot2-modern.csd: Granule Toot 2: Closing the Gaps
// Pease. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 524288, 9, 11888, 1, 0)  // A sine of 1000 Hz

// GRANTOOT2.orc

instr 2
  dur:i = p3
  iam:i = 0.458  // xamp
  ivo:i = 1      // ivoice
  ira:i = 1      // iratio
  imo:i = 1      // imode
  ith:i = 0      // ithd
  ifn:i = 2      // ifn
  ips:i = 0      // ipshift
  igs:i = 0      // igskip
  gOS:i = 0      // igskip_os
  ile:i = 10     // ilenght
  // kga           =                   ;kgap
  gOS = 0        // igap_os
  kgs:k = 0.005  // kgsize
  gsOS:i = 0     // igsize_os
  iat:i = 20     // iatt
  ide:i = 20     // idec
  ise:i = 0.39   // iseed
  ip1:i = 1      // ipitch1
  ife:i = 0      // ifenv

  env1:k = linseg:k(0.1, 1, 0.1, dur - 3, 0.00001, 2, 0.00001) // envelope for diminishing gap size

  a1:a = granule(iam, ivo, ira, imo, ith, ifn, ips, igs, gOS, ile, env1, gOS, kgs, gsOS, iat, ide, ise, ip1, ife)
  a2:a = granule(iam, ivo, ira, imo, ith, ifn, ips, igs, gOS, ile, env1, gOS, kgs, gsOS, iat, ide, ise + 0.17, ip1, ife)

  env2:a = linseg:a(0, 0.01, 1, dur - 0.02, 1, 0.01, 0) // amplitude envelope

  outs a1 * env2, a2 * env2
endin
</CsInstruments>
<CsScore>
i 2 0 12
</CsScore>
</CsoundSynthesizer>
