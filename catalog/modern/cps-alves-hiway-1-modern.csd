<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-alves-hiway-1-modern.csd: Highway 70, Part 1
// Bill Alves. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 256, 7, -1, 100, -1, 56, 1, 100, 1)
Tab2@global:i = ftgen(2, 0, 4096, 8, 1, 2301, 0.86, 897, 0.55, 468, 0, 182, 0.01, 248, 0)
Tab3@global:i = ftgen(3, 0, 4096, 8, 1, 2048, 0.1, 1024, 0, 1024, 0)

// orchestra file for part 1 of highway 70 by bill alves (c)1997

gverbl@global:a init 0                  // initialize the reverb globals
gverbr@global:a init 0
gpref@global:i = 18.715278              // initialize the pitch reference (eb octave 1)
gtempo@global:i = 212.001               // for beat to second conversion
glevell@global:k init 0.5               // global level controls
glevelr@global:k init 0.4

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
instr 3                                 // Guitar sample with resonant upper octave
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    pan
  // p12           not used
  // p13      =    brightness
  oct:i = pow:i(2, (p7 - 2))
  origpch:i = 223                       // original freq of the guitar sample
  ipan:i = (p11 + 1) / 2                // convert pan from -1/1 to 0/1 range
  maxamp:i = 0.002                      // overall amp factor
  freq:i = gpref * oct * p5 / p6        // calculate frequency of note
  irelease:i = 0.2                      // to extend the release past p3
  p3 = p3 + irelease

  env:k = linseg:k(0, 0.03, p4, p3 - irelease, p4, irelease, 0)
  orig:a = diskin:a("gtrA4.aif", freq / origpch, 0)
  filtenv:k = line:k(freq * p13, p3, freq * 2) // filter envelope, p13 is brightness
  filt:a = butterlp(orig, filtenv)
  filt = balance(filt, orig)            // normalize amplitude
  acomb:a = comb(orig, 9, 2 / freq)     // resonate upper octave
  acomb = balance(acomb, orig)          // normalize amplitude
  sig:a = (acomb + filt) * maxamp * env
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl*0.759, sigr*0.759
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
  startpan:i = (1 + p11) / 2            // convert pan from -1/1 to 0/1 range
  endpan:i = (1 + p12) / 2
  maxamp:i = 0.002                      // overall amp factor
  ih1:i = ampdb(90) / 32000             // define relative amplitudes of
  ih3:i = ampdb(80) / 32000             // harmonics
  ih7:i = ampdb(90) / 32000
  ipeak:i = p15 * 60 / gtempo           // convert to seconds
  attack:i = p16 * 60 / gtempo          // convert to seconds
  decay:i = p17 * 60 / gtempo           // convert to seconds
  depth:i = 0.5                         // max depth of delays in seconds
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

  res:a = res1 * ih1 + res3 * ih3 + res7 * ih7 // mix the harmonics
  res = butterhp(res, freq / 2)         // make sure there is no rumble
  orig:a = balance(res, samp)           // normalize amplitude
  a0:a delayr depth                     // triple-tap delay line at random times
  a1:a = deltapi(idelay1)
  a2:a = deltapi(delay2)
  a3:a = deltapi(delay3)
  delayw orig
  sig:a = (orig + a1 + a2 + a3) * env * maxamp
  sigl:a = sig * kpan * glevell
  sigr:a = sig * (1 - kpan) * glevelr
  outs sigl*0.759, sigr*0.759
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
  // p14           not used
  // p15      =    peak time
  startoct:i = pow:i(2, (p7 - 3))
  endoct:i = pow:i(2, (p10 - 3))
  startp:i = gpref * startoct * p5 / p6 // beginning pitch of note
  endp:i = gpref * endoct * p8 / p9     // ending pitch of note
  startpan:i = (p11 + 1) / 2            // convert pan from -1/1 to 0/1 scale
  endpan:i = (p12 + 1) / 2              // pan at end of note
  maxamp:i = 0.008                      // overall amp factor
  origpch:i = 376                       // original pitch of car horn fund.
  ipeak:i = p15 * 60 / gtempo           // convert to seconds

  // triangular loudness envelope
  env:k = linseg:k(0, ipeak, p4, p3 - ipeak, 0) // p4 is loudness, ipeak is peak time
  kpan:k = linseg:k(startpan, ipeak, endpan, p3 - ipeak, endpan)
  freqndx:k = linseg:k(0, ipeak, 0.895, p3 - ipeak, 1) // lookup spline pitch envelope
  freq:k = tablei:k(freqndx, 2, 1)      // pitch envelope
  speed:k = (freq * (startp - endp) + endp) / origpch
  samp:a = diskin:a("carhorn.aif", speed)
  filtenv:k = speed * origpch * p13 * (1 + env) / p4 // LP filter envelope
  res:a = tone(samp, filtenv)
  orig:a = balance(res, samp)           // normalize amplitude
  sig:a = orig * env * maxamp
  sigl:a = sig * kpan * glevell
  sigr:a = sig * (1 - kpan) * glevelr
  outs sigl*0.759, sigr*0.759
  gverbl = gverbl + sigl
  gverbr = gverbr + sigr
endin

// guitar 1
instr 6                                 // instrument to play and distort electric bass sample
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    pan
  // p12      =    attack
  // p13      =    brightness
  oct:i = pow:i(2, (p7 - 2))
  origpch:i = 113                       // freq of original bass sample
  maxamp:i = 0.003                      // overall amp factor
  ipan:i = (1 + p11) / 2                // convert pan from -1/1 to 0/1 range
  freq:i = gpref * oct * p5 / p6        // calculate frequency of note
  irelease:i = 0.05                     // to extend the release past p3
  p3 = p3 + irelease

  env:k = linseg:k(0, p12, p4, p3 - irelease - p12, p4, irelease, 0)
  sig:a = diskin:a("BassA3.aif", freq / origpch, 0)
  samp:a = tablei:a(((sig / 32768) + 1) / 2, 1, 1) // non-linear distortion lookup
  filtenv:k = linseg:k(freq * p13, 0.5, freq * p13 / 8, 0.5, freq * p13, p3 - 1, freq * p13)
  res:a = butterlp(samp, filtenv)       // LP filter sweep (on long notes)
  orig:a = balance(res, samp)           // normalize amplitude
  sig = sig * maxamp * env
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl*0.759, sigr*0.759
  gverbl = gverbl + sigl * 0.5
  gverbr = gverbr + sigr * 0.5
endin

// guitar 2
instr 7                                 // instrument to distort bass sample
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    pan
  // p12      =    attack
  // p13      =    brightness
  oct:i = pow:i(2, (p7 - 2))
  origpch:i = 113                       // freq of original bass sample
  maxamp:i = 0.0035                     // overall amp factor
  ipan:i = (1 + p11) / 2                // convert pan from -1/1 to 0/1 range
  freq:i = gpref * oct * p5 / p6        // calculate frequency of note
  irelease:i = 0.05                     // to extend the release past p3
  p3 = p3 + irelease

  env:k = linseg:k(0, p12, p4, p3 - irelease - p12, p4, irelease, 0)
  sig:a = diskin:a("BassA3.aif", freq / origpch, 0)
  samp:a = tablei:a(((sig / 32768) + 1) / 2, 1, 1) // non-linear distortion lookup
  filtenv:k = linseg:k(freq * p13, 0.5, freq * p13 / 8, 0.5, freq * p13, p3 - 1, freq * p13)
  res:a = butterlp(samp, filtenv)       // LP filter sweep (on long notes)
  orig:a = balance(res, samp)           // normalize amplitude
  sig = sig * maxamp * env
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl*0.759, sigr*0.759
  gverbl = gverbl + sigl * 0.5
  gverbr = gverbr + sigr * 0.5
endin

// guitar 3
instr 8                                 // another instrument to distort bass
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    start pan
  // p12      =    end pan
  // p13      =    brightness
  oct:i = pow:i(2, (p7 - 2))
  origpch:i = 113                       // freq of original bass sample
  maxamp:i = 0.003                      // overall amp factor
  startpan:i = (p11 + 1) / 2            // convert pan from -1/1 to 0/1 scale
  endpan:i = (p12 + 1) / 2
  freq:i = gpref * oct * p5 / p6        // calculate frequency of note
  irelease:i = 0.05                     // to extend the release past p3
  p3 = p3 + irelease

  kpan:k = linseg:k(startpan, p3, endpan)
  env:k = linseg:k(p4, p3 - irelease, p4, irelease, 0)
  sig:a = diskin:a("BassA3.aif", freq / origpch, 0)
  samp:a = tablei:a(((sig / 32768) + 1) / 2, 1, 1) // non-linear distortion lookup
  filtenv:k = linseg:k(freq * p13, 0.5, freq * p13 / 8, 0.5, freq * p13, p3 - 1, freq * p13)
  res:a = butterlp(samp, filtenv)       // lp filter sweep (on long notes)
  orig:a = balance(res, samp)           // normalize amplitude
  sig = sig * maxamp * env
  sigl:a = sig * kpan * glevell
  sigr:a = sig * (1 - kpan) * glevelr
  outs sigl*0.759, sigr*0.759
  gverbl = gverbl + sigl * 0.5
  gverbr = gverbr + sigr * 0.5
endin

// bass
instr 9                                 // bass instrument
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    start pan
  // p12      =    end pan
  // p13      =    brightness
  oct:i = pow:i(2, (p7 - 2))
  origpch:i = 113                       // freq of original bass sample
  maxamp:i = 0.008                      // overall amp factor
  startpan:i = (p11 + 1) / 2            // convert pan from -1/1 to 0/1 range
  endpan:i = (p12 + 1) / 2
  freq:i = gpref * oct * p5 / p6        // calculate frequency of note
  irelease:i = 0.07                     // to extend the release past p3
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
  outs sigl*0.759, sigr*0.759
  gverbl = gverbl + sigl * 0.5
  gverbr = gverbr + sigr * 0.5
endin

// glock
instr 10                                // instrument to play glock sample with long release & random pan
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-12         not used
  // p13      =    brightness
  oct:i = pow:i(2, p7)
  origpch:i = 3520                      // freq of original glock sample
  maxamp:i = 0.003                      // overall amp factor
  freq:i = gpref * oct * p5 / p6        // calculate frequency of note
  irelease:i = 5                        // to extend the release way past p3
  p3 = p3 + irelease
  ipan:i = linrand:i(1)                 // random pan for each note

  env:k = linseg:k(p4, p3 - 0.1, p4, 0.1, 0)
  orig:a = diskin:a("glockA5.aif", freq / origpch, 0)
  filtenv:k = line:k(freq * p13, p3, freq / 5) // LP filter envelope
  filt:a = butterlp(orig, filtenv)
  sig:a = balance(filt, orig)           // normalize amplitude
  sig = sig * maxamp
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl*0.759, sigr*0.759
  gverbl = gverbl + sigl
  gverbr = gverbr + sigr
endin

// distorted guitar
instr 11                                // instrument to play distorted guitar sample
  // p4  =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11 =    pan
  oct:i = pow:i(2, (p7 - 3))
  origpch:i = 113                       // freq of original guitar sample
  ipan:i = (p11 + 1) / 2                // convert pan from -1/1 to 0/1 range
  maxamp:i = 0.0025                     // overall amp factor
  freq:i = gpref * oct * p5 / p6        // calculate frequency of note
  irelease:i = 0.08                     // to extend the release past p3
  p3 = p3 + irelease

  env:k = linseg:k(p4, p3 - irelease, p4, irelease, 0)
  orig:a = diskin:a("disgtrA4.aif", freq / origpch, 0)
  sig:a = orig * maxamp * env
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl*0.759, sigr*0.759
  gverbl = gverbl + sigl
  gverbr = gverbr + sigr
endin

// gong
instr 12                                // instrument to play gong sample in octaves
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    pan
  ioct:i = pow:i(2, (p7 - 3))
  origpch:i = 55                        // freq of original gong sample
  maxamp:i = 0.004                      // overall amp factor
  freq:i = gpref * ioct * p5 / p6       // calculate frequency of note
  irelease:i = 0                        // to extend the release past p3
  p3 = p3 + irelease
  ipan:i = (p11 + 1) / 2                // convert pan from -1/1 to 0/1 range

  env:k = linseg:k(p4, p3 - 0.1, p4, 0.1, 0)
  orig:a = diskin:a("Gong.aif", freq / origpch, 0) // original freq
  aoct:a = diskin:a("Gong.aif", 2 * freq / origpch, 0) // octave higher
  sig:a = (aoct + orig) * maxamp * env  // mix the two
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl*0.759, sigr*0.759
  gverbl = gverbl + sigl
  gverbr = gverbr + sigr
endin

// reverb
instr 99                                // reverb instrument, runs always, must be numbered last
  verbl:a = reverb(gverbl, 2)           // use different reverb algorithms
  verbr:a = reverb2(gverbr, 1.5, 0.3)   // for left and right channels
  outs (verbl * 0.2 + verbr * 0.05)*0.759, (verbl * 0.05 + verbr * 0.2)*0.759
  gverbl = 0                            // reinitialize global reverb variables
  gverbr = 0
endin
</CsInstruments>
<CsScore>
// Score file for part 1 of highway 70 by bill alves (c)1997

// DISTORTION LOOKUP FOR BASS INSTR
// SPLINE PITCH ENVELOPE FOR DOPPLER
// SPLINE PITCH ENVELOPE FOR SUSTAIN

t 0.000 212.001

// SECTION 1A -- MEASURE 1
i 1  0     0    18.715278  // PITCH REF = EB 1ST OCTAVE (A=440)
i 2  0     0.01 0.50      0.40 0.50 0.40  // ADJUST LEVELS
i 2  174.5 6.9  0.50      0.40 0.62 0.63
i 2  181.4 0.1  0.62      0.63 1.10 1.17
i 2  222.0 16.0 1.10      1.17 0.57 0.78
i 99 0     255  // TURN ON REVERB

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start  dur   loud pitch ratio oct end pitch oct pan  endpan bright
i 3     12.000 0.500 101  7     6     7   0   0     0   -1   0      5
i 3     13.500 0.500 101  4     3     7   0   0     0   1    0      5
i 3     14.500 0.500 101  7     6     7   0   0     0   -1   0      5
i 3     16.000 0.500 101  4     3     7   0   0     0   1    0      5
i 3     17.000 0.500 101  7     6     7   0   0     0   -1   0      5
i 3     24.000 0.500 101  7     6     7   0   0     0   -1   0      5
i 3     25.500 0.500 101  4     3     7   0   0     0   1    0      5
i 3     26.500 0.500 101  7     6     7   0   0     0   -1   0      5
i 3     28.000 0.500 101  4     3     7   0   0     0   1    0      5
i 3     29.000 0.500 101  7     6     7   0   0     0   -1   0      5
i 3     30.000 0.500 101  7     6     7   0   0     0   -1   0      5
i 3     31.500 0.500 101  4     3     7   0   0     0   1    0      5
i 3     32.500 0.500 101  7     6     7   0   0     0   0    0      5
i 3     33.500 0.500 101  1     1     7   0   0     0   -1   0      5
i 3     34.500 1.500 101  3     2     7   0   0     0   1    0      5
i 3     36.000 1.000 101  49    36    7   0   0     0   0.4  0      5
i 3     37.000 1.000 101  4     3     7   0   0     0   -0.4 0      5
i 3     38.000 0.500 101  7     6     7   0   0     0   -1   0      5
i 3     39.500 0.500 101  4     3     7   0   0     0   1    0      5
i 3     40.500 0.500 101  7     6     7   0   0     0   -1   0      5
i 3     42.000 0.500 101  4     3     7   0   0     0   1    0      5
i 3     43.000 0.500 101  7     6     7   0   0     0   -1   0      5
i 3     44.000 0.500 101  7     6     7   0   0     0   -1   0      5
i 3     45.500 0.500 101  4     3     7   0   0     0   1    0      5
i 3     46.500 0.500 101  7     6     7   0   0     0   0    0      5
i 3     47.500 0.500 101  1     1     7   0   0     0   -1   0      5
i 3     48.500 0.500 101  7     6     7   0   0     0   -1   0      5
i 3     50.000 0.500 101  4     3     7   0   0     0   1    0      5
i 3     51.000 0.500 101  7     6     7   0   0     0   -1   0      5
i 3     52.500 0.500 101  4     3     7   0   0     0   1    0      5
i 3     53.500 0.500 101  7     6     7   0   0     0   -1   0      5
i 3     54.500 1.500 101  3     2     7   0   0     0   1    0      5
i 3     56.000 1.000 101  49    36    7   0   0     0   0.4  0      5
i 3     57.000 1.000 101  4     3     7   0   0     0   -0.4 0      5
i 3     58.000 0.500 101  7     6     7   0   0     0   -1   0      5
i 3     62.500 0.500 101  7     6     7   0   0     0   -1   0      5
i 3     64.000 0.500 101  4     3     7   0   0     0   1    0      5
i 3     65.000 0.500 101  7     6     7   0   0     0   -1   0      5
i 3     66.500 0.500 101  4     3     7   0   0     0   1    0      5
i 3     67.500 0.500 101  7     6     7   0   0     0   -1   0      5
i 3     68.500 0.500 101  7     6     7   0   0     0   -1   0      5
i 3     70.000 0.500 101  4     3     7   0   0     0   1    0      5
i 3     71.000 0.500 101  7     6     7   0   0     0   0    0      5
i 3     72.000 0.500 101  1     1     7   0   0     0   -1   0      5
i 3     73.000 0.500 101  7     6     7   0   0     0   -1   0      5
i 3     74.500 0.500 101  4     3     7   0   0     0   1    0      5
i 3     75.500 0.500 101  7     6     7   0   0     0   -1   0      5
i 3     77.000 0.500 101  4     3     7   0   0     0   1    0      5
i 3     78.000 0.500 101  7     6     7   0   0     0   -1   0      5
i 3     79.000 0.500 101  7     6     7   0   0     0   -1   0      5
i 3     80.500 0.500 101  4     3     7   0   0     0   1    0      5
i 3     81.500 0.500 101  7     6     7   0   0     0   -1   0      5
i 3     83.000 0.500 101  4     3     7   0   0     0   1    0      5
i 3     84.000 0.500 101  7     6     7   0   0     0   -1   0      5
i 3     85.500 0.500 101  4     3     7   0   0     0   1    0      5
i 3     86.500 0.500 101  7     6     7   0   0     0   -1   0      5
i 3     87.500 1.500 101  3     2     7   0   0     0   1    0      5
i 3     89.000 1.000 101  49    36    7   0   0     0   0.4  0      5
i 3     90.000 1.000 101  4     3     7   0   0     0   -0.4 0      5
i 3     91.000 1.500 101  3     2     7   0   0     0   1    0      5
i 3     92.500 1.000 101  49    36    7   0   0     0   0.4  0      5
i 3     93.500 1.000 101  4     3     7   0   0     0   -0.4 0      5
i 3     94.500 1.500 101  3     2     7   0   0     0   1    0      5
i 3     96.000 1.500 101  49    36    7   0   0     0   0.4  0      5
i 3     97.500 1.000 101  4     3     7   0   0     0   -0.4 0      5

// 1   2         3    4    5    6    7    8    9    10   11   12   13   14   15   16
// instr    start          dur  loud pitch ratio    oct  end pitch oct  pan  endpan bright  end q     peak attack    decay
i 4 0.000 12.000 120 7 4 7 7 4 7 0 -1   50 100 14 0.05 4.5
i 4 0.000 12.000 120 1 1 8 1 1 8 0 1    50 100 14 0.05 4.5
i 4 0.000 12.000 120 7 6 8 7 6 8 0 0.5  50 100 14 0.05 4.5
i 4 0.000 12.000 120 7 4 9 7 4 9 0 -0.5 50 100 14 0.05 4.5
i 4 0.000 12.000 120 1 1 9 1 1 9 0 -0.8 50 100 14 0.05 4.5
i 4 0.000 12.000 120 7 6 9 7 6 9 0 0.8  50 100 14 0.05 4.5

i 4 5.500 6.600 101 7 4 5 7 4 5 1    0 50 50 6.5 6.5 0.08
i 4 5.500 6.600 101 1 1 6 1 1 6 -1   0 50 50 6.5 6.5 0.08
i 4 5.500 6.600 101 7 6 6 7 6 6 -0.5 0 50 50 6.5 6.5 0.08
i 4 5.500 6.600 101 7 4 7 7 4 7 0.5  0 50 50 6.5 6.5 0.08
i 4 5.500 6.600 101 1 1 7 1 1 7 -0.8 0 50 50 6.5 6.5 0.08
i 4 5.500 6.600 101 7 6 7 7 6 7 0.8  0 50 50 6.5 6.5 0.08

i 4 93.50 14.000 101 3 2 7 1  1 6 1 -1 50 500 5 5 8
i 4 93.50 14.000 101 7 6 7 12 7 6 1 -1 50 500 5 5 8
i 4 93.50 14.000 101 1 1 6 8  7 7 1 -1 50 500 5 5 8
i 4 93.50 14.000 101 7 4 5 9  7 7 1 -1 50 500 5 5 8

// 1   2         3    4    5    6    7    8    9    10   11   12   13   14   15
// instr    start          dur  loud pitch ratio    oct  end pitch oct  pan  endpan bright  end q     peak
i 5 54.500 7.000 120 3 2 7 7 6 7 1  -1 2 0.5 3.500
i 5 94.500 8.000 120 3 2 7 7 6 7 -1 1  2 0.5 4.000

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start  dur   loud pitch ratio oct end pitch oct pan attack bright
i 6     0.000  0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     0.500  0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     1.000  0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     1.500  0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     2.000  0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     2.500  0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     3.000  0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     3.500  0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     4.000  0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     4.500  0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     5.000  0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     5.500  0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     6.000  0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     6.500  0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     7.000  0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     7.500  0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     8.000  0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     8.500  0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     9.000  0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     9.500  0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     10.000 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     10.500 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     11.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     11.500 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     12.000 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     12.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     13.000 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     13.500 0.500 85   4     3     7   0   0     0   -1  0.02   2
i 6     14.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     14.500 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     15.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     15.500 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     16.000 0.500 85   4     3     7   0   0     0   -1  0.02   2
i 6     16.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     17.000 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     17.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     18.000 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     18.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     19.000 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     19.500 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     20.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     20.500 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     21.000 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     21.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     22.000 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     22.500 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     23.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     23.500 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     24.000 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     24.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     25.000 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     25.500 0.500 85   4     3     7   0   0     0   -1  0.02   2
i 6     26.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     26.500 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     27.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     27.500 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     28.000 0.500 85   4     3     7   0   0     0   -1  0.02   2
i 6     28.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     29.000 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     29.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     30.000 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     30.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     31.000 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     31.500 0.500 85   4     3     7   0   0     0   -1  0.02   2
i 6     32.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     32.500 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     33.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     33.500 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     34.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     34.500 0.500 85   3     2     7   0   0     0   -1  0.02   2
i 6     35.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     35.500 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     36.000 0.500 85   49    36    7   0   0     0   -1  0.02   2
i 6     36.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     37.000 0.500 85   4     3     7   0   0     0   -1  0.02   2
i 6     37.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     38.000 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     38.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     39.000 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     39.500 0.500 85   4     3     7   0   0     0   -1  0.02   2
i 6     40.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     40.500 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     41.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     41.500 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     42.000 0.500 85   4     3     7   0   0     0   -1  0.02   2
i 6     42.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     43.000 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     43.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     44.000 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     44.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     45.000 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     45.500 0.500 85   4     3     7   0   0     0   -1  0.02   2
i 6     46.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     46.500 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     47.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     47.500 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     48.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     48.500 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     49.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     49.500 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     50.000 0.500 85   4     3     7   0   0     0   -1  0.02   2
i 6     50.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     51.000 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     51.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     52.000 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     52.500 0.500 85   4     3     7   0   0     0   -1  0.02   2
i 6     53.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     53.500 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     54.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     54.500 0.500 85   3     2     7   0   0     0   -1  0.02   2
i 6     55.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     55.500 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     56.000 0.500 85   49    36    7   0   0     0   -1  0.02   2
i 6     56.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     57.000 0.500 85   4     3     7   0   0     0   -1  0.02   2
i 6     57.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     58.000 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     58.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     59.000 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     59.500 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     60.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     60.500 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     61.000 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     61.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     62.000 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     62.500 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     63.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     63.500 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     64.000 0.500 85   4     3     7   0   0     0   -1  0.02   2
i 6     64.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     65.000 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     65.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     66.000 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     66.500 0.500 85   4     3     7   0   0     0   -1  0.02   2
i 6     67.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     67.500 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     68.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     68.500 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     69.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     69.500 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     70.000 0.500 85   4     3     7   0   0     0   -1  0.02   2
i 6     70.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     71.000 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     71.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     72.000 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     72.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     73.000 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     73.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     74.000 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     74.500 0.500 85   4     3     7   0   0     0   -1  0.02   2
i 6     75.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     75.500 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     76.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     76.500 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     77.000 0.500 85   4     3     7   0   0     0   -1  0.02   2
i 6     77.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     78.000 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     78.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     79.000 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     79.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     80.000 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     80.500 0.500 85   4     3     7   0   0     0   -1  0.02   2
i 6     81.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     81.500 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     82.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     82.500 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     83.000 0.500 85   4     3     7   0   0     0   -1  0.02   2
i 6     83.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     84.000 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     84.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     85.000 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     85.500 0.500 85   4     3     7   0   0     0   -1  0.02   2
i 6     86.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     86.500 0.500 85   7     6     7   0   0     0   -1  0.02   2
i 6     87.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     87.500 0.500 85   3     2     7   0   0     0   -1  0.02   2
i 6     88.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     88.500 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     89.000 0.500 85   49    36    7   0   0     0   -1  0.02   2
i 6     89.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     90.000 0.500 85   4     3     7   0   0     0   -1  0.02   2
i 6     90.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     91.000 0.500 85   3     2     7   0   0     0   -1  0.02   2
i 6     91.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     92.000 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     92.500 0.500 85   49    36    7   0   0     0   -1  0.02   2
i 6     93.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     93.500 0.500 85   4     3     7   0   0     0   -1  0.02   2
i 6     94.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     94.500 0.500 85   3     2     7   0   0     0   -1  0.02   2
i 6     95.000 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     95.500 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     96.000 0.500 85   49    36    7   0   0     0   -1  0.02   2
i 6     96.500 0.500 85   7     4     6   0   0     0   -1  0.02   2
i 6     97.000 0.500 85   1     1     7   0   0     0   -1  0.02   2
i 6     97.500 0.500 85   4     3     7   0   0     0   -1  0.02   2
i 6     98.000 0.500 85   7     4     6   0   0     0   -1  0.02   2

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start  dur   loud pitch ratio oct end pitch oct pan attack bright
i 7     0.000  0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     0.500  0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     1.000  0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     1.500  0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     2.000  0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     2.500  0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     3.000  0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     3.500  0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     4.000  0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     4.500  0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     5.000  0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     5.500  0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     6.000  0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     6.500  0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     7.000  0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     7.500  0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     8.000  0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     8.500  0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     9.000  0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     9.500  0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     10.000 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     10.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     11.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     11.500 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     12.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     12.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     13.000 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     13.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     14.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     14.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     15.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     15.500 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     16.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     16.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     17.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     17.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     18.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     18.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     19.000 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     19.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     20.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     20.500 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     21.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     21.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     22.000 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     22.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     23.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     23.500 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     24.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     24.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     25.000 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     25.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     26.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     26.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     27.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     27.500 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     28.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     28.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     29.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     29.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     30.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     30.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     31.000 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     31.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     32.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     32.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     33.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     33.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     34.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     34.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     35.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     35.500 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     36.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     36.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     37.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     37.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     38.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     38.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     39.000 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     39.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     40.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     40.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     41.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     41.500 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     42.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     42.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     43.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     43.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     44.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     44.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     45.000 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     45.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     46.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     46.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     47.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     47.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     48.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     48.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     49.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     49.500 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     50.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     50.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     51.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     51.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     52.000 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     52.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     53.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     53.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     54.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     54.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     55.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     55.500 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     56.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     56.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     57.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     57.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     58.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     58.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     59.000 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     59.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     60.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     60.500 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     61.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     61.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     62.000 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     62.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     63.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     63.500 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     64.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     64.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     65.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     65.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     66.000 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     66.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     67.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     67.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     68.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     68.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     69.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     69.500 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     70.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     70.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     71.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     71.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     72.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     72.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     73.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     73.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     74.000 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     74.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     75.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     75.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     76.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     76.500 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     77.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     77.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     78.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     78.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     79.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     79.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     80.000 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     80.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     81.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     81.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     82.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     82.500 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     83.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     83.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     84.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     84.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     85.000 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     85.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     86.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     86.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     87.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     87.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     88.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     88.500 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     89.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     89.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     90.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     90.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     91.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     91.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     92.000 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     92.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     93.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     93.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     94.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     94.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     95.000 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     95.500 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     96.000 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     96.500 0.500 101  1     1     6   0   0     0   1   0.02   2
i 7     97.000 0.500 101  7     6     6   0   0     0   1   0.02   2
i 7     97.500 0.500 101  7     4     5   0   0     0   1   0.02   2
i 7     98.000 0.500 101  1     1     6   0   0     0   1   0.02   2

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start  dur   loud pitch ratio oct end pitch oct pan attack bright
i 8     0.000  0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     0.750  0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     1.500  0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     2.250  0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     3.000  0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     3.750  0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     4.500  0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     5.250  0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     6.000  0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     6.750  0.500 101  7     6     5   0   0     0   0   0.02   2
i 8     7.500  0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     8.250  0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     9.000  0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     9.750  0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     10.500 0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     11.250 0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     12.000 0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     12.750 0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     13.500 1.000 101  1     1     5   0   0     0   0   0.02   2
i 8     14.500 0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     15.250 0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     16.000 1.000 101  1     1     5   0   0     0   0   0.02   2
i 8     17.000 1.000 101  7     4     4   0   0     0   0   0.02   2
i 8     18.000 0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     18.750 0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     19.500 0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     20.250 0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     21.000 0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     21.750 0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     22.500 0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     23.250 0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     24.000 0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     24.750 0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     25.500 1.000 101  1     1     5   0   0     0   0   0.02   2
i 8     26.500 0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     27.250 0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     28.000 1.000 101  1     1     5   0   0     0   0   0.02   2
i 8     29.000 1.000 101  7     4     4   0   0     0   0   0.02   2
i 8     30.000 0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     30.750 0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     31.500 1.000 101  1     1     5   0   0     0   0   0.02   2
i 8     38.000 0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     38.750 0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     39.500 1.000 101  1     1     5   0   0     0   0   0.02   2
i 8     40.500 0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     41.250 0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     42.000 1.000 101  1     1     5   0   0     0   0   0.02   2
i 8     43.000 1.000 101  7     4     4   0   0     0   0   0.02   2
i 8     44.000 0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     44.750 0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     45.500 1.000 101  1     1     5   0   0     0   0   0.02   2
i 8     48.500 0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     49.250 0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     50.000 1.000 101  1     1     5   0   0     0   0   0.02   2
i 8     51.000 0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     51.750 0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     52.500 1.000 101  1     1     5   0   0     0   0   0.02   2
i 8     53.500 1.000 101  7     4     4   0   0     0   0   0.02   2
i 8     58.000 0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     58.750 0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     59.500 0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     60.250 0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     61.000 0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     61.750 0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     62.500 0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     63.250 0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     64.000 1.000 101  1     1     5   0   0     0   0   0.02   2
i 8     65.000 0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     65.750 0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     66.500 1.000 101  1     1     5   0   0     0   0   0.02   2
i 8     67.500 1.000 101  7     4     4   0   0     0   0   0.02   2
i 8     68.500 0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     69.250 0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     70.000 1.000 101  1     1     5   0   0     0   0   0.02   2
i 8     73.000 0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     73.750 0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     74.500 1.000 101  1     1     5   0   0     0   0   0.02   2
i 8     75.500 0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     76.250 0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     77.000 1.000 101  1     1     5   0   0     0   0   0.02   2
i 8     78.000 1.000 101  7     4     4   0   0     0   0   0.02   2
i 8     79.000 0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     79.750 0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     80.500 1.000 101  1     1     5   0   0     0   0   0.02   2
i 8     81.500 0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     82.250 0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     83.000 1.000 101  1     1     5   0   0     0   0   0.02   2
i 8     84.000 0.750 101  7     4     4   0   0     0   0   0.02   2
i 8     84.750 0.750 101  7     6     5   0   0     0   0   0.02   2
i 8     85.500 1.000 101  1     1     5   0   0     0   0   0.02   2
i 8     86.500 1.000 101  7     4     4   0   0     0   0   0.02   2

// 1   2         3    4    5    6    7    8    9    10   11   12   13
// instr    start          dur  loud pitch ratio    oct  end pitch oct  pan       bright
i 9 7.500  4.500 150 1 1 3 0 0 0 0 0 5
i 9 12.000 1.500 50  1 1 4 0 0 0 0 0 5
i 9 13.500 0.500 50  7 4 3 0 0 0 0 0 5
i 9 14.500 1.500 50  1 1 4 0 0 0 0 0 5
i 9 16.000 0.500 50  7 4 3 0 0 0 0 0 5
i 9 17.000 1.000 50  1 1 4 0 0 0 0 0 5
i 9 18.000 6.000 100 1 1 3 0 0 0 0 0 5
i 9 24.000 1.500 50  1 1 4 0 0 0 0 0 5
i 9 25.500 0.500 50  7 4 3 0 0 0 0 0 5
i 9 26.500 1.500 50  1 1 4 0 0 0 0 0 5
i 9 28.000 0.500 50  7 4 3 0 0 0 0 0 5
i 9 29.000 1.000 50  1 1 4 0 0 0 0 0 5
i 9 30.000 1.500 50  1 1 4 0 0 0 0 0 5
i 9 31.500 0.500 50  7 4 3 0 0 0 0 0 5
i 9 32.500 0.500 50  1 1 4 0 0 0 0 0 5
i 9 33.500 0.500 50  7 6 4 0 0 0 0 0 5
i 9 34.500 3.500 50  4 3 4 0 0 0 0 0 5
i 9 38.000 1.500 50  1 1 4 0 0 0 0 0 5
i 9 39.500 0.500 50  7 4 3 0 0 0 0 0 5
i 9 40.500 1.500 50  1 1 4 0 0 0 0 0 5
i 9 42.000 0.500 50  7 4 3 0 0 0 0 0 5
i 9 43.000 1.000 50  1 1 4 0 0 0 0 0 5
i 9 44.000 1.500 50  1 1 4 0 0 0 0 0 5
i 9 45.500 0.500 50  7 4 3 0 0 0 0 0 5
i 9 46.500 0.500 50  1 1 4 0 0 0 0 0 5
i 9 47.500 0.500 50  7 6 4 0 0 0 0 0 5
i 9 48.500 1.500 50  1 1 4 0 0 0 0 0 5
i 9 50.000 0.500 50  7 4 3 0 0 0 0 0 5
i 9 51.000 1.500 50  1 1 4 0 0 0 0 0 5
i 9 52.500 0.500 50  7 4 3 0 0 0 0 0 5
i 9 53.500 1.000 50  1 1 4 0 0 0 0 0 5
i 9 54.500 3.500 50  4 3 4 0 0 0 0 0 5
i 9 58.000 5.500 100 1 1 3 0 0 0 0 0 5
i 9 62.500 1.500 50  1 1 4 0 0 0 0 0 5
i 9 64.000 0.500 50  7 4 3 0 0 0 0 0 5
i 9 65.000 1.500 50  1 1 4 0 0 0 0 0 5
i 9 66.500 0.500 50  7 4 3 0 0 0 0 0 5
i 9 67.500 1.000 50  1 1 4 0 0 0 0 0 5
i 9 68.500 1.500 50  1 1 4 0 0 0 0 0 5
i 9 70.000 0.500 50  7 4 3 0 0 0 0 0 5
i 9 71.000 0.500 50  1 1 4 0 0 0 0 0 5
i 9 72.000 0.500 50  7 6 4 0 0 0 0 0 5
i 9 73.000 1.500 50  1 1 4 0 0 0 0 0 5
i 9 74.500 0.500 50  7 4 3 0 0 0 0 0 5
i 9 75.500 1.500 50  1 1 4 0 0 0 0 0 5
i 9 77.000 0.500 50  7 4 3 0 0 0 0 0 5
i 9 78.000 1.000 50  1 1 4 0 0 0 0 0 5
i 9 79.000 1.500 50  1 1 4 0 0 0 0 0 5
i 9 80.500 0.500 50  7 4 3 0 0 0 0 0 5
i 9 81.500 1.500 50  1 1 4 0 0 0 0 0 5
i 9 83.000 0.500 50  7 4 3 0 0 0 0 0 5
i 9 84.000 1.500 50  1 1 4 0 0 0 0 0 5
i 9 85.500 0.500 50  7 4 3 0 0 0 0 0 5
i 9 86.500 1.000 50  1 1 4 0 0 0 0 0 5
i 9 87.500 3.500 50  4 3 4 0 0 0 0 0 5
i 9 91.000 3.500 50  4 3 4 0 0 0 0 0 5
i 9 94.500 4.000 50  7 4 3 4 3 4 0 0 0 0 0 5

// 1   2         3    4    5    6    7    8    9    10   11
//instr start dur   loud pitch ratio oct end pitch oct pan
i 11    0.000 7.500 200  1     1     4   0   0     0   0

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//   instr start dur loud pitch ratio oct end pitch oct pan attack
i 12 0.00  10.00 121 1    1     4     0   0   0     0   0   0
i 12 0.00  10.00 81  1    1     3     0   0   0     0   0   0

// SECTION 1B -- MEASURE 28
// 1   2         3    4    5    6    7    8    9    10   11   12   13
//  instr   start dur loud pitch ratio oct end pitch oct   pan bright
i 3 98.500  3.000 101 9    7     6     0   0   0     -1    0   5
i 3 107.500 0.500 101 9    7     6     0   0   0     -1    0   5
i 3 109.000 0.500 101 3    2     6     0   0   0     1     0   5
i 3 110.000 0.500 101 9    7     6     0   0   0     -1    0   5
i 3 111.500 0.500 101 3    2     6     0   0   0     1     0   5
i 3 112.500 0.500 101 9    7     6     0   0   0     -1    0   5
i 3 113.500 0.500 101 9    7     6     0   0   0     -1    0   5
i 3 115.000 0.500 101 9    7     6     0   0   0     -1    0   5
i 3 116.000 0.500 101 3    2     6     0   0   0     1     0   5
i 3 117.000 0.500 101 9    7     6     0   0   0     -1    0   5
i 3 122.500 0.500 101 9    7     6     0   0   0     -1    0   5
i 3 124.000 0.500 101 3    2     6     0   0   0     1     0   5
i 3 125.000 0.500 101 9    7     6     0   0   0     -1    0   5
i 3 126.500 0.500 101 3    2     6     0   0   0     1     0   5
i 3 127.500 0.500 101 9    7     6     0   0   0     -1    0   5
i 3 130.000 0.500 101 9    7     6     0   0   0     -1    0   5
i 3 131.500 0.500 101 3    2     6     0   0   0     1     0   5
i 3 132.500 0.500 101 9    7     6     0   0   0     -1    0   5
i 3 134.000 0.500 101 3    2     6     0   0   0     1     0   5
i 3 135.000 0.500 101 9    7     6     0   0   0     -1    0   5
i 3 136.000 0.500 101 9    7     6     0   0   0     -1    0   5
i 3 137.500 0.500 101 9    7     6     0   0   0     -1    0   5
i 3 138.500 0.500 101 3    2     6     0   0   0     1     0   5
i 3 139.500 0.500 101 9    7     6     0   0   0     -1    0   5
i 3 140.500 0.500 101 9    7     6     0   0   0     -1    0   5
i 3 142.000 0.500 101 9    7     6     0   0   0     -1    0   5
i 3 143.000 0.500 101 3    2     6     0   0   0     1     0   5
i 3 144.000 0.500 101 9    7     6     0   0   0     -1    0   5
i 3 145.000 1.500 101 3    2     7     0   0   0     1     0   5
i 3 146.500 1.000 101 49   36    7     0   0   0     0.4   0   5
i 3 147.500 1.000 101 4    3     7     0   0   0     -0.4  0   5
i 3 148.500 0.500 101 9    7     7     0   0   0     -1    0   5
i 3 150.000 0.500 101 9    7     7     0   0   0     -1    0   5
i 3 151.500 0.500 101 3    2     7     0   0   0     1     0   5
i 3 152.500 0.500 101 9    7     7     0   0   0     -1    0   5
i 3 154.000 0.500 101 3    2     7     0   0   0     1     0   5
i 3 155.000 0.500 101 9    7     7     0   0   0     -1    0   5
i 3 156.000 0.500 101 9    7     7     0   0   0     -1    0   5
i 3 157.500 0.500 101 3    2     7     0   0   0     1     0   5
i 3 158.500 0.500 101 9    7     7     0   0   0     -1    0   5
i 3 160.000 0.500 101 3    2     7     0   0   0     1     0   5
i 3 161.000 0.500 101 9    7     7     0   0   0     -1    0   5
i 3 162.500 0.500 101 3    2     7     0   0   0     1     0   5
i 3 163.500 0.500 101 9    7     7     0   0   0     -1    0   5
i 3 165.000 0.500 101 3    2     7     0   0   0     1     0   5
i 3 166.000 0.500 101 9    7     7     0   0   0     -1    0   5
i 3 167.000 1.500 101 3    2     7     0   0   0     1     0   5
i 3 168.500 1.000 101 49   36    7     0   0   0     0.4   0   5
i 3 169.500 1.000 101 4    3     7     0   0   0     -0.4  0   5
i 3 170.500 1.500 101 3    2     7     0   0   0     1     0   5
i 3 172.000 1.500 101 49   36    7     0   0   0     0.4   0   5
i 3 173.500 1.000 101 4    3     7     0   0   0     -0.4  0   5
i 3 174.500 1.500 101 3    2     7     0   0   0     1     0   5
i 3 176.000 1.500 101 49   36    7     0   0   0     0.6   0   5
i 3 177.500 1.000 101 4    3     7     0   0   0     0.2   0   5
i 3 178.500 1.000 101 9    7     7     0   0   0     -0.2  0   5
i 3 179.500 1.000 101 7    6     7     0   0   0     -0.6  0   5
i 3 180.500 0.143 101 8    7     7     0   0   0     -0.8  0   5
i 3 180.643 0.143 101 9    7     7     0   0   0     -0.55 0   5
i 3 180.785 0.143 101 49   36    7     0   0   0     -0.3  0   5
i 3 180.928 0.144 101 8    5     7     0   0   0     -0.05 0   5
i 3 181.071 0.143 101 12   7     7     0   0   0     0.3   0   5
i 3 181.214 0.143 101 15   8     7     0   0   0     0.55  0   5
i 3 181.356 0.144 101 16   15    8     0   0   0     0.8   0   5

// 1   2         3    4    5    6    7    8    9    10   11   12   13   14   15
// instr    start          dur  loud pitch ratio    oct  end pitch oct  pan  endpan bright  end q     peak
i 5 145.000 5.500 101 3 2 7 9 7 7 -1 1  2 0.5 3.5
i 5 174.50  10.00 101 3 2 7 3 2 7 1  -1 2 0.5 7

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 6     98.500  0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     99.000  0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     99.500  0.500 101  8     7     7   0   0     0   -1  0.02   1.2
i 6     100.000 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     100.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     101.000 0.500 101  8     7     7   0   0     0   -1  0.02   1.2
i 6     101.500 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     102.000 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     102.500 0.500 101  8     7     7   0   0     0   -1  0.02   1.2
i 6     103.000 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     103.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     104.000 0.500 101  8     7     7   0   0     0   -1  0.02   1.2
i 6     104.500 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     105.000 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     105.500 0.500 101  8     7     7   0   0     0   -1  0.02   1.2
i 6     106.000 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     106.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     107.000 0.500 101  8     7     7   0   0     0   -1  0.02   1.2
i 6     107.500 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     108.000 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     108.500 0.500 101  8     7     7   0   0     0   -1  0.02   1.2
i 6     109.000 0.500 101  3     2     7   0   0     0   -1  0.02   1.2
i 6     109.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     110.000 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     110.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     111.000 0.500 101  8     7     7   0   0     0   -1  0.02   1.2
i 6     111.500 0.500 101  3     2     7   0   0     0   -1  0.02   1.2
i 6     112.000 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     112.500 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     113.000 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     113.500 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     114.000 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     114.500 0.500 101  8     7     7   0   0     0   -1  0.02   1.2
i 6     115.000 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     115.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     116.000 0.500 101  3     2     7   0   0     0   -1  0.02   1.2
i 6     116.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     117.000 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     117.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     118.000 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     118.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     119.000 0.500 101  8     7     7   0   0     0   -1  0.02   1.2
i 6     119.500 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     120.000 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     120.500 0.500 101  8     7     7   0   0     0   -1  0.02   1.2
i 6     121.000 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     121.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     122.000 0.500 101  8     7     7   0   0     0   -1  0.02   1.2
i 6     122.500 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     123.000 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     123.500 0.500 101  8     7     7   0   0     0   -1  0.02   1.2
i 6     124.000 0.500 101  3     2     7   0   0     0   -1  0.02   1.2
i 6     124.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     125.000 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     125.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     126.000 0.500 101  8     7     7   0   0     0   -1  0.02   1.2
i 6     126.500 0.500 101  3     2     7   0   0     0   -1  0.02   1.2
i 6     127.000 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     127.500 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     128.000 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     128.500 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     129.000 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     129.500 0.500 101  8     7     7   0   0     0   -1  0.02   1.2
i 6     130.000 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     130.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     131.000 0.500 101  8     7     7   0   0     0   -1  0.02   1.2
i 6     131.500 0.500 101  3     2     7   0   0     0   -1  0.02   1.2
i 6     132.000 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     132.500 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     133.000 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     133.500 0.500 101  8     7     7   0   0     0   -1  0.02   1.2
i 6     134.000 0.500 101  3     2     7   0   0     0   -1  0.02   1.2
i 6     134.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     135.000 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     135.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     136.000 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     136.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     137.000 0.500 101  8     7     7   0   0     0   -1  0.02   1.2
i 6     137.500 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     138.000 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     138.500 0.500 101  3     2     7   0   0     0   -1  0.02   1.2
i 6     139.000 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     139.500 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     140.000 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     140.500 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     141.000 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     141.500 0.500 101  8     7     7   0   0     0   -1  0.02   1.2
i 6     142.000 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     142.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     143.000 0.500 101  3     2     7   0   0     0   -1  0.02   1.2
i 6     143.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     144.000 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     144.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     145.000 0.500 101  3     2     7   0   0     0   -1  0.02   1.2
i 6     145.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     146.000 0.500 101  8     7     7   0   0     0   -1  0.02   1.2
i 6     146.500 0.500 101  49    36    7   0   0     0   -1  0.02   1.2
i 6     147.000 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     147.500 0.500 101  4     3     7   0   0     0   -1  0.02   1.2
i 6     148.000 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     148.500 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     149.000 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     149.500 0.500 101  8     7     7   0   0     0   -1  0.02   1.2
i 6     150.000 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     150.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     151.000 0.500 101  8     7     7   0   0     0   -1  0.02   1.2
i 6     151.500 0.500 101  3     2     7   0   0     0   -1  0.02   1.2
i 6     152.000 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     152.500 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     153.000 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     153.500 0.500 101  8     7     7   0   0     0   -1  0.02   1.2
i 6     154.000 0.500 101  3     2     7   0   0     0   -1  0.02   1.2
i 6     154.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     155.000 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     155.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     156.000 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     156.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     157.000 0.500 101  8     7     7   0   0     0   -1  0.02   1.2
i 6     157.500 0.500 101  3     2     7   0   0     0   -1  0.02   1.2
i 6     158.000 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     158.500 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     159.000 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     159.500 0.500 101  8     7     7   0   0     0   -1  0.02   1.2
i 6     160.000 0.500 101  3     2     7   0   0     0   -1  0.02   1.2
i 6     160.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     161.000 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     161.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     162.000 0.500 101  8     7     7   0   0     0   -1  0.02   1.2
i 6     162.500 0.500 101  3     2     7   0   0     0   -1  0.02   1.2
i 6     163.000 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     163.500 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     164.000 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     164.500 0.500 101  8     7     7   0   0     0   -1  0.02   1.2
i 6     165.000 0.500 101  3     2     7   0   0     0   -1  0.02   1.2
i 6     165.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     166.000 0.500 101  9     7     7   0   0     0   -1  0.02   1.2
i 6     166.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.2
i 6     167.000 0.500 101  3     2     7   0   0     0   -1  0.02   1.3
i 6     167.500 0.500 101  1     1     7   0   0     0   -1  0.02   1.4
i 6     168.000 0.500 101  8     7     7   0   0     0   -1  0.02   1.5
i 6     168.500 0.500 101  49    36    7   0   0     0   -1  0.02   1.6
i 6     169.000 0.500 101  1     1     7   0   0     0   -1  0.02   1.7
i 6     169.500 0.500 101  4     3     7   0   0     0   -1  0.02   1.8
i 6     170.000 0.500 101  1     1     7   0   0     0   -1  0.02   1.9
i 6     170.500 0.500 101  3     2     7   0   0     0   -1  0.02   2.0
i 6     171.000 0.500 101  1     1     7   0   0     0   -1  0.02   2.1
i 6     171.500 0.500 101  8     7     7   0   0     0   -1  0.02   2.2
i 6     172.000 0.500 101  49    36    7   0   0     0   -1  0.02   2.3
i 6     172.500 0.500 101  1     1     7   0   0     0   -1  0.02   2.4
i 6     173.000 0.500 101  8     7     7   0   0     0   -1  0.02   2.5
i 6     173.500 0.500 101  4     3     7   0   0     0   -1  0.02   2.6
i 6     174.000 0.500 101  1     1     7   0   0     0   -1  0.02   2.7
i 6     174.500 0.500 101  3     2     7   0   0     0   -1  0.02   2.8
i 6     175.000 0.500 101  1     1     7   0   0     0   -1  0.02   2.9
i 6     175.500 0.500 101  8     7     7   0   0     0   -1  0.02   3.0
i 6     176.000 0.500 101  49    36    7   0   0     0   -1  0.02   3.1
i 6     176.500 0.500 101  1     1     7   0   0     0   -1  0.02   3.2
i 6     177.000 0.500 101  8     7     7   0   0     0   -1  0.02   3.3
i 6     177.500 0.500 101  4     3     7   0   0     0   -1  0.02   3.4
i 6     178.000 0.500 101  1     1     7   0   0     0   -1  0.02   3.5
i 6     178.500 0.500 101  9     7     7   0   0     0   -1  0.02   3.6
i 6     179.000 0.500 101  1     1     7   0   0     0   -1  0.02   3.7
i 6     179.500 0.500 101  7     6     7   0   0     0   -1  0.02   3.8
i 6     180.000 0.500 101  1     1     7   0   0     0   -1  0.02   3.9
i 6     180.500 0.125 101  8     7     7   0   0     0   -1  0.02   4.0
i 6     180.625 0.125 101  9     7     7   0   0     0   -1  0.02   4.1
i 6     180.750 0.125 101  4     3     7   0   0     0   -1  0.02   4.2
i 6     180.875 0.125 101  49    36    7   0   0     0   -1  0.02   4.3
i 6     181.000 0.125 101  8     5     7   0   0     0   -1  0.02   4.4
i 6     181.125 0.125 101  12    7     7   0   0     0   -1  0.02   4.5
i 6     181.250 0.125 101  15    8     7   0   0     0   -1  0.02   4.6
i 6     181.375 0.125 101  16    15    8   0   0     0   -1  0.02   4.7

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 7     98.500  0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     99.000  0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     99.500  0.500 101  9     7     6   0   0     0   1   0.02   1.2
i 7     100.000 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     100.500 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     101.000 0.500 101  9     7     6   0   0     0   1   0.02   1.2
i 7     101.500 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     102.000 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     102.500 0.500 101  9     7     6   0   0     0   1   0.02   1.2
i 7     103.000 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     103.500 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     104.000 0.500 101  9     7     6   0   0     0   1   0.02   1.2
i 7     104.500 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     105.000 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     105.500 0.500 101  9     7     6   0   0     0   1   0.02   1.2
i 7     106.000 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     106.500 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     107.000 0.500 101  9     7     6   0   0     0   1   0.02   1.2
i 7     107.500 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     108.000 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     108.500 0.500 101  9     7     6   0   0     0   1   0.02   1.2
i 7     109.000 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     109.500 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     110.000 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     110.500 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     111.000 0.500 101  9     7     6   0   0     0   1   0.02   1.2
i 7     111.500 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     112.000 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     112.500 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     113.000 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     113.500 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     114.000 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     114.500 0.500 101  9     7     6   0   0     0   1   0.02   1.2
i 7     115.000 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     115.500 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     116.000 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     116.500 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     117.000 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     117.500 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     118.000 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     118.500 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     119.000 0.500 101  9     7     6   0   0     0   1   0.02   1.2
i 7     119.500 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     120.000 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     120.500 0.500 101  9     7     6   0   0     0   1   0.02   1.2
i 7     121.000 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     121.500 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     122.000 0.500 101  9     7     6   0   0     0   1   0.02   1.2
i 7     122.500 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     123.000 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     123.500 0.500 101  9     7     6   0   0     0   1   0.02   1.2
i 7     124.000 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     124.500 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     125.000 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     125.500 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     126.000 0.500 101  9     7     6   0   0     0   1   0.02   1.2
i 7     126.500 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     127.000 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     127.500 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     128.000 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     128.500 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     129.000 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     129.500 0.500 101  9     7     6   0   0     0   1   0.02   1.2
i 7     130.000 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     130.500 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     131.000 0.500 101  9     7     6   0   0     0   1   0.02   1.2
i 7     131.500 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     132.000 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     132.500 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     133.000 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     133.500 0.500 101  9     7     6   0   0     0   1   0.02   1.2
i 7     134.000 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     134.500 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     135.000 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     135.500 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     136.000 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     136.500 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     137.000 0.500 101  9     7     6   0   0     0   1   0.02   1.2
i 7     137.500 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     138.000 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     138.500 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     139.000 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     139.500 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     140.000 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     140.500 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     141.000 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     141.500 0.500 101  9     7     6   0   0     0   1   0.02   1.2
i 7     142.000 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     142.500 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     143.000 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     143.500 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     144.000 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     144.500 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     145.000 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     145.500 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     146.000 0.500 101  9     7     6   0   0     0   1   0.02   1.2
i 7     146.500 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     147.000 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     147.500 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     148.000 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     148.500 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     149.000 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     149.500 0.500 101  9     7     6   0   0     0   1   0.02   1.2
i 7     150.000 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     150.500 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     151.000 0.500 101  9     7     6   0   0     0   1   0.02   1.2
i 7     151.500 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     152.000 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     152.500 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     153.000 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     153.500 0.500 101  9     7     6   0   0     0   1   0.02   1.2
i 7     154.000 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     154.500 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     155.000 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     155.500 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     156.000 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     156.500 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     157.000 0.500 101  9     7     6   0   0     0   1   0.02   1.2
i 7     157.500 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     158.000 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     158.500 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     159.000 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     159.500 0.500 101  9     7     6   0   0     0   1   0.02   1.2
i 7     160.000 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     160.500 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     161.000 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     161.500 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     162.000 0.500 101  9     7     6   0   0     0   1   0.02   1.2
i 7     162.500 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     163.000 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     163.500 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     164.000 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     164.500 0.500 101  9     7     6   0   0     0   1   0.02   1.2
i 7     165.000 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     165.500 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     166.000 0.500 101  1     1     6   0   0     0   1   0.02   1.2
i 7     166.500 0.500 101  8     7     6   0   0     0   1   0.02   1.2
i 7     167.000 0.500 101  1     1     6   0   0     0   1   0.02   1.3
i 7     167.500 0.500 101  8     7     6   0   0     0   1   0.02   1.4
i 7     168.000 0.500 101  9     7     6   0   0     0   1   0.02   1.5
i 7     168.500 0.500 101  1     1     6   0   0     0   1   0.02   1.6
i 7     169.000 0.500 101  8     7     6   0   0     0   1   0.02   1.7
i 7     169.500 0.500 101  1     1     6   0   0     0   1   0.02   1.8
i 7     170.000 0.500 101  8     7     6   0   0     0   1   0.02   1.9
i 7     170.500 0.500 101  1     1     6   0   0     0   1   0.02   2.0
i 7     171.000 0.500 101  8     7     6   0   0     0   1   0.02   2.1
i 7     171.500 0.500 101  9     7     6   0   0     0   1   0.02   2.2
i 7     172.000 0.500 101  1     1     6   0   0     0   1   0.02   2.3
i 7     172.500 0.500 101  8     7     6   0   0     0   1   0.02   2.4
i 7     173.000 0.500 101  9     7     6   0   0     0   1   0.02   2.5
i 7     173.500 0.500 101  1     1     6   0   0     0   1   0.02   2.6
i 7     174.000 0.500 101  8     7     6   0   0     0   1   0.02   2.7
i 7     174.500 0.500 101  1     1     6   0   0     0   1   0.02   2.8
i 7     175.000 0.500 101  8     7     6   0   0     0   1   0.02   2.9
i 7     175.500 0.500 101  9     7     6   0   0     0   1   0.02   3.0
i 7     176.000 0.500 101  1     1     6   0   0     0   1   0.02   3.1
i 7     176.500 0.500 101  8     7     6   0   0     0   1   0.02   3.2
i 7     177.000 0.500 101  9     7     6   0   0     0   1   0.02   3.3
i 7     177.500 0.500 101  1     1     6   0   0     0   1   0.02   3.4
i 7     178.000 0.500 101  8     7     6   0   0     0   1   0.02   3.5
i 7     178.500 0.500 101  1     1     6   0   0     0   1   0.02   3.6
i 7     179.000 0.500 101  8     7     6   0   0     0   1   0.02   3.7
i 7     179.500 0.500 101  1     1     6   0   0     0   1   0.02   3.8
i 7     180.000 0.500 101  8     7     6   0   0     0   1   0.02   3.9
i 7     180.500 0.166 101  1     1     6   0   0     0   1   0.02   4.0
i 7     180.666 0.167 101  8     7     6   0   0     0   1   0.02   4.1
i 7     180.833 0.166 101  9     7     6   0   0     0   1   0.02   4.2
i 7     180.999 0.167 101  4     3     6   0   0     0   1   0.02   4.3
i 7     181.166 0.167 101  49    36    6   0   0     0   1   0.02   4.4
i 7     181.333 0.167 101  8     5     6   0   0     0   1   0.02   4.5

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 8     0.000   0.750 101  7     4     4   0   0     0   0   0.02   1.2
i 8     98.500  0.750 101  12    7     4   0   0     0   0   0.02   1.2
i 8     99.250  0.750 101  9     7     5   0   0     0   0   0.02   1.2
i 8     100.000 0.750 101  12    7     4   0   0     0   0   0.02   1.2
i 8     100.750 0.750 101  9     7     5   0   0     0   0   0.02   1.2
i 8     101.500 0.750 101  12    7     4   0   0     0   0   0.02   1.2
i 8     102.250 0.750 101  9     7     5   0   0     0   0   0.02   1.2
i 8     103.000 0.750 101  12    7     4   0   0     0   0   0.02   1.2
i 8     103.750 0.750 101  9     7     5   0   0     0   0   0.02   1.2
i 8     104.500 0.750 101  12    7     4   0   0     0   0   0.02   1.2
i 8     105.250 0.750 101  9     7     5   0   0     0   0   0.02   1.2
i 8     106.000 0.750 101  12    7     4   0   0     0   0   0.02   1.2
i 8     106.750 0.750 101  9     7     5   0   0     0   0   0.02   1.2
i 8     107.500 0.750 101  12    7     4   0   0     0   0   0.02   1.2
i 8     108.250 0.750 101  9     7     5   0   0     0   0   0.02   1.2
i 8     109.000 1.000 101  8     7     5   0   0     0   0   0.02   1.2
i 8     110.000 0.750 101  12    7     4   0   0     0   0   0.02   1.2
i 8     110.750 0.750 101  9     7     5   0   0     0   0   0.02   1.2
i 8     111.500 1.000 101  8     7     5   0   0     0   0   0.02   1.2
i 8     112.500 1.000 101  1     1     5   0   0     0   0   0.02   1.2
i 8     113.500 0.750 101  12    7     4   0   0     0   0   0.02   1.2
i 8     114.250 0.750 101  9     7     5   0   0     0   0   0.02   1.2
i 8     115.000 1.000 101  1     1     5   0   0     0   0   0.02   1.2
i 8     116.000 1.000 101  8     7     5   0   0     0   0   0.02   1.2
i 8     117.000 1.000 101  1     1     5   0   0     0   0   0.02   1.2
i 8     118.000 0.750 101  12    7     4   0   0     0   0   0.02   1.2
i 8     118.750 0.750 101  9     7     5   0   0     0   0   0.02   1.2
i 8     119.500 0.750 101  12    7     4   0   0     0   0   0.02   1.2
i 8     120.250 0.750 101  9     7     5   0   0     0   0   0.02   1.2
i 8     121.000 0.750 101  12    7     4   0   0     0   0   0.02   1.2
i 8     121.750 0.750 101  9     7     5   0   0     0   0   0.02   1.2
i 8     122.500 0.750 101  12    7     4   0   0     0   0   0.02   1.2
i 8     123.250 0.750 101  9     7     5   0   0     0   0   0.02   1.2
i 8     124.000 1.000 101  8     7     5   0   0     0   0   0.02   1.2
i 8     125.000 0.750 101  12    7     4   0   0     0   0   0.02   1.2
i 8     125.750 0.750 101  9     7     5   0   0     0   0   0.02   1.2
i 8     126.500 1.000 101  8     7     5   0   0     0   0   0.02   1.2
i 8     127.500 1.000 101  1     1     5   0   0     0   0   0.02   1.2
i 8     128.500 0.750 101  12    7     4   0   0     0   0   0.02   1.2
i 8     129.250 0.750 101  9     7     5   0   0     0   0   0.02   1.2
i 8     130.000 0.750 101  12    7     4   0   0     0   0   0.02   1.2
i 8     130.750 0.750 101  9     7     5   0   0     0   0   0.02   1.2
i 8     131.500 1.000 101  8     7     5   0   0     0   0   0.02   1.2
i 8     132.500 0.750 101  12    7     4   0   0     0   0   0.02   1.2
i 8     133.250 0.750 101  9     7     5   0   0     0   0   0.02   1.2
i 8     134.000 1.000 101  8     7     5   0   0     0   0   0.02   1.2
i 8     135.000 1.000 101  1     1     5   0   0     0   0   0.02   1.2
i 8     136.000 0.750 101  12    7     4   0   0     0   0   0.02   1.2
i 8     136.750 0.750 101  9     7     5   0   0     0   0   0.02   1.2
i 8     137.500 1.000 101  1     1     5   0   0     0   0   0.02   1.2
i 8     138.500 1.000 101  8     7     5   0   0     0   0   0.02   1.2
i 8     139.500 1.000 101  1     1     5   0   0     0   0   0.02   1.2
i 8     140.500 0.750 101  12    7     4   0   0     0   0   0.02   1.2
i 8     141.250 0.750 101  9     7     5   0   0     0   0   0.02   1.2
i 8     142.000 1.000 101  1     1     5   0   0     0   0   0.02   1.2
i 8     143.000 1.000 101  8     7     5   0   0     0   0   0.02   1.2
i 8     144.000 1.000 101  1     1     5   0   0     0   0   0.02   1.2
i 8     148.500 0.750 101  12    7     4   0   0     0   0   0.02   1.2
i 8     149.250 0.750 101  9     7     5   0   0     0   0   0.02   1.2
i 8     150.000 0.750 101  12    7     4   0   0     0   0   0.02   1.2
i 8     150.750 0.750 101  9     7     5   0   0     0   0   0.02   1.2
i 8     151.500 1.000 101  1     1     5   0   0     0   0   0.02   1.2
i 8     152.500 0.750 101  12    7     4   0   0     0   0   0.02   1.2
i 8     153.250 0.750 101  9     7     5   0   0     0   0   0.02   1.2
i 8     154.000 1.000 101  8     7     5   0   0     0   0   0.02   1.2
i 8     155.000 1.000 101  1     1     5   0   0     0   0   0.02   1.2
i 8     156.000 0.750 101  12    7     4   0   0     0   0   0.02   1.2
i 8     156.750 0.750 101  9     7     5   0   0     0   0   0.02   1.2
i 8     157.500 1.000 101  1     1     5   0   0     0   0   0.02   1.2
i 8     158.500 0.750 101  12    7     4   0   0     0   0   0.02   1.2
i 8     159.250 0.750 101  9     7     5   0   0     0   0   0.02   1.2
i 8     160.000 1.000 101  1     1     5   0   0     0   0   0.02   1.2
i 8     161.000 0.750 101  12    7     4   0   0     0   0   0.02   1.2
i 8     161.750 0.750 101  9     7     5   0   0     0   0   0.02   1.2
i 8     162.500 1.000 101  1     1     5   0   0     0   0   0.02   1.2
i 8     163.500 0.750 101  12    7     4   0   0     0   0   0.02   1.2
i 8     164.250 0.750 101  9     7     5   0   0     0   0   0.02   1.2
i 8     165.000 1.000 101  8     7     5   0   0     0   0   0.02   1.2
i 8     166.000 1.000 101  1     1     5   0   0     0   0   0.02   1.2

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 9     98.500  8.000 100  12    7     3   0   0     0   0   0      5
i 9     104.500 3.000 52   12    7     4   0   0     0   0   0      5
i 9     107.500 1.500 52   12    7     4   0   0     0   0   0      5
i 9     109.000 0.500 52   3     2     4   0   0     0   0   0      5
i 9     110.000 1.500 52   12    7     4   0   0     0   0   0      5
i 9     111.500 0.500 52   3     2     4   0   0     0   0   0      5
i 9     112.500 1.000 52   12    7     4   0   0     0   0   0      5
i 9     113.500 1.500 52   12    7     4   0   0     0   0   0      5
i 9     115.000 1.000 52   12    7     4   0   0     0   0   0      5
i 9     116.000 0.500 52   3     2     4   0   0     0   0   0      5
i 9     117.000 5.500 52   12    7     4   0   0     0   0   0      5
i 9     122.500 1.500 52   12    7     4   0   0     0   0   0      5
i 9     124.000 0.500 52   3     2     4   0   0     0   0   0      5
i 9     125.000 1.500 52   12    7     4   0   0     0   0   0      5
i 9     126.500 0.500 52   3     2     4   0   0     0   0   0      5
i 9     127.500 1.000 52   12    7     4   0   0     0   0   0      5
i 9     128.500 1.500 52   12    7     4   0   0     0   0   0      5
i 9     130.000 1.500 52   12    7     4   0   0     0   0   0      5
i 9     131.500 0.500 52   3     2     4   0   0     0   0   0      5
i 9     132.500 1.500 52   12    7     4   0   0     0   0   0      5
i 9     134.000 0.500 52   3     2     4   0   0     0   0   0      5
i 9     135.000 1.000 52   12    7     4   0   0     0   0   0      5
i 9     136.000 1.500 52   12    7     4   0   0     0   0   0      5
i 9     137.500 1.000 52   12    7     4   0   0     0   0   0      5
i 9     138.500 0.500 52   3     2     4   0   0     0   0   0      5
i 9     139.500 1.000 52   12    7     4   0   0     0   0   0      5
i 9     140.500 1.500 52   12    7     4   0   0     0   0   0      5
i 9     142.000 1.000 52   12    7     4   0   0     0   0   0      5
i 9     143.000 0.500 52   3     2     4   0   0     0   0   0      5
i 9     144.000 1.000 52   12    7     4   0   0     0   0   0      5
i 9     145.000 3.500 52   9     7     4   0   0     0   0   0      5
i 9     148.500 6.000 100  12    7     3   0   0     0   0   0      5
i 9     150.000 1.500 52   12    7     4   0   0     0   0   0      5
i 9     151.500 0.500 52   3     2     4   0   0     0   0   0      5
i 9     152.500 1.500 52   12    7     4   0   0     0   0   0      5
i 9     154.000 0.500 52   3     2     4   0   0     0   0   0      5
i 9     155.000 1.000 52   12    7     4   0   0     0   0   0      5
i 9     156.000 1.500 52   12    7     4   0   0     0   0   0      5
i 9     157.500 0.500 52   3     2     4   0   0     0   0   0      5
i 9     158.500 1.500 52   12    7     4   0   0     0   0   0      5
i 9     160.000 0.500 52   3     2     4   0   0     0   0   0      5
i 9     161.000 1.500 52   12    7     4   0   0     0   0   0      5
i 9     162.500 0.500 52   3     2     4   0   0     0   0   0      5
i 9     163.500 1.500 52   12    7     4   0   0     0   0   0      5
i 9     165.000 0.500 52   3     2     4   0   0     0   0   0      5
i 9     166.000 1.000 52   12    7     4   0   0     0   0   0      5
i 9     167.000 3.500 52   9     7     4   0   0     0   0   0      5
i 9     170.500 4.000 52   9     7     4   0   0     0   0   0      5
i 9     174.500 7.000 52   8     7     5   0   0     0   0   0      5

i 12 148.500 6.000 101 12 7 3 0 0 0 0 0 0

// SECTION 1C -- MEASURE 52
i 1 181.500 0 17.777909  // pitch ref = D 1st octave

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan  attack bright
i 3     181.500 0.500 101  7     6     8   0   0     0   -1   0      5
i 3     183.000 0.500 101  21    16    8   0   0     0   1    0      5
i 3     184.000 0.500 101  7     6     8   0   0     0   -1   0      5
i 3     185.500 0.500 101  7     6     8   0   0     0   -1   0      5
i 3     186.500 0.500 101  21    16    8   0   0     0   1    0      5
i 3     187.500 0.500 101  7     6     8   0   0     0   -1   0      5
i 3     189.000 0.500 101  7     6     8   0   0     0   -1   0      5
i 3     190.000 0.500 101  21    16    8   0   0     0   1    0      5
i 3     191.000 0.500 101  49    48    8   0   0     0   0    0      5
i 3     193.500 0.500 101  7     6     8   0   0     0   -1   0      5
i 3     195.000 0.500 101  21    16    8   0   0     0   1    0      5
i 3     196.000 0.500 101  7     6     8   0   0     0   -1   0      5
i 3     197.500 0.500 101  7     6     8   0   0     0   -1   0      5
i 3     198.500 0.500 101  21    16    8   0   0     0   1    0      5
i 3     199.500 1.500 101  3     2     8   0   0     0   -1   0      5
i 3     201.000 1.000 101  49    36    8   0   0     0   0.4  0      5
i 3     202.000 1.000 101  21    16    8   0   0     0   -0.4 0      5
i 3     203.000 0.500 101  7     6     8   0   0     0   -1   0      5
i 3     204.500 0.500 101  21    16    8   0   0     0   1    0      5
i 3     205.500 0.500 101  7     6     8   0   0     0   -1   0      5
i 3     207.000 0.500 101  7     6     8   0   0     0   -1   0      5
i 3     208.000 0.500 101  21    16    8   0   0     0   1    0      5
i 3     209.000 0.500 101  7     6     8   0   0     0   -1   0      5
i 3     210.500 0.500 101  7     6     8   0   0     0   -1   0      5
i 3     211.500 0.500 101  21    16    8   0   0     0   1    0      5
i 3     212.500 0.500 101  49    48    8   0   0     0   0    0      5
i 3     213.500 1.500 101  3     2     8   0   0     0   -1   0      5
i 3     215.000 1.500 101  49    36    8   0   0     0   0.4  0      5
i 3     216.500 1.000 101  21    16    8   0   0     0   -0.4 0      5
i 3     217.500 0.500 101  7     6     8   0   0     0   -1   0      5
i 3     219.000 0.500 101  21    16    8   0   0     0   1    0      5
i 3     220.000 0.500 101  7     6     8   0   0     0   -1   0      5
i 3     221.500 0.500 101  21    16    8   0   0     0   1    0      5
i 3     222.500 0.500 101  7     6     8   0   0     0   -1   0      5
i 3     224.000 0.500 101  21    16    8   0   0     0   1    0      5
i 3     225.000 0.500 101  7     6     8   0   0     0   -1   0      5
i 3     226.500 0.500 101  7     6     8   0   0     0   -1   0      5
i 3     227.500 0.500 101  21    16    8   0   0     0   1    0      5
i 3     228.500 1.500 101  3     2     8   0   0     0   1    0      5
i 3     230.000 1.000 101  49    36    8   0   0     0   0.4  0      5
i 3     231.000 1.000 101  21    16    8   0   0     0   -0.4 0      5
i 3     232.000 1.500 101  3     2     8   0   0     0   1    0      5
i 3     233.500 1.000 101  49    36    8   0   0     0   0.5  0      5
i 3     234.500 1.500 101  21    16    8   0   0     0   0    0      5
i 3     236.000 1.000 101  7     6     8   0   0     0   -0.5 0      5
i 3     237.500 1.500 101  3     2     8   0   0     0   1    0      5
i 3     239.000 1.500 101  49    36    8   0   0     0   0.6  0      5
i 3     240.500 1.500 101  21    16    8   0   0     0   0.2  0      5
i 3     242.000 1.000 101  7     6     8   0   0     0   -0.2 0      5
i 3     243.000 1.000 101  9     8     8   0   0     0   -0.6 0      5
i 3     244.000 1.000 101  49    48    8   0   0     0   -1   0      5

// 1   2         3    4    5    6    7    8    9    10   11   12   13   14   15   16
// instr    start          dur  loud pitch ratio    oct  end pitch oct  pan  endpan bright  end q     peak attack    decay
i 4 217.500 34.50 200 8  5  6 1  1 8 0 1    5 1000 27.5 27.5 6
i 4 217.500 34.50 200 9  8  7 11 8 7 0 1    5 1000 27.5 27.5 6
i 4 217.500 34.50 200 28 15 7 7  4 6 0 -0.8 5 1000 27.5 27.5 6
i 4 217.500 34.50 200 49 48 8 3  2 6 0 1    5 1000 27.5 27.5 6
i 4 217.500 34.50 200 9  7  8 9  8 6 0 -1   5 1000 27.5 27.5 6

i 4 217.500 27.50 100 8  5  6 8  5  6 0 1    1000 1000 30 1 6
i 4 217.500 27.50 100 9  8  7 9  8  7 0 1    1000 1000 30 1 6
i 4 217.500 27.50 100 28 15 7 28 15 7 0 -0.8 1000 1000 30 1 6
i 4 217.500 27.50 100 49 48 8 49 48 8 0 1    1000 1000 30 1 6
i 4 217.500 27.50 100 9  7  8 9  7  8 0 -1   1000 1000 30 1 6

// 1   2         3    4    5    6    7    8    9    10   11   12   13   14   15
// instr    start          dur  loud pitch ratio    oct  end pitch oct  pan  endpan bright  end q     peak
i 5 237.500 10.50 101 3 2 8 1 1 7 -1 1 2 0.5 7.5

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 6     181.500 0.500 135  7     6     8   0   0     0   -1  0.02   2.5
i 6     182.000 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     182.500 0.500 135  49    48    8   0   0     0   -1  0.02   2.5
i 6     183.000 0.500 135  21    16    8   0   0     0   1   0.02   2.5
i 6     183.500 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     184.000 0.500 135  7     6     8   0   0     0   -1  0.02   2.5
i 6     184.500 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     185.000 0.500 135  49    48    8   0   0     0   -1  0.02   2.5
i 6     185.500 0.500 135  7     6     8   0   0     0   -1  0.02   2.5
i 6     186.000 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     186.500 0.500 135  21    16    8   0   0     0   1   0.02   2.5
i 6     187.000 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     187.500 0.500 135  7     6     8   0   0     0   -1  0.02   2.5
i 6     188.000 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     188.500 0.500 135  49    48    8   0   0     0   -1  0.02   2.5
i 6     189.000 0.500 135  7     6     8   0   0     0   -1  0.02   2.5
i 6     189.500 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     190.000 0.500 135  21    16    8   0   0     0   1   0.02   2.5
i 6     190.500 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     191.000 0.500 135  49    48    8   0   0     0   -1  0.02   2.5
i 6     191.500 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     192.000 0.500 135  7     6     8   0   0     0   -1  0.02   2.5
i 6     192.500 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     193.000 0.500 135  49    48    8   0   0     0   -1  0.02   2.5
i 6     193.500 0.500 135  7     6     8   0   0     0   -1  0.02   2.5
i 6     194.000 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     194.500 0.500 135  49    48    8   0   0     0   -1  0.02   2.5
i 6     195.000 0.500 135  21    16    8   0   0     0   1   0.02   2.5
i 6     195.500 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     196.000 0.500 135  7     6     8   0   0     0   -1  0.02   2.5
i 6     196.500 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     197.000 0.500 135  49    48    8   0   0     0   -1  0.02   2.5
i 6     197.500 0.500 135  7     6     8   0   0     0   -1  0.02   2.5
i 6     198.000 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     198.500 0.500 135  21    16    8   0   0     0   1   0.02   2.5
i 6     199.000 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     199.500 0.500 135  3     2     8   0   0     0   -1  0.02   2.5
i 6     200.000 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     200.500 0.500 135  49    48    8   0   0     0   -1  0.02   2.5
i 6     201.000 0.500 135  49    36    8   0   0     0   -1  0.02   2.5
i 6     201.500 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     202.000 0.500 135  21    16    8   0   0     0   1   0.02   2.5
i 6     202.500 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     203.000 0.500 135  7     6     8   0   0     0   -1  0.02   2.5
i 6     203.500 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     204.000 0.500 135  49    48    8   0   0     0   -1  0.02   2.5
i 6     204.500 0.500 135  21    16    8   0   0     0   1   0.02   2.5
i 6     205.000 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     205.500 0.500 135  7     6     8   0   0     0   -1  0.02   2.5
i 6     206.000 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     206.500 0.500 135  49    48    8   0   0     0   -1  0.02   2.5
i 6     207.000 0.500 135  7     6     8   0   0     0   -1  0.02   2.5
i 6     207.500 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     208.000 0.500 135  21    16    8   0   0     0   1   0.02   2.5
i 6     208.500 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     209.000 0.500 135  7     6     8   0   0     0   -1  0.02   2.5
i 6     209.500 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     210.000 0.500 135  49    48    8   0   0     0   -1  0.02   2.5
i 6     210.500 0.500 135  7     6     8   0   0     0   -1  0.02   2.5
i 6     211.000 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     211.500 0.500 135  21    16    8   0   0     0   1   0.02   2.5
i 6     212.000 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     212.500 0.500 135  49    48    8   0   0     0   -1  0.02   2.5
i 6     213.000 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     213.500 0.500 135  3     2     8   0   0     0   -1  0.02   2.5
i 6     214.000 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     214.500 0.500 135  49    48    8   0   0     0   -1  0.02   2.5
i 6     215.000 0.500 135  49    36    8   0   0     0   -1  0.02   2.5
i 6     215.500 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     216.000 0.500 135  49    48    8   0   0     0   -1  0.02   2.5
i 6     216.500 0.500 135  21    16    8   0   0     0   1   0.02   2.5
i 6     217.000 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     217.500 0.500 135  7     6     8   0   0     0   -1  0.02   2.5
i 6     218.000 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     218.500 0.500 135  49    48    8   0   0     0   -1  0.02   2.5
i 6     219.000 0.500 135  21    16    8   0   0     0   1   0.02   2.5
i 6     219.500 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     220.000 0.500 135  7     6     8   0   0     0   -1  0.02   2.5
i 6     220.500 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     221.000 0.500 135  49    48    8   0   0     0   -1  0.02   2.5
i 6     221.500 0.500 135  21    16    8   0   0     0   1   0.02   2.5
i 6     222.000 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     222.500 0.500 135  7     6     8   0   0     0   -1  0.02   2.5
i 6     223.000 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     223.500 0.500 135  49    48    8   0   0     0   -1  0.02   2.5
i 6     224.000 0.500 135  21    16    8   0   0     0   1   0.02   2.5
i 6     224.500 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     225.000 0.500 135  7     6     8   0   0     0   -1  0.02   2.5
i 6     225.500 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     226.000 0.500 135  49    48    8   0   0     0   -1  0.02   2.5
i 6     226.500 0.500 135  7     6     8   0   0     0   -1  0.02   2.5
i 6     227.000 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     227.500 0.500 135  21    16    8   0   0     0   1   0.02   2.5
i 6     228.000 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     228.500 0.500 135  3     2     8   0   0     0   -1  0.02   2.5
i 6     229.000 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     229.500 0.500 135  49    48    8   0   0     0   -1  0.02   2.5
i 6     230.000 0.500 135  49    36    8   0   0     0   -1  0.02   2.5
i 6     230.500 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     231.000 0.500 135  21    16    8   0   0     0   1   0.02   2.5
i 6     231.500 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     232.000 0.500 135  3     2     8   0   0     0   -1  0.02   2.5
i 6     232.500 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     233.000 0.500 135  49    48    8   0   0     0   -1  0.02   2.5
i 6     233.500 0.500 135  49    36    8   0   0     0   -1  0.02   2.5
i 6     234.000 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     234.500 0.500 135  49    48    8   0   0     0   -1  0.02   2.5
i 6     235.000 0.500 135  21    16    8   0   0     0   1   0.02   2.5
i 6     235.500 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     236.000 0.500 135  49    48    8   0   0     0   -1  0.02   2.5
i 6     236.500 0.500 135  7     6     8   0   0     0   -1  0.02   2.5
i 6     237.000 0.500 135  49    48    8   0   0     0   -1  0.02   2.5
i 6     237.500 0.500 135  3     2     8   0   0     0   -1  0.02   2.5
i 6     238.000 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     238.500 0.500 135  49    48    8   0   0     0   -1  0.02   2.5
i 6     239.000 0.500 135  49    36    8   0   0     0   -1  0.02   2.5
i 6     239.500 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     240.000 0.500 135  49    48    8   0   0     0   -1  0.02   2.5
i 6     240.500 0.500 135  21    16    8   0   0     0   1   0.02   2.5
i 6     241.000 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     241.500 0.500 135  49    48    8   0   0     0   -1  0.02   2.5
i 6     242.000 0.500 135  7     6     8   0   0     0   -1  0.02   2.5
i 6     242.500 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     243.000 0.500 135  9     8     8   0   0     0   -1  0.02   2.5
i 6     243.500 0.500 135  28    15    7   0   0     0   -1  0.02   2.5
i 6     244.000 0.500 135  49    48    8   0   0     0   -1  0.02   2.5
i 6     244.500 0.500 135  28    15    7   0   0     0   -1  0.02   2.5

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 7     174.500 0.500 135  49    48    6   0   0     0   1   0.02   2.5
i 7     175.000 0.500 135  147   128   6   0   0     0   1   0.02   2.5
i 7     175.500 0.500 135  21    16    6   0   0     0   1   0.02   2.5
i 7     176.000 0.500 135  49    48    6   0   0     0   1   0.02   2.5
i 7     176.500 0.500 135  147   128   6   0   0     0   1   0.02   2.5
i 7     177.000 0.500 135  21    16    6   0   0     0   1   0.02   2.5
i 7     177.500 0.500 135  49    48    6   0   0     0   1   0.02   2.5
i 7     178.000 0.500 135  147   128   6   0   0     0   1   0.02   2.5
i 7     178.500 0.500 135  49    48    6   0   0     0   1   0.02   2.5
i 7     179.000 0.500 135  147   128   6   0   0     0   1   0.02   2.5
i 7     179.500 0.500 135  49    48    6   0   0     0   1   0.02   2.5
i 7     180.000 0.500 135  147   128   6   0   0     0   1   0.02   2.5
i 7     180.500 0.166 135  49    48    6   0   0     0   1   0.02   2.5
i 7     180.666 0.167 135  147   128   6   0   0     0   1   0.02   2.5
i 7     180.833 0.166 135  21    16    6   0   0     0   1   0.02   2.5
i 7     180.999 0.167 135  49    36    6   0   0     0   1   0.02   2.5
i 7     181.166 0.167 135  3     2     6   0   0     0   1   0.02   2.5
i 7     181.333 0.167 135  8     5     6   0   0     0   1   0.02   2.5
i 7     181.500 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     182.000 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     182.500 0.500 135  7     6     7   0   0     0   1   0.02   2.5
i 7     183.000 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     183.500 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     184.000 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     184.500 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     185.000 0.500 135  7     6     7   0   0     0   1   0.02   2.5
i 7     185.500 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     186.000 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     186.500 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     187.000 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     187.500 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     188.000 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     188.500 0.500 135  7     6     7   0   0     0   1   0.02   2.5
i 7     189.000 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     189.500 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     190.000 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     190.500 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     191.000 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     191.500 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     192.000 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     192.500 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     193.000 0.500 135  7     6     7   0   0     0   1   0.02   2.5
i 7     193.500 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     194.000 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     194.500 0.500 135  7     6     7   0   0     0   1   0.02   2.5
i 7     195.000 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     195.500 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     196.000 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     196.500 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     197.000 0.500 135  7     6     7   0   0     0   1   0.02   2.5
i 7     197.500 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     198.000 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     198.500 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     199.000 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     199.500 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     200.000 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     200.500 0.500 135  7     6     7   0   0     0   1   0.02   2.5
i 7     201.000 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     201.500 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     202.000 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     202.500 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     203.000 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     203.500 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     204.000 0.500 135  7     6     7   0   0     0   1   0.02   2.5
i 7     204.500 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     205.000 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     205.500 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     206.000 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     206.500 0.500 135  7     6     7   0   0     0   1   0.02   2.5
i 7     207.000 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     207.500 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     208.000 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     208.500 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     209.000 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     209.500 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     210.000 0.500 135  7     6     7   0   0     0   1   0.02   2.5
i 7     210.500 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     211.000 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     211.500 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     212.000 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     212.500 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     213.000 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     213.500 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     214.000 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     214.500 0.500 135  7     6     7   0   0     0   1   0.02   2.5
i 7     215.000 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     215.500 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     216.000 0.500 135  7     6     7   0   0     0   1   0.02   2.5
i 7     216.500 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     217.000 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     217.500 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     218.000 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     218.500 0.500 135  7     6     7   0   0     0   1   0.02   2.5
i 7     219.000 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     219.500 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     220.000 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     220.500 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     221.000 0.500 135  7     6     7   0   0     0   1   0.02   2.5
i 7     221.500 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     222.000 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     222.500 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     223.000 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     223.500 0.500 135  7     6     7   0   0     0   1   0.02   2.5
i 7     224.000 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     224.500 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     225.000 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     225.500 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     226.000 0.500 135  7     6     7   0   0     0   1   0.02   2.5
i 7     226.500 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     227.000 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     227.500 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     228.000 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     228.500 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     229.000 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     229.500 0.500 135  7     6     7   0   0     0   1   0.02   2.5
i 7     230.000 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     230.500 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     231.000 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     231.500 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     232.000 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     232.500 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     233.000 0.500 135  7     6     7   0   0     0   1   0.02   2.5
i 7     233.500 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     234.000 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     234.500 0.500 135  7     6     7   0   0     0   1   0.02   2.5
i 7     235.000 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     235.500 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     236.000 0.500 135  7     6     7   0   0     0   1   0.02   2.5
i 7     236.500 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     237.000 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     237.500 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     238.000 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     238.500 0.500 135  7     6     7   0   0     0   1   0.02   2.5
i 7     239.000 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     239.500 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     240.000 0.500 135  7     6     7   0   0     0   1   0.02   2.5
i 7     240.500 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     241.000 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     241.500 0.500 135  7     6     7   0   0     0   1   0.02   2.5
i 7     242.000 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     242.500 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     243.000 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     243.500 0.500 135  49    48    7   0   0     0   1   0.02   2.5
i 7     244.000 0.500 135  28    15    6   0   0     0   1   0.02   2.5
i 7     244.500 0.500 135  49    48    7   0   0     0   1   0.02   2.5

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 8     181.500 0.750 135  49    48    6   0   0     0   0   0.02   2.5
i 8     182.250 0.750 135  28    15    6   0   0     0   0   0.02   2.5
i 8     183.000 1.000 135  49    48    6   0   0     0   0   0.02   2.5
i 8     184.000 0.750 135  49    48    6   0   0     0   0   0.02   2.5
i 8     184.750 0.750 135  28    15    6   0   0     0   0   0.02   2.5
i 8     185.500 1.000 135  49    48    6   0   0     0   0   0.02   2.5
i 8     186.500 1.000 135  28    15    6   0   0     0   0   0.02   2.5
i 8     187.500 0.750 135  49    48    6   0   0     0   0   0.02   2.5
i 8     188.250 0.750 135  28    15    6   0   0     0   0   0.02   2.5
i 8     189.000 1.000 135  49    48    6   0   0     0   0   0.02   2.5
i 8     192.000 0.750 135  49    48    6   0   0     0   0   0.02   2.5
i 8     192.750 0.750 135  28    15    6   0   0     0   0   0.02   2.5
i 8     193.500 0.750 135  49    48    6   0   0     0   0   0.02   2.5
i 8     194.250 0.750 135  28    15    6   0   0     0   0   0.02   2.5
i 8     195.000 1.000 135  49    48    6   0   0     0   0   0.02   2.5
i 8     196.000 0.750 135  49    48    6   0   0     0   0   0.02   2.5
i 8     196.750 0.750 135  28    15    6   0   0     0   0   0.02   2.5
i 8     197.500 1.000 135  49    48    6   0   0     0   0   0.02   2.5
i 8     198.500 1.000 135  28    15    6   0   0     0   0   0.02   2.5
i 8     203.000 0.750 135  49    48    6   0   0     0   0   0.02   2.5
i 8     203.750 0.750 135  28    15    6   0   0     0   0   0.02   2.5
i 8     204.500 1.000 135  49    48    6   0   0     0   0   0.02   2.5
i 8     205.500 0.750 135  49    48    6   0   0     0   0   0.02   2.5
i 8     206.250 0.750 135  28    15    6   0   0     0   0   0.02   2.5
i 8     207.000 1.000 135  49    48    6   0   0     0   0   0.02   2.5
i 8     208.000 1.000 135  28    15    6   0   0     0   0   0.02   2.5
i 8     209.000 0.750 135  49    48    6   0   0     0   0   0.02   2.5
i 8     209.750 0.750 135  28    15    6   0   0     0   0   0.02   2.5
i 8     210.500 1.000 135  49    48    6   0   0     0   0   0.02   2.5
i 8     217.500 0.750 135  49    48    6   0   0     0   0   0.02   2.5
i 8     218.250 0.750 135  28    15    6   0   0     0   0   0.02   2.5
i 8     219.000 1.000 135  49    48    6   0   0     0   0   0.02   2.5
i 8     220.000 0.750 135  49    48    6   0   0     0   0   0.02   2.5
i 8     220.750 0.750 135  28    15    6   0   0     0   0   0.02   2.5
i 8     221.500 1.000 135  49    48    6   0   0     0   0   0.02   2.5
i 8     222.500 0.750 135  49    48    6   0   0     0   0   0.02   2.5
i 8     223.250 0.750 135  28    15    6   0   0     0   0   0.02   2.5
i 8     224.000 1.000 135  49    48    6   0   0     0   0   0.02   2.5
i 8     225.000 0.750 135  49    48    6   0   0     0   0   0.02   2.5
i 8     225.750 0.750 135  28    15    6   0   0     0   0   0.02   2.5
i 8     226.500 1.000 135  49    48    6   0   0     0   0   0.02   2.5
i 8     227.500 1.000 135  28    15    6   0   0     0   0   0.02   2.5

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 9     174.500 7.000 30   147   128   5   0   0     0   0   0      5
i 9     181.500 1.500 30   9     8     5   0   0     0   0   0      5
i 9     183.000 0.500 30   8     5     4   0   0     0   0   0      5
i 9     184.000 1.500 30   9     8     5   0   0     0   0   0      5
i 9     185.500 1.000 30   9     8     5   0   0     0   0   0      5
i 9     186.500 0.500 30   8     5     4   0   0     0   0   0      5
i 9     187.500 1.500 30   9     8     5   0   0     0   0   0      5
i 9     189.000 1.000 30   9     8     5   0   0     0   0   0      5
i 9     190.000 0.500 30   8     5     4   0   0     0   0   0      5
i 9     191.000 2.500 30   21    16    5   0   0     0   0   0      5
i 9     193.500 1.500 30   9     8     5   0   0     0   0   0      5
i 9     195.000 0.500 30   8     5     4   0   0     0   0   0      5
i 9     196.000 1.500 30   9     8     5   0   0     0   0   0      5
i 9     197.500 1.000 30   9     8     5   0   0     0   0   0      5
i 9     198.500 0.500 30   8     5     4   0   0     0   0   0      5
i 9     199.500 3.500 30   21    16    5   0   0     0   0   0      5
i 9     203.000 1.500 30   9     8     5   0   0     0   0   0      5
i 9     204.500 0.500 30   8     5     4   0   0     0   0   0      5
i 9     205.500 1.500 30   9     8     5   0   0     0   0   0      5
i 9     207.000 1.000 30   9     8     5   0   0     0   0   0      5
i 9     208.000 0.500 30   8     5     4   0   0     0   0   0      5
i 9     209.000 1.500 30   9     8     5   0   0     0   0   0      5
i 9     210.500 1.000 30   9     8     5   0   0     0   0   0      5
i 9     211.500 0.500 30   8     5     4   0   0     0   0   0      5
i 9     212.500 5.000 30   21    16    5   0   0     0   0   0      5
i 9     217.500 1.500 30   9     8     5   0   0     0   0   0      5
i 9     219.000 0.500 30   8     5     4   0   0     0   0   0      5
i 9     220.000 1.500 30   9     8     5   0   0     0   0   0      5
i 9     221.500 0.500 30   8     5     4   0   0     0   0   0      5
i 9     222.500 1.500 30   9     8     5   0   0     0   0   0      5
i 9     224.000 0.500 30   8     5     4   0   0     0   0   0      5
i 9     225.000 1.500 30   9     8     5   0   0     0   0   0      5
i 9     226.500 1.000 30   9     8     5   0   0     0   0   0      5
i 9     227.500 0.500 30   8     5     4   0   0     0   0   0      5
i 9     228.500 3.500 30   21    16    5   0   0     0   0   0      5
i 9     232.000 5.500 30   21    16    5   0   0     0   0   0      5
i 9     237.500 7.500 30   49    48    4   0   0     0   0   0      5

i 9 217.500 1.500 30 9  8  4 0 0 0 0 0 5
i 9 219.000 0.500 30 8  5  3 0 0 0 0 0 5
i 9 220.000 1.500 30 9  8  4 0 0 0 0 0 5
i 9 221.500 0.500 30 8  5  3 0 0 0 0 0 5
i 9 222.500 1.500 30 9  8  4 0 0 0 0 0 5
i 9 224.000 0.500 30 8  5  3 0 0 0 0 0 5
i 9 225.000 1.500 30 9  8  4 0 0 0 0 0 5
i 9 226.500 1.000 30 9  8  4 0 0 0 0 0 5
i 9 227.500 0.500 30 8  5  3 0 0 0 0 0 5
i 9 228.500 3.500 30 21 16 4 0 0 0 0 0 5
i 9 232.000 5.500 30 21 16 4 0 0 0 0 0 5
i 9 237.500 7.500 30 49 48 3 0 0 0 0 0 5
</CsScore>
</CsoundSynthesizer>
