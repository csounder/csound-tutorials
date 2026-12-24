<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-lorenzchorus-modern.csd: Lorenz Chorus
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                 // Lorenz Attractor Chorus

  levl:i = p4 * 0.7     // Output level
  idelay:i = p5 / 1000  // Delay in ms
  depth:i = p6 / 1000   // Depth in ms
  isv:i = p7            // S
  irv:i = p8            // R
  ibv:i = p9            // V
  ix:i = p10            // X position
  iy:i = p11            // Y position
  iz:i = p12            // Z position
  rate:i = p13 / 10000  // Rate
  imax:i = 1

  ain:a = soundin("guitar.aif")

  ax:a, ay:a, az:a lorenz isv, irv, ibv, rate, ix, iy, iz, 1

  chor1:a = flanger(ain, (ax / 18) * depth + idelay, 0, imax)
  chor2:a = flanger(ain, (ay / 18) * depth + idelay, 0, imax)
  chor3:a = flanger(ain, (az / 18) * depth + idelay, 0, imax)
  outs1 (chor1 + chor2 * 0.707) * levl
  outs2 (chor3 + chor2 * 0.707) * levl

endin
</CsInstruments>
<CsScore>
// Delay and Depth in ms

//  Strt Leng Levl Delay Depth S  R  V     X    Y    Z    Rate
i 1 0.00 1.47 1.00 20.0  2.50  10 28 2.667 0.60 0.60 0.60 0.50
e
</CsScore>
</CsoundSynthesizer>
