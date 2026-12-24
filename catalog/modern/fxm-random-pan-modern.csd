<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-random-pan-modern.csd: A Pan That Changes Its Mind
// Steven Cook. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                                  // Autopan with 'Random Triangle' LFO
  levl:i = p4                            // Output level
  ramp:k init p5                         // Initial position (0=L 1=R)
  slope:i = p6 / kr                      // LFO rate
  rate:i = p7                            // LFO reversing rate

  ain:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input

  iseed:i = rnd(1)
  krnd:k = randi:k(1, rate, iseed)
  if krnd > 0 goto up
  ramp = ramp + slope
  goto lfo
up:
  ramp = ramp - slope
  goto lfo
lfo:
  lfo1:k = mirror:k(ramp, 0, 1)
  lfo2:k = 1 - lfo1
  outs ain * sqrt(lfo1), ain * sqrt(lfo2)
endin
</CsInstruments>
<CsScore>
//  Strt Leng  Levl Init Rate Reverse
i 1 0.00 11.47 1.00 0.50 10.0 17.2
</CsScore>
</CsoundSynthesizer>
