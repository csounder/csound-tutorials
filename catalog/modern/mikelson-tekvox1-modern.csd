<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-tekvox1-modern.csd: Resonance That Sings Something Else
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // SINE WAVE
Tab10@global:i = ftgen(10, 0, 1024, 7, 0, 1024, 1)  // PAN RL
Tab11@global:i = ftgen(11, 0, 1024, 7, 1, 1024, 0)  // PAN LR
Tab20@global:i = ftgen(20, 0, 1024, -7, .5, 500, .5, 24, 1, 500, 1)

// sample with noise filter resonance
instr 1

  dur:i = p3                                 // duration
  amp:i = p4                                 // amplitude
  rate:i = p5                                // read rate
  sndin:i = p6                               // sound input file
  pantab:i = p7                              // pan table
  rez:k = p8                                 // resonance
  band:i = 0                                 // just leave it zero...
  fqcadj:i = 0.149659863 * sr                // adjustment for filter frequency

  fco1:k = expseg:k(800, dur / 5, 5000, dur / 5, 1000, dur / 5, 2000, dur / 5, 700, dur / 5, 3000) // freq cut-off
  klfo:k = oscil:k(1, 20, 20)
  fco:k = fco1 * klfo

  in1:a = diskin:a("hamlet.aif", rate)       // read sound file

  in2:a = in1

  axn:a = in1 + in2                          // mix the two together

  // resonant lowpass filter (4 pole)
  kc:k = fqcadj / fco                        // filter constant
  rez2:k = rez / (1 + exp(fco / 11000))      // adjust for high frequencies
  ka1:k = kc / rez2 - (1 + rez2 * band)      // adjust for band pass character
  asq:k = kc * kc                            // C^2
  kb:k = 1 + ka1 + asq                       // find b

  ayn:a = nlfilt(axn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1) // use the non-linear filter linearly
  yn2:a = nlfilt(ayn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1) // 4-pole

  // resonant lowpass filter (4 pole)
  kcl:k = fqcadj / fco
  rez2l:k = 2.0 / (1 + exp(fco / 11000))     // same as above but low resonance this time.
  a1l:k = kcl / rez2l - (1 + rez2l * band)
  asql:k = kcl * kcl
  kbl:k = 1 + a1l + asql

  ynl:a = nlfilt(axn / kbl, (a1l + 2 * asql) / kbl, -asql / kbl, 0, 0, 1)
  yn2l:a = nlfilt(ynl / kbl, (a1l + 2 * asql) / kbl, -asql / kbl, 0, 0, 1)

  res1:a = yn2 - yn2l                        // isolate the resonance
  krms:k = rms(res1, 100)                    // compute the average resonance level

  rand1:a = rand:a(krms)                     // noise source
  res2:a = butterbp(rand1, fco, fco / 4)     // band filter it based on filter cut-off
  res3:a = butterbp(rand1, fco * 2, fco / 4) // get another band
  aout:a = yn2l + (res2 + res3)              // add back on to the low-pass signal

  kpan:k = oscil:k(1, 1 / dur, pantab)       // panning
  panl:k = sqrt(kpan) * amp
  panr:k = sqrt(1 - kpan) * amp
  outs aout * panl, aout * panr              // give it to me.

endin

// sample with FM filter resonance
instr 2

  dur:i = p3                                 // duration
  amp:i = p4                                 // amplitude
  rate:i = p5                                // read rate
  sndin:i = p6                               // sound input file number
  pantab:i = p7                              // panning table
  rez:k = p8                                 // resonance
  band:i = 0                                 // controls band-pass character of the filter but
  fqcadj:i = 0.149659863 * sr                // values other than zero make the filter unstable

  fco1:k = expseg:k(5000, dur / 5, 1000, dur / 5, 2000, dur / 5, 700, dur / 5, 3000, dur / 5, 800) // filter sweep
  klfo:k = oscil:k(1, 20, 20)
  fco:k = fco1 * klfo

  in1:a = diskin:a("hamlet.aif", rate)       // read in the sound file (must be stereo)

  in2:a = in1

  axn:a = in1 + in2                          // just mix together

  // resonant lowpass filter (4 pole)
  kc:k = fqcadj / fco                        // find the mysterious constant "c"
  rez2:k = rez / (1 + exp(fco / 11000))      // reduce res at high frequencies
  ka1:k = kc / rez2 - (1 + rez2 * band)      // compute A1
  asq:k = kc * kc                            // C^2
  kb:k = 1 + ka1 + asq                       // find b

  ayn:a = nlfilt(axn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1) // use nlfilt for filter sweep.
  yn2:a = nlfilt(ayn / kb, (ka1 + 2 * asq) / kb, -asq / kb, 0, 0, 1) // do it again for four pole.

  // resonant lowpass filter (4 pole)      ; same as above but low-pass without resonance.
  kcl:k = fqcadj / fco
  rez2l:k = 2.0 / (1 + exp(fco / 11000))
  a1l:k = kcl / rez2l - (1 + rez2l * band)
  asql:k = kcl * kcl
  kbl:k = 1 + a1l + asql

  ynl:a = nlfilt(axn / kbl, (a1l + 2 * asql) / kbl, -asql / kbl, 0, 0, 1)
  yn2l:a = nlfilt(ynl / kbl, (a1l + 2 * asql) / kbl, -asql / kbl, 0, 0, 1)

  res1:a = yn2 - yn2l                        // extract resonance
  krms:k = rms(res1, 100)                    // how big is the resonance
  // Amp   Fqc       Car  Mod      MAmp  Wave
  res2:a = foscil(krms, fco, 1, 0.75, 3, 1)  // generate an FM signal based on resonance
  aout:a = yn2l + res2 / 4                   // add it on to the low-pass version

  kpan:k = oscil:k(1, 1 / dur, pantab)       // handle equal power panning
  panl:k = sqrt(kpan) * amp
  panr:k = sqrt(1 - kpan) * amp
  outs aout * panl, aout * panr              // output

endin
</CsInstruments>
<CsScore>
//  Sta  Dur   Amp Pitch SoundIn Pan Rez
i 1 0.0  8.873 1.8 0.98  55      11  8
i 2 0.17 8.525 1.8 1.02  55      10  8
</CsScore>
</CsoundSynthesizer>
