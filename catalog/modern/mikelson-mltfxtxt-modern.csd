<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-mltfxtxt-modern.csd: Multi-Effects System
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 2
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab2@global:i = ftgen(2, 0, 8192, 7, -1, 4096, 1, 4096, -1)
Tab3@global:i = ftgen(3, 0, 8192, 7, 1, 4096, 1, 0, -1, 4096, -1)
Tab4@global:i = ftgen(4, 0, 8192, 7, 0, 4096, 1, 4096, 0)

// mikelson's multi-fx system
// this orchestra is designed as a multi effects unit and mixer.
// it can be used as a guitar simulator using the pluck algorithm or to
// process existing digital audio files.
// 3401. simple sine wave
// 3402. pluck
// 3404. noise
// 3409. enhancer
// 3410. noise gate
// 3411. compressor/limiter/expander
// 3412. de-esser
// 3413. tube amp distortion
// 3414. feedback generator
// 3415. low pass resonant filter
// 3416. wah-wah
// 3417. talk-box
// 3418. 3 band equalizer
// 3419. resonator
// 3420. vibrato
// 3421. tremelo
// 3422. pitch shifter
// 3423. panner
// 3424. ring modulator
// 3426. distortion feedback
// 3430. flanger
// 3435. chorus
// 3437. phasor

// 3440. stereo delay
// 3445. reverb
// 3450. submix
// 3499. mix
zakinit 30, 30
// Sound Sources
// Simple Sine Wave Generator
instr 3401
  iamp:i = p4
  fqc:i = p5
  zout:i = p6
  kamp:k = linseg:k(0, 0.002, p4, p3 - 0.004, p4, 0.002, 0) // Declick
  sin1:a = oscil:a(kamp, fqc, 1)          // Sine oscillator
  zawm sin1, zout                         // Mix to zak channel
endin

// Pluck Physical Model
instr 3402
  iamp:i = p4                             // Amplitude
  fqc:i = cpspch(p5)                      // Convert to frequency
  tab1:i = p6                             // Initial table
  meth:i = p7                             // Decay method
  ioutch:i = p8                           // Output channel
  kamp:k = linseg:k(0, 0.002, iamp, p3 - 0.004, iamp, 0.002, 0) // Declick
  plk:a = pluck(kamp, fqc, fqc, tab1, meth) // Pluck waveguide model
  zawm plk, ioutch                        // Write to output
  gfqc@global:i = fqc
endin

// Noise
instr 3404
  iamp:i = p4
  zout:i = p5
  kamp:k = linseg:k(0, 0.002, p4, p3 - 0.004, p4, 0.002, 0)
  rnd1:a = rand:a(kamp)                   // Random generator
  filt:a = tone(rnd1, 1000)               // Low pass filter
  zawm filt, zout                         // Mix to zak channel
endin

// Effects Section
// Enhancer
instr 3409
  logain:i = p4                           // Low Gain
  midgain:i = p5                          // Midrange Gain
  higain:i = p6                           // High Gain
  lofco:i = p7                            // Low frequency cut-off
  hifco:i = p8                            // High frequency cut-off
  loshft:i = p9 / 1000                    // Low phase shift
  midshft:i = p10 / 1000                  // Mid phase shift
  hishft:i = p11 / 1000                   // High phase shift
  zin:i = p12                             // Input channel
  zout:i = p13                            // Output channel
  sig:a = zar(zin)                        // Read from input channel
  losig:a = butterlp(sig, lofco + lofco / 4) // Low pass filter overlap a bit
  tmpsig:a = butterhp(sig, lofco - lofco / 4) // High pass at low frequency cut-off
  midsig:a = butterlp(tmpsig, hifco + hifco / 4) // then low pass at high frequency cut-off
  hisig:a = butterhp(sig, hifco - hifco / 4) // Hi pass filter
  lodel:a delayr loshft                   // Low frequency delay
  delayw losig
  middel:a delayr midshft                 // Midrange delay
  delayw midsig
  hidel:a delayr hishft                   // High frequency delay
  delayw hisig
  aout:a = logain * lodel + midgain * middel + higain * hidel // Apply gain and reconstruct signal
  zaw aout, zout                          // Write to output channel
endin

// Noise Gate
instr 3410

  fqc:i = 1 / p4                          // RMS calculation frequency
  deltm:i = p5                            // Delay time to open gate just before signal start
  itab:i = p6                             // Noise gate table
  postgain:i = p7                         // Post gain
  iinch:i = p8                            // Input channel
  ioutch:i = p9                           // Output channel

  env:k = linseg:k(0, 0.02, 1, p3 - 0.04, 1, 0.02, 0) // Declick envelope

  sig:a = zar(iinch)                      // Read from input channel

  del1:a delayr deltm                     // Delay the signal
  delayw sig

  amp:k = rms(del1, fqc)                  // Calculate RMS on the delayed signal
  ampn:k = amp / 30000                    // Normalize to 0-1
  kcomp:k = tablei:k(ampn, itab, 1, 0)    // Reference the noise gate table
  acomp:a = kcomp * sig * postgain        // Apply noise gate to original signal
  zaw acomp * env, ioutch                 // Declick and write to the output channel
endin

// Compressor/Limiter
instr 3411
  fqc:i = 1 / p4                          // RMS calculation frequency
  deltm:i = p5                            // Delay time to apply compression to initial dynamics
  itab:i = p6                             // Compressor/limiter table
  postgain:i = p7                         // Post gain
  iinch:i = p8                            // Input Channel
  ioutch:i = p9                           // Output Channel
  env:k = linseg:k(0, 0.02, 1, p3 - 0.04, 1, 0.02, 0) // Amp envelope to declick.
  sig:a = zar(iinch)                      // Read input channel
  amp:k = rms(sig, fqc)                   // Find rms level
  ampn:k = amp / 30000                    // Normalize rms level 0-1.
  kcomp:k = tablei:k(ampn, itab, 1, 0)    // Look up compression value in table
  del1:a delayr deltm                     // Delay for the input delay time, 1/ifqc/2 is typical
  delayw sig                              // Write to delay line
  acomp:a = kcomp * del1 * postgain       // Compress the delayed signal and post gain,
  zaw acomp * env, ioutch                 // declick and write to output channel
endin

// De-Esser
instr 3412
  fqc:i = 1 / p4                          // RMS calculation frequency
  deltm:i = p5                            // Delay time is usually 1/fqc/2
  itab:i = p6                             // De-Ess table
  fco:i = p7                              // Cut off frequency
  postgain:i = p8                         // Post gain
  iinch:i = p9                            // Input channel
  ioutch:i = p10                          // Output channel
  env:k = linseg:k(0, 0.02, 1, p3 - 0.04, 1, 0.02, 0) // Declick envelope
  sig:a = zar(iinch)                      // Read input channel
  filt:a = butterhp(sig, fco)             // High pass filter the signal
  amp:k = rms(filt, fqc)                  // Calculate rms on the high pass signal
  ampn:k = amp / 30000                    // Normalize rms 0-1
  kcomp:k = tablei:k(ampn, itab, 1, 0)    // Look up de-esser value in table
  del1:a delayr deltm                     // Delay signal for delay time
  delayw sig
  acomp:a = kcomp * del1 * postgain       // Apply de-ess and post gain
  zaw acomp * env, ioutch                 // Declick and write to output channel
endin

// Distortion
instr 3413
  gaini:i = p4                            // Pre gain
  gainf:i = p5                            // Post gain
  duty:i = p6                             // Duty cycle offset
  slope:i = p7                            // Slope offset
  zin:i = p8                              // Input channel
  zout:i = p9                             // Output channel
  sign:a init 0                           // Delayed signal
  amp:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0) // Declick
  sig:a = zar(zin)                        // Read input channel
  old:a = sign                            // Save the last signal
  sign = gaini * sig / 60000              // Normalize the signal
  aclip:a = tablei:a(sign, 5, 1, 0.5)     // Read the waveshaping table
  aclip = gainf * aclip * 15000           // Re-amplify the signal
  temp:a delayr 0.1                       // Amplitude and slope based delay
  aout:a = deltapi((2 - duty * sign) / 1500 + slope * (sign - old) / 300)
  delayw aclip
  zaw aout, zout                          // Write to output channel
endin

// Distortion Feedback Generator
instr 3414
  gaini:i = p4                            // Pre Gain
  gainf:i = p5                            // Post Gain
  duty:i = p6                             // Duty cycle shift
  tabd:i = p7                             // Distortion table
  resfqc:i = p8                           // Resonance frequency
  deltim:i = p9                           // Feedback delay time
  feedbk:i = p10                          // Feedback gain
  tabc:i = p11                            // Limiter table
  zin:i = p12                             // Input channel
  zout:i = p13                            // Output channel
  sign:a init 0                           // Initialize last value
  dclick:k = linseg:k(0, 0.1, 1, p3 - 0.3, 1, 0.2, 0) // Ramp feedback in and out
  amp:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0) // Declick
  sig:a = zar(zin)                        // Read input channel
  fdbk:a = sig / 100                      // Reduce original signal
  del1:a delayr deltim                    // Feed back delay
  filt:a = butterbp(del1, resfqc, resfqc / 4) // Filter the delayed signal
  amprms:k = rms(filt)                    // Find rms level
  ampn:k = amprms / 30000                 // Normalize rms level 0-1.
  comp:k = tablei:k(ampn, tabc, 1, 0)     // Look up compression value in table
  delayw fdbk + comp * feedbk * filt      // Add limited feedback
  old:a = sign                            // Save the old value
  sign = (filt * dclick) / 60000          // Normalize
  aclip:a = tablei:a(sign, tabd, 1, 0.5)  // Waveshape with distortion table
  aclip = gainf * aclip * 15000           // Rescale
  temp:a delayr 0.1                       // Amplitude based delays
  aout:a = deltapi((2 - duty * sign) / 1500 + duty * (sign - old) / 300)
  delayw aclip
  zaw aout, zout                          // Write to the output channels
endin

// Low Pass Resonant Filter
instr 3415
  dur:i = p3
  tab1:i = p4                             // Cut-Off Frequency
  tab2:i = p5                             // Resonance
  lpmix:i = p6                            // Low-Pass signal multiplier
  rzmix:i = p7                            // Resonance signal multiplier
  zin:i = p8                              // Input channel
  zout:i = p9                             // Output channel
  fco:k = oscil:k(1, 1 / dur, tab1)       // Cut-off Frequency envelope from table
  fcort:k = sqrt(fco)                     // Needed for the filter
  rezo:k = oscil:k(1, 1 / dur, tab2)      // Resonance envelope from table
  rez:k = rezo * fco / 500                // Add more resonance at high Fco
  amp:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0) // Declick
  axn:a = zar(zin)                        // Read input channel
  ka1:k = 1000 / rez / fco - 1            // Compute filter coeff. a1
  ka2:k = 100000 / fco / fco              // Compute filter coeff. a2
  kb:k = 1 + ka1 + ka2                    // Compute filter coeff. b
  ay1:a = nlfilt(axn / kb, (ka1 + 2 * ka2) / kb, -ka2 / kb, 0, 0, 1) // Use the non-linear filter
  ay:a = nlfilt(ay1 / kb, (ka1 + 2 * ka2) / kb, -ka2 / kb, 0, 0, 1) // as an ordinary filter.
  a1lp:k = 1000 / fco - 1                 // Resonance of 1 is a low pass filter
  a2lp:k = 100000 / fco / fco
  blp:k = 1 + a1lp + a2lp
  y1lp:a = nlfilt(axn / blp, (a1lp + 2 * a2lp) / blp, -a2lp / blp, 0, 0, 1) // Low-pass filter
  ylp:a = nlfilt(y1lp / blp, (a1lp + 2 * a2lp) / blp, -a2lp / blp, 0, 0, 1)
  yrez:a = ay - ylp                       // Extract the resonance part.
  yrz:a = yrez / fco                      // Use lower amplitudes at higher Fco
  ay2:a = ylp * 6 * lpmix + yrz * 300 * rzmix // Scale the low pass and resonance separately
  zaw ay2, zout                           // Write to the output channel
endin

// Wah-Wah
instr 3416
  rate:i = p4                             // Auto Wah Rate
  depth:i = p5                            // Low Pass Depth
  low:i = p6                              // Minimum Frequency
  fmix:i = p7 / 1000                      // Formant Mix
  tab1:i = p8                             // Wave form table
  zin:i = p9                              // Input Channel
  zout:i = p10                            // Output Channel
  osc1:k = oscil:k(0.5, rate, tab1, 0.25) // Oscilator
  osc2:k = osc1 + 0.5                     // Rescale for 0-1
  osc3:k = osc2                           // Formant Depth 0-1
  lopass:k = depth * osc2 + low           // Low pass filter range
  form1:k = 430 * osc2 + 300              // Formant 1 range
  amp1:k = ampdb(-2 * osc3 + 59) * fmix   // Formant 1 level
  form2:k = 220 * osc2 + 870              // Formant 2 range
  amp2:k = ampdb(-14 * osc3 + 55) * fmix  // Formant 2 level
  form3:k = 200 * osc2 + 2240             // Formant 3 range
  amp3:k = ampdb(-15 * osc3 + 32) * fmix  // Formant 3 level
  sig:a = zar(zin)                        // Read input channel
  filt:a = butterlp(sig, lopass)          // Low pass filter
  res1:a = reson(filt, form1, form1 / 8)  // Compute some formants
  res2:a = reson(filt, form2, form1 / 8)  // to add character to the
  res3:a = reson(filt, form3, form1 / 8)  // sound
  resbal1:a = balance(res1, filt)         // Adjust formant levels
  resbal2:a = balance(res2, filt)
  resbal3:a = balance(res3, filt)
  zaw filt + amp1 * resbal1 + amp2 * resbal2 + amp3 * resbal3, zout
endin

// Talk-Box
instr 3417
  dur:i = p3                              // Duration
  xtab:i = p4                             // Index table
  frmtab:i = p5                           // Formant table
  amptab:i = p6                           // Formant amplitude table
  zin:i = p7                              // Input channel
  zout:i = p8                             // Output channel
  ptime:i = dur / 128                     // Time to slide half way to next formant set
  declick:k = linseg:k(1, p3 - 0.002, 1, 0.002, 0) // Declick
  formi:k = oscil:k(1, 1 / dur, xtab)     // Read the formant index table
  kform1:k = table:k(3 * formi, frmtab)   // Read the first formant frequency
  db1:k = table:k(3 * formi, frmtab)      // Read the first formant dB's
  amp1:k = dbamp(60 + db1) / 200          // Convert from decibels to amplitude
  kform2:k = table:k(3 * formi + 1, frmtab) // Read the second formant frequency
  db2:k = table:k(3 * formi + 1, frmtab)  // Read the second formant dB's
  amp2:k = dbamp(60 + db2) / 200          // Convert dB to amp
  kform3:k = table:k(3 * formi + 2, frmtab) // Read the third formant frequency
  db3:k = table:k(3 * formi + 2, frmtab)  // Read the third formnat dB's
  amp3:k = dbamp(60 + db3) / 200          // Convert dB to amp
  frm1p:k = port(kform1, ptime, 300)      // Portamento to the next formant
  amp1p:k = port(amp1, ptime, 0.15)       // Portamento to the next amplitude
  frm2p:k = port(kform2, ptime, 2000)     // Repeat for second
  amp2p:k = port(amp2, ptime, 0.15)
  frm3p:k = port(kform3, ptime, 4000)     // and again for the third
  amp3p:k = port(amp3, ptime, 0.15)
  sig:a = zar(zin)                        // Output channel
  aform1:a = reson(sig, frm1p, frm1p / 8) // Compute the three resonances
  aform2:a = reson(sig, frm2p, frm2p / 8)
  aform3:a = reson(sig, frm3p, frm3p / 8)
  bal1:a = balance(aform1, sig)           // Adjust the levels
  bal2:a = balance(aform2, sig)
  bal3:a = balance(aform3, sig)
  aout:a = bal1 * amp1p + bal2 * amp2p + bal3 * amp3p // Scale and sum
  zaw aout * declick, zout                // Write to the output channel
endin

// 3 Band Equalizer
instr 3418
  logain:i = p4                           // Low Gain
  midgain:i = p5 * 1.2                    // Midrange Gain
  higain:i = p6                           // High Gain
  lofco:i = p7                            // Low frequency cut-off
  hifco:i = p8                            // High frequency cut-off
  zin:i = p9                              // Input channel
  zout:i = p10                            // Output channel
  sig:a = zar(zin)                        // Read from input channel
  losig:a = butterlp(sig, lofco)          // Low pass filter
  tmpsig:a = butterhp(sig, lofco - lofco / 4) // High pass at low frequency cut-off
  midsig:a = butterlp(tmpsig, hifco + hifco / 4) // then low pass at high frequency cut-off
  hisig:a = butterhp(sig, hifco)          // Hi pass filter
  aout:a = logain * losig + midgain * midsig + higain * hisig // Apply gain and reconstruct signal
  zaw aout, zout                          // Write to output channel
endin

// Resonator
instr 3419
  tabres:i = p4                           // Resonance table
  tabdb:i = p5                            // Amplitude table
  zin:i = p6                              // Input channel
  zout:i = p7                             // Output channel
  ires1:i = table:i(1, tabres)            // Read the four resonance frequencies
  ires2:i = table:i(2, tabres)            // from the table.
  ires3:i = table:i(3, tabres)
  ires4:i = table:i(4, tabres)
  db1:i = table:i(1, tabdb)               // Read the amplitudes from the table
  db2:i = table:i(2, tabdb)
  db3:i = table:i(3, tabdb)
  db4:i = table:i(4, tabdb)
  amp1:i = dbamp(db1) / 300               // Convert dB to amplitude
  amp2:i = dbamp(db2) / 300
  amp3:i = dbamp(db3) / 300
  amp4:i = dbamp(db4) / 300
  sig:a = zar(zin)                        // Read from input channel
  ares1:a = reson(sig, ires1, ires1 / 8)  // Filter the resonances
  ares2:a = reson(sig, ires2, ires2 / 8)
  ares3:a = reson(sig, ires3, ires3 / 8)
  ares4:a = reson(sig, ires4, ires4 / 8)
  bal1:a = balance(ares1, sig)            // Balance the resonances
  bal2:a = balance(ares2, sig)            // Scale each and output
  bal3:a = balance(ares3, sig)
  bal4:a = balance(ares4, sig)
  zaw amp1 * bal1 + amp2 * bal2 + amp3 * bal3 + amp4 * bal4, zout
endin

// Vibrato
instr 3420
  amp:i = p4 / 1000                       // Vibrato amplitude
  fqc:i = p5                              // Vibrato frequency
  tab1:i = p6                             // Wave shape
  phase:i = p7                            // Phase shift
  idelay:i = p8                           // Delay time before vibrato begins
  rmptim:i = p9                           // Ramp time for vibrato
  zin:i = p10                             // Input channel
  zout:i = p11                            // Output channel
  sig:a = zar(zin)                        // Read input channel
  ramp:k = linseg:k(0, idelay, 0, rmptim, 1, p3 - idelay - rmptim, 1) // Delay and ramp vibrato
  osc:k = oscil:k(ramp * amp, fqc, tab1)  // Low frequency oscillator
  tmp:a delayr 3 * amp                    // Delay the signal
  aout:a = deltapi(osc + 1.5 * amp)       // Variable delay tap
  delayw sig
  zaw aout, zout                          // Write to the output channel
endin

// Tremelo
instr 3421
  amp:i = p4
  fqc:i = p5
  tab1:i = p6
  phase:i = p7
  zin:i = p8
  zout:i = p9
  sig:a = zar(zin)
  osc:k = oscil:k(amp, fqc, tab1, phase)
  aout:a = sig * (osc + 1) / 2
  zaw aout, zout
endin

// Pitch Shifter
instr 3422
  // ipshift  =         p4
  pshift:i = (p4 <= 1 ? p4 - 1 : p4 / 2)
  tab1:i = p5
  zin:i = p6
  zout:i = p7
  sig:a = zar(zin)
  osc:k = oscil:k(1 / gfqc, gfqc * pshift, tab1)
  tmp:a delayr 0.1
  aout:a = deltapi(osc + 1 / gfqc)
  delayw sig
  zaw aout, zout
endin

// Panner
instr 3423
  amp:i = p4
  fqc:i = p5
  tab1:i = p6
  phase:i = p7
  zin:i = p8
  zoutl:i = p9
  zoutr:i = p10
  sig:a = zar(zin)
  osc:k = oscil:k(amp, fqc, tab1, phase)
  panl:k = (osc + 1) / 2
  panr:k = 1 - panl
  outl:a = sig * panl
  outr:a = sig * panr
  zaw outl, zoutl
  zaw outr, zoutr
endin

// Ring Modulator
instr 3424
  zin1:i = p4
  zin2:i = p5
  zout:i = p6
  sig1:a = zar(zin1)
  sig2:a = zar(zin2)
  rmod:a = sig1 * sig2
  aout:a = balance(rmod, (sig1 + sig2) / 2)
  zaw aout, zout
endin

// Flanger
instr 3430
  rate:i = p4
  depth:i = p5 / 1000
  wave:i = p6
  fdbk:i = p7
  mix:i = p8
  deloff:i = p9 / 1000
  phase:i = p10
  zin:i = p11
  zout:i = p12
  del1:a init 0
  amp:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0)
  sig:a = zar(zin)
  sig1:a = sig + fdbk * del1
  osc1:a = oscil:a(depth, rate, wave, phase)
  osc2:a = osc1 + deloff
  temp:a delayr depth + deloff
  del1 = deltapi(osc2)
  delayw sig1
  aout:a = (mix * del1 + sig) / 2
  zaw aout, zout
endin

// Chorus
instr 3435
  rate:i = p4
  depth:i = p5 / 1000
  wave:i = p6
  mix:i = p7
  deloff:i = p8 / 1000
  phase:i = p9
  zin:i = p10
  zout:i = p11
  amp:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0)
  sig:a = zar(zin)
  osc1:a = oscil:a(depth, rate, wave, phase)
  osc2:a = osc1 + deloff
  temp:a delayr depth + deloff
  del1:a = deltapi(osc2)
  delayw sig
  aout:a = (del1 * mix + sig) / 2 * amp
  zaw aout, zout
endin

// Phasor
instr 3437
  rate:i = p4
  depth:i = p5 / 1000
  wave:i = p6
  fdbk:i = p7
  mix:i = p8
  deloff:i = p9 / 1000
  phase:i = p10
  zin:i = p11
  zout:i = p12
  aout:a init 0
  amp:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0)
  sig:a = zar(zin)
  sig1:a = sig + fdbk * aout
  osc1:k = oscil:k(depth, rate, wave, phase)
  osc2:k = osc1 + deloff
  temp:a delayr depth + deloff
  del1:a = deltapi(osc2)
  delayw sig1
  aout = del1 - fdbk * sig
  zaw aout / 2, zout
endin

// Delay
instr 3440
  tim1:i = p4
  fdbk1:i = p5
  xfdbk1:i = p6
  tim2:i = p7
  fdbk2:i = p8
  xfdbk2:i = p9
  zinl:i = p10
  zinr:i = p11
  zoutl:i = p12
  zoutr:i = p13
  outl:a init 0
  outr:a init 0
  sigl:a = zar(zinl)
  sigr:a = zar(zinr)
  outl delayr tim1
  delayw sigl + fdbk1 * outl + xfdbk1 * outr // Sum delayed signal with
  // with original and add
  outr delayr tim2                        // cross-feedback signal.
  delayw sigr + fdbk2 * outr + xfdbk2 * outl
  zaw outl, zoutl
  zaw outr, zoutr
endin

// Reverb
instr 3445
  rvtime:i = p4
  rvfqc:i = p5
  zin:i = p6
  zout:i = p7
  sig:a = zar(zin)
  aout:a = nreverb(sig, rvtime, rvfqc)
  zaw aout / 5, zout
endin

// Submix
instr 3450
  zin1:i = p4
  gain1:i = p5
  zin2:i = p6
  gain2:i = p7
  zout:i = p8
  sig1:a = zar(zin1)
  sig2:a = zar(zin2)
  zaw gain1 * sig1 + gain2 * sig2, zout
endin

// Mixer
// Sta Dur  Ch1  Gain  Pan  Ch2  Gain  Pan  Ch3  Gain  Pan  Ch4  Gain  Pan
instr 3499                                // Mixer
  sig1:a = zar(p4)
  gl1:i = p5 * p6
  gr1:i = p5 * (1 - p6)
  sig2:a = zar(p7)
  gl2:i = p8 * p9
  gr2:i = p8 * (1 - p9)
  sig3:a = zar(p10)
  gl3:i = p11 * p12
  gr3:i = p11 * (1 - p12)
  sig4:a = zar(p13)
  gl4:i = p14 * p15
  gr4:i = p14 * (1 - p15)
  sigl:a = sig1 * gl1 + sig2 * gl2 + sig3 * gl3 + sig4 * gl4
  sigr:a = sig1 * gr1 + sig2 * gr2 + sig3 * gr3 + sig4 * gr4
  outs sigl / 32768, sigr / 32768
  zacl 0, 30
endin
</CsInstruments>
<CsScore>
// A MULTI-EFFECTS SYSTEM
// 3401. SIMPLE SINE WAVE
// 3402. PLUCK
// 3404. NOISE
// 3409. ENHANCER
// 3410. NOISE GATE
// 3411. COMPRESSOR/LIMITER/EXPANDER
// 3412. DE-ESSER
// 3413. TUBE AMP DISTORTION
// 3414. FEEDBACK GENERATOR
// 3415. LOW PASS RESONANT FILTER
// 3416. WAH-WAH
// 3417. TALK-BOX
// 3418. 3 BAND EQUALIZER
// 3419. RESONATOR
// 3420. VIBRATO
// 3421. TREMELO
// 3422. PITCH SHIFTER
// 3423. PANNER
// 3424. RING MODULATOR
// 3426. DISTORTION FEEDBACK
// 3430. FLANGER
// 3435. CHORUS
// 3437. PHASOR
// 3440. STEREO DELAY
// 3445. REVERB
// 3450. SUBMIX
// 3499. MIX
// WAVEFORMS
// SINE WAVE
// TRIANGLE WAVE
// SQUARE WAVE
// TRIANGLE WAVE
// TUBE DISTORTION
f 5 0 8192 7 -.8 934 -.79 934 -.77 934 -.64 1034 -.48 520 .47 2300 .48 1536 .48
// PLAIN PLUCK
//     Sta Dur Amp   Fqc  Func Meth OutCh
i 3402 2.0 1.6 16000 7.00 0    1    1
i 3402 2.2 1.4 12000 7.05 .    .    .
i 3402 2.4 1.2 10400 8.00 .    .    .
i 3402 2.6 1.0 12000 8.05 .    .    .
i 3402 2.8 0.8 16000 7.00 .    .    .
i 3402 3.0 0.6 12000 7.05 .    .    .
i 3402 3.2 0.4 10400 8.00 .    .    .
i 3402 3.4 0.2 12000 8.05 .    .    .
// Mixer
//     Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 3499 0   2   1   1    1   1   1    0   3   0    1   4   0    0
// Compression
i 3402 2.0 1.6 16000 7.00 0 1 1
i 3402 2.2 1.4 12000 7.05 . . .
i 3402 2.4 1.2 10400 8.00 . . .
i 3402 2.6 1.0 12000 8.05 . . .
i 3402 2.8 0.8 16000 7.00 . . .
i 3402 3.0 0.6 12000 7.05 . . .
i 3402 3.2 0.4 10400 8.00 . . .
i 3402 3.4 0.2 12000 8.05 . . .
// Compression Curve
f 6 2 1025 7 1 128 1 128 .4 256 .2 256 .1 257 .01
// Compressor/Limiter
//     Sta Dur RMSTime DelTime Table PostGain InCh OutCh
i 3411 2   1.6 .02     .01     6     1.5      1    2
// Mixer
//     Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 3499 2   2   2   1    1   2   1    0   6   0    1   7   0    0
// Noise Gate
i 3402 4.0 .8 8000 7.00 0 1 1
i 3402 4.8 .8 8000 7.00 0 1 2
// Noise Gate Curve
f 6 4 1025 7 0 64 0 64 1 897 1
// Noise Gate
//     Sta Dur RMSTime DelTime Table PostGain InCh OutCh
i 3410 4   1.6 .02     .01     6     1        2    3
// Mixer
//     Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 3499 4   2   1   1    1   1   1    0   3   1    1   3   1    0
// De-Esser
i 3402 6.0 1.6 16000 7.00 0 1 1
i 3402 6.2 1.4 12000 7.05 . . .
i 3402 6.4 1.2 10400 8.00 . . .
i 3402 6.6 1.0 12000 8.05 . . .
i 3402 6.8 0.8 16000 7.00 . . .
i 3402 7.0 0.6 12000 7.05 . . .
i 3402 7.2 0.4 10400 8.00 . . .
i 3402 7.4 0.2 12000 8.05 . . .
// De-Esser Curve
f 6 6 1025 7 1 128 .5 128 .3 256 .2 256 .1 257 .01
// De-Esser
//     Sta Dur RMSTime DelTime Table Frequency PostGain InCh OutCh
i 3412 6   1.6 .02     .01     6     5000      1        1    2
// Mixer
//     Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 3499 6   2   2   1    1   2   1    0   6   0    1   7   0    0
s
// Plain Pluck
//     Sta Dur Amp   Fqc  Func Meth OutCh
i 3402 0.0 1.6 16000 7.00 0    1    1
i 3402 0.2 1.4 12000 7.05 .    .    .
i 3402 0.4 1.2 10400 8.00 .    .    .
i 3402 0.6 1.0 12000 8.05 .    .    .
i 3402 0.8 0.8 16000 7.00 .    .    .
i 3402 1.0 0.6 12000 7.05 .    .    .
i 3402 1.2 0.4 10400 8.00 .    .    .
i 3402 1.4 0.2 12000 8.05 .    .    .
// Mixer
//     Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 3499 0   2   1   1    1   1   1    0   3   0    1   4   0    0
// Pluck with Heavy Distortion & Wah-Wah
i 3402 2.0 1.6 16000 7.00 0 1 1
i 3402 2.2 1.4 12000 7.05 . . .
i 3402 2.4 1.2 10400 8.00 . . .
i 3402 2.6 1.0 12000 8.05 . . .
i 3402 2.8 0.8 16000 7.00 . . .
i 3402 3.0 0.6 12000 7.05 . . .
i 3402 3.2 0.4 10400 8.00 . . .
i 3402 3.4 0.2 12000 8.05 . . .
// Tube Distortion
f 5 0 8192 7 -.8 934 -.79 934 -.77 934 -.64 1034 -.48 520 .47 2300 .48 1536 .48
// Tube Amp
//     Sta Dur PreGain PostGain DutyOffset SlopeShift InCh OutCh
i 3413 2   1.6 .5      1        1          1          1    2
// Wah-Wah
//     Sta Dur Rate Depth MinFqc VocalMix Table InCh OutCh
i 3416 2   1.6 2.5  10000 250    1        1     2    3
// Mixer
//     Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 3499 2   2   3   1    1   3   1    0   3   0    1   4   0    0
// Pluck with Equalizer
i 3402 4.0 1.6 16000 7.00 0 1 1
i 3402 4.2 1.4 12000 7.05 . . .
i 3402 4.4 1.2 10400 8.00 . . .
i 3402 4.6 1.0 12000 8.05 . . .
i 3402 4.8 0.8 16000 7.00 . . .
i 3402 5.0 0.6 12000 7.05 . . .
i 3402 5.2 0.4 10400 8.00 . . .
i 3402 5.4 0.2 12000 8.05 . . .
// 3 Band Equalizer
//     Sta Dur LoGain MidGain HiGain LoFco HiFco InCh OutCh
i 3418 4   1.6 2      .5      1      500   5000  1    2
// Mixer
//     Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 3499 4   2   2   1    1   2   1    0   3   0    1   4   0    0
//Pluck with Heavy Distortion &    Resonant Low-Pass Filter
i 3402  6.0  1.6   16000      7.00 0        1        1
i 3402  6.2  1.4   12000      7.05 .        .        .
i 3402  6.4  1.2   10400      8.00 .        .        .
i 3402  6.6  1.0   12000      8.05 .        .        .
i 3402  6.8  0.8   16000      7.00 .        .        .
i 3402  7.0  0.6   12000      7.05 .        .        .
i 3402  7.2  0.4   10400      8.00 .        .        .
i 3402  7.4  0.2   12000      8.05 .        .        .
// Tube Amp
//     Sta Dur PreGain PostGain DutyOffset SlopeShift InCh OutCh
i 3413 6   1.6 .5      1        1          1          1    2
// Resonant Low-Pass Filter
// f3=Fco, f4=Rez
f 20 6 8192 -7 50 1024 300 1024 50 2048 300 4096 40
f 21 6 8192 -7 12 1024 10 1024 12 2048 10 4096 18
//     Sta Dur Table1 Table2 LPMix RzMix InCh OutCh
i 3415 6   1.6 20     21     1     1.5   2    3
// Mixer
//     Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 3499 6   2   3   1    1   3   1    0   3   0    1   4   0    0
// Pluck with Resonator
i 3402 8.0 1.6 16000 7.00 0 1 1
i 3402 8.2 1.4 12000 7.05 . . .
i 3402 8.4 1.2 10400 8.00 . . .
i 3402 8.6 1.0 16000 7.10 . . .
i 3402 8.8 0.8 16000 7.00 . . .
i 3402 9.0 0.6 12000 7.05 . . .
i 3402 9.2 0.4 10400 8.00 . . .
i 3402 9.4 0.2 16000 7.10 . . .
// Resonator
f 7 8 4 -2 100 200 400 1400  // Acoustic Guitar Body Resonances
f 8 8 4 -2 59 64 62 59  // Amplitudes in dB.
//     Sta Dur ResTab dBTab InCh OutCh
i 3419 8   2   7      8     1    2
// Mixer
//     Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 3499 8   2   2   1.5  1   2   1.5  0   1   1    1   1   1    0
// Talk-Box
i 3402 10.0 2 16000 6.10 0 1 1
i 3402 10.0 2 12000 7.07 . . .
i 3402 10.0 2 13000 8.00 . . .
i 3402 10.0 2 10400 8.05 . . .

i 3402 12.0 2 16000 6.10 0 1 1
i 3402 12.0 2 12000 7.07 . . .
i 3402 12.0 2 13000 8.00 . . .
i 3402 12.0 2 10400 8.05 . . .

i 3402 14.0 2 16000 6.10 0 1 1
i 3402 14.0 2 12000 7.07 . . .
i 3402 14.0 2 13000 8.00 . . .
i 3402 14.0 2 10400 8.05 . . .
// Tube Distortion
f 5 10 8192 7 -.8 934 -.79 934 -.77 934 -.64 1034 -.48 520 .47 2300 .48 1536 .48
// Distortion
//     Sta Dur PreGain PostGain DutyOffset SlopeShift InCh OutCh
i 3413 10  6   .5      1        1          1          1    2
// Talk-Box
// Formants 0="ee", 1="aah", 2="oo", 3="aw", 4="ae"
// Male
f 11 10 16 -2 270 2290 3010 730 1090 2440 300 870 2240 570 840 2410 660 1720 2410 0
// Female
f 11 12 16 -2 310 2790 3310 850 1220 2810 370 950 2670 590 920 2710 760 2050 2850 0
// Child
f 11 14 16 -2 370 3200 3730 1030 1370 3170 430 1170 3260 680 1060 3180 1010 2320 3320 0
// Amplitudes
f 12 10 16 -2 -4 -24 -28 -1 -5 -28 -3 -19 -43 0 -7 -34 -1 -12 -22 0
// 0="ee", 1="aah", 2="oo", 3="aw", 4="ae"
f 10 10 8 -2 1 0 0 2 1 1 2 2
//     Sta Dur I-Table F-Table A-Table InCh OutCh
i 3417 10  2   10      11      12      2    3
i 3417 12  2   10      11      12      2    3
i 3417 14  2   10      11      12      2    3
// Mixer
//     Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 3499 10  6   3   1    1   3   1    0   3   0    1   4   0    0
s
// Heavy Distortion
i 3402 0.0 1.6 16000 7.00 0 1 1
i 3402 0.2 1.4 12000 7.05 . . .
i 3402 0.4 1.2 10400 8.00 . . .
i 3402 0.6 1.0 12000 8.05 . . .
i 3402 0.8 0.8 16000 7.00 . . .
i 3402 1.0 0.6 12000 7.05 . . .
i 3402 1.2 0.4 10400 8.00 . . .
i 3402 1.4 0.2 12000 8.05 . . .
// Tube Distortion
f 5 0 8192 7 -.8 934 -.79 934 -.77 934 -.64 1034 -.48 520 .47 2300 .48 1536 .48
// Tube Amp
//     Sta Dur PreGain PostGain DutyOffset SlopeShift InCh OutCh
i 3413 0   1.6 1       1        1          1          1    2
// Mixer
//     Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 3499 0   2   2   1    1   2   1    0   6   0    1   7   0    0
// Heavy Distortion with Chorus
i 3402 2.0 1.6 16000 7.00 0 1 1
i 3402 2.2 1.4 12000 7.05 . . .
i 3402 2.4 1.2 10400 8.00 . . .
i 3402 2.6 1.0 12000 8.05 . . .
i 3402 2.8 0.8 16000 7.00 . . .
i 3402 3.0 0.6 12000 7.05 . . .
i 3402 3.2 0.4 10400 8.00 . . .
i 3402 3.4 0.2 12000 8.05 . . .
// Tube Distortion
f 5 2 8192 7 -.8 934 -.79 934 -.77 934 -.64 1034 -.48 520 .47 2300 .48 1536 .48
// Tube Amp
//     Sta Dur PreGain PostGain DutyOffset SlopeShift InCh OutCh
i 3413 2   1.6 1       1        1          1          1    2
// Chorus
//    Sta  Dur  Rate   Depth   Wave  Mix  Delay  Phase  InCh  OutCh
// (.1-4)
i 3435 2 1.6 .5 2 1 1 25 0   2 3
i 3435 2 1.6 .5 2 1 1 20 .25 2 4

// Mixer
//     Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 3499 2   2   3   1    1   4   1    0   6   0    1   7   0    0
// Heavy Distortion with Flanger
i 3402 4.0 1.6 16000 7.00 0 1 1
i 3402 4.2 1.4 12000 7.05 . . .
i 3402 4.4 1.2 10400 8.00 . . .
i 3402 4.6 1.0 12000 8.05 . . .
i 3402 4.8 0.8 16000 7.00 . . .
i 3402 5.0 0.6 12000 7.05 . . .
i 3402 5.2 0.4 10400 8.00 . . .
i 3402 5.4 0.2 12000 8.05 . . .
// Tube Distortion
f 5 4 8192 7 -.8 934 -.79 934 -.77 934 -.64 1034 -.48 520 .47 2300 .48 1536 .48
// Distortion
//     Sta Dur PreGain PostGain DutyOffset SlopeShift InCh OutCh
i 3413 4   1.6 1       1        1          1          1    2
// Flanger
//    Sta  Dur  Rate   Depth   Wave  Feedbk  Mix  Delay  Phase  InCh  OutCh
// (.1-4)
i 3430 4 1.6 .5 1 1 .8 1 1 0   2 3
i 3430 4 1.6 .5 1 1 .8 1 1 .25 2 4
// Mixer
//     Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 3499 4   2   3   1    1   4   1    0   6   0    1   7   0    0
// Pluck with Phasor
i 3402 6.0 1.6 16000 7.00 0 1 1
i 3402 6.2 1.4 12000 7.05 . . .
i 3402 6.4 1.2 10400 8.00 . . .
i 3402 6.6 1.0 12000 8.05 . . .
i 3402 6.8 0.8 16000 7.00 . . .
i 3402 7.0 0.6 12000 7.05 . . .
i 3402 7.2 0.4 10400 8.00 . . .
i 3402 7.4 0.2 12000 8.05 . . .

// Distortion
//     Sta Dur PreGain PostGain DutyOffset SlopeShift InCh OutCh
i 3413 6   1.6 .5      1        1          1          1    2

// Phasor
//     Sta Dur Rate Depth Wave Feedbk Mix Delay Phase InCh OutCh
i 3437 6   1.6 .5   1     1    .8     1   2     0     2    3
i 3437 6   1.6 .5   1     1    .8     1   2     .25   2    4

// Mixer
//     Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 3499 6   2   3   1    1   4   1    0   3   0    1   4   0    0
// Light Distortion with Vibrato
i 3402 8.0  1.6 16000 7.00 0 1 1
i 3402 8.01 1.6 16000 7.07 0 1 1
i 3402 8.02 1.6 16000 8.07 0 1 1

// Slight Distortion
f 5 8 8192 8 -.8 336 -.78 800 -.7 5920 .7 800 .78 336 .8

// Tube Amp
//     Sta Dur PreGain PostGain DutyOffset SlopeShift InCh OutCh
i 3413 8   1.7 1       1        .1         .1         1    2

// Vibrato
//     Sta Dur Amp Fqc Table Phase Delay RampTime InCh OutCh
i 3420 8   1.7 1   5   1     0     .5    .5       2    3

// Mixer
//     Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 3499 8   2   3   1    1   3   1    0   6   0    1   7   0    0

// Pitch Shifter
i 3402 10.0 .8 16000 7.00 0 1 1
i 3402 10.8 .4 16000 7.00 0 1 1
i 3402 11.2 .8 16000 7.00 0 1 1
// Saw Wave
f 9 10 1024 7 1 1024 0
// Pitch Shifter NewFqc=Shift*Fqc
//     Sta  Dur Shift Table InCh OutCh
i 3422 10.0 .8  .995  9     1    2  // Stereo Detune
i 3422 10.8 .4  1.5   9     1    2  // Up a fifth
i 3422 11.2 .8  .5    9     1    2  // Down an octave
// Mixer
//     Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 3499 10  2.0 1   1    1   2   1    0   6   0    1   7   0    0
// Distortion Feedbacker
i 3402 12.0 2.0 16000 7.00 0 1 1
i 3402 12.0 2.0 12000 7.05 . . .
i 3402 12.0 2.0 10400 8.00 . . .
i 3402 14.0 2.0 16000 7.10 . . .
i 3402 14.0 2.0 16000 7.00 . . .
i 3402 14.0 2.0 12000 7.05 . . .
// Tube Distortion
f 5 12 8192 7 -.8 934 -.79 934 -.77 934 -.64 1034 -.48 520 .47 2300 .48 1536 .48
// Compression Curve
f 6 12 1025 7 1 128 1 128 .8 256 .6 256 .1 257 .01
// Distortion
//     Sta Dur PreGain PostGain DutyOffset SlopeShift InCh OutCh
i 3413 12  4   1       1        1          1          1    2
// Distortion Feedback
//     Sta Dur PrAmp PstAmp Duty D-Tab Res Delay Fdbk C-Tab InCh OutCh
i 3414 12  4   1     1      1    5     440 .02   1.4  6     1    3
i 3414 14  2   1     1      1    5     330 .02   1.3  6     1    3
// Mixer
//     Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 3499 12  4   2   1    1   2   1    0   3   1    1   3   1    0
s
// Stereo Delay
i 3402 0.0 1.6 16000 7.00 0 1 1
i 3402 0.0 1.6 16000 8.07 0 1 2
// Stereo Delay
//     Sta Dur Delay1 Feedbk1 XFeedbk1 Delay2 Feedbk2 XFeedbk2 InCh1 InCh2 OutCh1 OutCh2
i 3440 0   2   .15    .1      .6       .25    .1      .6       1     2     3      4
// Mixer
//     Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 3499 0   2   1   1    1   2   1    0   3   .8   1   4   .8   0
// Tremelo/Gate
i 3402 2.0 2 16000 7.00 0 1 1
i 3402 2.0 2 16000 7.07 0 1 1
i 3402 4.0 2 16000 7.00 0 1 1
i 3402 4.0 2 16000 7.07 0 1 1
// Distortion
//     Sta Dur PreGain PostGain DutyOffset SlopeShift InCh OutCh
i 3413 2   4   1       1        1          1          1    2
// Tremelo
//     Sta Dur Amp Freq Table Phase InCh OutCh
i 3421 2.0 2   .9  4    1     0     2    3
i 3421 4.0 2   .9  4    3     0     2    3
// Mixer
//     Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 3499 2   4   3   1    1   3   1    0   4   0    1   5   0    0
// Panner
i 3402 6.0 2 16000 7.00 0 1 1
i 3402 6.0 2 16000 7.07 0 1 1
i 3402 8.0 2 16000 7.00 0 1 1
i 3402 8.0 2 16000 7.07 0 1 1

// Distortion
//     Sta Dur PreGain PostGain DutyOffset SlopeShift InCh OutCh
i 3413 6   4   1       1        1          1          1    2
// Tremelo
//     Sta Dur Amp Freq Table Phase InCh OutCh1 OutCh2
i 3423 6.0 2   .9  4    1     0     2    3      4
i 3423 8.0 2   .9  4    3     0     2    3      4
// Mixer
//     Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 3499 6   4   3   1    1   4   1    0   4   0    1   5   0    0
// Reverb
i 3402 10.0 .2 16000 7.00 0 1 1
i 3402 10.0 .2 16000 7.07 0 1 1
i 3402 10.6 .2 16000 7.00 0 1 1
i 3402 10.6 .2 16000 7.05 0 1 1
i 3402 11.2 .6 16000 6.10 0 1 1
i 3402 11.2 .6 16000 7.07 0 1 1
// Distortion
//     Sta Dur PreGain PostGain DutyOffset SlopeShift InCh OutCh
i 3413 10  2   1       1        1          1          1    2
// Stereo Delay
//     Sta Dur Delay1 Feedbk1 XFeedbk1 Delay2 Feedbk2 XFeedbk2 InCh1 InCh2 OutCh1 OutCh2
i 3440 10  3   .15    .3      .2       .25    .4      .2       2     2     3      4
// Reverb
//     Sta Dur RevTime HiFDiff InCh OutCh
i 3445 10  4   3       .3      2    5
i 3445 10  4   2.8     .6      2    6
// SubMix
//     Sta Dur InCh1 Gain1 InCh2 Gain2 OutCh
i 3450 10  4   2     .5    3     .2    7
i 3450 10  4   2     .5    4     .2    8
// Mixer
//     Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 3499 10  4   7   1    1   8   1    0   5   .8   1   6   .8   0
// Enhancer
i 3402 14.0 2.0 16000 6.10 0 1 1
i 3402 14.1 1.9 12000 7.07 . . .
i 3402 14.2 1.8 13000 8.00 . . .
i 3402 14.3 1.7 10400 8.05 . . .

// Enhancer
//     Sta Dur LoGain MidGain HiGain LoFco HiFco DelLow DelMid DelHi InCh OutCh
i 3409 14  2   1.0    1.0     1.0    200   2000  .01    .03    .08   1    2

// Mixer
//     Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 3499 14  2   2   1.8  .5  3   0    .5  3   0    1   3   0    0

// Ring Modulator
i 3402 16.0 2.0 16000 6.00 0 1 1
i 3402 16.0 2.0 16000 7.00 0 1 2

// Ring Mod
//     Sta Dur InCh1 InCh2 OutCh
i 3424 16  2   1     2     3

// Mixer
//     Sta Dur Ch1 Gain Pan Ch2 Gain Pan Ch3 Gain Pan Ch4 Gain Pan
i 3499 16  2   3   2    .5  3   0    .5  3   0    1   3   0    0
</CsScore>
</CsoundSynthesizer>
