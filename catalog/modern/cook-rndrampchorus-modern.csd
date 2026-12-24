<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-rndrampchorus-modern.csd: Chorus That Changes Its Mind
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                 // Chorus with random direction ramp LFO

  levl:i = p4           // Output level
  idelay:i = p5 / 1000  // Delay in ms
  depth:i = p6 / 1000   // LFO depth in ms
  rate:i = p7 / kr / 0.25 // LFO rate
  rev:i = p8            // LFO reversing rate
  mix:i = p9            // Mix: 0=Input 1=Chorus
  imax:i = idelay + depth + 0.1
  ramp:k init 0.5

  ain:a = soundin("guitar.aif")

  iseed:i = rnd(1)
  krnd:k = randi:k(1, rev, iseed)
  if krnd > 0 goto up
  ramp = ramp + rate
  goto lfo
up:
  ramp = ramp - rate
lfo:
  klfo:k = mirror:k(ramp, 0, 1)
  lfo1:a = upsamp(klfo)
  lfo2:a = 1 - lfo1
  chorus1:a = flanger(ain, lfo1 * depth + idelay, 0, imax)
  chorus2:a = flanger(ain, lfo2 * depth + idelay, 0, imax)
  outs1 (ain * mix + chorus1 * (1 - mix)) * levl
  outs2 (ain * mix + chorus2 * (1 - mix)) * levl

endin
</CsInstruments>
<CsScore>
// Delay and Depth in ms
// Mix: 0=Dry 1=Chorus

//  Strt Leng Levl Delay Depth Rate Rvrs Mix
i 1 0.00 1.50 1.00 10.0  5.00  0.33 0.47 0.50
i 1 2.00 .    .    0.25  2.25  2.00 15.1 .
e
</CsScore>
</CsoundSynthesizer>
