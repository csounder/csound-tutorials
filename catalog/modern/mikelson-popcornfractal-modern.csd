<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-popcornfractal-modern.csd: Popcorn Fractal
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)  // NOT USED SINE WAVE

// mikelson popcorn fractal SR must equal KR

instr 2

  dur:i = p3                                   // duration
  iamp:i = p4                                  // amplitude
  fqc:i = cpspch(p5)                           // pitch to frequency
  fade:i = p6                                  // fade in and out
  ih:i = 0.004                                 // delta t
  axn:a init 1                                 // initial x value
  ayn:a init -0.5                              // initial y value

  aamp:a = linseg:a(0, fade, iamp, dur - 2 * fade, iamp, fade, 0) // Amp envelope

  // Popcorn fractal
  xnp1:a = axn - ih * sin(ayn + tan(3 * ayn))
  ynp1:a = ayn - ih * sin(axn + tan(3 * axn))
  axn = xnp1
  ayn = ynp1

  arnd:a = rand:a(2)                           // generate noise

  env1:a = linseg:a(200, dur, 1000)            // frequency ramp
  env2:a = linseg:a(40, dur, 400)              // frequency modulation ramp

  outr:a = rezzy(arnd, env1 + ayn * env2, 50)  // filter noise and sweep frequency

  outs outr * aamp, outr * aamp                // output

endin
</CsInstruments>
<CsScore>
// SCORE

//  STA DUR AMP  PITCH FADE
i 2 0   60  .275 6.00  2
</CsScore>
</CsoundSynthesizer>
