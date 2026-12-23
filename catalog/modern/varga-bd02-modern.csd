<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// varga-bd02-modern.csd: Techno Kick 2: Square Wave and Distortion
// Istvan Varga. From The Csound Catalog: Varga Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 2
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 262144, 10, 1)  // sine table
Tab100@global:i = ftgen(100, 0, 16385, -8, -1.0, 2048, -1.0, 4096, -0.7, 1536, -0.05, 1024, 0.05, 1536, 0.7, 4096, 1.0, 2049, 1.0)

ga0x@global:a init 0

instr 1

  bpm:i = 140.000                         // tempo
  vol:i = 0.5                             // volume
  rel:i = 0.05                            // release time
  ifmax:i = 5.3333                        // max. frequency / note frq.
  fdec:i = 12                             // frequency decay speed
  fmax2:i = 4                             // max. frequency 2 / note frq.
  fdec2:i = 1024                          // frequency 2 decay speed
  amax:i = 0.5                            // start amplitude
  adec:i = 16                             // amplitude -> 1.0 speed
  amax2:i = -4                            // start amp. 2
  adec2:i = 1024                          // amp2 -> 1.0 speed
  LP1f:i = 2                              // LP flt. 1 start f. / osc. f.
  LP1fd:i = 6                             // LP filter 1 frq. decay speed
  HPxf:i = 1.5                            // output HP flt. f. / note f.
  HPxq:i = 1.5                            // output resonant HP filter Q

  cps:i = 440.0 * exp(log(2.0) * (p4 - 69.0) / 12.0)
  iamp:i = 0.0039 + p5 * p5 / 16192
  p3 = p3 + rel + 0.05

  btime:i = 60 / bpm                      // convert parameters
  HPxf = HPxf * cps

  SCALE0:i = sr / (10 * 3.141593)         // scale for BUZZ oscillators

  // envelopes

  frq:k = port(1, btime / fdec, ifmax)    // base freq. envelope
  frq_:k = port(1, btime / fdec2, fmax2)
  frq = frq * frq_ * cps
  amp1:k = linseg:k(1, p3 - (rel + 0.05), 1, rel, 0, 1, 0) // amp. envelope 1
  kamp:k = expon:k(1, btime / adec, 0.5)  // amp. envelopes
  amp2:k = expon:k(1, btime / adec2, 0.5)
  kamp = iamp * amp1 * (kamp * (amax - 1) + 1) * (amp2 * (amax2 - 1) + 1)

  ffrq1:k = port(0, btime / LP1fd, LP1f)  // lowpass 1 freq. envelope
  ffrq1 = ffrq1 * frq

  // oscillator

  k_nh_:k = int(sr / (2 * frq))
  a_1_:a = buzz(SCALE0, frq, k_nh_, 1, 0)
  a_2_:a = buzz(SCALE0, frq, k_nh_, 1, 0.5)
  osc0:a = tone(a_1_ - a_2_, 10)

  // filters

  a1:a = butterlp(osc0, ffrq1)            // lowpass 1

  a1 = pareq(a1, HPxf, HPxq * 2, HPxq, 0) // resonant HP
  a_:a = tone(a1, HPxf)
  a1 = a1 - a_
  a_ = tone(a1, HPxf)
  a1 = a1 - a_

  // output

  ga0x = ga0x + (kamp * vol * (1.0 * a1))

endin

instr 90

  a0x:a = table3:a(ga0x / 2.80, 100, 1, 0.5, 0) // distortion table
  ga0x = 0

  outall a0x * 0.916

endin
</CsInstruments>
<CsScore>
t 0.0000 140.000  // set tempo

i 90 0.0000 18.000

i 1 0.0000 1.0000 31 124
i 1 1.0100 1.0000 31 120
i 1 2.0150 1.0000 31 127
i 1 3.0150 1.0000 31 120

i 1 4.0000 1.0000 31 124
i 1 5.0100 1.0000 31 120
i 1 6.0150 1.0000 31 124
i 1 7.0150 1.0000 31 120

i 1 8.0000 1.0000 31 124
i 1 9.0100 1.0000 31 120
i 1 10.015 1.0000 31 127
i 1 11.015 1.0000 31 120

i 1 12.000 1.0000 31 124
i 1 13.010 1.0000 31 120
i 1 14.015 0.7500 31 124
i 1 14.765 0.2000 31 122
i 1 15.015 0.4000 31 124
i 1 15.515 0.4000 31 126

// dist. table

// F 100 0 16385 -8 -1.0 2048 -1.0 4096 -0.7 4096 0.7 4096 1.0 2049 1.0

e
</CsScore>
</CsoundSynthesizer>
