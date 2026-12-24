<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04b02-modern.csd: A Choir of Twelve Filters
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 16
nchnls = 2
0dbfs = 1

// Example written by Iain McCurdy

instr 1                                               // triggers notes in instrument 2 with randomised p-fields
  rate:k = randomi:k(0.2, 0.4, 0.1)                   // rate of note generation
  trig:k = metro(rate)                                // triggers used by schedkwhen
  oct:k = random:k(5, 12)                             // fundemental pitch of synth note
  dur:k = random:k(15, 30)                            // duration of note
  schedkwhen trig, 0, 0, 2, 0, dur, cpsoct(oct)       // trigger a note in instrument 2
endin

instr 2                                               // subtractive synthesis instrument
  aNoise:a = pinkish(1)                               // a noise source sound: pink noise
  Gap:k = rspline:k(0.3, 0.05, 0.2, 2)                // time gap between impulses
  Pulse:a = mpulse(15, Gap)                           // a train of impulses
  CFade:k = rspline:k(0, 1, 0.1, 1)                   // crossfade point between noise and impulses
  Input:a = ntrpol:a(Pulse, aNoise, CFade)            // implement crossfade

  // cutoff frequencies for low and highpass filters
  LPF_CF:k = rspline:k(13, 8, 0.1, 0.4)
  HPF_CF:k = rspline:k(5, 10, 0.1, 0.4)
  // filter input sound with low and highpass filters in series
  // done twice per filter in order to sharpen cutoff slopes
  Input = butlp(Input, cpsoct(LPF_CF))
  Input = butlp(Input, cpsoct(LPF_CF))
  Input = buthp(Input, cpsoct(HPF_CF))
  Input = buthp(Input, cpsoct(HPF_CF))

  kcf:k = rspline:k(p4 * 1.05, p4 * 0.95, 0.01, 0.1)  // fundemental
  // bandwidth for each filter is created individually as a random spline function
  bw1:k = rspline:k(0.00001, 10, 0.2, 1)
  bw2:k = rspline:k(0.00001, 10, 0.2, 1)
  bw3:k = rspline:k(0.00001, 10, 0.2, 1)
  bw4:k = rspline:k(0.00001, 10, 0.2, 1)
  bw5:k = rspline:k(0.00001, 10, 0.2, 1)
  bw6:k = rspline:k(0.00001, 10, 0.2, 1)
  bw7:k = rspline:k(0.00001, 10, 0.2, 1)
  bw8:k = rspline:k(0.00001, 10, 0.2, 1)
  bw9:k = rspline:k(0.00001, 10, 0.2, 1)
  bw10:k = rspline:k(0.00001, 10, 0.2, 1)
  bw11:k = rspline:k(0.00001, 10, 0.2, 1)
  bw12:k = rspline:k(0.00001, 10, 0.2, 1)
  bw13:k = rspline:k(0.00001, 10, 0.2, 1)
  bw14:k = rspline:k(0.00001, 10, 0.2, 1)
  bw15:k = rspline:k(0.00001, 10, 0.2, 1)
  bw16:k = rspline:k(0.00001, 10, 0.2, 1)
  bw17:k = rspline:k(0.00001, 10, 0.2, 1)
  bw18:k = rspline:k(0.00001, 10, 0.2, 1)
  bw19:k = rspline:k(0.00001, 10, 0.2, 1)
  bw20:k = rspline:k(0.00001, 10, 0.2, 1)
  bw21:k = rspline:k(0.00001, 10, 0.2, 1)
  bw22:k = rspline:k(0.00001, 10, 0.2, 1)

  imode:i = 0                                         // amplitude balancing method used by the reson filters
  a1:a = reson(Input, kcf * 1, bw1, imode)
  a2:a = reson(Input, kcf * 1.0019054878049, bw2, imode)
  a3:a = reson(Input, kcf * 1.7936737804878, bw3, imode)
  a4:a = reson(Input, kcf * 1.8009908536585, bw4, imode)
  a5:a = reson(Input, kcf * 2.5201981707317, bw5, imode)
  a6:a = reson(Input, kcf * 2.5224085365854, bw6, imode)
  a7:a = reson(Input, kcf * 2.9907012195122, bw7, imode)
  a8:a = reson(Input, kcf * 2.9940548780488, bw8, imode)
  a9:a = reson(Input, kcf * 3.7855182926829, bw9, imode)
  a10:a = reson(Input, kcf * 3.8061737804878, bw10, imode)
  a11:a = reson(Input, kcf * 4.5689024390244, bw11, imode)
  a12:a = reson(Input, kcf * 4.5754573170732, bw12, imode)
  a13:a = reson(Input, kcf * 5.0296493902439, bw13, imode)
  a14:a = reson(Input, kcf * 5.0455030487805, bw14, imode)
  a15:a = reson(Input, kcf * 6.0759908536585, bw15, imode)
  a16:a = reson(Input, kcf * 5.9094512195122, bw16, imode)
  a17:a = reson(Input, kcf * 6.4124237804878, bw17, imode)
  a18:a = reson(Input, kcf * 6.4430640243902, bw18, imode)
  a19:a = reson(Input, kcf * 7.0826219512195, bw19, imode)
  a20:a = reson(Input, kcf * 7.0923780487805, bw20, imode)
  a21:a = reson(Input, kcf * 7.3188262195122, bw21, imode)
  a22:a = reson(Input, kcf * 7.5551829268293, bw22, imode)

  // amplitude control for each filter output
  Amp1:k = rspline:k(0, 1, 0.3, 1)
  Amp2:k = rspline:k(0, 1, 0.3, 1)
  Amp3:k = rspline:k(0, 1, 0.3, 1)
  Amp4:k = rspline:k(0, 1, 0.3, 1)
  Amp5:k = rspline:k(0, 1, 0.3, 1)
  Amp6:k = rspline:k(0, 1, 0.3, 1)
  Amp7:k = rspline:k(0, 1, 0.3, 1)
  Amp8:k = rspline:k(0, 1, 0.3, 1)
  Amp9:k = rspline:k(0, 1, 0.3, 1)
  Amp10:k = rspline:k(0, 1, 0.3, 1)
  Amp11:k = rspline:k(0, 1, 0.3, 1)
  Amp12:k = rspline:k(0, 1, 0.3, 1)
  Amp13:k = rspline:k(0, 1, 0.3, 1)
  Amp14:k = rspline:k(0, 1, 0.3, 1)
  Amp15:k = rspline:k(0, 1, 0.3, 1)
  Amp16:k = rspline:k(0, 1, 0.3, 1)
  Amp17:k = rspline:k(0, 1, 0.3, 1)
  Amp18:k = rspline:k(0, 1, 0.3, 1)
  Amp19:k = rspline:k(0, 1, 0.3, 1)
  Amp20:k = rspline:k(0, 1, 0.3, 1)
  Amp21:k = rspline:k(0, 1, 0.3, 1)
  Amp22:k = rspline:k(0, 1, 0.3, 1)

  // left and right channel mixes are created using alternate filter outputs.
  // This shall create a stereo effect.
  MixL:a = sum:a(a1 * Amp1, a3 * Amp3, a5 * Amp5, a7 * Amp7, a9 * Amp9, a11 * Amp11, a13 * Amp13, a15 * Amp15, a17 * Amp17, a19 * Amp19, a21 * Amp21)
  MixR:a = sum:a(a2 * Amp2, a4 * Amp4, a6 * Amp6, a8 * Amp8, a10 * Amp10, a12 * Amp12, a14 * Amp14, a16 * Amp16, a18 * Amp18, a20 * Amp20, a22 * Amp22)

  Env:k = linseg:k(0, p3 * 0.5, 1, p3 * 0.5, 0, 1, 0) // global amplitude envelope
  outs ((MixL * Env * 0.00002)) * 10, ((MixR * Env * 0.00002)) * 10 // audio sent to outputs
endin
</CsInstruments>
<CsScore>
i 1 0 40  // instrument 1 (note generator) plays for 1 hour
e
</CsScore>
</CsoundSynthesizer>
