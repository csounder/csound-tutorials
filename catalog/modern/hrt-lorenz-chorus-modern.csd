<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-lorenz-chorus-modern.csd: Lorenz Chorus
// Steven Cook. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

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

  inL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  inR:a = inL

  ax:a, ay:a, az:a lorenz isv, irv, ibv, rate, ix, iy, iz, 1

  chor1:a = flanger(inL, (ax / 18) * depth + idelay, 0, imax)
  chor2:a = flanger(inL, (ay / 18) * depth + idelay, 0, imax)
  chor3:a = flanger(inL, (az / 18) * depth + idelay, 0, imax)
  outs1 ((chor1 + chor2 * 0.707) * levl) * 0.71
  outs2 ((chor3 + chor2 * 0.707) * levl) * 0.71

endin
</CsInstruments>
<CsScore>
// Delay and Depth in ms

//  Strt Leng Levl Delay Depth S  R  V     X    Y    Z    Rate
i 1 0.00 36   1.00 20.0  2.50  10 28 2.667 0.60 0.60 0.60 0.50
e
</CsScore>
</CsoundSynthesizer>
