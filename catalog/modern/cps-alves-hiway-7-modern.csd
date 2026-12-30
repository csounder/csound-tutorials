<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-alves-hiway-7-modern.csd: Highway 70, Part 7
// Bill Alves. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 256, 7, -1, 100, -1, 56, 1, 100, 1)
Tab2@global:i = ftgen(2, 0, 4096, 8, 1, 2301, 0.86, 897, 0.55, 468, 0, 182, 0.01, 248, 0)
Tab3@global:i = ftgen(3, 0, 4096, 8, 1, 204, 0.1, 1024, 0, 1024, 0)
Tab4@global:i = ftgen(4, 0, 8192, 10, 1)

// orchestra file for part 7 of highway 70 by bill alves (c)1997

gverbl@global:a init 0                  // initialize the reverb globals
gverbr@global:a init 0
gpref@global:i = 13.75                  // initialize the pitch reference (a octave 1)
gtempo@global:i = 212.001               // for beat to second conversion
glevell@global:k init 0.6               // global level controls
glevelr@global:k init 0.6

// pitch reference change
instr 1                                 // sets new global pitch ref to p4
  // must be numbered 1 to be called first
  gpref = p4
endin

// global level change
instr 2                                 // this instrument effects overall changes in volume
  levellstart:i = p4                    // crescendo or decrescendo from p4 (left)
  levelrstart:i = p5                    // and p5 (right) to
  levellend:i = p6                      // level p6 (left)
  levelrend:i = p7                      // and p7 (right)
  time:i = p3                           // over the duration p3
  glevell = line:k(levellstart, time, levellend)
  glevelr = line:k(levelrstart, time, levelrend)
endin

// high gtr
instr 3                                 // guitar sample with resonant upper octave
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    pan
  // p12           not used
  // p13      =    brightness
  oct:i = pow:i(2, (p7 - 2))
  origpch:i = 223                       // original freq of the guitar sample
  ipan:i = (p11 + 1) / 2                // convert pan from -1/1 to 0/1 range
  maxamp:i = 0.0015                     // overall amp factor
  freq:i = gpref * oct * p5 / p6        // calculate frequency of note
  irelease:i = 0.2                      // to extend the release past p3
  p3 = p3 + irelease

  env:k = linseg:k(0, 0.03, p4, p3 - irelease, p4, irelease, 0)
  orig:a = diskin:a("gtrA4.aif", freq / origpch, 0)
  filtenv:k = line:k(freq * p13, p3, freq * 2)
  filt:a = butterlp(orig, filtenv)
  filt = balance(filt, orig)            // normalize amplitude
  acomb:a = comb(orig, 9, 2 / freq)     // resonate upper octave
  acomb = balance(acomb, orig)          // normalize amplitude
  sig:a = (acomb + filt) * maxamp * env
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl * 0.68, sigr * 0.68
  gverbl = gverbl + sigl * 0.1
  gverbr = gverbr + sigr * 0.1
endin

// filter traffic noise
instr 4                                 // filter traffic noise with portamento
  // p4       =    loudness
  // p5-7     =    start pitch num/den, oct
  // p8-10    =    end pitch num/den, oct
  // p11      =    start pan
  // p12      =    end pan
  // p13      =    start q
  // p14      =    end q
  // p15      =    peak time
  // p16      =    attack
  // p17      =    decay
  startoct:i = pow:i(2, (p7 - 2))
  endoct:i = pow:i(2, (p10 - 2))
  startp:i = gpref * startoct * p5 / p6 // beginning pitch of note
  endp:i = gpref * endoct * p8 / p9     // ending pitch of note
  startq:i = p13                        // filter q at beginning of note
  endq:i = p14                          // filter q at end of note
  startpan:i = (p11 + 1) / 2            // convert pan from -1/1 to 0/1 range
  endpan:i = (p12 + 1) / 2              // pan at end of note
  maxamp:i = 0.007                      // overall amp factor
  ih1:i = ampdb(90) / 32000             // define relative amplitudes of
  ih3:i = ampdb(80) / 32000             // harmonics
  ih7:i = ampdb(90) / 32000
  ipeak:i = p15 * 60 / gtempo           // convert to seconds
  attack:i = p16 * 60 / gtempo          // convert to seconds
  decay:i = p17 * 60 / gtempo           // convert to seconds
  depth:i = 0.5                         // max depth of delay in seconds
  idelay1:i = linrand:i(depth)          // random delay time up to idepth
  delay2:i = linrand:i(depth)
  delay3:i = linrand:i(depth)
  // triangular loudness envelope
  env:k = linseg:k(0, attack, p4, p3 - attack - decay, p4, decay, 0)
  freqndx:k = linseg:k(0, ipeak, 0.75, p3 - ipeak, 1) // lookup spline pitch envelope
  freq:k = tablei:k(freqndx, 3, 1)      // pitch envelope
  freq = freq * (startp - endp) + endp
  kq:k = expseg:k(startq, ipeak, endq, p3 - ipeak, endq) // q envelope
  kbw:k = freq / kq                     // convert to bandwidth
  kpan:k = linseg:k(startpan, ipeak, endpan, p3 - ipeak, endpan)
  speed:k = linseg:k(7.5 / ipeak, ipeak, 7.5 / ipeak, p3 - ipeak, (8.6 / (p3 - ipeak)) - (7.5 / ipeak)) // natural peak at 7.5 secs in sample
  samp:a = diskin:a("traffic.aif", speed) // read noisy sound file

  res1:a = butterbp(samp, freq, kbw)    // resonate each harmonic in parallel
  res3:a = butterbp(samp, freq * 3, kbw)
  res7:a = butterbp(samp, freq * 7, kbw)

  res:a = res1 * ih1 + res3 * ih3 + res7 * ih7 // and mix them together
  res = butterhp(res, freq / 2)         // eliminate any rumble
  orig:a = balance(res, samp)           // normalize amplitude
  a0:a delayr depth                     // triple-tap delay line at random times
  a1:a = deltapi(idelay1)
  a2:a = deltapi(delay2)
  a3:a = deltapi(delay3)
  delayw orig
  sig:a = (orig + a1 + a2 + a3) * env * maxamp
  sigl:a = sig * kpan * glevell
  sigr:a = sig * (1 - kpan) * glevelr
  outs sigl * 0.68, sigr * 0.68
  gverbl = gverbl + sigl
  gverbr = gverbr + sigr
endin

// doppler
instr 5                                 // plays back car horn sample with doppler-like pitch slide
  // p4       =    loudness
  // p5-7     =    start pitch num/den, oct
  // p8-10    =    end pitch num/den, oct
  // p11      =    start pan
  // p12      =    end pan
  // p13      =    brightness
  // p14      =    delay depth
  // p15      =    peak time
  startoct:i = pow:i(2, (p7 - 3))
  endoct:i = pow:i(2, (p10 - 3))
  startp:i = gpref * startoct * p5 / p6 // beginning pitch of note
  endp:i = gpref * endoct * p8 / p9     // ending pitch of note
  startpan:i = (p11 + 1) / 2            // convert pan from -1/1 to 0/1 range
  endpan:i = (p12 + 1) / 2              // pan at end of note
  maxamp:i = 0.001                      // overall amp factor
  origpch:i = 376                       // original freq of the guitar sample
  depth:i = p14                         // max depth of delay in seconds
  idelay1:i = linrand:i(depth)          // random delay times up to idepth
  delay2:i = linrand:i(depth)
  delay3:i = linrand:i(depth)
  ipeak:i = p15 * 60 / gtempo           // convert to seconds
  // triangular loudness envelope
  env:k = linseg:k(0, ipeak, p4, 0.5 * (p3 - ipeak), 0.2, 0.5 * (p3 - ipeak), 0)
  freqndx:k = linseg:k(0, ipeak, 0.895, p3 - ipeak, 1) // lookup spline pitch envelope
  kdoppler:k = tablei:k(freqndx, 2, 1)  // pitch envelope
  kpan:k = kdoppler * (startpan - endpan) + endpan
  speed:k = (kdoppler * (startp - endp) + endp) / origpch
  samp:a = diskin:a("carhorn.aif", speed)
  filtenv:k = speed * origpch * p13 * (1 + env) / p4 // LP filter envelope
  res:a = tone(samp, filtenv)
  orig:a = balance(res, samp)           // normalize amplitude
  a0:a delayr depth                     // triple-tap delay line at random times
  a1:a = deltapi(idelay1)
  a2:a = deltapi(delay2)
  a3:a = deltapi(delay3)
  delayw orig
  sig:a = (orig + a1 + a2 + a3) * env * maxamp
  sigl:a = sig * kpan * glevell
  sigr:a = sig * (1 - kpan) * glevelr
  outs sigl * 0.68, sigr * 0.68
  gverbl = gverbl + sigl * 3
  gverbr = gverbr + sigr * 3
endin

// guitar 1
instr 6                                 // instrument to play bass sample with resonant 3rd harmonic
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    pan
  // p12      =    attack
  // p13      =    brightness
  oct:i = pow:i(2, (p7 - 1))
  origpch:i = 113                       // original freq of the bass sample
  ipan:i = (p11 + 1) / 2                // convert pan from -1/1 to 0/1 range
  maxamp:i = 0.005                      // overall amp factor
  freq:i = gpref * oct * p5 / p6        // calculate frequency of note
  irelease:i = 0.1                      // to extend the release past p3
  p3 = p3 + irelease

  env:k = linseg:k(0, p12, p4, p3 * 0.5, p4, p3 * 0.5 - p12, 0)
  filtenv:k = linseg:k(freq * p13, p3, freq * p13 / 2) // LP filter envelope
  samp:a = diskin:a("bassexta.aif", freq / origpch, 0.3)
  harm:a = butterbp(samp, freq * 3, 10) // resonate 3rd harmonic (12th)
  alp:a = butterlp(samp, filtenv)       // LP filter in parallel
  alp = tone(alp, filtenv)              // and again in series
  sig:a = harm * 3 + alp                // mix the two
  sig = sig * maxamp * env
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl * 0.68, sigr * 0.68
  gverbl = gverbl + sigl * 0.2
  gverbr = gverbr + sigr * 0.2
endin

// guitar 2
instr 7                                 // instrument to play and distort electric bass sample
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    pan
  // p12      =    attack
  // p13      =    brightness
  oct:i = pow:i(2, (p7 - 1))
  origpch:i = 113                       // original freq of the bass sample
  maxamp:i = 0.003                      // overall amp factor
  ipan:i = (p11 + 1) / 2                // convert pan from -1/1 to 0/1 range
  freq:i = gpref * oct * p5 / p6        // calculate frequency of note
  irelease:i = 0.05                     // to extend the release past p3
  p3 = p3 + irelease

  env:k = linseg:k(0, p12, p4, p3 - irelease, p4, irelease, 0)
  sig:a = diskin:a("BassA3.aif", freq / origpch, 0)
  samp:a = tablei:a(((sig / 32768) + 1) / 2, 1, 1) // non-linear distortion lookup
  filtenv:k = linseg:k(freq * p13, 0.5, freq * p13 / 8, 0.5, freq * p13, p3 - 1, freq * p13)
  res:a = butterlp(samp, filtenv)       // LP filter sweep (on long notes)
  orig:a = balance(res, samp)           // normalize amplitude
  sig = sig * maxamp * env
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl * 0.68, sigr * 0.68
  gverbl = gverbl + sigl * 0.5
  gverbr = gverbr + sigr * 0.5
endin

// guitar 3
instr 8                                 // another instrument to distort electric bass sample
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    start pan
  // p12      =    end pan
  // p13      =    brightness
  oct:i = pow:i(2, (p7 - 1))
  origpch:i = 113                       // original freq of the bass sample
  maxamp:i = 0.007                      // overall amp factor
  startpan:i = (p11 + 1) / 2            // convert pan from -1/1 to 0/1 range
  endpan:i = (p12 + 1) / 2              // pan at end of note
  freq:i = gpref * oct * p5 / p6        // calculate frequency of note
  irelease:i = 0.05                     // to extend the release past p3
  p3 = p3 + irelease

  kpan:k = linseg:k(startpan, p3, endpan)
  env:k = linseg:k(p4, p3 - irelease, p4, irelease, 0)
  sig:a = diskin:a("BassA3.aif", freq / origpch, 0)
  samp:a = tablei:a(((sig / 32768) + 1) / 2, 1, 1) // non-linear distortion lookup
  filtenv:k = linseg:k(freq * p13, 0.5, freq * p13 / 8, 0.5, freq * p13, p3 - 1, freq * p13)
  res:a = butterlp(samp, filtenv)       // LP filter sweep (on long notes)
  orig:a = balance(res, samp)           // normalize amplitude
  sig = sig * maxamp * env
  sigl:a = sig * kpan * glevell
  sigr:a = sig * (1 - kpan) * glevelr
  outs sigl * 0.68, sigr * 0.68
  gverbl = gverbl + sigl * 0.5
  gverbr = gverbr + sigr * 0.5
endin

// distorted guitar
instr 9                                 // instrument to play distorted guitar sample
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    pan
  // p12           not used
  // p11      =    brightness
  oct:i = pow:i(2, (p7 - 1))
  origpch:i = 113                       // original freq of the guitar sample
  ipan:i = (p11 + 1) / 2                // convert pan from -1/1 to 0/1 range
  maxamp:i = 0.0013                     // overall amp factor
  freq:i = gpref * oct * p5 / p6        // calculate frequency of note
  irelease:i = 0.08                     // to extend the release past p3
  p3 = p3 + irelease

  env:k = linseg:k(p4, p3 * 0.5, p4, p3 * 0.5, 0)
  orig:a = diskin:a("disgtrA4.aif", freq / origpch, 0)
  sig:a = orig * maxamp * env
  sig = tone(sig, freq * p13)           // LP filter, p13 is brightness
  sig = balance(sig, orig)              // normalize amplitude
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl * 0.68, sigr * 0.68
  gverbl = gverbl + sigl
  gverbr = gverbr + sigr
endin

// glock
instr 10                                // instrument to play glock sample
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-11         not used
  // p12      =    release
  // p13      =    brightness
  oct:i = pow:i(2, p7 + 1)
  origpch:i = 3520                      // original freq of the glock sample
  maxamp:i = 0.006                      // overall amp factor
  ipan:i = (1 + p11) / 2                // convert pan from -1/1 to 0/1 range
  freq:i = gpref * oct * p5 / p6        // calculate frequency of note
  irelease:i = p12                      // to extend the release past p3
  p3 = p3 + irelease

  env:k = linseg:k(p4, p3 - 0.1, p4, 0.1, 0)
  orig:a = diskin:a("glockA5.aif", freq / origpch, 0)
  filtenv:k = line:k(freq * p13, p3, freq / 5) // LP filter envelope
  filt:a = tone(orig, filtenv)
  sig:a = balance(filt, orig)           // normalize amplitude
  sig = sig * maxamp * env
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl * 0.68, sigr * 0.68
  gverbl = gverbl + sigl
  gverbr = gverbr + sigr
endin

// car door
instr 11                                // drum-like sound
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    pan
  oct:i = pow:i(2, (p7 - 2))
  origpch:i = 175                       // reference freq of the car door sample
  ipan:i = (p11 + 1) / 2                // convert pan from -1/1 to 0/1 range
  maxamp:i = 0.005                      // overall amp factor
  freq:i = gpref * oct * p5 / p6        // calculate frequency of note
  irelease:i = 0                        // to extend the release past p3
  p3 = p3 + irelease

  env:k = linseg:k(p4, p3 - 0.1, p4, 0.1, 0)
  orig:a = diskin:a("LoCarDr.aif", freq / origpch, 0)
  sig:a = orig * maxamp * env
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl * 0.68, sigr * 0.68
  gverbl = gverbl + sigl * 0.01
  gverbr = gverbr + sigr * 0.01
endin

// gong
instr 12                                // instrument to play gong sample in 8ves
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    pan
  ioct:i = pow:i(2, (p7 - 3))
  origpch:i = 55                        // original freq of the gong sample
  maxamp:i = 0.004                      // overall amp factor
  ipan:i = (p11 + 1) / 2                // convert pan from -1/1 to 0/1 range
  freq:i = gpref * ioct * p5 / p6       // calculate frequency of note
  irelease:i = 0                        // to extend the release past p3
  p3 = p3 + irelease

  env:k = linseg:k(p4, p3 - 0.1, p4, 0.1, 0)
  orig:a = diskin:a("Gong.aif", freq / origpch, 0) // read gong sample
  aoct:a = diskin:a("Gong.aif", 2 * freq / origpch, 0) // gong sample 8va
  sig:a = (aoct + orig) * maxamp * env  // mix them
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl * 0.68, sigr * 0.68
  gverbl = gverbl + sigl
  gverbr = gverbr + sigr
endin

// mid car door
instr 13                                // drum-like sound
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    pan
  oct:i = pow:i(2, (p7 - 2))
  origpch:i = 175                       // reference freq of the car door sample
  maxamp:i = 0.005                      // overall amp factor
  ipan:i = (p11 + 1) / 2                // convert pan from -1/1 to 0/1 range
  freq:i = gpref * oct * p5 / p6        // calculate frequency of note
  irelease:i = 0                        // to extend the release past p3
  p3 = p3 + irelease

  env:k = linseg:k(p4, p3 - 0.1, p4, 0.1, 0)
  orig:a = diskin:a("MidCarDr.aif", freq / origpch, 0)
  sig:a = orig * maxamp * env
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl * 0.68, sigr * 0.68
  gverbl = gverbl + sigl * 0.01
  gverbr = gverbr + sigr * 0.01
endin

// voice-convolved guitar
instr 14                                // instrument to play guitar convolved with voice sample
  // p4       =    loudness
  // p5-7     =    start pitch num/den, oct
  // p8-10    =    end pitch num/den, oct
  // p11      =    start pan
  // p12      =    end pan
  // p13      =    attack
  // p14      =    decay
  // p15      =    peak
  startoct:i = pow:i(2, (p7 - 1))
  endoct:i = pow:i(2, (p10 - 1))
  startp:i = gpref * startoct * p5 / p6 // beginning pitch of note
  endp:i = gpref * endoct * p8 / p9     // ending pitch of note
  startpan:i = (p11 + 1) / 2            // convert pan from -1/1 to 0/1 range
  endpan:i = (p12 + 1) / 2              // pan at end of note
  maxamp:i = 0.01                       // overall amp factor
  attack:i = 0.001 + p13 * 60 / gtempo  // convert to seconds
  decay:i = 0.001 + p14 * 60 / gtempo   // convert to seconds
  ipeak:i = 0.001 + p15 * 60 / gtempo   // convert to seconds
  gtrfreq:i = 750                       // original freq of the guitar sample
  vcfreq:i = 750                        // original freq of the convolved sample
  depth:i = 0.5                         // max depth of delay in seconds
  idelay1:i = linrand:i(depth)          // random delay times up to idepth
  delay2:i = linrand:i(depth)
  delay3:i = linrand:i(depth)
  irelease:i = 0.2                      // to extend release past p3
  p3 = p3 + irelease
  // triangular loudness envelope
  env:k = linseg:k(0, attack, p4, p3 - attack - decay, p4, decay, 0)
  freqndx:k = linseg:k(0, ipeak, 0.75, p3 - ipeak, 1) // lookup spline pitch envelope
  freq:k = tablei:k(freqndx, 3, 1)      // pitch envelope
  freq = freq * (startp - endp) + endp
  kpan:k = linseg:k(startpan, ipeak, endpan, p3 - ipeak, endpan)
  gtr:a = diskin:a("warpgtrf.aif", freq / gtrfreq) // time-shifted guitar sample
  avc:a = diskin:a("gtrvcfs4.aif", freq / vcfreq) // voice-convolved gtr sample
  gtr = tone(gtr, freq * 1.5)           // lp filter gtr
  res:a = avc * 2 + gtr                 // and mix them
  a0:a delayr depth                     // triple-tap delay line at random times
  a1:a = deltapi(idelay1)
  a2:a = deltapi(delay2)
  a3:a = deltapi(delay3)
  delayw res
  sig:a = res + a1 + a2 + a3
  sig = balance(sig, gtr)               // normalize amplitude
  sig = sig * env * maxamp
  sigl:a = sig * kpan * glevell
  sigr:a = sig * (1 - kpan) * glevelr
  outs sigl * 0.68, sigr * 0.68
  gverbl = gverbl + sigl * 0.2
  gverbr = gverbr + sigr * 0.2
endin

// bass
instr 15                                // another instrument to distort electric bass sample
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    start pan
  // p12      =    end pan
  // p13      =    brightness
  oct:i = pow:i(2, (p7 - 1))
  origpch:i = 113                       // original freq of the bass sample
  maxamp:i = 0.01                       // overall amp factor
  startpan:i = (p11 + 1) / 2            // convert pan from -1/1 to 0/1 range
  endpan:i = (p12 + 1) / 2              // pan at end of note
  freq:i = gpref * oct * p5 / p6        // calculate frequency of note
  irelease:i = 0.05                     // to extend the release past p3
  p3 = p3 + irelease

  kpan:k = linseg:k(startpan, p3, endpan)
  env:k = linseg:k(0, 0.02, p4, p3 - irelease, p4, irelease, 0)
  sig:a = diskin:a("BassA3.aif", freq / origpch, 0)
  samp:a = tablei:a(((sig / 32768) + 1) / 2, 1, 1) // non-linear distortion lookup
  filtenv:k = linseg:k(freq * p13, 0.5, freq * p13 / 8, 0.5, freq * p13, p3 - 1, freq * p13)
  res:a = butterlp(samp, filtenv)       // LP filter sweep (on long notes)
  orig:a = balance(res, samp)           // normalize amplitude
  sig = sig * maxamp * env
  sigl:a = sig * kpan * glevell
  sigr:a = sig * (1 - kpan) * glevelr
  outs sigl * 0.68, sigr * 0.68
  gverbl = gverbl + sigl * 0.5
  gverbr = gverbr + sigr * 0.5
endin

// high gtr
instr 16                                // instrument to play a combed distorted guitar
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    pan
  // p12      =    attack
  // p13      =    brightness
  oct:i = pow:i(2, (p7 - 3))
  origpch:i = 113                       // original freq of the guitar sample
  ipan:i = (p11 + 1) / 2                // convert pan from -1/1 to 0/1 range
  maxamp:i = 0.002                      // overall amp factor
  freq:i = gpref * oct * p5 / p6        // calculate frequency of note
  irelease:i = 0.2                      // to extend the release past p3
  p3 = p3 + irelease

  env:k = linseg:k(0, p12, p4, p3 - 0.06, 0)
  samp:a = diskin:a("disgtrA4.aif", freq / (4 * origpch), 0)
  acomb:a = comb(samp, 99, 1 / freq)    // filter out everything but harmonics
  sigf:a = butterlp(acomb, freq * p13)  // LP filter, p13 is brightness
  sigh:a = butterhp(sigf, freq / 2)     // also HP
  sig:a = balance(sigh, samp)           // normalize amplitude
  sig = sig * maxamp * env
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl * 0.68, sigr * 0.68
  gverbl = gverbl + sigl * 0.2
  gverbr = gverbr + sigr * 0.2
endin

// breaking glass
instr 17                                // instrument to bandpass harmonics from a breaking glass sample
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    pan
  // p12      =    attack
  // p13      =    brightness
  oct:i = pow:i(2, p7 + 1)
  // iorigpch      =         3520                ;REFERENCE FREQ OF THE GLASS SAMPLE
  ipan:i = (p11 + 1) / 2                // convert pan from -1/1 to 0/1 range
  maxamp:i = 0.005                      // overall amp factor
  freq:i = gpref * oct * p5 / p6        // calculate frequency of note
  irelease:i = 0.2                      // to extend the release past p3
  p3 = p3 + irelease

  env:k = linseg:k(0, p12, p4, p3 - 0.06, 0)
  samp:a = diskin:a("glass.aif", 1, 0.2)
  samp = butterhp(samp, freq / 2)       // eliminate anything below fund.
  ah2:a = butterbp(samp, freq * 2, 50)  // resonate harmonics 2-19
  ah3:a = butterbp(samp, freq * 3, 50)  // in parallel
  ah4:a = butterbp(samp, freq * 4, 50)  // comb could do something similar
  ah5:a = butterbp(samp, freq * 5, 50)  // but proved too unstable
  ah6:a = butterbp(samp, freq * 6, 50)
  ah7:a = butterbp(samp, freq * 7, 50)
  ah8:a = butterbp(samp, freq * 8, 50)
  ah9:a = butterbp(samp, freq * 9, 50)
  h10:a = butterbp(samp, freq * 10, 50)
  h11:a = butterbp(samp, freq * 11, 50)
  h12:a = butterbp(samp, freq * 12, 50)
  h13:a = butterbp(samp, freq * 13, 50)
  h14:a = butterbp(samp, freq * 14, 50)
  h15:a = butterbp(samp, freq * 15, 50)
  h16:a = butterbp(samp, freq * 16, 50)
  h17:a = butterbp(samp, freq * 17, 50)
  h18:a = butterbp(samp, freq * 18, 50)
  h19:a = butterbp(samp, freq * 19, 50)
  sig:a = ah2 + ah3 + ah4 + ah5 + ah6 + ah7 + ah8 + ah9 + h10 + h11 + h12 + h13 + h14 + h15 + h16 + h17 + h18 + h19 + samp * 0.5 // mix the harmonics with original
  sig = balance(sig, samp)              // normalize amplitude
  sig = sig * maxamp * env
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl * 0.68, sigr * 0.68
  gverbl = gverbl + sigl * 0.2
  gverbr = gverbr + sigr * 0.2
endin

// reverb
instr 99                                // reverb instrument, runs always, must be numbered last
  verbl:a = reverb(gverbl, 2)           // use different reverb algorithms
  verbr:a = reverb2(gverbr, 1.5, 0.3)   // for left and right channels
  outs (verbl * 0.2 + verbr * 0.05) * 0.68, (verbl * 0.05 + verbr * 0.2) * 0.68
  gverbl = 0                            // reinitialize global reverb variables
  gverbr = 0
endin
</CsInstruments>
<CsScore>
// Score file for part 7 of highway 70 by bill alves (c)1997

// DISTORTION LOOKUP FOR BASS INSTR
// SPLINE PITCH ENVELOPE FOR DOPPLER
// SPLINE PITCH ENVELOPE FOR SUSTAIN
// SINE WAVE FOR MODULATION

t 0.000 212.001 18.00 209 21.00 200  // SLIGHT RITARD AT END

// SECTION 7 -- MEASURE 317
i 1 0  0 13.75  // PITCH REF = A 1ST OCTAVE (A=440)
i 1 27 0 22.00  // PITCH REF = F (8/5) FOR HARMONIC CHANGE
i 1 45 0 13.75  // PITCH REF = BACK TO A
i 1 63 0 22.00  // PITCH REF = F (8/5) FOR HARMONIC CHANGE
i 1 81 0 13.75  // PITCH REF = BACK TO A

i 2 0   0.001 0.6  0.6  0.6  0.6  // OVERALL VOLUME FACTOR START
i 2 15  12    0.6  0.6  0.75 0.75  // SMALL CRESCENDO BEATS 15 - 27
i 2 45  5     0.75 0.75 0.6  0.6  // LEVEL DOWN BEATS 45 - 50
i 2 100 7.9   0.6  0.6  0.9  0.9  // SMALL CRESCENDO BEATS 100-108
i 2 108 18.6  0.9  0.9  1.15 1.15  // CRESCENDO TO END CHORD
i 2 127 4.9   1.15 1.15 0.3  0.3  // AND FADE OUT
i 2 132 8     0.3  0.3  0.01 0.01

i 99 0 150  // TURN ON REVERB

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 3     45.000  4.500 80   7     4     7   0   0     0   0.2 0      5
i 3     49.500  1.500 80   11    8     7   0   0     0   0.2 0      5
i 3     51.000  3.000 80   3     2     7   0   0     0   0.2 0      5
i 3     54.000  1.500 80   5     4     7   0   0     0   0.2 0      5
i 3     55.500  3.000 80   11    8     7   0   0     0   0.2 0      5
i 3     58.500  1.500 80   1     1     7   0   0     0   0.2 0      5
i 3     60.000  1.500 80   5     4     7   0   0     0   0.2 0      5
i 3     61.500  1.500 80   11    8     7   0   0     0   0.2 0      5
i 3     63.000  4.500 80   9     8     7   0   0     0   0.2 0      5
i 3     67.500  1.500 80   3     2     6   0   0     0   0.2 0      5
i 3     69.000  3.000 80   7     4     6   0   0     0   0.2 0      5
i 3     72.000  1.500 80   21    16    6   0   0     0   0.2 0      5
i 3     73.500  3.000 80   3     2     6   0   0     0   0.2 0      5
i 3     76.500  1.500 80   5     4     6   0   0     0   0.2 0      5
i 3     78.000  1.500 80   21    16    6   0   0     0   0.2 0      5
i 3     79.500  1.500 80   3     2     6   0   0     0   0.2 0      5
i 3     81.000  4.500 80   7     4     7   0   0     0   0.2 0      5
i 3     85.500  1.500 80   11    8     7   0   0     0   0.2 0      5
i 3     87.000  3.000 80   3     2     7   0   0     0   0.2 0      5
i 3     90.000  1.500 80   5     4     7   0   0     0   0.2 0      5
i 3     91.500  3.000 80   11    8     7   0   0     0   0.2 0      5
i 3     94.500  3.000 80   7     4     7   0   0     0   0.2 0      5
i 3     97.500  1.500 80   11    8     7   0   0     0   0.2 0      5
i 3     99.000  3.000 80   3     2     7   0   0     0   0.2 0      5
i 3     102.000 1.500 80   5     4     7   0   0     0   0.2 0      5
i 3     103.500 3.000 80   11    8     7   0   0     0   0.2 0      5
i 3     106.500 1.500 80   1     1     7   0   0     0   0.2 0      5

i 3 108.000 1.500 180 7 4 7 0 0 0 -1  0 5
i 3 109.500 0.500 180 1 1 8 0 0 0 1   0 5
i 3 110.500 0.500 180 7 4 7 0 0 0 -1  0 5
i 3 112.000 0.500 180 7 4 7 0 0 0 -1  0 5
i 3 113.000 0.500 180 1 1 8 0 0 0 1   0 5
i 3 114.000 1.500 180 7 4 7 0 0 0 -1  0 5
i 3 115.500 0.500 180 1 1 8 0 0 0 1   0 5
i 3 116.500 0.500 180 7 4 7 0 0 0 -1  0 5
i 3 118.000 0.500 180 1 1 8 0 0 0 1   0 5
i 3 119.000 0.500 180 7 4 7 0 0 0 0   0 5
i 3 120.000 0.500 180 3 2 7 0 0 0 -1  0 5
i 3 121.000 1.500 180 1 1 7 0 0 0 0.2 0 5
i 3 121.000 1.500 180 1 1 8 0 0 0 0.2 0 5
i 3 122.500 0.500 180 1 1 7 0 0 0 0.2 0 5
i 3 122.500 0.500 180 1 1 8 0 0 0 0.2 0 5
i 3 124.000 0.500 180 1 1 7 0 0 0 0.2 0 5
i 3 124.000 0.500 180 1 1 8 0 0 0 0.2 0 5
i 3 126.500 0.500 100 1 1 7 0 0 0 0.2 0 5
i 3 126.500 0.500 100 1 1 8 0 0 0 0.2 0 5

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 10    121.000 1.500 80   1     1     7   0   0     0   0.2 0.5    2
i 10    121.000 1.500 80   1     1     8   0   0     0   0.2 0.5    2
i 10    122.500 0.500 80   1     1     7   0   0     0   0.2 0.5    2
i 10    122.500 0.500 80   1     1     8   0   0     0   0.2 0.5    2
i 10    124.000 0.500 80   1     1     7   0   0     0   0.2 0.5    2
i 10    124.000 0.500 80   1     1     8   0   0     0   0.2 0.5    2
i 10    126.500 0.500 50   1     1     7   0   0     0   0.2 0.5    2
i 10    126.500 0.500 50   1     1     8   0   0     0   0.2 0.5    2

// 1   2         3    4    5    6    7    8    9    10   11   12   13   14   15
//instr start dur   loud pitch ratio oct end pitch oct pan   endpan attack decay peak
i 14    0.000 26.00 150  1     1     6   1   1     6   -0.25 -0.25  13     13    13
i 14    0.000 26.00 150  3     2     6   3   2     6   0.5   0.5    13     13    13
i 14    0.000 26.00 150  7     4     6   7   4     6   -0.75 -0.75  13     13    13
i 14    0.000 26.00 150  1     1     7   1   1     7   1     1      13     13    13
i 14    0.000 26.00 150  5     4     8   5   4     8   -1    -1     13     13    13
i 14    0.000 26.00 150  11    8     7   11  8     7   0.75  0.75   13     13    13
i 14    0.000 26.00 150  3     2     8   3   2     8   -0.5  -0.5   13     13    13
i 14    0.000 26.00 150  7     4     7   7   4     7   0.25  0.25   13     13    13
i 14    0.000 26.00 150  1     1     9   1   1     9   0     0      13     13    13

i 14 45.00 20.00 70 1  1 6 1  1 6 -0.25 -0.25 4 13 13
i 14 45.00 20.00 70 3  2 6 3  2 6 0.5   0.5   4 13 13
i 14 45.00 20.00 70 7  4 6 7  4 6 -0.75 -0.75 4 13 13
i 14 45.00 20.00 70 1  1 7 1  1 7 1     1     4 13 13
i 14 45.00 20.00 70 5  4 8 5  4 8 -1    -1    4 13 13
i 14 45.00 20.00 70 11 8 7 11 8 7 0.75  0.75  4 13 13
i 14 45.00 20.00 70 3  2 8 3  2 8 -0.5  -0.5  4 13 13
i 14 45.00 20.00 70 7  4 7 7  4 7 0.25  0.25  4 13 13
i 14 45.00 20.00 70 1  1 9 1  1 9 0     0     4 13 13

i 14 45.00 27.10 100 1  1 6 1  1 6 -0.25 -0.25 27 0.1 30
i 14 45.00 27.10 100 3  2 6 3  2 6 0.5   0.5   27 0.1 30
i 14 45.00 27.10 100 7  4 6 7  4 6 -0.75 -0.75 27 0.1 30
i 14 45.00 27.10 100 1  1 7 1  1 7 1     1     27 0.1 30
i 14 45.00 27.10 100 5  4 8 5  4 8 -1    -1    27 0.1 30
i 14 45.00 27.10 100 11 8 7 11 8 7 0.75  0.75  27 0.1 30
i 14 45.00 27.10 100 3  2 8 3  2 8 -0.5  -0.5  27 0.1 30
i 14 45.00 27.10 100 7  4 7 7  4 7 0.25  0.25  27 0.1 30
i 14 45.00 27.10 100 1  1 9 1  1 9 0     0     27 0.1 30

i 14 45.000  4.500 80 7  4  7 7  4  7 -0.2 -0.2 0.1 0.7 0.1
i 14 49.500  1.500 80 11 8  7 11 8  7 -0.2 -0.2 0.1 0.7 0.1
i 14 51.000  3.000 80 3  2  7 3  2  7 -0.2 -0.2 0.1 0.7 0.1
i 14 54.000  1.500 80 5  4  7 5  4  7 -0.2 -0.2 0.1 0.7 0.1
i 14 55.500  3.000 80 11 8  7 11 8  7 -0.2 -0.2 0.1 0.7 0.1
i 14 58.500  1.500 80 1  1  7 1  1  7 -0.2 -0.2 0.1 0.7 0.1
i 14 60.000  1.500 80 5  4  7 5  4  7 -0.2 -0.2 0.1 0.7 0.1
i 14 61.500  1.500 80 11 8  7 11 8  7 -0.2 -0.2 0.1 0.7 0.1
i 14 63.000  4.500 80 9  8  7 9  8  7 -0.2 -0.2 0.1 0.7 0.1
i 14 67.500  1.500 80 3  2  6 3  2  6 -0.2 -0.2 0.1 0.7 0.1
i 14 69.000  3.000 80 7  4  6 7  4  6 -0.2 -0.2 0.1 0.7 0.1
i 14 72.000  1.500 20 21 16 6 21 16 6 -0.2 -0.2 0.1 0.7 0.1
i 14 73.500  3.000 80 3  2  6 3  2  6 -0.2 -0.2 0.1 0.7 0.1
i 14 76.500  1.500 80 5  4  6 5  4  6 -0.2 -0.2 0.1 0.7 0.1
i 14 78.000  1.500 80 21 16 6 21 16 6 -0.2 -0.2 0.1 0.7 0.1
i 14 79.500  1.500 80 3  2  6 3  2  6 -0.2 -0.2 0.1 0.7 0.1
i 14 81.000  4.500 80 7  4  7 7  4  7 -0.2 -0.2 0.1 0.7 0.1
i 14 85.500  1.500 80 11 8  7 11 8  7 -0.2 -0.2 0.1 0.7 0.1
i 14 87.000  3.000 80 3  2  7 3  2  7 -0.2 -0.2 0.1 0.7 0.1
i 14 90.000  1.500 80 5  4  7 5  4  7 -0.2 -0.2 0.1 0.7 0.1
i 14 91.500  3.000 20 11 8  7 11 8  7 -0.2 -0.2 0.1 0.7 0.1
i 14 94.500  3.000 20 7  4  7 7  4  7 -0.2 -0.2 0.1 0.7 0.1
i 14 97.500  1.500 80 11 8  7 11 8  7 -0.2 -0.2 0.1 0.7 0.1
i 14 99.000  3.000 80 3  2  7 3  2  7 -0.2 -0.2 0.1 0.7 0.1
i 14 102.000 1.500 80 5  4  7 5  4  7 -0.2 -0.2 0.1 0.7 0.1
i 14 103.500 3.000 80 11 8  7 11 8  7 -0.2 -0.2 0.1 0.7 0.1
i 14 106.500 1.500 80 1  1  7 1  1  7 -0.2 -0.2 0.1 0.7 0.1

i 4 0.000 27.00 50 1  1 3 1  1 3 0     0     13 13  13.5
i 4 0.000 20.00 30 1  1 6 1  1 6 -0.25 -0.25 21 0.5 19
i 4 0.000 20.00 30 3  2 6 3  2 6 0.5   0.5   21 0.5 19
i 4 0.000 20.00 30 7  4 6 7  4 6 -0.75 -0.75 21 0.5 19
i 4 0.000 20.00 30 1  1 7 1  1 7 1     1     21 0.5 19
i 4 0.000 20.00 30 5  4 8 5  4 8 -1    -1    21 0.5 19
i 4 0.000 20.00 30 11 8 7 11 8 7 0.75  0.75  21 0.5 19
i 4 0.000 20.00 30 3  2 8 3  2 8 -0.5  -0.5  21 0.5 19
i 4 0.000 20.00 30 7  4 7 7  4 7 0.25  0.25  21 0.5 19
i 4 0.000 20.00 30 1  1 9 1  1 9 0     0     21 0.5 19

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start  dur   loud pitch ratio oct end pitch oct pan attack bright
i 6     9.000  4.500 300  7     4     6   0   0     0   0   0.06   5
i 6     9.000  4.500 300  7     4     4   0   0     0   0   0.06   5
i 6     13.500 1.500 300  11    8     6   0   0     0   0   0.06   5
i 6     13.500 1.500 300  11    8     4   0   0     0   0   0.06   5
i 6     15.000 3.000 300  3     2     6   0   0     0   0   0.06   5
i 6     15.000 3.000 300  3     2     4   0   0     0   0   0.06   5
i 6     18.000 1.500 300  5     4     6   0   0     0   0   0.06   5
i 6     18.000 1.500 300  5     4     4   0   0     0   0   0.06   5
i 6     19.500 3.000 300  11    8     6   0   0     0   0   0.06   5
i 6     19.500 3.000 300  11    8     4   0   0     0   0   0.06   5
i 6     22.500 1.500 300  1     1     6   0   0     0   0   0.06   5
i 6     22.500 1.500 300  1     1     4   0   0     0   0   0.06   5
i 6     24.000 1.500 300  5     4     6   0   0     0   0   0.06   5
i 6     24.000 1.500 300  5     4     4   0   0     0   0   0.06   5
i 6     25.500 1.500 300  11    8     6   0   0     0   0   0.06   5
i 6     25.500 1.500 300  11    8     4   0   0     0   0   0.06   5
i 6     27.000 4.500 300  9     8     6   0   0     0   0   0.06   5
i 6     27.000 4.500 300  9     8     4   0   0     0   0   0.06   5
i 6     31.500 1.500 300  3     2     5   0   0     0   0   0.06   5
i 6     31.500 1.500 300  3     2     3   0   0     0   0   0.06   5
i 6     33.000 3.000 300  7     4     5   0   0     0   0   0.06   5
i 6     33.000 3.000 300  7     4     3   0   0     0   0   0.06   5
i 6     36.000 1.500 300  21    16    5   0   0     0   0   0.06   5
i 6     36.000 1.500 300  21    16    3   0   0     0   0   0.06   5
i 6     37.500 3.000 300  3     2     5   0   0     0   0   0.06   5
i 6     37.500 3.000 300  3     2     3   0   0     0   0   0.06   5
i 6     40.500 1.500 300  5     4     5   0   0     0   0   0.06   5
i 6     40.500 1.500 300  5     4     3   0   0     0   0   0.06   5
i 6     42.000 1.500 300  21    16    5   0   0     0   0   0.06   5
i 6     42.000 1.500 300  21    16    3   0   0     0   0   0.06   5
i 6     43.500 1.500 300  3     2     5   0   0     0   0   0.06   5
i 6     43.500 1.500 300  3     2     3   0   0     0   0   0.06   5

i 6 45.000  4.500 120 5  4  6 0 0 0 0 0.05 2
i 6 45.000  4.500 120 3  2  6 0 0 0 0 0.05 2
i 6 45.000  4.500 300 7  4  6 0 0 0 0 0.05 2
i 6 45.000  4.500 300 7  4  5 0 0 0 0 0.05 2
i 6 49.500  1.500 120 11 8  5 0 0 0 0 0.05 2
i 6 49.500  1.500 120 1  1  6 0 0 0 0 0.05 2
i 6 49.500  1.500 120 5  4  6 0 0 0 0 0.05 2
i 6 49.500  1.500 300 11 8  6 0 0 0 0 0.05 2
i 6 49.500  1.500 300 11 8  5 0 0 0 0 0.05 2
i 6 51.000  3.000 120 3  2  5 0 0 0 0 0.05 2
i 6 51.000  3.000 120 7  4  5 0 0 0 0 0.05 2
i 6 51.000  3.000 120 5  4  6 0 0 0 0 0.05 2
i 6 51.000  3.000 300 3  2  6 0 0 0 0 0.05 2
i 6 51.000  3.000 300 3  2  5 0 0 0 0 0.05 2
i 6 54.000  1.500 120 5  4  5 0 0 0 0 0.05 2
i 6 54.000  1.500 120 3  2  5 0 0 0 0 0.05 2
i 6 54.000  1.500 120 1  1  6 0 0 0 0 0.05 2
i 6 54.000  1.500 300 5  4  6 0 0 0 0 0.05 2
i 6 54.000  1.500 300 5  4  5 0 0 0 0 0.05 2
i 6 55.500  3.000 120 11 8  5 0 0 0 0 0.05 2
i 6 55.500  3.000 120 1  1  6 0 0 0 0 0.05 2
i 6 55.500  3.000 120 5  4  6 0 0 0 0 0.05 2
i 6 55.500  3.000 300 11 8  6 0 0 0 0 0.05 2
i 6 55.500  3.000 300 11 8  5 0 0 0 0 0.05 2
i 6 58.500  1.500 300 1  1  5 0 0 0 0 0.05 2
i 6 58.500  1.500 300 1  1  6 0 0 0 0 0.05 2
i 6 60.000  1.500 300 5  4  5 0 0 0 0 0.05 2
i 6 60.000  1.500 300 5  4  6 0 0 0 0 0.05 2
i 6 61.500  1.500 300 11 8  5 0 0 0 0 0.05 2
i 6 61.500  1.500 300 11 8  6 0 0 0 0 0.05 2
i 6 63.000  4.500 120 9  8  5 0 0 0 0 0.05 2
i 6 63.000  4.500 120 3  2  5 0 0 0 0 0.05 2
i 6 63.000  4.500 120 7  4  5 0 0 0 0 0.05 2
i 6 63.000  4.500 300 9  8  6 0 0 0 0 0.05 2
i 6 63.000  4.500 300 9  8  5 0 0 0 0 0.05 2
i 6 67.500  1.500 120 3  2  4 0 0 0 0 0.05 2
i 6 67.500  4.500 120 7  4  4 0 0 0 0 0.05 2
i 6 67.500  1.500 120 5  4  5 0 0 0 0 0.05 2
i 6 67.500  1.500 300 3  2  4 0 0 0 0 0.05 2
i 6 67.500  1.500 300 3  2  5 0 0 0 0 0.05 2
i 6 69.000  3.000 120 9  8  5 0 0 0 0 0.05 2
i 6 69.000  3.000 120 3  2  5 0 0 0 0 0.05 2
i 6 69.000  3.000 300 7  4  5 0 0 0 0 0.05 2
i 6 69.000  3.000 300 7  4  4 0 0 0 0 0.05 2
i 6 72.000  1.500 120 21 16 4 0 0 0 0 0.05 2
i 6 72.000  1.500 120 7  4  4 0 0 0 0 0.05 2
i 6 72.000  1.500 120 9  8  5 0 0 0 0 0.05 2
i 6 72.000  1.500 300 21 16 5 0 0 0 0 0.05 2
i 6 72.000  1.500 300 21 16 4 0 0 0 0 0.05 2
i 6 73.500  3.000 120 3  2  4 0 0 0 0 0.05 2
i 6 73.500  3.000 120 1  1  5 0 0 0 0 0.05 2
i 6 73.500  4.500 120 5  4  5 0 0 0 0 0.05 2
i 6 73.500  3.000 300 3  2  4 0 0 0 0 0.05 2
i 6 73.500  3.000 300 3  2  5 0 0 0 0 0.05 2
i 6 76.500  1.500 300 5  4  4 0 0 0 0 0.05 2
i 6 76.500  1.500 300 5  4  5 0 0 0 0 0.05 2
i 6 78.000  1.500 300 21 16 4 0 0 0 0 0.05 2
i 6 78.000  1.500 300 21 16 5 0 0 0 0 0.05 2
i 6 79.500  1.500 300 3  2  4 0 0 0 0 0.05 2
i 6 79.500  1.500 300 3  2  5 0 0 0 0 0.05 2
i 6 81.000  4.500 120 7  4  5 0 0 0 0 0.05 2
i 6 81.000  4.500 120 5  4  6 0 0 0 0 0.05 2
i 6 81.000  4.500 120 3  2  6 0 0 0 0 0.05 2
i 6 81.000  4.500 300 7  4  6 0 0 0 0 0.05 2
i 6 81.000  4.500 300 7  4  5 0 0 0 0 0.05 2
i 6 85.500  1.500 120 11 8  5 0 0 0 0 0.05 2
i 6 85.500  1.500 120 1  1  6 0 0 0 0 0.05 2
i 6 85.500  1.500 120 5  4  6 0 0 0 0 0.05 2
i 6 85.500  1.500 300 11 8  6 0 0 0 0 0.05 2
i 6 85.500  1.500 300 11 8  5 0 0 0 0 0.05 2
i 6 87.000  3.000 120 3  2  5 0 0 0 0 0.05 2
i 6 87.000  3.000 120 7  4  5 0 0 0 0 0.05 2
i 6 87.000  3.000 120 5  4  6 0 0 0 0 0.05 2
i 6 87.000  3.000 300 3  2  6 0 0 0 0 0.05 2
i 6 87.000  3.000 300 3  2  5 0 0 0 0 0.05 2
i 6 90.000  1.500 120 5  4  5 0 0 0 0 0.05 2
i 6 90.000  1.500 120 3  2  5 0 0 0 0 0.05 2
i 6 90.000  1.500 120 1  1  6 0 0 0 0 0.05 2
i 6 90.000  1.500 300 5  4  5 0 0 0 0 0.05 2
i 6 90.000  1.500 300 5  4  6 0 0 0 0 0.05 2
i 6 91.500  3.000 120 11 8  5 0 0 0 0 0.05 2
i 6 91.500  3.000 120 1  1  6 0 0 0 0 0.05 2
i 6 91.500  3.000 120 5  4  6 0 0 0 0 0.05 2
i 6 91.500  3.000 300 11 8  5 0 0 0 0 0.05 2
i 6 91.500  3.000 300 11 8  6 0 0 0 0 0.05 2
i 6 94.500  3.000 120 7  4  5 0 0 0 0 0.05 2
i 6 94.500  0.500 120 5  4  6 0 0 0 0 0.05 2
i 6 94.500  0.500 120 3  2  6 0 0 0 0 0.05 2
i 6 94.500  3.000 300 7  4  5 0 0 0 0 0.05 2
i 6 94.500  3.000 300 7  4  6 0 0 0 0 0.05 2
i 6 97.500  1.500 120 11 8  5 0 0 0 0 0.05 2
i 6 97.500  1.500 120 1  1  6 0 0 0 0 0.05 2
i 6 97.500  1.500 120 5  4  6 0 0 0 0 0.05 2
i 6 97.500  1.500 300 11 8  5 0 0 0 0 0.05 2
i 6 97.500  1.500 300 11 8  6 0 0 0 0 0.05 2
i 6 99.000  4.500 120 3  2  5 0 0 0 0 0.05 2
i 6 99.000  3.000 120 7  4  5 0 0 0 0 0.05 2
i 6 99.000  4.500 120 5  4  6 0 0 0 0 0.05 2
i 6 99.000  3.000 300 3  2  5 0 0 0 0 0.05 2
i 6 99.000  3.000 300 3  2  6 0 0 0 0 0.05 2
i 6 102.000 1.500 120 5  4  5 0 0 0 0 0.05 2
i 6 102.000 1.500 120 1  1  6 0 0 0 0 0.05 2
i 6 102.000 1.500 120 3  2  5 0 0 0 0 0.05 2
i 6 102.000 1.500 300 5  4  5 0 0 0 0 0.05 2
i 6 102.000 1.500 300 5  4  6 0 0 0 0 0.05 2
i 6 103.500 3.000 120 11 8  5 0 0 0 0 0.05 2
i 6 103.500 3.000 120 1  1  6 0 0 0 0 0.05 2
i 6 103.500 3.000 120 5  4  6 0 0 0 0 0.05 2
i 6 103.500 3.000 300 11 8  5 0 0 0 0 0.05 2
i 6 103.500 3.000 300 11 8  6 0 0 0 0 0.05 2
i 6 106.500 1.500 120 1  1  5 0 0 0 0 0.05 2
i 6 106.500 1.500 120 5  4  5 0 0 0 0 0.05 2
i 6 106.500 1.500 120 3  2  5 0 0 0 0 0.05 2
i 6 106.500 1.500 300 1  1  5 0 0 0 0 0.05 2
i 6 106.500 1.500 300 1  1  6 0 0 0 0 0.05 2

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan  attack bright
i 15    108.000 1.500 40   7     4     5   0   0     0   -0.8 0      5
i 15    108.000 1.500 40   5     4     6   0   0     0   -0.8 0      5
i 15    108.000 1.500 40   11    8     6   0   0     0   -0.8 0      5
i 15    108.000 1.500 40   3     2     6   0   0     0   -0.8 0      5
i 15    108.000 1.500 40   7     4     6   0   0     0   -0.8 0      5
i 15    109.500 0.500 40   1     1     6   0   0     0   0.8  0      5
i 15    109.500 0.500 40   5     4     6   0   0     0   0.8  0      5
i 15    109.500 0.500 40   11    8     6   0   0     0   0.8  0      5
i 15    109.500 0.500 40   3     2     6   0   0     0   0.8  0      5
i 15    109.500 0.500 40   1     1     7   0   0     0   0.8  0      5
i 15    110.500 0.500 40   7     4     5   0   0     0   -0.8 0      5
i 15    110.500 0.500 40   5     4     6   0   0     0   -0.8 0      5
i 15    110.500 0.500 40   11    8     6   0   0     0   -0.8 0      5
i 15    110.500 0.500 40   3     2     6   0   0     0   -0.8 0      5
i 15    110.500 0.500 40   7     4     6   0   0     0   -0.8 0      5
i 15    112.000 0.500 40   7     4     5   0   0     0   -0.8 0      5
i 15    112.000 0.500 40   5     4     6   0   0     0   -0.8 0      5
i 15    112.000 0.500 40   11    8     6   0   0     0   -0.8 0      5
i 15    112.000 0.500 40   3     2     6   0   0     0   -0.8 0      5
i 15    112.000 0.500 40   7     4     6   0   0     0   -0.8 0      5
i 15    113.000 0.500 40   1     1     6   0   0     0   0.8  0      5
i 15    113.000 0.500 40   5     4     6   0   0     0   0.8  0      5
i 15    113.000 0.500 40   11    8     6   0   0     0   0.8  0      5
i 15    113.000 0.500 40   3     2     6   0   0     0   0.8  0      5
i 15    113.000 0.500 40   1     1     7   0   0     0   0.8  0      5
i 15    114.000 1.500 40   7     4     5   0   0     0   -0.8 0      5
i 15    114.000 1.500 40   5     4     6   0   0     0   -0.8 0      5
i 15    114.000 1.500 40   11    8     6   0   0     0   -0.8 0      5
i 15    114.000 1.500 40   3     2     6   0   0     0   -0.8 0      5
i 15    114.000 1.500 40   7     4     6   0   0     0   -0.8 0      5
i 15    115.500 0.500 40   1     1     6   0   0     0   0.8  0      5
i 15    115.500 0.500 40   5     4     6   0   0     0   0.8  0      5
i 15    115.500 0.500 40   11    8     6   0   0     0   0.8  0      5
i 15    115.500 0.500 40   3     2     6   0   0     0   0.8  0      5
i 15    115.500 0.500 40   1     1     7   0   0     0   0.8  0      5
i 15    116.500 0.500 40   7     4     5   0   0     0   -0.8 0      5
i 15    116.500 0.500 40   5     4     6   0   0     0   -0.8 0      5
i 15    116.500 0.500 40   11    8     6   0   0     0   -0.8 0      5
i 15    116.500 0.500 40   3     2     6   0   0     0   -0.8 0      5
i 15    116.500 0.500 40   7     4     6   0   0     0   -0.8 0      5
i 15    118.000 0.500 40   1     1     6   0   0     0   0.8  0      5
i 15    118.000 0.500 40   5     4     6   0   0     0   0.8  0      5
i 15    118.000 0.500 40   11    8     6   0   0     0   0.8  0      5
i 15    118.000 0.500 40   3     2     6   0   0     0   0.8  0      5
i 15    118.000 0.500 40   1     1     7   0   0     0   0.8  0      5
i 15    119.000 0.500 40   7     4     5   0   0     0   0    0      5
i 15    119.000 0.500 40   5     4     6   0   0     0   0    0      5
i 15    119.000 0.500 40   11    8     6   0   0     0   0    0      5
i 15    119.000 0.500 40   3     2     6   0   0     0   0    0      5
i 15    119.000 0.500 40   7     4     6   0   0     0   0    0      5
i 15    120.000 0.500 40   3     2     5   0   0     0   -0.8 0      5
i 15    120.000 0.500 40   1     1     6   0   0     0   -0.8 0      5
i 15    120.000 0.500 40   5     4     6   0   0     0   -0.8 0      5
i 15    120.000 0.500 40   11    8     6   0   0     0   -0.8 0      5
i 15    120.000 0.500 40   3     2     6   0   0     0   -0.8 0      5
i 15    121.000 1.500 40   1     1     6   0   0     0   -0.2 0      5
i 15    121.000 1.500 40   1     1     7   0   0     0   -0.2 0      5
i 15    122.500 0.500 40   1     1     6   0   0     0   -0.2 0      5
i 15    122.500 0.500 40   1     1     7   0   0     0   -0.2 0      5
i 15    124.000 0.500 40   1     1     6   0   0     0   -0.2 0      5
i 15    124.000 0.500 40   1     1     7   0   0     0   -0.2 0      5
i 15    126.500 0.500 25   1     1     6   0   0     0   -0.2 0      5
i 15    126.500 0.500 25   1     1     7   0   0     0   -0.2 0      5

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 7     0.000   0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     0.500   0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     1.000   0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     1.500   0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     2.000   0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     2.500   0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     3.000   0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     3.500   0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     4.000   0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     4.500   0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     5.000   0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     5.500   0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     6.000   0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     6.500   0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     7.000   0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     7.500   0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     8.000   0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     8.500   0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     9.000   0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     9.500   0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     10.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     10.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     11.000  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     11.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     12.000  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     12.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     13.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     13.500  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     14.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     14.500  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     15.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     15.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     16.000  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     16.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     17.000  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     17.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     18.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     18.500  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     19.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     19.500  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     20.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     20.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     21.000  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     21.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     22.000  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     22.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     23.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     23.500  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     24.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     24.500  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     25.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     25.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     26.000  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     26.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     27.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     27.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     28.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     28.500  0.500 64   7     4     5   0   0     0   1   0.02   4
i 7     29.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     29.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     30.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     30.500  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     31.000  0.500 64   7     4     5   0   0     0   1   0.02   4
i 7     31.500  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     32.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     32.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     33.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     33.500  0.500 64   7     4     5   0   0     0   1   0.02   4
i 7     34.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     34.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     35.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     35.500  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     36.000  0.500 64   7     4     5   0   0     0   1   0.02   4
i 7     36.500  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     37.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     37.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     38.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     38.500  0.500 64   7     4     5   0   0     0   1   0.02   4
i 7     39.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     39.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     40.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     40.500  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     41.000  0.500 64   7     4     5   0   0     0   1   0.02   4
i 7     41.500  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     42.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     42.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     43.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     43.500  0.500 64   7     4     5   0   0     0   1   0.02   4
i 7     44.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     44.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     45.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     45.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     46.000  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     46.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     47.000  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     47.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     48.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     48.500  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     49.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     49.500  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     50.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     50.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     51.000  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     51.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     52.000  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     52.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     53.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     53.500  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     54.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     54.500  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     55.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     55.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     56.000  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     56.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     57.000  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     57.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     58.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     58.500  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     59.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     59.500  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     60.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     60.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     61.000  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     61.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     62.000  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     62.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     63.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     63.500  0.500 64   7     4     5   0   0     0   1   0.02   4
i 7     64.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     64.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     65.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     65.500  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     66.000  0.500 64   7     4     5   0   0     0   1   0.02   4
i 7     66.500  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     67.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     67.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     68.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     68.500  0.500 64   7     4     5   0   0     0   1   0.02   4
i 7     69.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     69.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     70.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     70.500  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     71.000  0.500 64   7     4     5   0   0     0   1   0.02   4
i 7     71.500  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     72.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     72.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     73.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     73.500  0.500 64   7     4     5   0   0     0   1   0.02   4
i 7     74.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     74.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     75.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     75.500  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     76.000  0.500 64   7     4     5   0   0     0   1   0.02   4
i 7     76.500  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     77.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     77.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     78.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     78.500  0.500 64   7     4     5   0   0     0   1   0.02   4
i 7     79.000  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     79.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     80.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     80.500  0.500 64   3     2     5   0   0     0   1   0.02   4
i 7     81.000  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     81.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     82.000  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     82.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     83.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     83.500  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     84.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     84.500  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     85.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     85.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     86.000  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     86.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     87.000  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     87.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     88.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     88.500  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     89.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     89.500  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     90.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     90.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     91.000  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     91.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     92.000  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     92.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     93.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     93.500  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     94.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     94.500  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     95.000  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     95.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     96.000  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     96.500  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     97.000  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     97.500  0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     98.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     98.500  0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     99.000  0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     99.500  0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     100.000 0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     100.500 0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     101.000 0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     101.500 0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     102.000 0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     102.500 0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     103.000 0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     103.500 0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     104.000 0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     104.500 0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     105.000 0.500 64   1     1     6   0   0     0   1   0.02   4
i 7     105.500 0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     106.000 0.500 64   11    8     6   0   0     0   1   0.02   4
i 7     106.500 0.500 64   5     4     6   0   0     0   1   0.02   4
i 7     107.000 0.500 64   3     2     6   0   0     0   1   0.02   4
i 7     107.500 0.500 64   1     1     6   0   0     0   1   0.02   4

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 7     0.000   0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     0.750   0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     1.500   0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     2.000   0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     2.500   0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     3.250   0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     4.000   0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     4.500   0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     5.000   0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     5.750   0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     6.500   0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     7.000   0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     7.500   0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     8.250   0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     9.000   0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     9.500   0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     10.000  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     10.750  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     11.500  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     12.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     12.500  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     13.250  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     14.000  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     14.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     15.000  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     15.750  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     16.500  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     17.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     17.500  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     18.250  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     19.000  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     19.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     20.000  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     20.750  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     21.500  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     22.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     22.500  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     23.250  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     24.000  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     24.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     25.000  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     25.750  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     26.500  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     27.000  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     27.500  0.750 64   3     2     4   0   0     0   1   0.02   4
i 7     28.250  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     29.000  0.500 64   7     4     4   0   0     0   1   0.02   4
i 7     29.500  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     30.000  0.750 64   3     2     4   0   0     0   1   0.02   4
i 7     30.750  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     31.500  0.500 64   7     4     4   0   0     0   1   0.02   4
i 7     32.000  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     32.500  0.750 64   3     2     4   0   0     0   1   0.02   4
i 7     33.250  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     34.000  0.500 64   7     4     4   0   0     0   1   0.02   4
i 7     34.500  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     35.000  0.750 64   3     2     4   0   0     0   1   0.02   4
i 7     35.750  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     36.500  0.500 64   7     4     4   0   0     0   1   0.02   4
i 7     37.000  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     37.500  0.750 64   3     2     4   0   0     0   1   0.02   4
i 7     38.250  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     39.000  0.500 64   7     4     4   0   0     0   1   0.02   4
i 7     39.500  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     40.000  0.750 64   3     2     4   0   0     0   1   0.02   4
i 7     40.750  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     41.500  0.500 64   7     4     4   0   0     0   1   0.02   4
i 7     42.000  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     42.500  0.750 64   3     2     4   0   0     0   1   0.02   4
i 7     43.000  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     43.750  0.500 64   7     4     4   0   0     0   1   0.02   4
i 7     44.500  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     45.000  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     45.750  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     46.500  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     47.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     47.500  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     48.250  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     49.000  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     49.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     50.000  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     50.750  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     51.500  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     52.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     52.500  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     53.250  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     54.000  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     54.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     55.000  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     55.750  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     56.500  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     57.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     57.500  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     58.250  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     59.000  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     59.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     60.000  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     60.750  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     61.500  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     62.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     62.500  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     63.250  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     64.000  0.500 64   7     4     4   0   0     0   1   0.02   4
i 7     64.500  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     65.000  0.750 64   3     2     4   0   0     0   1   0.02   4
i 7     65.750  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     66.500  0.500 64   7     4     4   0   0     0   1   0.02   4
i 7     67.000  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     67.500  0.750 64   3     2     4   0   0     0   1   0.02   4
i 7     68.250  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     69.000  0.500 64   7     4     4   0   0     0   1   0.02   4
i 7     69.500  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     70.000  0.750 64   3     2     4   0   0     0   1   0.02   4
i 7     70.750  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     71.500  0.500 64   7     4     4   0   0     0   1   0.02   4
i 7     72.000  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     72.500  0.750 64   3     2     4   0   0     0   1   0.02   4
i 7     73.250  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     74.000  0.500 64   7     4     4   0   0     0   1   0.02   4
i 7     74.500  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     75.000  0.750 64   3     2     4   0   0     0   1   0.02   4
i 7     75.750  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     76.500  0.500 64   7     4     4   0   0     0   1   0.02   4
i 7     77.000  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     77.500  0.750 64   3     2     4   0   0     0   1   0.02   4
i 7     78.250  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     79.000  0.500 64   7     4     4   0   0     0   1   0.02   4
i 7     79.500  0.500 64   5     4     4   0   0     0   1   0.02   4
i 7     80.000  0.750 64   3     2     4   0   0     0   1   0.02   4
i 7     80.750  0.750 64   1     1     5   0   0     0   1   0.02   4
i 7     81.500  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     82.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     82.500  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     83.250  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     84.000  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     84.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     85.000  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     85.750  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     86.500  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     87.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     87.500  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     88.250  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     89.000  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     89.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     90.000  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     90.750  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     91.500  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     92.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     92.500  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     93.250  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     94.000  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     94.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     95.000  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     95.750  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     96.500  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     97.000  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     97.500  0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     98.250  0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     99.000  0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     99.500  0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     100.000 0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     100.750 0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     101.500 0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     102.000 0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     102.500 0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     103.250 0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     104.000 0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     104.500 0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     105.000 0.750 64   3     2     5   0   0     0   1   0.02   4
i 7     105.750 0.750 64   7     4     5   0   0     0   1   0.02   4
i 7     106.500 0.500 64   11    8     5   0   0     0   1   0.02   4
i 7     107.000 0.500 64   5     4     5   0   0     0   1   0.02   4
i 7     107.500 0.750 64   3     2     5   0   0     0   1   0.02   4

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan  attack bright
i 8     0.000   0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     0.500   0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     1.000   0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     1.500   0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     2.000   0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     2.500   0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     3.000   0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     3.500   0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     4.000   0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     4.500   0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     5.000   0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     5.500   0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     6.000   0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     6.500   0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     7.000   0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     7.500   0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     8.000   0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     8.500   0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     9.000   0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     9.500   0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     10.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     10.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     11.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     11.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     12.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     12.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     13.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     13.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     14.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     14.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     15.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     15.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     16.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     16.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     17.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     17.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     18.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     18.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     19.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     19.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     20.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     20.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     21.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     21.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     22.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     22.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     23.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     23.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     24.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     24.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     25.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     25.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     26.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     26.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     27.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     27.500  0.500 64   1     1     3   0   0     0   -0.8 0.02   4
i 8     28.000  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     28.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     29.000  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     29.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     30.000  0.500 64   1     1     3   0   0     0   -0.8 0.02   4
i 8     30.500  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     31.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     31.500  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     32.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     32.500  0.500 64   1     1     3   0   0     0   -0.8 0.02   4
i 8     33.000  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     33.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     34.000  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     34.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     35.000  0.500 64   1     1     3   0   0     0   -0.8 0.02   4
i 8     35.500  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     36.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     36.500  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     37.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     37.500  0.500 64   1     1     3   0   0     0   -0.8 0.02   4
i 8     38.000  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     38.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     39.000  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     39.500  0.500 64   9     8     4   0   0     0   -0.8 0.02   4
i 8     45.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     45.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     46.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     46.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     47.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     47.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     48.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     48.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     49.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     49.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     50.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     50.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     51.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     51.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     52.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     52.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     53.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     53.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     54.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     54.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     55.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     55.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     56.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     56.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     57.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     57.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     58.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     58.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     59.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     59.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     60.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     60.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     61.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     61.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     62.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     62.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     63.000  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     63.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     64.000  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     64.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     65.000  0.500 64   1     1     3   0   0     0   -0.8 0.02   4
i 8     65.500  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     66.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     66.500  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     67.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     67.500  0.500 64   1     1     3   0   0     0   -0.8 0.02   4
i 8     68.000  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     68.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     69.000  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     69.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     70.000  0.500 64   1     1     3   0   0     0   -0.8 0.02   4
i 8     70.500  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     71.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     71.500  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     72.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     72.500  0.500 64   1     1     3   0   0     0   -0.8 0.02   4
i 8     73.000  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     73.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     74.000  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     74.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     75.000  0.500 64   9     8     3   0   0     0   -0.8 0.02   4
i 8     75.500  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     76.000  0.500 64   9     8     4   0   0     0   -0.8 0.02   4
i 8     76.500  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     77.000  0.500 64   9     8     4   0   0     0   -0.8 0.02   4
i 8     77.500  0.500 64   9     8     3   0   0     0   -0.8 0.02   4
i 8     78.000  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     78.500  0.500 64   9     8     4   0   0     0   -0.8 0.02   4
i 8     79.000  0.500 64   3     2     3   0   0     0   -0.8 0.02   4
i 8     79.500  0.500 64   9     8     4   0   0     0   -0.8 0.02   4
i 8     80.000  0.500 64   9     8     3   0   0     0   -0.8 0.02   4
i 8     80.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     81.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     81.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     82.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     82.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     83.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     83.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     84.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     84.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     85.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     85.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     86.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     86.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     87.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     87.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     88.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     88.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     89.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     89.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     90.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     90.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     91.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     91.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     92.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     92.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     93.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     93.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     94.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     94.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     95.000  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     95.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     96.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     96.500  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     97.000  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     97.500  0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     98.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     98.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     99.000  0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     99.500  0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     100.000 0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     100.500 0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     101.000 0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     101.500 0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     102.000 0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     102.500 0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     103.000 0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     103.500 0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     104.000 0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     104.500 0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     105.000 0.500 64   1     1     4   0   0     0   -0.8 0.02   4
i 8     105.500 0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     106.000 0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     106.500 0.500 64   3     2     4   0   0     0   -0.8 0.02   4
i 8     107.000 0.500 64   1     1     5   0   0     0   -0.8 0.02   4
i 8     107.500 0.500 64   1     1     4   0   0     0   -0.8 0.02   4

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start  dur   loud pitch ratio oct end pitch oct pan attack bright
i 6     0.000  27.00 200  1     1     3   0   0     0   0   0.1    5
i 9     0.000  27.00 100  1     1     4   0   0     0   0   0.1    5
i 6     27.000 12.00 200  1     1     4   0   0     0   0   0.1    5
i 6     27.000 12.00 200  1     1     3   0   0     0   0   0.1    5
i 6     39.000 6.000 200  9     8     4   0   0     0   0   0.1    5
i 6     39.000 6.000 200  9     8     3   0   0     0   0   0.1    5
i 6     45.000 18.00 200  1     1     3   0   0     0   0   0.1    5
i 6     45.000 18.00 200  1     1     4   0   0     0   0   0.1    5
i 6     63.000 12.00 200  1     1     4   0   0     0   0   0.1    5
i 6     63.000 12.00 200  1     1     3   0   0     0   0   0.1    5
i 6     75.000 6.000 200  9     8     4   0   0     0   0   0.1    5
i 6     75.000 6.000 200  9     8     3   0   0     0   0   0.1    5

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 15    81.000  1.500 90   1     1     3   0   0     0   0   0      5
i 15    81.000  1.500 90   1     1     4   0   0     0   0   0      5
i 15    82.500  1.500 90   3     2     3   0   0     0   0   0      5
i 15    82.500  1.500 90   3     2     4   0   0     0   0   0      5
i 15    84.000  3.000 90   11    8     3   0   0     0   0   0      5
i 15    84.000  3.000 90   11    8     4   0   0     0   0   0      5
i 15    87.000  1.500 90   21    16    3   0   0     0   0   0      5
i 15    87.000  1.500 90   21    16    4   0   0     0   0   0      5
i 15    88.500  3.000 90   5     4     3   0   0     0   0   0      5
i 15    88.500  3.000 90   5     4     4   0   0     0   0   0      5
i 15    91.500  1.500 90   19    16    3   0   0     0   0   0      5
i 15    91.500  1.500 90   19    16    4   0   0     0   0   0      5
i 15    93.000  1.500 90   9     8     3   0   0     0   0   0      5
i 15    93.000  1.500 90   9     8     4   0   0     0   0   0      5
i 15    94.500  1.500 90   1     1     3   0   0     0   0   0      5
i 15    94.500  1.500 90   1     1     4   0   0     0   0   0      5
i 15    96.000  1.500 90   3     2     3   0   0     0   0   0      5
i 15    96.000  1.500 90   3     2     4   0   0     0   0   0      5
i 15    97.500  3.000 90   11    8     3   0   0     0   0   0      5
i 15    97.500  3.000 90   11    8     4   0   0     0   0   0      5
i 15    100.500 1.500 90   21    16    3   0   0     0   0   0      5
i 15    100.500 1.500 90   21    16    4   0   0     0   0   0      5
i 15    102.000 3.000 90   5     4     3   0   0     0   0   0      5
i 15    102.000 3.000 90   5     4     4   0   0     0   0   0      5
i 15    105.000 1.500 90   19    16    3   0   0     0   0   0      5
i 15    105.000 1.500 90   19    16    4   0   0     0   0   0      5
i 15    106.500 1.500 90   9     8     3   0   0     0   0   0      5
i 15    106.500 1.500 90   9     8     4   0   0     0   0   0      5

i 15 108.000 1.500 56 1 1 3 0 0 0 -0.6 0 5
i 15 108.000 1.500 56 1 1 4 0 0 0 -0.6 0 5
i 15 109.500 0.500 56 7 4 2 0 0 0 0.6  0 5
i 15 109.500 0.500 56 7 4 3 0 0 0 0.6  0 5
i 15 110.500 0.500 56 1 1 3 0 0 0 -0.6 0 5
i 15 110.500 0.500 56 1 1 4 0 0 0 -0.6 0 5
i 15 112.000 0.500 56 1 1 3 0 0 0 -0.6 0 5
i 15 112.000 0.500 56 1 1 4 0 0 0 -0.6 0 5
i 15 113.000 0.500 56 7 4 2 0 0 0 0.6  0 5
i 15 113.000 0.500 56 7 4 3 0 0 0 0.6  0 5
i 15 114.000 1.500 56 1 1 3 0 0 0 -0.6 0 5
i 15 114.000 1.500 56 1 1 4 0 0 0 -0.6 0 5
i 15 115.500 0.500 56 7 4 2 0 0 0 0.6  0 5
i 15 115.500 0.500 56 7 4 3 0 0 0 0.6  0 5
i 15 116.500 0.500 56 1 1 3 0 0 0 -0.6 0 5
i 15 116.500 0.500 56 1 1 4 0 0 0 -0.6 0 5
i 15 118.000 0.500 56 7 4 2 0 0 0 0.6  0 5
i 15 118.000 0.500 56 7 4 3 0 0 0 0.6  0 5
i 15 119.000 0.500 56 1 1 3 0 0 0 0.6  0 5
i 15 119.000 0.500 56 1 1 4 0 0 0 0.6  0 5
i 15 120.000 0.500 56 9 8 3 0 0 0 0.6  0 5
i 15 120.000 0.500 56 9 8 4 0 0 0 0.6  0 5
i 15 121.000 1.500 56 1 1 4 0 0 0 0    0 5
i 15 121.000 1.500 56 1 1 5 0 0 0 0    0 5
i 15 122.500 0.500 56 1 1 4 0 0 0 0    0 5
i 15 122.500 0.500 56 1 1 5 0 0 0 0    0 5
i 15 124.000 0.500 56 1 1 4 0 0 0 0    0 5
i 15 124.000 0.500 56 1 1 5 0 0 0 0    0 5

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 9     126.500 1.900 60   1     1     3   0   0     0   0   0.02   5
i 9     126.500 1.900 60   1     1     4   0   0     0   0   0.02   5

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 10    0.000   0.125 84   7     4     8   0   0     0   0   2.5    2
i 10    0.000   0.500 100  7     4     5   0   0     0   0   1      2
i 10    0.125   0.125 84   11    8     8   0   0     0   0   2.5    2
i 10    0.250   0.125 84   1     1     8   0   0     0   0   2.5    2
i 10    0.375   0.125 84   7     4     8   0   0     0   0   2.5    2
i 10    0.500   0.125 84   3     2     8   0   0     0   0   2.5    2
i 10    0.500   0.500 100  1     1     6   0   0     0   0   1      2
i 10    0.625   0.125 84   7     4     8   0   0     0   0   2.5    2
i 10    0.750   0.125 84   1     1     8   0   0     0   0   2.5    2
i 10    0.875   0.125 84   9     8     8   0   0     0   0   2.5    2
i 10    1.000   0.125 82   11    8     8   0   0     0   0   2.5    2
i 10    1.000   0.500 100  5     4     6   0   0     0   0   1      2
i 10    1.125   0.125 82   3     2     8   0   0     0   0   2.5    2
i 10    1.250   0.125 82   11    8     8   0   0     0   0   2.5    2
i 10    1.375   0.125 82   1     1     8   0   0     0   0   2.5    2
i 10    1.500   0.500 100  1     1     6   0   0     0   0   1      2
i 10    1.625   0.125 82   7     4     8   0   0     0   0   2.5    2
i 10    1.750   0.125 82   3     2     8   0   0     0   0   2.5    2
i 10    1.875   0.125 82   9     8     8   0   0     0   0   2.5    2
i 10    2.000   0.125 80   11    8     8   0   0     0   0   2.5    2
i 10    2.000   0.500 100  11    8     6   0   0     0   0   1      2
i 10    2.125   0.125 80   1     1     8   0   0     0   0   2.5    2
i 10    2.375   0.125 80   3     2     8   0   0     0   0   2.5    2
i 10    2.500   0.166 80   9     8     8   0   0     0   0   2.5    2
i 10    2.500   0.500 100  7     4     5   0   0     0   0   1      2
i 10    2.666   0.167 80   1     1     8   0   0     0   0   2.5    2
i 10    2.833   0.167 80   11    8     8   0   0     0   0   2.5    2
i 10    3.000   0.143 78   1     1     8   0   0     0   0   2.5    2
i 10    3.000   0.500 100  1     1     6   0   0     0   0   1      2
i 10    3.143   0.143 78   9     8     8   0   0     0   0   2.5    2
i 10    3.285   0.143 78   1     1     8   0   0     0   0   2.5    2
i 10    3.428   0.144 78   9     8     8   0   0     0   0   2.5    2
i 10    3.500   0.500 100  5     4     6   0   0     0   0   1      2
i 10    3.571   0.143 78   7     4     8   0   0     0   0   2.5    2
i 10    3.714   0.143 78   3     2     8   0   0     0   0   2.5    2
i 10    3.856   0.144 78   7     4     8   0   0     0   0   2.5    2
i 10    4.000   0.500 100  1     1     6   0   0     0   0   1      2
i 10    4.166   0.167 76   7     4     8   0   0     0   0   2.5    2
i 10    4.333   0.166 76   9     8     8   0   0     0   0   2.5    2
i 10    4.500   0.500 100  11    8     6   0   0     0   0   1      2
i 10    4.666   0.167 76   11    8     8   0   0     0   0   2.5    2
i 10    4.833   0.167 76   1     1     8   0   0     0   0   2.5    2
i 10    5.000   0.500 100  7     4     5   0   0     0   0   1      2
i 10    5.166   0.167 74   7     4     8   0   0     0   0   2.5    2
i 10    5.500   0.199 74   11    8     8   0   0     0   0   2.5    2
i 10    5.500   0.500 100  1     1     6   0   0     0   0   1      2
i 10    5.699   0.200 74   1     1     8   0   0     0   0   2.5    2
i 10    5.899   0.200 74   3     2     8   0   0     0   0   2.5    2
i 10    6.000   0.500 100  5     4     6   0   0     0   0   1      2
i 10    6.100   0.200 72   9     8     8   0   0     0   0   2.5    2
i 10    6.300   0.200 72   11    8     8   0   0     0   0   2.5    2
i 10    6.500   0.199 72   1     1     8   0   0     0   0   2.5    2
i 10    6.500   0.500 100  1     1     6   0   0     0   0   1      2
i 10    6.699   0.200 72   3     2     8   0   0     0   0   2.5    2
i 10    6.899   0.200 72   9     8     8   0   0     0   0   2.5    2
i 10    7.000   0.500 100  11    8     6   0   0     0   0   1      2
i 10    7.100   0.200 70   11    8     8   0   0     0   0   2.5    2
i 10    7.500   0.199 70   1     1     8   0   0     0   0   2.5    2
i 10    7.500   0.500 100  7     4     5   0   0     0   0   1      2
i 10    7.699   0.200 70   3     2     8   0   0     0   0   2.5    2
i 10    7.899   0.200 70   11    8     8   0   0     0   0   2.5    2
i 10    8.000   0.500 100  1     1     6   0   0     0   0   1      2
i 10    8.100   0.200 68   9     8     8   0   0     0   0   2.5    2
i 10    8.300   0.200 68   7     4     8   0   0     0   0   2.5    2
i 10    8.500   0.250 68   11    8     8   0   0     0   0   2.5    2
i 10    8.500   0.500 100  5     4     6   0   0     0   0   1      2
i 10    9.000   0.250 66   7     4     8   0   0     0   0   2.5    2
i 10    9.000   0.500 100  1     1     6   0   0     0   0   1      2
i 10    9.500   0.250 66   3     2     8   0   0     0   0   2.5    2
i 10    9.500   0.500 100  11    8     6   0   0     0   0   1      2
i 10    9.750   0.250 66   7     4     8   0   0     0   0   2.5    2
i 10    10.000  0.500 100  7     4     5   0   0     0   0   1      2
i 10    10.250  0.250 64   3     2     8   0   0     0   0   2.5    2
i 10    10.500  0.500 100  1     1     6   0   0     0   0   1      2
i 10    10.750  0.250 64   7     4     8   0   0     0   0   2.5    2
i 10    11.000  0.500 100  5     4     6   0   0     0   0   1      2
i 10    11.166  0.167 62   9     8     8   0   0     0   0   2.5    2
i 10    11.499  0.167 62   11    8     8   0   0     0   0   2.5    2
i 10    11.500  0.500 100  1     1     6   0   0     0   0   1      2
i 10    11.833  0.167 62   9     8     8   0   0     0   0   2.5    2
i 10    12.000  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    12.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    13.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    13.500  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    14.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    14.500  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    15.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    15.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    16.000  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    16.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    17.000  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    17.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    18.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    18.500  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    19.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    19.500  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    20.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    20.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    21.000  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    21.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    22.000  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    22.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    23.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    23.500  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    24.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    24.500  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    25.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    25.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    26.000  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    26.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    27.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    27.500  0.500 100  9     8     5   0   0     0   0   0.75   2
i 10    28.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    28.500  0.500 100  3     2     5   0   0     0   0   0.75   2
i 10    29.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    29.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    30.000  0.500 100  9     8     5   0   0     0   0   0.75   2
i 10    30.500  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    31.000  0.500 100  3     2     5   0   0     0   0   0.75   2
i 10    31.500  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    32.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    32.500  0.500 100  9     8     5   0   0     0   0   0.75   2
i 10    33.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    33.500  0.500 100  3     2     5   0   0     0   0   0.75   2
i 10    34.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    34.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    35.000  0.500 100  9     8     5   0   0     0   0   0.75   2
i 10    35.500  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    36.000  0.500 100  3     2     5   0   0     0   0   0.75   2
i 10    36.500  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    37.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    37.500  0.500 100  9     8     5   0   0     0   0   0.75   2
i 10    38.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    38.500  0.500 100  3     2     5   0   0     0   0   0.75   2
i 10    39.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    39.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    40.000  0.500 100  9     8     5   0   0     0   0   0.75   2
i 10    40.500  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    41.000  0.500 100  3     2     5   0   0     0   0   0.75   2
i 10    41.500  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    42.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    42.500  0.500 100  9     8     5   0   0     0   0   0.75   2
i 10    43.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    43.500  0.500 100  3     2     5   0   0     0   0   0.75   2
i 10    44.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    44.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    45.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    45.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    46.000  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    46.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    47.000  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    47.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    48.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    48.500  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    49.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    49.500  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    50.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    50.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    51.000  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    51.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    52.000  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    52.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    53.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    53.500  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    54.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    54.500  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    55.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    55.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    56.000  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    56.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    57.000  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    57.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    58.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    58.500  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    59.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    59.500  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    60.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    60.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    61.000  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    61.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    62.000  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    62.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    63.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    63.500  0.500 100  3     2     5   0   0     0   0   0.75   2
i 10    64.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    64.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    65.000  0.500 100  9     8     5   0   0     0   0   0.75   2
i 10    65.500  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    66.000  0.500 100  3     2     5   0   0     0   0   0.75   2
i 10    66.500  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    67.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    67.500  0.500 100  9     8     5   0   0     0   0   0.75   2
i 10    68.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    68.500  0.500 100  3     2     5   0   0     0   0   0.75   2
i 10    69.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    69.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    70.000  0.500 100  9     8     5   0   0     0   0   0.75   2
i 10    70.500  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    71.000  0.500 100  3     2     5   0   0     0   0   0.75   2
i 10    71.500  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    72.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    72.500  0.500 100  9     8     5   0   0     0   0   0.75   2
i 10    73.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    73.500  0.500 100  3     2     5   0   0     0   0   0.75   2
i 10    74.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    74.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    75.000  0.500 100  9     8     5   0   0     0   0   0.75   2
i 10    75.500  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    76.000  0.500 100  3     2     5   0   0     0   0   0.75   2
i 10    76.500  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    77.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    77.500  0.500 100  9     8     5   0   0     0   0   0.75   2
i 10    78.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    78.500  0.500 100  3     2     5   0   0     0   0   0.75   2
i 10    79.000  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    79.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    80.000  0.500 100  9     8     5   0   0     0   0   0.75   2
i 10    80.500  0.500 100  5     4     5   0   0     0   0   0.75   2
i 10    81.000  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    81.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    82.000  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    82.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    83.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    83.500  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    84.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    84.500  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    85.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    85.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    86.000  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    86.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    87.000  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    87.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    88.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    88.500  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    89.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    89.500  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    90.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    90.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    91.000  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    91.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    92.000  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    92.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    93.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    93.500  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    94.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    94.500  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    95.000  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    95.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    96.000  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    96.500  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    97.000  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    97.500  0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    98.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    98.500  0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    99.000  0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    99.500  0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    100.000 0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    100.500 0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    101.000 0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    101.500 0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    102.000 0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    102.500 0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    103.000 0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    103.500 0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    104.000 0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    104.500 0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    105.000 0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    105.500 0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    106.000 0.500 100  5     4     6   0   0     0   0   0.75   2
i 10    106.500 0.500 100  1     1     6   0   0     0   0   0.75   2
i 10    107.000 0.500 100  11    8     6   0   0     0   0   0.75   2
i 10    107.500 0.500 100  7     4     5   0   0     0   0   0.75   2
i 10    126.500 0.125 84   7     4     7   0   0     0   0   3      2
i 10    126.625 0.125 84   11    8     7   0   0     0   0   3      2
i 10    126.750 0.125 84   1     1     7   0   0     0   0   3      2
i 10    126.875 0.125 84   7     4     7   0   0     0   0   3      2
i 10    127.000 0.125 82   3     2     7   0   0     0   0   3      2
i 10    127.125 0.125 82   7     4     7   0   0     0   0   3      2
i 10    127.250 0.125 82   1     1     7   0   0     0   0   3      2
i 10    127.375 0.125 82   9     8     7   0   0     0   0   3      2
i 10    127.500 0.125 82   11    8     7   0   0     0   0   3      2
i 10    127.625 0.125 82   3     2     7   0   0     0   0   3      2
i 10    127.750 0.125 82   11    8     7   0   0     0   0   3      2
i 10    127.875 0.125 82   1     1     7   0   0     0   0   3      2
i 10    128.125 0.125 80   7     4     7   0   0     0   0   3      2
i 10    128.250 0.125 80   3     2     7   0   0     0   0   3      2
i 10    128.375 0.125 80   9     8     7   0   0     0   0   3      2
i 10    128.500 0.125 80   11    8     7   0   0     0   0   3      2
i 10    128.625 0.125 80   1     1     7   0   0     0   0   3      2
i 10    128.875 0.125 80   3     2     7   0   0     0   0   3      2
i 10    129.000 0.166 78   9     8     7   0   0     0   0   3      2
i 10    129.166 0.167 78   1     1     7   0   0     0   0   3      2
i 10    129.333 0.167 78   11    8     7   0   0     0   0   3      2
i 10    129.500 0.143 78   1     1     7   0   0     0   0   3      2
i 10    129.643 0.143 78   9     8     7   0   0     0   0   3      2
i 10    129.785 0.143 78   1     1     7   0   0     0   0   3      2
i 10    129.928 0.144 78   9     8     7   0   0     0   0   3      2
i 10    130.071 0.143 76   7     4     7   0   0     0   0   3      2
i 10    130.214 0.143 76   3     2     7   0   0     0   0   3      2
i 10    130.356 0.144 76   7     4     7   0   0     0   0   3      2
i 10    130.666 0.167 76   7     4     7   0   0     0   0   3      2
i 10    130.833 0.166 76   9     8     7   0   0     0   0   3      2
i 10    131.166 0.167 74   11    8     7   0   0     0   0   3      2
i 10    131.333 0.167 74   1     1     7   0   0     0   0   3      2
i 10    131.666 0.167 74   7     4     7   0   0     0   0   3      2
i 10    132.000 0.199 72   11    8     7   0   0     0   0   3      2
i 10    132.199 0.200 72   1     1     7   0   0     0   0   3      2
i 10    132.399 0.200 72   3     2     7   0   0     0   0   3      2
i 10    132.600 0.200 72   9     8     7   0   0     0   0   3      2
i 10    132.800 0.200 72   11    8     7   0   0     0   0   3      2
i 10    133.000 0.199 70   1     1     7   0   0     0   0   3      2
i 10    133.199 0.200 70   3     2     7   0   0     0   0   3      2
i 10    133.399 0.200 70   9     8     7   0   0     0   0   3      2
i 10    133.600 0.200 70   11    8     7   0   0     0   0   3      2
i 10    134.000 0.199 68   1     1     7   0   0     0   0   3      2
i 10    134.199 0.200 68   3     2     7   0   0     0   0   3      2
i 10    134.399 0.200 68   11    8     7   0   0     0   0   3      2
i 10    134.600 0.200 68   9     8     7   0   0     0   0   3      2
i 10    134.800 0.200 68   7     4     7   0   0     0   0   3      2
i 10    135.000 0.250 66   11    8     7   0   0     0   0   3      2
i 10    135.500 0.250 66   7     4     7   0   0     0   0   3      2
i 10    136.000 0.250 64   3     2     7   0   0     0   0   3      2
i 10    136.250 0.250 64   7     4     7   0   0     0   0   3      2
i 10    136.750 0.250 64   3     2     7   0   0     0   0   3      2
i 10    137.250 0.250 62   7     4     7   0   0     0   0   3      2
i 10    137.666 0.167 62   9     8     7   0   0     0   0   3      2
i 10    137.999 0.167 62   11    8     7   0   0     0   0   3      2
i 10    138.333 0.167 60   9     8     7   0   0     0   0   3      2

// 1   2         3    4    5    6    7    8    9    10   11
//instr start   dur   loud pitch ratio oct end pitch oct pan
i 11    0.000   0.500 90   9     8     5   0   0     0   -0.3
i 11    0.500   0.500 64   1     1     5   0   0     0   -0.8
i 11    1.000   0.500 64   1     1     5   0   0     0   -0.8
i 11    1.500   0.500 90   9     8     5   0   0     0   -0.3
i 11    2.000   0.500 64   1     1     5   0   0     0   -0.8
i 11    2.500   0.500 90   9     8     5   0   0     0   -0.3
i 11    3.000   0.500 64   1     1     5   0   0     0   -0.8
i 11    3.500   0.500 64   1     1     5   0   0     0   -0.8
i 11    4.000   0.500 90   9     8     5   0   0     0   -0.3
i 11    4.500   0.500 64   1     1     5   0   0     0   -0.8
i 11    5.000   0.500 90   9     8     5   0   0     0   -0.3
i 11    5.500   0.500 64   1     1     5   0   0     0   -0.8
i 11    6.000   0.500 64   1     1     5   0   0     0   -0.8
i 11    6.500   0.500 90   9     8     5   0   0     0   -0.3
i 11    7.000   0.500 64   1     1     5   0   0     0   -0.8
i 11    7.500   0.500 90   9     8     5   0   0     0   -0.3
i 11    8.000   0.500 64   1     1     5   0   0     0   -0.8
i 11    8.500   0.500 64   1     1     5   0   0     0   -0.8
i 11    9.000   0.500 90   9     8     5   0   0     0   -0.3
i 11    9.500   0.500 64   1     1     5   0   0     0   -0.8
i 11    10.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    10.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    11.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    11.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    12.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    12.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    13.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    13.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    14.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    14.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    15.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    15.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    16.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    16.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    17.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    17.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    18.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    18.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    19.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    19.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    20.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    20.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    21.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    21.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    22.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    22.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    23.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    23.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    24.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    24.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    25.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    25.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    26.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    26.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    27.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    27.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    28.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    28.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    29.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    29.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    30.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    30.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    31.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    31.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    32.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    32.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    33.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    33.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    34.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    34.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    35.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    35.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    36.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    36.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    37.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    37.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    38.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    38.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    39.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    39.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    40.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    40.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    41.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    41.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    42.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    42.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    43.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    43.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    44.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    44.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    45.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    45.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    46.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    46.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    47.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    47.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    48.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    48.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    49.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    49.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    50.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    50.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    51.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    51.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    52.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    52.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    53.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    53.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    54.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    54.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    55.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    55.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    56.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    56.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    57.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    57.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    58.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    58.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    59.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    59.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    60.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    60.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    61.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    61.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    62.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    62.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    63.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    63.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    64.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    64.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    65.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    65.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    66.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    66.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    67.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    67.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    68.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    68.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    69.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    69.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    70.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    70.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    71.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    71.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    72.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    72.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    73.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    73.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    74.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    74.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    75.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    75.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    76.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    76.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    77.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    77.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    78.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    78.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    79.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    79.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    80.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    80.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    81.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    81.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    82.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    82.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    83.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    83.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    84.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    84.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    85.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    85.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    86.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    86.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    87.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    87.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    88.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    88.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    89.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    89.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    90.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    90.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    91.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    91.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    92.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    92.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    93.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    93.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    94.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    94.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    95.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    95.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    96.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    96.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    97.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    97.500  0.500 90   9     8     5   0   0     0   -0.3
i 11    98.000  0.500 64   1     1     5   0   0     0   -0.8
i 11    98.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    99.000  0.500 90   9     8     5   0   0     0   -0.3
i 11    99.500  0.500 64   1     1     5   0   0     0   -0.8
i 11    100.000 0.500 90   9     8     5   0   0     0   -0.3
i 11    100.500 0.500 64   1     1     5   0   0     0   -0.8
i 11    101.000 0.500 64   1     1     5   0   0     0   -0.8
i 11    101.500 0.500 90   9     8     5   0   0     0   -0.3
i 11    102.000 0.500 64   1     1     5   0   0     0   -0.8
i 11    102.500 0.500 90   9     8     5   0   0     0   -0.3
i 11    103.000 0.500 64   1     1     5   0   0     0   -0.8
i 11    103.500 0.500 64   1     1     5   0   0     0   -0.8
i 11    104.000 0.500 90   9     8     5   0   0     0   -0.3
i 11    104.500 0.500 64   1     1     5   0   0     0   -0.8
i 11    105.000 0.500 90   9     8     5   0   0     0   -0.3
i 11    105.500 0.500 64   1     1     5   0   0     0   -0.8
i 11    106.000 0.500 64   1     1     5   0   0     0   -0.8
i 11    106.500 0.500 64   1     1     5   0   0     0   -0.8
i 11    107.000 0.500 64   1     1     5   0   0     0   -0.8
i 11    107.500 0.500 64   1     1     5   0   0     0   -0.8

// 1   2         3    4    5    6    7    8    9    10   11
//instr start   dur   loud pitch ratio oct end pitch oct pan
i 13    0.000   0.750 90   1     1     6   0   0     0   0.3
i 13    0.750   0.750 64   7     4     5   0   0     0   0.8
i 13    1.500   0.750 90   1     1     6   0   0     0   0.3
i 13    2.250   0.750 64   7     4     5   0   0     0   0.8
i 13    3.000   1.000 90   1     1     6   0   0     0   0.3
i 13    4.000   1.000 90   1     1     6   0   0     0   0.3
i 13    5.000   0.750 90   1     1     6   0   0     0   0.3
i 13    5.750   0.750 64   7     4     5   0   0     0   0.8
i 13    6.500   0.750 90   1     1     6   0   0     0   0.3
i 13    7.250   0.750 64   7     4     5   0   0     0   0.8
i 13    8.000   1.000 90   1     1     6   0   0     0   0.3
i 13    9.000   1.000 90   1     1     6   0   0     0   0.3
i 13    10.000  0.750 90   1     1     6   0   0     0   0.3
i 13    10.750  0.750 64   7     4     5   0   0     0   0.8
i 13    11.500  0.750 90   1     1     6   0   0     0   0.3
i 13    12.250  0.750 64   7     4     5   0   0     0   0.8
i 13    13.000  1.000 90   1     1     6   0   0     0   0.3
i 13    14.000  1.000 90   1     1     6   0   0     0   0.3
i 13    15.000  0.750 90   1     1     6   0   0     0   0.3
i 13    15.750  0.750 64   7     4     5   0   0     0   0.8
i 13    16.500  0.750 90   1     1     6   0   0     0   0.3
i 13    17.250  0.750 64   7     4     5   0   0     0   0.8
i 13    18.000  1.000 90   1     1     6   0   0     0   0.3
i 13    19.000  1.000 90   1     1     6   0   0     0   0.3
i 13    20.000  0.750 90   1     1     6   0   0     0   0.3
i 13    20.750  0.750 64   7     4     5   0   0     0   0.8
i 13    21.500  0.750 90   1     1     6   0   0     0   0.3
i 13    22.250  0.750 64   7     4     5   0   0     0   0.8
i 13    23.000  1.000 90   1     1     6   0   0     0   0.3
i 13    24.000  1.000 90   1     1     6   0   0     0   0.3
i 13    25.000  0.750 90   1     1     6   0   0     0   0.3
i 13    25.750  0.750 64   7     4     5   0   0     0   0.8
i 13    26.500  0.750 90   1     1     6   0   0     0   0.3
i 13    27.250  0.750 64   7     4     5   0   0     0   0.8
i 13    28.000  1.000 90   1     1     6   0   0     0   0.3
i 13    29.000  1.000 90   1     1     6   0   0     0   0.3
i 13    30.000  0.750 90   1     1     6   0   0     0   0.3
i 13    30.750  0.750 64   7     4     5   0   0     0   0.8
i 13    31.500  0.750 90   1     1     6   0   0     0   0.3
i 13    32.250  0.750 64   7     4     5   0   0     0   0.8
i 13    33.000  1.000 90   1     1     6   0   0     0   0.3
i 13    34.000  1.000 90   1     1     6   0   0     0   0.3
i 13    35.000  0.750 90   1     1     6   0   0     0   0.3
i 13    35.750  0.750 64   7     4     5   0   0     0   0.8
i 13    36.500  0.750 90   1     1     6   0   0     0   0.3
i 13    37.250  0.750 64   7     4     5   0   0     0   0.8
i 13    38.000  1.000 90   1     1     6   0   0     0   0.3
i 13    39.000  1.000 90   1     1     6   0   0     0   0.3
i 13    40.000  0.750 90   1     1     6   0   0     0   0.3
i 13    40.750  0.750 64   7     4     5   0   0     0   0.8
i 13    41.500  0.750 90   1     1     6   0   0     0   0.3
i 13    42.250  0.750 64   7     4     5   0   0     0   0.8
i 13    43.000  1.000 90   1     1     6   0   0     0   0.3
i 13    44.000  1.000 90   1     1     6   0   0     0   0.3
i 13    45.000  0.750 90   1     1     6   0   0     0   0.3
i 13    45.750  0.750 64   7     4     5   0   0     0   0.8
i 13    46.500  0.750 90   1     1     6   0   0     0   0.3
i 13    47.250  0.750 64   7     4     5   0   0     0   0.8
i 13    48.000  1.000 90   1     1     6   0   0     0   0.3
i 13    49.000  1.000 90   1     1     6   0   0     0   0.3
i 13    50.000  0.750 90   1     1     6   0   0     0   0.3
i 13    50.750  0.750 64   7     4     5   0   0     0   0.8
i 13    51.500  0.750 90   1     1     6   0   0     0   0.3
i 13    52.250  0.750 64   7     4     5   0   0     0   0.8
i 13    53.000  1.000 90   1     1     6   0   0     0   0.3
i 13    54.000  1.000 90   1     1     6   0   0     0   0.3
i 13    55.000  0.750 90   1     1     6   0   0     0   0.3
i 13    55.750  0.750 64   7     4     5   0   0     0   0.8
i 13    56.500  0.750 90   1     1     6   0   0     0   0.3
i 13    57.250  0.750 64   7     4     5   0   0     0   0.8
i 13    58.000  1.000 90   1     1     6   0   0     0   0.3
i 13    59.000  1.000 90   1     1     6   0   0     0   0.3
i 13    60.000  0.750 90   1     1     6   0   0     0   0.3
i 13    60.750  0.750 64   7     4     5   0   0     0   0.8
i 13    61.500  0.750 90   1     1     6   0   0     0   0.3
i 13    62.250  0.750 64   7     4     5   0   0     0   0.8
i 13    63.000  1.000 90   1     1     6   0   0     0   0.3
i 13    64.000  1.000 90   1     1     6   0   0     0   0.3
i 13    65.000  0.750 90   1     1     6   0   0     0   0.3
i 13    65.750  0.750 64   7     4     5   0   0     0   0.8
i 13    66.500  0.750 90   1     1     6   0   0     0   0.3
i 13    67.250  0.750 64   7     4     5   0   0     0   0.8
i 13    68.000  1.000 90   1     1     6   0   0     0   0.3
i 13    69.000  1.000 90   1     1     6   0   0     0   0.3
i 13    70.000  0.750 90   1     1     6   0   0     0   0.3
i 13    70.750  0.750 64   7     4     5   0   0     0   0.8
i 13    71.500  0.750 90   1     1     6   0   0     0   0.3
i 13    72.250  0.750 64   7     4     5   0   0     0   0.8
i 13    73.000  1.000 90   1     1     6   0   0     0   0.3
i 13    74.000  1.000 90   1     1     6   0   0     0   0.3
i 13    75.000  0.750 90   1     1     6   0   0     0   0.3
i 13    75.750  0.750 64   7     4     5   0   0     0   0.8
i 13    76.500  0.750 90   1     1     6   0   0     0   0.3
i 13    77.250  0.750 64   7     4     5   0   0     0   0.8
i 13    78.000  1.000 90   1     1     6   0   0     0   0.3
i 13    79.000  1.000 90   1     1     6   0   0     0   0.3
i 13    80.000  0.750 90   1     1     6   0   0     0   0.3
i 13    80.750  0.750 64   7     4     5   0   0     0   0.8
i 13    81.500  0.750 90   1     1     6   0   0     0   0.3
i 13    82.250  0.750 64   7     4     5   0   0     0   0.8
i 13    83.000  1.000 90   1     1     6   0   0     0   0.3
i 13    84.000  1.000 90   1     1     6   0   0     0   0.3
i 13    85.000  0.750 90   1     1     6   0   0     0   0.3
i 13    85.750  0.750 64   7     4     5   0   0     0   0.8
i 13    86.500  0.750 90   1     1     6   0   0     0   0.3
i 13    87.250  0.750 64   7     4     5   0   0     0   0.8
i 13    88.000  1.000 90   1     1     6   0   0     0   0.3
i 13    89.000  1.000 90   1     1     6   0   0     0   0.3
i 13    90.000  0.750 90   1     1     6   0   0     0   0.3
i 13    90.750  0.750 64   7     4     5   0   0     0   0.8
i 13    91.500  0.750 90   1     1     6   0   0     0   0.3
i 13    92.250  0.750 64   7     4     5   0   0     0   0.8
i 13    93.000  1.000 90   1     1     6   0   0     0   0.3
i 13    94.000  1.000 90   1     1     6   0   0     0   0.3
i 13    95.000  0.750 90   1     1     6   0   0     0   0.3
i 13    95.750  0.750 64   7     4     5   0   0     0   0.8
i 13    96.500  0.750 90   1     1     6   0   0     0   0.3
i 13    97.250  0.750 64   7     4     5   0   0     0   0.8
i 13    98.000  1.000 90   1     1     6   0   0     0   0.3
i 13    99.000  1.000 90   1     1     6   0   0     0   0.3
i 13    100.000 0.750 90   1     1     6   0   0     0   0.3
i 13    100.750 0.750 64   7     4     5   0   0     0   0.8
i 13    101.500 0.750 90   1     1     6   0   0     0   0.3
i 13    102.250 0.750 64   7     4     5   0   0     0   0.8
i 13    103.000 1.000 90   1     1     6   0   0     0   0.3
i 13    104.000 1.000 90   1     1     6   0   0     0   0.3
i 13    105.000 0.750 90   1     1     6   0   0     0   0.3
i 13    105.750 0.750 64   7     4     5   0   0     0   0.8
i 13    106.500 0.750 90   1     1     6   0   0     0   0.3
i 13    107.250 0.750 64   7     4     5   0   0     0   0.8

// 1   2         3    4    5    6    7    8    9    10   11   12   13   14   15
//instr start   dur   loud pitch ratio oct end pitch oct pan endpan bright depth peak
i 5     113.000 22.00 70   7     6     7   1   1     7   0   -0.5   4      0.5   13
i 5     121.000 22.00 100  7     6     8   1   1     8   0   1      4      0.5   4.25
i 5     123.250 22.00 100  7     6     8   1   1     8   0   -1     4      0.5   3.0

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 17    126.550 12.00 150  1     1     4   0   0     0   0   0.01   5

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 16    126.500 0.250 50   1     1     4   0   0     0   0   0.01   5
i 16    126.500 0.250 50   5     4     4   0   0     0   0   0.01   5
i 16    126.500 0.250 50   3     2     4   0   0     0   0   0.01   5
i 16    126.500 0.250 50   7     4     4   0   0     0   0   0.01   5

// 1   2         3    4    5    6    7    8    9    10   11
//instr start dur   loud pitch ratio oct end pitch oct pan
i 12    0.000 12.00 150  1     1     3   0   0     0   0
i 12    0.000 12.00 100  1     1     4   0   0     0   0
</CsScore>
</CsoundSynthesizer>
