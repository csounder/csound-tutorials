<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-alves-hiway-4-modern.csd: Highway 70, Part 4
// Bill Alves. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 256, 7, -1, 100, -1, 56, 1, 100, 1)
Tab2@global:i = ftgen(2, 0, 4096, 8, 1, 2301, 0.86, 897, 0.55, 468, 0, 182, 0.01, 248, 0)
Tab3@global:i = ftgen(3, 0, 4096, 8, 1, 2048, 0.1, 1024, 0, 1024, 0)
Tab4@global:i = ftgen(4, 0, 8192, 10, 1)

// orchestra file for part 4 of highway 70 by bill alves (c)1997

gverbl@global:a init 0               // initialize the reverb globals
gverbr@global:a init 0
gpref@global:i = 16.88751            // initialize the pitch reference (c# octave 1)
gtempo@global:i = 212.001            // for beat to second conversion
glevell@global:k init 1              // global level controls
glevelr@global:k init 1

// pitch reference change
instr 1                              // sets new global pitch ref to p4
  // must be numbered 1 to be called first
  gpref = p4
endin

// global level change
instr 2                              // this instrument effects overall changes in volume
  levellstart:i = p4                 // crescendo or decrescendo from p4 (left)
  levelrstart:i = p5                 // and p5 (right) to
  levellend:i = p6                   // level p6 (left)
  levelrend:i = p7                   // and p7 (right)
  time:i = p3                        // over the duration p3
  glevell = line:k(levellstart, time, levellend)
  glevelr = line:k(levelrstart, time, levelrend)
endin

// high gtr
instr 3                              // guitar sample with resonant upper octave
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    pan
  // p12           not used
  // p13      =    brightness
  oct:i = pow:i(2, (p7 - 2))
  origpch:i = 223                    // original freq of the guitar sample
  ipan:i = (p11 + 1) / 2             // convert pan from -1/1 to 0/1 range
  maxamp:i = 0.001                   // overall amp factor
  freq:i = gpref * oct * p5 / p6     // calculate frequency of note
  irelease:i = 0.08                  // to extend the release past p3
  p3 = p3 + irelease

  env:k = linseg:k(0, 0.03, p4, p3 - irelease, p4, irelease, 0)
  orig:a = diskin:a("gtrA4.aif", freq / origpch, 0)
  filtenv:k = line:k(freq * p13, p3, freq * 2) // LP filter envelope
  filt:a = butterlp(orig, filtenv)
  filt = balance(filt, orig)         // normalize amplitude
  acomb:a = comb(orig, 9, 2 / freq)  // resonate upper octave
  acomb = balance(acomb, orig)
  sig:a = (acomb + filt) * maxamp * env // mix the two
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl * 0.79, sigr * 0.79
  gverbl = gverbl + sigl * 0.1
  gverbr = gverbr + sigr * 0.1
endin

// doppler
instr 5                              // plays back car horn sample with doppler-like pitch slide
  // p4       =    loudness
  // p5-7     =    start pitch num/den, oct
  // p8-10    =    end pitch num/den, oct
  // p11      =    start pan
  // p12      =    end pan
  // p13      =    brightness
  // p14      =    delay depth
  // p15      =    peak time
  startoct:i = pow:i(2, (p7 - 2))
  endoct:i = pow:i(2, (p10 - 3))
  startp:i = gpref * startoct * p5 / p6 // beginning pitch of note
  endp:i = gpref * endoct * p8 / p9  // ending pitch of note
  maxamp:i = 0.0015                  // overall amp factor
  startpan:i = (p11 + 1) / 2         // convert pan from -1/1 to 0/1 range
  endpan:i = (p12 + 1) / 2           // pan at end of note
  origpch:i = 376                    // original freq of the car horn fund.
  depth:i = p14                      // max depth of delay in seconds
  idelay1:i = linrand:i(depth)       // random delay times up to idepth
  delay2:i = linrand:i(depth)
  delay3:i = linrand:i(depth)
  ipeak:i = p15 * 60 / gtempo        // convert to seconds
  // triangular loudness envelope
  env:k = linseg:k(0, ipeak, p4, p3 - ipeak, 0) // p4 is loudness, ipeak is peak time
  kpan:k = linseg:k(startpan, ipeak, endpan, p3 - ipeak, endpan)
  freqndx:k = linseg:k(0, ipeak, 0.895, p3 - ipeak, 1) // lookup spline pitch envelope
  freq:k = tablei:k(freqndx, 2, 1)   // pitch envelope
  speed:k = (freq * (startp - endp) + endp) / origpch
  samp:a = diskin:a("carhorn.aif", speed)
  res:a = butterlp(samp, speed * origpch * p13 * (1 + env) / p4)
  orig:a = balance(res, samp)        // normalize amplitude
  a0:a delayr depth                  // triple-tap delay line at random times
  a1:a = deltapi(idelay1)
  a2:a = deltapi(delay2)
  a3:a = deltapi(delay3)
  delayw orig
  sig:a = (orig + a1 + a2 + a3) * env * maxamp
  sigl:a = sig * kpan * glevell
  sigr:a = sig * (1 - kpan) * glevelr
  outs sigl * 0.79, sigr * 0.79
  gverbl = gverbl + sigl
  gverbr = gverbr + sigr
endin

// guitar 1
instr 6                              // instrument to play back electric bass sample
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    pan
  // p12      =    attack
  // p13      =    brightness
  oct:i = pow:i(2, (p7 - 2))
  origpch:i = 113                    // original freq of the bass sample
  ipan:i = (p11 + 1) / 2             // convert pan from -1/1 to 0/1 range
  maxamp:i = 0.006                   // overall amp factor
  freq:i = gpref * oct * p5 / p6     // calculate frequency of note
  irelease:i = 0.2                   // to extend the release past p3
  p3 = p3 + irelease

  env:k = linseg:k(0, p12, p4, p3 - 0.06, 0)
  samp:a = diskin:a("BassA3.aif", freq / (4 * origpch), 0)
  sigf:a = butterlp(samp, freq * p13) // LP filter, p13 is brightness
  sigh:a = butterhp(sigf, freq / 2)  // HP too for rumble
  sig:a = balance(sigh, samp)        // normalize amplitude
  sig = sig * maxamp * env
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl * 0.79, sigr * 0.79
  gverbl = gverbl + sigl * 0.2
  gverbr = gverbr + sigr * 0.2
endin

// guitar 2
instr 7                              // instrument to play and distort electric bass sample
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    pan
  // p12           not used
  // p13      =    brightness
  oct:i = pow:i(2, (p7 - 2))
  origpch:i = 113                    // original freq of the bass sample
  maxamp:i = 0.0045                  // overall amp factor
  startpan:i = (p11 + 1) / 2         // convert pan from -1/1 to 0/1 range
  endpan:i = (p12 + 1) / 2           // pan at end of note
  freq:i = gpref * oct * p5 / p6     // calculate frequency of note
  irelease:i = 0.05                  // to extend the release past p3
  p3 = p3 + irelease

  kpan:k = linseg:k(startpan, p3, endpan)
  env:k = linseg:k(p4, p3 - irelease, p4, irelease, 0)
  sig:a = diskin:a("BassA3.aif", freq / origpch, 0)
  samp:a = tablei:a(((sig / 32768) + 1) / 2, 1, 1) // non-linear distortion lookup
  res:a = butterlp(samp, freq * p13) // LP filter, p13 is brightness
  orig:a = balance(res, samp)        // normalize amplitude
  sig = sig * maxamp * env
  sigl:a = sig * kpan * glevell
  sigr:a = sig * (1 - kpan) * glevelr
  outs sigl * 0.79, sigr * 0.79
  gverbl = gverbl + sigl * 0.5
  gverbr = gverbr + sigr * 0.5
endin

// guitar 3
instr 8                              // instrument to play back electric bass sample
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    pan
  // p12      =    attack
  // p13      =    brightness
  oct:i = pow:i(2, (p7 - 2))
  origpch:i = 113                    // original freq of the bass sample
  ipan:i = (p11 + 1) / 2             // convert pan from -1/1 to 0/1 range
  maxamp:i = 0.005                   // overall amp factor
  freq:i = gpref * oct * p5 / p6     // calculate frequency of note
  irelease:i = 0.2                   // to extend the release past p3
  p3 = p3 + irelease

  env:k = linseg:k(0, p12, p4, p3 - 0.06, 0)
  samp:a = diskin:a("BassA3.aif", freq / (4 * origpch), 0)
  sigf:a = butterlp(samp, freq * p13) // LP filter, p13 is brightness
  sigh:a = butterhp(sigf, freq / 2)  // HP too for rumble
  sig:a = balance(sigh, samp)        // normalize amplitude
  sig = sig * maxamp * env
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl * 0.79, sigr * 0.79
  gverbl = gverbl + sigl * 0.2
  gverbr = gverbr + sigr * 0.2
endin

// bass
instr 9                              // another instrument to distort bass sample
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    start pan
  // p12      =    end pan
  // p13      =    brightness
  oct:i = pow:i(2, (p7 - 2))
  origpch:i = 113                    // original freq of the bass sample
  maxamp:i = 0.007                   // overall amp factor
  startpan:i = (p11 + 1) / 2         // convert pan from -1/1 to 0/1 range
  endpan:i = (p12 + 1) / 2           // pan at end of note
  freq:i = gpref * oct * p5 / p6     // calculate frequency of note
  irelease:i = 0.05                  // to extend the release past p3
  p3 = p3 + irelease

  kpan:k = linseg:k(startpan, p3, endpan)
  env:k = linseg:k(p4, p3 - irelease, p4, irelease, 0)
  sig:a = diskin:a("BassA3.aif", freq / origpch, 0)
  samp:a = tablei:a(((sig / 32768) + 1) / 2, 1, 1) // non-linear distortion lookup
  filtenv:k = linseg:k(freq * p13, 0.5, freq * p13 / 8, 0.5, freq * p13, p3 - 1, freq * p13)
  res:a = butterlp(samp, filtenv)    // LP filter sweep (on long notes)
  orig:a = balance(res, samp)        // normalize amplitude
  sig = sig * maxamp * env
  sigl:a = sig * kpan * glevell
  sigr:a = sig * (1 - kpan) * glevelr
  outs sigl * 0.79, sigr * 0.79
  gverbl = gverbl + sigl * 0.5
  gverbr = gverbr + sigr * 0.5
endin

// car door
instr 11                             // drum-like sound
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    pan
  oct:i = pow:i(2, (p7 - 2))
  origpch:i = 175                    // reference freq of the car door sample
  maxamp:i = 0.004                   // overall amp factor
  freq:i = gpref * oct * p5 / p6     // calculate frequency of note
  irelease:i = 0                     // to extend the release past p3
  p3 = p3 + irelease
  ipan:i = (p11 + 1) / 2             // convert pan from -1/1 to 0/1 range

  env:k = linseg:k(p4, p3 - 0.1, p4, 0.1, 0)
  orig:a = diskin:a("LoCarDr.aif", freq / origpch, 0)
  sig:a = orig * maxamp * env
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl * 0.79, sigr * 0.79
  gverbl = gverbl + sigl * 0.01
  gverbr = gverbr + sigr * 0.01
endin

// gong
instr 12                             // instrument to play gong sample
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    pan
  oct:i = pow:i(2, (p7 - 2))
  origpch:i = 55                     // original freq of the gong sample
  maxamp:i = 0.003                   // overall amp factor
  freq:i = gpref * oct * p5 / p6     // calculate frequency of note
  irelease:i = 0                     // to extend the release past p3
  p3 = p3 + irelease
  ipan:i = (p11 + 1) / 2             // convert pan from -1/1 to 0/1 range

  env:k = linseg:k(p4, p3 - 0.1, p4, 0.1, 0)
  orig:a = diskin:a("Gong.aif", freq / origpch, 0)
  sig:a = orig * maxamp * env
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl * 0.79, sigr * 0.79
  gverbl = gverbl + sigl
  gverbr = gverbr + sigr
endin

// mid drums
instr 13                             // drum-like sound
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    pan
  oct:i = pow:i(2, (p7 - 2))
  origpch:i = 175                    // reference freq of the car door sample
  maxamp:i = 0.0015                  // overall amp factor
  freq:i = gpref * oct * p5 / p6     // calculate frequency of note
  irelease:i = 0                     // to extend the release past p3
  p3 = p3 + irelease
  ipan:i = (p11 + 1) / 2             // convert pan from -1/1 to 0/1 range

  env:k = linseg:k(p4, p3 - 0.1, p4, 0.1, 0)
  orig:a = diskin:a("MidCarDr.aif", freq / origpch, 0)
  sig:a = orig * maxamp * env
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl * 0.79, sigr * 0.79
  gverbl = gverbl + sigl * 0.01
  gverbr = gverbr + sigr * 0.01
endin

// reverb
instr 99                             // reverb instrument, runs always, must be numbered last
  verbl:a = reverb(gverbl, 2)        // use different reverb algorithms
  verbr:a = reverb2(gverbr, 1.5, 0.3) // for left and right channels
  outs (verbl * 0.2 + verbr * 0.05) * 0.79, (verbl * 0.05 + verbr * 0.2) * 0.79
  gverbl = 0                         // reinitialize global reverb variables
  gverbr = 0
endin
</CsInstruments>
<CsScore>
// Score file for part 4 of highway 70 by bill alves (c)1997

// DISTORTION LOOKUP FOR BASS INSTR
// SPLINE PITCH ENVELOPE FOR DOPPLER
// SPLINE PITCH ENVELOPE FOR SUSTAIN
// SINE WAVE FOR MODULATION

t 0.000 212.001

// SECTION 4B -- MEASURE 190
i 1  0  0    16.88751  // PITCH REF = C# 1ST OCTAVE (A=440)
i 2  0  0.01 1        1 1   1  // ADJUST LEVELS
i 2  64 10   1        1 1.6 1.6  // CRESC FROM BEATS 64-74
i 99 0  145  // TURN ON REVERB

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start  dur   loud pitch ratio oct end pitch oct pan  endpan bright
i 3     0.000  3.000 64   1     1     6   0   0     0   1    0      5
i 3     9.000  0.500 64   1     1     6   0   0     0   1    0      5
i 3     10.500 0.500 64   9     8     6   0   0     0   -1   0      5
i 3     11.500 0.500 64   1     1     6   0   0     0   1    0      5
i 3     13.000 0.500 64   9     8     6   0   0     0   -1   0      5
i 3     14.000 0.500 64   1     1     6   0   0     0   1    0      5
i 3     15.000 0.500 64   1     1     6   0   0     0   1    0      5
i 3     16.500 0.500 64   1     1     6   0   0     0   1    0      5
i 3     17.500 0.500 64   9     8     6   0   0     0   -1   0      5
i 3     18.500 0.500 64   1     1     6   0   0     0   1    0      5
i 3     24.000 0.500 64   1     1     6   0   0     0   1    0      5
i 3     25.500 0.500 64   9     8     6   0   0     0   -1   0      5
i 3     26.500 0.500 64   1     1     6   0   0     0   1    0      5
i 3     28.000 0.500 64   9     8     6   0   0     0   -1   0      5
i 3     29.000 0.500 64   1     1     6   0   0     0   1    0      5
i 3     30.000 0.500 64   1     1     6   0   0     0   1    0      5
i 3     31.500 0.500 64   1     1     6   0   0     0   1    0      5
i 3     32.500 0.500 64   9     8     6   0   0     0   -1   0      5
i 3     33.500 0.500 64   1     1     6   0   0     0   1    0      5
i 3     34.500 0.500 64   1     1     6   0   0     0   1    0      5
i 3     36.000 0.500 64   1     1     6   0   0     0   1    0      5
i 3     37.000 0.500 64   9     8     6   0   0     0   -1   0      5
i 3     38.000 0.500 64   1     1     6   0   0     0   1    0      5
i 3     39.000 1.500 64   7     6     6   0   0     0   -1   0      5
i 3     40.500 1.000 64   9     8     6   0   0     0   -0.3 0      5
i 3     41.500 1.000 64   49    48    6   0   0     0   0.3  0      5
i 3     42.500 0.500 64   1     1     6   0   0     0   1    0      5
i 3     44.000 0.500 64   9     8     6   0   0     0   -1   0      5
i 3     45.000 0.500 64   1     1     6   0   0     0   1    0      5
i 3     46.500 0.500 64   9     8     6   0   0     0   -1   0      5
i 3     47.500 0.500 64   1     1     6   0   0     0   1    0      5
i 3     48.500 0.500 64   1     1     6   0   0     0   1    0      5
i 3     50.000 0.500 64   9     8     6   0   0     0   -1   0      5
i 3     51.000 0.500 64   1     1     6   0   0     0   1    0      5
i 3     52.500 0.500 64   9     8     6   0   0     0   -1   0      5
i 3     53.500 0.500 64   1     1     6   0   0     0   1    0      5
i 3     55.000 0.500 64   9     8     6   0   0     0   -1   0      5
i 3     56.000 0.500 64   1     1     6   0   0     0   1    0      5
i 3     57.500 0.500 64   9     8     6   0   0     0   -1   0      5
i 3     58.500 0.500 64   1     1     6   0   0     0   1    0      5
i 3     59.500 1.500 64   7     6     6   0   0     0   -1   0      5
i 3     61.000 1.000 64   9     8     6   0   0     0   -0.3 0      5
i 3     62.000 1.000 64   49    48    6   0   0     0   0.3  0      5
i 3     63.000 1.500 64   7     6     6   0   0     0   -1   0      5
i 3     64.500 1.500 64   9     8     6   0   0     0   -0.3 0      5
i 3     66.000 1.000 64   49    48    6   0   0     0   0.3  0      5
i 3     67.000 1.500 64   7     6     6   0   0     0   -1   0      5
i 3     68.500 1.500 64   9     8     6   0   0     0   -0.6 0      5
i 3     70.000 1.000 64   49    48    6   0   0     0   -0.2 0      5
i 3     71.000 1.000 64   1     1     6   0   0     0   0.2  0      5
i 3     72.000 1.000 64   15    8     5   0   0     0   0.6  0      5
i 3     73.000 0.143 64   7     4     5   0   0     0   1    0      5
i 3     73.143 0.143 64   1     1     6   0   0     0   0.7  0      5
i 3     73.285 0.143 64   9     8     6   0   0     0   0.4  0      5
i 3     73.428 0.144 64   9     7     6   0   0     0   0.1  0      5
i 3     73.571 0.143 64   21    16    6   0   0     0   -0.2 0      5
i 3     73.714 0.143 64   3     2     6   0   0     0   -0.5 0      5
i 3     73.856 0.144 64   12    7     6   0   0     0   -0.8 0      5

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start  dur   loud pitch ratio oct end pitch oct pan   attack bright
i 6     0.000  0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     0.500  0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     1.000  0.500 64   7     4     5   0   0     0   -1    0.01   7
i 6     1.500  0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     2.000  0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     2.500  0.500 64   7     4     5   0   0     0   -1    0.01   7
i 6     3.000  0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     3.500  0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     4.000  0.500 64   7     4     5   0   0     0   -1    0.01   7
i 6     4.500  0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     5.000  0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     5.500  0.500 64   7     4     5   0   0     0   -1    0.01   7
i 6     6.000  0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     6.500  0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     7.000  0.500 64   7     4     5   0   0     0   -1    0.01   7
i 6     7.500  0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     8.000  0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     8.500  0.500 64   7     4     5   0   0     0   -1    0.01   7
i 6     9.000  0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     9.500  0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     10.000 0.500 64   7     4     5   0   0     0   -1    0.01   7
i 6     10.500 0.500 64   9     8     6   0   0     0   -1    0.01   7
i 6     11.000 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     11.500 0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     12.000 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     12.500 0.500 64   7     4     5   0   0     0   -1    0.01   7
i 6     13.000 0.500 64   9     8     6   0   0     0   -1    0.01   7
i 6     13.500 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     14.000 0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     14.500 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     15.000 0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     15.500 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     16.000 0.500 64   7     4     5   0   0     0   -1    0.01   7
i 6     16.500 0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     17.000 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     17.500 0.500 64   9     8     6   0   0     0   -1    0.01   7
i 6     18.000 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     18.500 0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     19.000 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     19.500 0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     20.000 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     20.500 0.500 64   7     4     5   0   0     0   -1    0.01   7
i 6     21.000 0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     21.500 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     22.000 0.500 64   7     4     5   0   0     0   -1    0.01   7
i 6     22.500 0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     23.000 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     23.500 0.500 64   7     4     5   0   0     0   -1    0.01   7
i 6     24.000 0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     24.500 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     25.000 0.500 64   7     4     5   0   0     0   -1    0.01   7
i 6     25.500 0.500 64   9     8     6   0   0     0   -1    0.01   7
i 6     26.000 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     26.500 0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     27.000 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     27.500 0.500 64   7     4     5   0   0     0   -1    0.01   7
i 6     28.000 0.500 64   9     8     6   0   0     0   -1    0.01   7
i 6     28.500 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     29.000 0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     29.500 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     30.000 0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     30.500 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     31.000 0.500 64   7     4     5   0   0     0   -1    0.01   7
i 6     31.500 0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     32.000 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     32.500 0.500 64   9     8     6   0   0     0   -1    0.01   7
i 6     33.000 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     33.500 0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     34.000 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     34.500 0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     35.000 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     35.500 0.500 64   7     4     5   0   0     0   -1    0.01   7
i 6     36.000 0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     36.500 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     37.000 0.500 64   9     8     6   0   0     0   -1    0.01   7
i 6     37.500 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     38.000 0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     38.500 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     39.000 0.500 64   7     6     6   0   0     0   -1    0.01   7
i 6     39.500 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     40.000 0.500 64   7     4     5   0   0     0   -1    0.01   7
i 6     40.500 0.500 64   9     8     6   0   0     0   -1    0.01   7
i 6     41.000 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     41.500 0.500 64   49    48    6   0   0     0   -1    0.01   7
i 6     42.000 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     42.500 0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     43.000 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     43.500 0.500 64   7     4     5   0   0     0   -1    0.01   7
i 6     44.000 0.500 64   9     8     6   0   0     0   -1    0.01   7
i 6     44.500 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     45.000 0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     45.500 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     46.000 0.500 64   7     4     5   0   0     0   -1    0.01   7
i 6     46.500 0.500 64   9     8     6   0   0     0   -1    0.01   7
i 6     47.000 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     47.500 0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     48.000 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     48.500 0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     49.000 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     49.500 0.500 64   7     4     5   0   0     0   -1    0.01   7
i 6     50.000 0.500 64   9     8     6   0   0     0   -1    0.01   7
i 6     50.500 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     51.000 0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     51.500 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     52.000 0.500 64   7     4     5   0   0     0   -1    0.01   7
i 6     52.500 0.500 64   9     8     6   0   0     0   -1    0.01   7
i 6     53.000 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     53.500 0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     54.000 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     54.500 0.500 64   7     4     5   0   0     0   -1    0.01   7
i 6     55.000 0.500 64   9     8     6   0   0     0   -1    0.01   7
i 6     55.500 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     56.000 0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     56.500 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     57.000 0.500 64   7     4     5   0   0     0   -1    0.01   7
i 6     57.500 0.500 64   9     8     6   0   0     0   -1    0.01   7
i 6     58.000 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     58.500 0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     59.000 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     59.500 0.500 64   7     6     6   0   0     0   -1    0.01   7
i 6     60.000 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     60.500 0.500 64   7     4     5   0   0     0   -1    0.01   7
i 6     61.000 0.500 64   9     8     6   0   0     0   -1    0.01   7
i 6     61.500 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     62.000 0.500 64   49    48    6   0   0     0   -1    0.01   7
i 6     62.500 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     63.000 0.500 64   7     6     6   0   0     0   -1    0.01   7
i 6     63.500 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     64.000 0.500 64   7     4     5   0   0     0   -1    0.01   7
i 6     64.500 0.500 64   9     8     6   0   0     0   -1    0.01   7
i 6     65.000 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     65.500 0.500 64   7     4     5   0   0     0   -1    0.01   7
i 6     66.000 0.500 64   49    48    6   0   0     0   -1    0.01   7
i 6     66.500 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     67.000 0.500 64   7     6     6   0   0     0   -1    0.01   7
i 6     67.500 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     68.000 0.500 64   7     4     5   0   0     0   -1    0.01   7
i 6     68.500 0.500 64   9     8     6   0   0     0   -1    0.01   7
i 6     69.000 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     69.500 0.500 64   7     4     5   0   0     0   -1    0.01   7
i 6     70.000 0.500 64   49    48    6   0   0     0   -1    0.01   7
i 6     70.500 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     71.000 0.500 64   1     1     6   0   0     0   -1    0.01   7
i 6     71.500 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     72.000 0.500 64   15    8     5   0   0     0   -1    0.01   7
i 6     72.500 0.500 64   3     2     5   0   0     0   -1    0.01   7
i 6     73.000 0.125 64   7     4     5   0   0     0   -1    0.01   7
i 6     73.125 0.125 64   1     1     6   0   0     0   -0.75 0.01   7
i 6     73.250 0.125 64   49    48    6   0   0     0   -0.5  0.01   7
i 6     73.375 0.125 64   9     8     6   0   0     0   -0.25 0.01   7
i 6     73.500 0.125 64   9     7     6   0   0     0   0     0.01   7
i 6     73.625 0.125 64   21    16    6   0   0     0   0.25  0.01   7
i 6     73.750 0.125 64   3     2     6   0   0     0   0.5   0.01   7
i 6     73.875 0.125 64   12    7     6   0   0     0   0.75  0.01   7

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start  dur   loud pitch ratio oct end pitch oct pan  attack bright
i 7     0.000  0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     0.500  0.500 64   7     4     4   0   0     0   1    0.02   4
i 7     1.000  0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     1.500  0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     2.000  0.500 64   7     4     4   0   0     0   1    0.02   4
i 7     2.500  0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     3.000  0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     3.500  0.500 64   7     4     4   0   0     0   1    0.02   4
i 7     4.000  0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     4.500  0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     5.000  0.500 64   7     4     4   0   0     0   1    0.02   4
i 7     5.500  0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     6.000  0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     6.500  0.500 64   7     4     4   0   0     0   1    0.02   4
i 7     7.000  0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     7.500  0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     8.000  0.500 64   7     4     4   0   0     0   1    0.02   4
i 7     8.500  0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     9.000  0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     9.500  0.500 64   7     4     4   0   0     0   1    0.02   4
i 7     10.000 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     10.500 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     11.000 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     11.500 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     12.000 0.500 64   7     4     4   0   0     0   1    0.02   4
i 7     12.500 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     13.000 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     13.500 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     14.000 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     14.500 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     15.000 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     15.500 0.500 64   7     4     4   0   0     0   1    0.02   4
i 7     16.000 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     16.500 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     17.000 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     17.500 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     18.000 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     18.500 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     19.000 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     19.500 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     20.000 0.500 64   7     4     4   0   0     0   1    0.02   4
i 7     20.500 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     21.000 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     21.500 0.500 64   7     4     4   0   0     0   1    0.02   4
i 7     22.000 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     22.500 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     23.000 0.500 64   7     4     4   0   0     0   1    0.02   4
i 7     23.500 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     24.000 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     24.500 0.500 64   7     4     4   0   0     0   1    0.02   4
i 7     25.000 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     25.500 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     26.000 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     26.500 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     27.000 0.500 64   7     4     4   0   0     0   1    0.02   4
i 7     27.500 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     28.000 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     28.500 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     29.000 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     29.500 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     30.000 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     30.500 0.500 64   7     4     4   0   0     0   1    0.02   4
i 7     31.000 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     31.500 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     32.000 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     32.500 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     33.000 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     33.500 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     34.000 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     34.500 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     35.000 0.500 64   7     4     4   0   0     0   1    0.02   4
i 7     35.500 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     36.000 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     36.500 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     37.000 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     37.500 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     38.000 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     38.500 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     39.000 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     39.500 0.500 64   7     4     4   0   0     0   1    0.02   4
i 7     40.000 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     40.500 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     41.000 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     41.500 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     42.000 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     42.500 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     43.000 0.500 64   7     4     4   0   0     0   1    0.02   4
i 7     43.500 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     44.000 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     44.500 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     45.000 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     45.500 0.500 64   7     4     4   0   0     0   1    0.02   4
i 7     46.000 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     46.500 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     47.000 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     47.500 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     48.000 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     48.500 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     49.000 0.500 64   7     4     4   0   0     0   1    0.02   4
i 7     49.500 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     50.000 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     50.500 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     51.000 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     51.500 0.500 64   7     4     4   0   0     0   1    0.02   4
i 7     52.000 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     52.500 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     53.000 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     53.500 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     54.000 0.500 64   7     4     4   0   0     0   1    0.02   4
i 7     54.500 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     55.000 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     55.500 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     56.000 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     56.500 0.500 64   7     4     4   0   0     0   1    0.02   4
i 7     57.000 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     57.500 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     58.000 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     58.500 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     59.000 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     59.500 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     60.000 0.500 64   7     4     4   0   0     0   1    0.02   4
i 7     60.500 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     61.000 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     61.500 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     62.000 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     62.500 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     63.000 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     63.500 0.500 64   7     4     4   0   0     0   1    0.02   4
i 7     64.000 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     64.500 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     65.000 0.500 64   7     4     4   0   0     0   1    0.02   4
i 7     65.500 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     66.000 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     66.500 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     67.000 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     67.500 0.500 64   7     4     4   0   0     0   1    0.02   4
i 7     68.000 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     68.500 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     69.000 0.500 64   7     4     4   0   0     0   1    0.02   4
i 7     69.500 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     70.000 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     70.500 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     71.000 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     71.500 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     72.000 0.500 64   1     1     4   0   0     0   1    0.02   4
i 7     72.500 0.500 64   21    16    4   0   0     0   1    0.02   4
i 7     73.000 0.166 64   1     1     4   0   0     0   0.7  0.02   4
i 7     73.166 0.167 64   21    16    4   0   0     0   0.4  0.02   4
i 7     73.333 0.166 64   3     2     4   0   0     0   0.1  0.02   4
i 7     73.499 0.167 64   7     4     4   0   0     0   -0.2 0.02   4
i 7     73.666 0.167 64   1     1     5   0   0     0   -0.5 0.02   4
i 7     73.833 0.167 64   21    16    5   0   0     0   -0.8 0.02   4

// 1   2         3    4    5    6    7    8    9    10   11   12   13   15   16
// instr    start          dur  loud pitch ratio    oct  end pitch oct  pan  endpan bright  end q     peak
i 5 39.000 5.000 64 7 6 7 1 1        7 1  -1 2 0.5 3.500
i 5 67.000 8.500 64 7 6 7 1 1.959194 6 -1 1  2 0.5 7

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start  dur   loud pitch ratio oct end pitch oct pan attack bright
i 8     0.000  0.750 64   3     2     4   0   0     0   0   0      2
i 8     0.750  0.750 64   21    16    5   0   0     0   0   0      2
i 8     1.500  0.750 64   3     2     4   0   0     0   0   0      2
i 8     2.250  0.750 64   21    16    5   0   0     0   0   0      2
i 8     3.000  0.750 64   3     2     4   0   0     0   0   0      2
i 8     3.750  0.750 64   21    16    5   0   0     0   0   0      2
i 8     4.500  0.750 64   3     2     4   0   0     0   0   0      2
i 8     5.250  0.750 64   21    16    5   0   0     0   0   0      2
i 8     6.000  0.750 64   3     2     4   0   0     0   0   0      2
i 8     6.750  0.750 64   21    16    5   0   0     0   0   0      2
i 8     7.500  0.750 64   3     2     4   0   0     0   0   0      2
i 8     8.250  0.750 64   21    16    5   0   0     0   0   0      2
i 8     9.000  0.750 64   3     2     4   0   0     0   0   0      2
i 8     9.750  0.750 64   21    16    5   0   0     0   0   0      2
i 8     10.500 1.000 64   7     4     4   0   0     0   0   0      2
i 8     11.500 0.750 64   3     2     4   0   0     0   0   0      2
i 8     12.250 0.750 64   21    16    5   0   0     0   0   0      2
i 8     13.000 1.000 64   7     4     4   0   0     0   0   0      2
i 8     14.000 1.000 64   1     1     5   0   0     0   0   0      2
i 8     15.000 0.750 64   3     2     4   0   0     0   0   0      2
i 8     15.750 0.750 64   21    16    5   0   0     0   0   0      2
i 8     16.500 1.000 64   1     1     5   0   0     0   0   0      2
i 8     17.500 1.000 64   7     4     4   0   0     0   0   0      2
i 8     18.500 1.000 64   1     1     5   0   0     0   0   0      2
i 8     19.500 0.750 64   3     2     4   0   0     0   0   0      2
i 8     20.250 0.750 64   21    16    5   0   0     0   0   0      2
i 8     21.000 0.750 64   3     2     4   0   0     0   0   0      2
i 8     21.750 0.750 64   21    16    5   0   0     0   0   0      2
i 8     22.500 0.750 64   3     2     4   0   0     0   0   0      2
i 8     23.250 0.750 64   21    16    5   0   0     0   0   0      2
i 8     24.000 0.750 64   3     2     4   0   0     0   0   0      2
i 8     24.750 0.750 64   21    16    5   0   0     0   0   0      2
i 8     25.500 1.000 64   7     4     4   0   0     0   0   0      2
i 8     26.500 0.750 64   3     2     4   0   0     0   0   0      2
i 8     27.250 0.750 64   21    16    5   0   0     0   0   0      2
i 8     28.000 1.000 64   7     4     4   0   0     0   0   0      2
i 8     29.000 1.000 64   1     1     5   0   0     0   0   0      2
i 8     30.000 0.750 64   3     2     4   0   0     0   0   0      2
i 8     30.750 0.750 64   21    16    5   0   0     0   0   0      2
i 8     31.500 1.000 64   1     1     5   0   0     0   0   0      2
i 8     32.500 1.000 64   7     4     4   0   0     0   0   0      2
i 8     33.500 1.000 64   1     1     5   0   0     0   0   0      2
i 8     34.500 0.750 64   3     2     4   0   0     0   0   0      2
i 8     35.250 0.750 64   21    16    5   0   0     0   0   0      2
i 8     36.000 1.000 64   1     1     5   0   0     0   0   0      2
i 8     37.000 1.000 64   7     4     4   0   0     0   0   0      2
i 8     38.000 1.000 64   1     1     5   0   0     0   0   0      2
i 8     42.500 0.750 64   3     2     4   0   0     0   0   0      2
i 8     43.250 0.750 64   21    16    5   0   0     0   0   0      2
i 8     44.000 1.000 64   7     4     4   0   0     0   0   0      2
i 8     45.000 0.750 64   3     2     4   0   0     0   0   0      2
i 8     45.750 0.750 64   21    16    5   0   0     0   0   0      2
i 8     46.500 1.000 64   7     4     4   0   0     0   0   0      2
i 8     47.500 1.000 64   1     1     5   0   0     0   0   0      2
i 8     48.500 0.750 64   3     2     4   0   0     0   0   0      2
i 8     49.250 0.750 64   21    16    5   0   0     0   0   0      2
i 8     50.000 1.000 64   7     4     4   0   0     0   0   0      2
i 8     51.000 0.750 64   3     2     4   0   0     0   0   0      2
i 8     51.750 0.750 64   21    16    5   0   0     0   0   0      2
i 8     52.500 1.000 64   7     4     4   0   0     0   0   0      2
i 8     53.500 0.750 64   3     2     4   0   0     0   0   0      2
i 8     54.250 0.750 64   21    16    5   0   0     0   0   0      2
i 8     55.000 1.000 64   7     4     4   0   0     0   0   0      2
i 8     56.000 0.750 64   3     2     4   0   0     0   0   0      2
i 8     56.750 0.750 64   21    16    5   0   0     0   0   0      2
i 8     57.500 1.000 64   7     4     4   0   0     0   0   0      2
i 8     58.500 1.000 64   1     1     5   0   0     0   0   0      2

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start  dur   loud pitch ratio oct end pitch oct pan attack bright
i 9     0.000  6.000 64   1     1     4   0   0     0   0   0      5
i 9     6.000  3.000 64   1     1     3   0   0     0   0   0      5
i 9     9.000  1.500 64   1     1     4   0   0     0   0   0      5
i 9     10.500 0.500 64   7     4     3   0   0     0   0   0      5
i 9     11.500 1.500 64   1     1     4   0   0     0   0   0      5
i 9     13.000 0.500 64   7     4     3   0   0     0   0   0      5
i 9     14.000 1.000 64   1     1     4   0   0     0   0   0      5
i 9     15.000 1.500 64   1     1     4   0   0     0   0   0      5
i 9     16.500 1.000 64   1     1     4   0   0     0   0   0      5
i 9     17.500 0.500 64   7     4     3   0   0     0   0   0      5
i 9     18.500 5.500 64   1     1     4   0   0     0   0   0      5
i 9     24.000 1.500 64   1     1     4   0   0     0   0   0      5
i 9     25.500 0.500 64   7     4     3   0   0     0   0   0      5
i 9     26.500 1.500 64   1     1     4   0   0     0   0   0      5
i 9     28.000 0.500 64   7     4     3   0   0     0   0   0      5
i 9     29.000 1.000 64   1     1     4   0   0     0   0   0      5
i 9     30.000 1.500 64   1     1     4   0   0     0   0   0      5
i 9     31.500 1.000 64   1     1     4   0   0     0   0   0      5
i 9     32.500 0.500 64   7     4     3   0   0     0   0   0      5
i 9     33.500 1.000 64   1     1     4   0   0     0   0   0      5
i 9     34.500 1.500 64   1     1     4   0   0     0   0   0      5
i 9     36.000 1.000 64   1     1     4   0   0     0   0   0      5
i 9     37.000 0.500 64   7     4     3   0   0     0   0   0      5
i 9     38.000 1.000 64   1     1     4   0   0     0   0   0      5
i 9     39.000 3.500 64   3     2     3   0   0     0   0   0      5
i 9     42.500 1.500 64   1     1     4   0   0     0   0   0      5
i 9     44.000 0.500 64   7     4     3   0   0     0   0   0      5
i 9     45.000 1.500 64   1     1     4   0   0     0   0   0      5
i 9     46.500 0.500 64   7     4     3   0   0     0   0   0      5
i 9     47.500 1.000 64   1     1     4   0   0     0   0   0      5
i 9     48.500 1.500 64   1     1     4   0   0     0   0   0      5
i 9     50.000 0.500 64   7     4     3   0   0     0   0   0      5
i 9     51.000 1.500 64   1     1     4   0   0     0   0   0      5
i 9     52.500 0.500 64   7     4     3   0   0     0   0   0      5
i 9     53.500 1.500 64   1     1     4   0   0     0   0   0      5
i 9     55.000 0.500 64   7     4     3   0   0     0   0   0      5
i 9     56.000 1.500 64   1     1     4   0   0     0   0   0      5
i 9     57.500 0.500 64   7     4     3   0   0     0   0   0      5
i 9     58.500 1.000 64   1     1     4   0   0     0   0   0      5
i 9     59.500 3.500 64   3     2     3   0   0     0   0   0      5
i 9     63.000 4.000 64   3     2     4   0   0     0   0   0      5
i 9     67.000 7.000 64   14    9     3   0   0     0   0   0      5

// 1   2         3    4    5    6    7    8    9    10   11
//instr start  dur   loud pitch ratio oct end pitch oct pan
i 11    0.000  0.500 90   7     6     5   0   0     0   0.3
i 11    0.500  0.500 64   49    48    5   0   0     0   0.8
i 11    1.000  0.500 64   49    48    5   0   0     0   0.8
i 11    1.500  0.500 90   7     6     5   0   0     0   0.3
i 11    2.000  0.500 64   49    48    5   0   0     0   0.8
i 11    2.500  0.500 64   49    48    5   0   0     0   0.8
i 11    3.000  0.500 90   7     6     5   0   0     0   0.3
i 11    3.500  0.500 64   49    48    5   0   0     0   0.8
i 11    4.000  0.500 64   49    48    5   0   0     0   0.8
i 11    4.500  0.500 90   7     6     5   0   0     0   0.3
i 11    5.000  0.500 64   49    48    5   0   0     0   0.8
i 11    5.500  0.500 64   49    48    5   0   0     0   0.8
i 11    6.000  0.500 90   7     6     5   0   0     0   0.3
i 11    6.500  0.500 64   49    48    5   0   0     0   0.8
i 11    7.000  0.500 64   49    48    5   0   0     0   0.8
i 11    7.500  0.500 90   7     6     5   0   0     0   0.3
i 11    8.000  0.500 64   49    48    5   0   0     0   0.8
i 11    8.500  0.500 64   49    48    5   0   0     0   0.8
i 11    9.000  0.500 90   7     6     5   0   0     0   0.3
i 11    9.500  0.500 64   49    48    5   0   0     0   0.8
i 11    10.000 0.500 64   49    48    5   0   0     0   0.8
i 11    10.500 0.500 90   7     6     5   0   0     0   0.3
i 11    11.000 0.500 64   49    48    5   0   0     0   0.8
i 11    11.500 0.500 90   7     6     5   0   0     0   0.3
i 11    12.000 0.500 64   49    48    5   0   0     0   0.8
i 11    12.500 0.500 64   49    48    5   0   0     0   0.8
i 11    13.000 0.500 90   7     6     5   0   0     0   0.3
i 11    13.500 0.500 64   49    48    5   0   0     0   0.8
i 11    14.000 0.500 90   7     6     5   0   0     0   0.3
i 11    14.500 0.500 64   49    48    5   0   0     0   0.8
i 11    15.000 0.500 90   7     6     5   0   0     0   0.3
i 11    15.500 0.500 64   49    48    5   0   0     0   0.8
i 11    16.000 0.500 64   49    48    5   0   0     0   0.8
i 11    16.500 0.500 90   7     6     5   0   0     0   0.3
i 11    17.000 0.500 64   49    48    5   0   0     0   0.8
i 11    17.500 0.500 90   7     6     5   0   0     0   0.3
i 11    18.000 0.500 64   49    48    5   0   0     0   0.8
i 11    18.500 0.500 90   7     6     5   0   0     0   0.3
i 11    19.000 0.500 64   49    48    5   0   0     0   0.8
i 11    19.500 0.500 90   7     6     5   0   0     0   0.3
i 11    20.000 0.500 64   49    48    5   0   0     0   0.8
i 11    20.500 0.500 64   49    48    5   0   0     0   0.8
i 11    21.000 0.500 90   7     6     5   0   0     0   0.3
i 11    21.500 0.500 64   49    48    5   0   0     0   0.8
i 11    22.000 0.500 64   49    48    5   0   0     0   0.8
i 11    22.500 0.500 90   7     6     5   0   0     0   0.3
i 11    23.000 0.500 64   49    48    5   0   0     0   0.8
i 11    23.500 0.500 64   49    48    5   0   0     0   0.8
i 11    24.000 0.500 90   7     6     5   0   0     0   0.3
i 11    24.500 0.500 64   49    48    5   0   0     0   0.8
i 11    25.000 0.500 64   49    48    5   0   0     0   0.8
i 11    25.500 0.500 90   7     6     5   0   0     0   0.3
i 11    26.000 0.500 64   49    48    5   0   0     0   0.8
i 11    26.500 0.500 90   7     6     5   0   0     0   0.3
i 11    27.000 0.500 64   49    48    5   0   0     0   0.8
i 11    27.500 0.500 64   49    48    5   0   0     0   0.8
i 11    28.000 0.500 90   7     6     5   0   0     0   0.3
i 11    28.500 0.500 64   49    48    5   0   0     0   0.8
i 11    29.000 0.500 90   7     6     5   0   0     0   0.3
i 11    29.500 0.500 64   49    48    5   0   0     0   0.8
i 11    30.000 0.500 90   7     6     5   0   0     0   0.3
i 11    30.500 0.500 64   49    48    5   0   0     0   0.8
i 11    31.000 0.500 64   49    48    5   0   0     0   0.8
i 11    31.500 0.500 90   7     6     5   0   0     0   0.3
i 11    32.000 0.500 64   49    48    5   0   0     0   0.8
i 11    32.500 0.500 90   7     6     5   0   0     0   0.3
i 11    33.000 0.500 64   49    48    5   0   0     0   0.8
i 11    33.500 0.500 90   7     6     5   0   0     0   0.3
i 11    34.000 0.500 64   49    48    5   0   0     0   0.8
i 11    34.500 0.500 90   7     6     5   0   0     0   0.3
i 11    35.000 0.500 64   49    48    5   0   0     0   0.8
i 11    35.500 0.500 64   49    48    5   0   0     0   0.8
i 11    36.000 0.500 90   7     6     5   0   0     0   0.3
i 11    36.500 0.500 64   49    48    5   0   0     0   0.8
i 11    37.000 0.500 90   7     6     5   0   0     0   0.3
i 11    37.500 0.500 64   49    48    5   0   0     0   0.8
i 11    38.000 0.500 90   7     6     5   0   0     0   0.3
i 11    38.500 0.500 64   49    48    5   0   0     0   0.8
i 11    39.000 0.500 90   7     6     5   0   0     0   0.3
i 11    39.500 0.500 64   49    48    5   0   0     0   0.8
i 11    40.000 0.500 64   49    48    5   0   0     0   0.8
i 11    40.500 0.500 90   7     6     5   0   0     0   0.3
i 11    41.000 0.500 64   49    48    5   0   0     0   0.8
i 11    41.500 0.500 90   7     6     5   0   0     0   0.3
i 11    42.000 0.500 64   49    48    5   0   0     0   0.8
i 11    42.500 0.500 90   7     6     5   0   0     0   0.3
i 11    43.000 0.500 64   49    48    5   0   0     0   0.8
i 11    43.500 0.500 64   49    48    5   0   0     0   0.8
i 11    44.000 0.500 90   7     6     5   0   0     0   0.3
i 11    44.500 0.500 64   49    48    5   0   0     0   0.8
i 11    45.000 0.500 90   7     6     5   0   0     0   0.3
i 11    45.500 0.500 64   49    48    5   0   0     0   0.8
i 11    46.000 0.500 64   49    48    5   0   0     0   0.8
i 11    46.500 0.500 90   7     6     5   0   0     0   0.3
i 11    47.000 0.500 64   49    48    5   0   0     0   0.8
i 11    47.500 0.500 90   7     6     5   0   0     0   0.3
i 11    48.000 0.500 64   49    48    5   0   0     0   0.8
i 11    48.500 0.500 90   7     6     5   0   0     0   0.3
i 11    49.000 0.500 64   49    48    5   0   0     0   0.8
i 11    49.500 0.500 64   49    48    5   0   0     0   0.8
i 11    50.000 0.500 90   7     6     5   0   0     0   0.3
i 11    50.500 0.500 64   49    48    5   0   0     0   0.8
i 11    51.000 0.500 90   7     6     5   0   0     0   0.3
i 11    51.500 0.500 64   49    48    5   0   0     0   0.8
i 11    52.000 0.500 64   49    48    5   0   0     0   0.8
i 11    52.500 0.500 90   7     6     5   0   0     0   0.3
i 11    53.000 0.500 64   49    48    5   0   0     0   0.8
i 11    53.500 0.500 90   7     6     5   0   0     0   0.3
i 11    54.000 0.500 64   49    48    5   0   0     0   0.8
i 11    54.500 0.500 64   49    48    5   0   0     0   0.8
i 11    55.000 0.500 90   7     6     5   0   0     0   0.3
i 11    55.500 0.500 64   49    48    5   0   0     0   0.8
i 11    56.000 0.500 90   7     6     5   0   0     0   0.3
i 11    56.500 0.500 64   49    48    5   0   0     0   0.8
i 11    57.000 0.500 64   49    48    5   0   0     0   0.8
i 11    57.500 0.500 90   7     6     5   0   0     0   0.3
i 11    58.000 0.500 64   49    48    5   0   0     0   0.8
i 11    58.500 0.500 90   7     6     5   0   0     0   0.3
i 11    59.000 0.500 64   49    48    5   0   0     0   0.8
i 11    59.500 0.500 90   7     6     5   0   0     0   0.3
i 11    60.000 0.500 64   49    48    5   0   0     0   0.8
i 11    60.500 0.500 64   49    48    5   0   0     0   0.8
i 11    61.000 0.500 90   7     6     5   0   0     0   0.3
i 11    61.500 0.500 64   49    48    5   0   0     0   0.8
i 11    62.000 0.500 90   7     6     5   0   0     0   0.3
i 11    62.500 0.500 64   49    48    5   0   0     0   0.8
i 11    63.000 0.500 90   7     6     5   0   0     0   0.3
i 11    63.500 0.500 64   49    48    5   0   0     0   0.8
i 11    64.000 0.500 64   49    48    5   0   0     0   0.8
i 11    64.500 0.500 90   7     6     5   0   0     0   0.3
i 11    65.000 0.500 64   49    48    5   0   0     0   0.8
i 11    65.500 0.500 64   49    48    5   0   0     0   0.8
i 11    66.000 0.500 90   7     6     5   0   0     0   0.3
i 11    66.500 0.500 64   49    48    5   0   0     0   0.8
i 11    67.000 0.500 90   7     6     5   0   0     0   0.3
i 11    67.500 0.500 64   49    48    5   0   0     0   0.8
i 11    68.000 0.500 64   49    48    5   0   0     0   0.8
i 11    68.500 0.500 90   7     6     5   0   0     0   0.3
i 11    69.000 0.500 64   49    48    5   0   0     0   0.8
i 11    69.500 0.500 64   49    48    5   0   0     0   0.8
i 11    70.000 0.500 90   7     6     5   0   0     0   0.3
i 11    70.500 0.500 64   49    48    5   0   0     0   0.8
i 11    71.000 0.500 90   7     6     5   0   0     0   0.3
i 11    71.500 0.500 64   49    48    5   0   0     0   0.8
i 11    72.000 0.500 90   7     6     5   0   0     0   0.3
i 11    72.500 0.500 64   49    48    5   0   0     0   0.8
i 11    73.000 0.500 90   7     6     5   0   0     0   0.3
i 11    73.500 0.500 64   49    48    5   0   0     0   0.8

// 1   2         3    4    5    6    7    8    9    10   11
//instr start  dur   loud pitch ratio oct end pitch oct pan
i 13    0.000  0.750 90   3     2     5   0   0     0   -0.3
i 13    0.750  0.750 64   21    16    5   0   0     0   -0.8
i 13    1.500  0.750 90   3     2     5   0   0     0   -0.3
i 13    2.250  0.750 64   21    16    5   0   0     0   -0.8
i 13    3.000  1.000 90   3     2     5   0   0     0   -0.3
i 13    4.000  1.000 90   3     2     5   0   0     0   -0.3
i 13    5.000  0.750 90   3     2     5   0   0     0   -0.3
i 13    5.750  0.750 64   21    16    5   0   0     0   -0.8
i 13    6.500  0.750 90   3     2     5   0   0     0   -0.3
i 13    7.250  0.750 64   21    16    5   0   0     0   -0.8
i 13    8.000  1.000 90   3     2     5   0   0     0   -0.3
i 13    9.000  1.000 90   3     2     5   0   0     0   -0.3
i 13    10.000 0.750 90   3     2     5   0   0     0   -0.3
i 13    10.750 0.750 64   21    16    5   0   0     0   -0.8
i 13    11.500 0.750 90   3     2     5   0   0     0   -0.3
i 13    12.250 0.750 64   21    16    5   0   0     0   -0.8
i 13    13.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    14.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    15.000 0.750 90   3     2     5   0   0     0   -0.3
i 13    15.750 0.750 64   21    16    5   0   0     0   -0.8
i 13    16.500 0.750 90   3     2     5   0   0     0   -0.3
i 13    17.250 0.750 64   21    16    5   0   0     0   -0.8
i 13    18.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    19.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    20.000 0.750 90   3     2     5   0   0     0   -0.3
i 13    20.750 0.750 64   21    16    5   0   0     0   -0.8
i 13    21.500 0.750 90   3     2     5   0   0     0   -0.3
i 13    22.250 0.750 64   21    16    5   0   0     0   -0.8
i 13    23.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    24.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    25.000 0.750 90   3     2     5   0   0     0   -0.3
i 13    25.750 0.750 64   21    16    5   0   0     0   -0.8
i 13    26.500 0.750 90   3     2     5   0   0     0   -0.3
i 13    27.250 0.750 64   21    16    5   0   0     0   -0.8
i 13    28.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    29.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    30.000 0.750 90   3     2     5   0   0     0   -0.3
i 13    30.750 0.750 64   21    16    5   0   0     0   -0.8
i 13    31.500 0.750 90   3     2     5   0   0     0   -0.3
i 13    32.250 0.750 64   21    16    5   0   0     0   -0.8
i 13    33.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    34.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    35.000 0.750 90   3     2     5   0   0     0   -0.3
i 13    35.750 0.750 64   21    16    5   0   0     0   -0.8
i 13    36.500 0.750 90   3     2     5   0   0     0   -0.3
i 13    37.250 0.750 64   21    16    5   0   0     0   -0.8
i 13    38.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    39.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    40.000 0.750 90   3     2     5   0   0     0   -0.3
i 13    40.750 0.750 64   21    16    5   0   0     0   -0.8
i 13    41.500 0.750 90   3     2     5   0   0     0   -0.3
i 13    42.250 0.750 64   21    16    5   0   0     0   -0.8
i 13    43.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    44.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    45.000 0.750 90   3     2     5   0   0     0   -0.3
i 13    45.750 0.750 64   21    16    5   0   0     0   -0.8
i 13    46.500 0.750 90   3     2     5   0   0     0   -0.3
i 13    47.250 0.750 64   21    16    5   0   0     0   -0.8
i 13    48.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    49.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    50.000 0.750 90   3     2     5   0   0     0   -0.3
i 13    50.750 0.750 64   21    16    5   0   0     0   -0.8
i 13    51.500 0.750 90   3     2     5   0   0     0   -0.3
i 13    52.250 0.750 64   21    16    5   0   0     0   -0.8
i 13    53.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    54.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    55.000 0.750 90   3     2     5   0   0     0   -0.3
i 13    55.750 0.750 64   21    16    5   0   0     0   -0.8
i 13    56.500 0.750 90   3     2     5   0   0     0   -0.3
i 13    57.250 0.750 64   21    16    5   0   0     0   -0.8
i 13    58.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    59.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    60.000 0.750 90   3     2     5   0   0     0   -0.3
i 13    60.750 0.750 64   21    16    5   0   0     0   -0.8
i 13    61.500 0.750 90   3     2     5   0   0     0   -0.3
i 13    62.250 0.750 64   21    16    5   0   0     0   -0.8
i 13    63.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    64.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    65.000 0.750 90   3     2     5   0   0     0   -0.3
i 13    65.750 0.750 64   21    16    5   0   0     0   -0.8
i 13    66.500 0.750 90   3     2     5   0   0     0   -0.3
i 13    67.250 0.750 64   21    16    5   0   0     0   -0.8
i 13    68.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    69.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    70.000 0.750 90   3     2     5   0   0     0   -0.3
i 13    70.750 0.750 64   21    16    5   0   0     0   -0.8
i 13    71.500 0.750 90   3     2     5   0   0     0   -0.3
i 13    72.250 0.750 64   21    16    5   0   0     0   -0.8
i 13    73.000 1.000 90   3     2     5   0   0     0   -0.3

// 1   2         3    4    5    6    7    8    9    10   11
//instr start dur   loud pitch ratio oct end pitch oct pan
i 12    6.000 4.000 150  1     1     4   0   0     0   0
i 12    6.000 4.000 90   1     1     5   0   0     0   0

// SECTION 4C -- MEASURE 210

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan   attack bright
i 3     74.000  0.500 120  15    8     6   0   0     0   -1    0      5
i 3     75.500  0.500 120  1     1     7   0   0     0   1     0      5
i 3     76.500  0.500 120  15    8     6   0   0     0   -1    0      5
i 3     78.000  0.500 120  15    8     6   0   0     0   -1    0      5
i 3     79.000  0.500 120  1     1     7   0   0     0   1     0      5
i 3     80.000  0.500 120  15    8     6   0   0     0   -1    0      5
i 3     81.500  0.500 120  15    8     6   0   0     0   -1    0      5
i 3     82.500  0.500 120  1     1     7   0   0     0   1     0      5
i 3     83.500  0.500 120  14    9     6   0   0     0   -1    0      5
i 3     86.000  0.500 120  15    8     6   0   0     0   -1    0      5
i 3     87.500  0.500 120  1     1     7   0   0     0   1     0      5
i 3     88.500  0.500 120  15    8     6   0   0     0   -1    0      5
i 3     90.000  0.500 120  15    8     6   0   0     0   -1    0      5
i 3     91.000  0.500 120  1     1     7   0   0     0   1     0      5
i 3     92.000  1.500 120  9     8     7   0   0     0   1     0      5
i 3     93.500  1.000 120  49    48    7   0   0     0   0.3   0      5
i 3     94.500  1.000 120  1     1     7   0   0     0   -0.3  0      5
i 3     95.500  0.500 120  15    8     6   0   0     0   -1    0      5
i 3     97.000  0.500 120  1     1     7   0   0     0   1     0      5
i 3     98.000  0.500 120  15    8     6   0   0     0   -1    0      5
i 3     99.500  0.500 120  15    8     6   0   0     0   -1    0      5
i 3     100.500 0.500 120  1     1     7   0   0     0   1     0      5
i 3     101.500 0.500 120  15    8     6   0   0     0   -1    0      5
i 3     103.000 0.500 120  15    8     6   0   0     0   -1    0      5
i 3     104.000 0.500 120  1     1     7   0   0     0   1     0      5
i 3     105.000 0.500 120  14    9     6   0   0     0   -1    0      5
i 3     106.000 1.500 120  9     8     7   0   0     0   1     0      5
i 3     107.500 1.500 120  49    48    7   0   0     0   0.3   0      5
i 3     109.000 1.000 120  1     1     7   0   0     0   -0.3  0      5
i 3     110.000 0.500 120  15    8     6   0   0     0   -1    0      5
i 3     111.500 0.500 120  1     1     7   0   0     0   1     0      5
i 3     112.500 0.500 120  15    8     6   0   0     0   -1    0      5
i 3     114.000 0.500 120  1     1     7   0   0     0   1     0      5
i 3     115.000 0.500 120  15    8     6   0   0     0   -1    0      5
i 3     116.500 0.500 120  1     1     7   0   0     0   1     0      5
i 3     117.500 0.500 120  15    8     6   0   0     0   -1    0      5
i 3     119.000 0.500 120  15    8     6   0   0     0   -1    0      5
i 3     120.000 0.500 120  1     1     7   0   0     0   1     0      5
i 3     121.000 1.500 120  9     8     7   0   0     0   1     0      5
i 3     122.500 1.000 120  49    48    7   0   0     0   0.3   0      5
i 3     123.500 1.000 120  1     1     7   0   0     0   -0.3  0      5
i 3     124.500 1.500 120  9     8     7   0   0     0   1     0      5
i 3     126.000 1.500 120  49    48    7   0   0     0   0.5   0      5
i 3     127.500 1.500 120  1     1     7   0   0     0   0     0      5
i 3     129.000 1.000 120  15    8     6   0   0     0   -0.5  0      5
i 3     130.000 1.500 120  9     8     7   0   0     0   1     0      5
i 3     131.500 1.500 120  49    48    7   0   0     0   0.65  0      5
i 3     133.000 1.500 120  1     1     7   0   0     0   0.3   0      5
i 3     134.500 1.000 120  15    8     6   0   0     0   -0.05 0      5
i 3     135.500 1.000 120  12    7     6   0   0     0   -0.4  0      5
i 3     136.500 1.000 120  14    9     6   0   0     0   -0.75 0      5

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 6     74.000  0.500 56   15    8     6   0   0     0   1   0.02   4
i 6     74.500  0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     75.000  0.500 56   14    9     6   0   0     0   1   0.02   4
i 6     75.500  0.500 56   1     1     7   0   0     0   1   0.02   4
i 6     76.000  0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     76.500  0.500 56   15    8     6   0   0     0   1   0.02   4
i 6     77.000  0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     77.500  0.500 56   14    9     6   0   0     0   1   0.02   4
i 6     78.000  0.500 56   15    8     6   0   0     0   1   0.02   4
i 6     78.500  0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     79.000  0.500 56   1     1     7   0   0     0   1   0.02   4
i 6     79.500  0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     80.000  0.500 56   15    8     6   0   0     0   1   0.02   4
i 6     80.500  0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     81.000  0.500 56   14    9     6   0   0     0   1   0.02   4
i 6     81.500  0.500 56   15    8     6   0   0     0   1   0.02   4
i 6     82.000  0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     82.500  0.500 56   1     1     7   0   0     0   1   0.02   4
i 6     83.000  0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     83.500  0.500 56   14    9     6   0   0     0   1   0.02   4
i 6     84.000  0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     84.500  0.500 56   15    8     6   0   0     0   1   0.02   4
i 6     85.000  0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     85.500  0.500 56   14    9     6   0   0     0   1   0.02   4
i 6     86.000  0.500 56   15    8     6   0   0     0   1   0.02   4
i 6     86.500  0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     87.000  0.500 56   14    9     6   0   0     0   1   0.02   4
i 6     87.500  0.500 56   1     1     7   0   0     0   1   0.02   4
i 6     88.000  0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     88.500  0.500 56   15    8     6   0   0     0   1   0.02   4
i 6     89.000  0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     89.500  0.500 56   14    9     6   0   0     0   1   0.02   4
i 6     90.000  0.500 56   15    8     6   0   0     0   1   0.02   4
i 6     90.500  0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     91.000  0.500 56   1     1     7   0   0     0   1   0.02   4
i 6     91.500  0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     92.000  0.500 56   9     8     7   0   0     0   1   0.02   4
i 6     92.500  0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     93.000  0.500 56   14    9     6   0   0     0   1   0.02   4
i 6     93.500  0.500 56   49    48    7   0   0     0   1   0.02   4
i 6     94.000  0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     94.500  0.500 56   1     1     7   0   0     0   1   0.02   4
i 6     95.000  0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     95.500  0.500 56   15    8     6   0   0     0   1   0.02   4
i 6     96.000  0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     96.500  0.500 56   14    9     6   0   0     0   1   0.02   4
i 6     97.000  0.500 56   1     1     7   0   0     0   1   0.02   4
i 6     97.500  0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     98.000  0.500 56   15    8     6   0   0     0   1   0.02   4
i 6     98.500  0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     99.000  0.500 56   14    9     6   0   0     0   1   0.02   4
i 6     99.500  0.500 56   15    8     6   0   0     0   1   0.02   4
i 6     100.000 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     100.500 0.500 56   1     1     7   0   0     0   1   0.02   4
i 6     101.000 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     101.500 0.500 56   15    8     6   0   0     0   1   0.02   4
i 6     102.000 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     102.500 0.500 56   14    9     6   0   0     0   1   0.02   4
i 6     103.000 0.500 56   15    8     6   0   0     0   1   0.02   4
i 6     103.500 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     104.000 0.500 56   1     1     7   0   0     0   1   0.02   4
i 6     104.500 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     105.000 0.500 56   14    9     6   0   0     0   1   0.02   4
i 6     105.500 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     106.000 0.500 56   9     8     7   0   0     0   1   0.02   4
i 6     106.500 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     107.000 0.500 56   14    9     6   0   0     0   1   0.02   4
i 6     107.500 0.500 56   49    48    7   0   0     0   1   0.02   4
i 6     108.000 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     108.500 0.500 56   14    9     6   0   0     0   1   0.02   4
i 6     109.000 0.500 56   1     1     7   0   0     0   1   0.02   4
i 6     109.500 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     110.000 0.500 56   15    8     6   0   0     0   1   0.02   4
i 6     110.500 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     111.000 0.500 56   14    9     6   0   0     0   1   0.02   4
i 6     111.500 0.500 56   1     1     7   0   0     0   1   0.02   4
i 6     112.000 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     112.500 0.500 56   15    8     6   0   0     0   1   0.02   4
i 6     113.000 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     113.500 0.500 56   14    9     6   0   0     0   1   0.02   4
i 6     114.000 0.500 56   1     1     7   0   0     0   1   0.02   4
i 6     114.500 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     115.000 0.500 56   15    8     6   0   0     0   1   0.02   4
i 6     115.500 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     116.000 0.500 56   14    9     6   0   0     0   1   0.02   4
i 6     116.500 0.500 56   1     1     7   0   0     0   1   0.02   4
i 6     117.000 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     117.500 0.500 56   15    8     6   0   0     0   1   0.02   4
i 6     118.000 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     118.500 0.500 56   14    9     6   0   0     0   1   0.02   4
i 6     119.000 0.500 56   15    8     6   0   0     0   1   0.02   4
i 6     119.500 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     120.000 0.500 56   1     1     7   0   0     0   1   0.02   4
i 6     120.500 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     121.000 0.500 56   9     8     7   0   0     0   1   0.02   4
i 6     121.500 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     122.000 0.500 56   14    9     6   0   0     0   1   0.02   4
i 6     122.500 0.500 56   49    48    7   0   0     0   1   0.02   4
i 6     123.000 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     123.500 0.500 56   1     1     7   0   0     0   1   0.02   4
i 6     124.000 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     124.500 0.500 56   9     8     7   0   0     0   1   0.02   4
i 6     125.000 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     125.500 0.500 56   14    9     6   0   0     0   1   0.02   4
i 6     126.000 0.500 56   49    48    7   0   0     0   1   0.02   4
i 6     126.500 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     127.000 0.500 56   14    9     6   0   0     0   1   0.02   4
i 6     127.500 0.500 56   1     1     7   0   0     0   1   0.02   4
i 6     128.000 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     128.500 0.500 56   14    9     6   0   0     0   1   0.02   4
i 6     129.000 0.500 56   15    8     6   0   0     0   1   0.02   4
i 6     129.500 0.500 56   14    9     6   0   0     0   1   0.02   4
i 6     130.000 0.500 56   9     8     7   0   0     0   1   0.02   4
i 6     130.500 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     131.000 0.500 56   14    9     6   0   0     0   1   0.02   4
i 6     131.500 0.500 56   49    48    7   0   0     0   1   0.02   4
i 6     132.000 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     132.500 0.500 56   14    9     6   0   0     0   1   0.02   4
i 6     133.000 0.500 56   1     1     7   0   0     0   1   0.02   4
i 6     133.500 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     134.000 0.500 56   14    9     6   0   0     0   1   0.02   4
i 6     134.500 0.500 56   15    8     6   0   0     0   1   0.02   4
i 6     135.000 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     135.500 0.500 56   12    7     6   0   0     0   1   0.02   4
i 6     136.000 0.500 56   49    36    6   0   0     0   1   0.02   4
i 6     136.500 0.500 56   14    9     6   0   0     0   1   0.02   4
i 6     137.000 0.500 56   49    36    6   0   0     0   1   0.02   4

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 7     74.000  0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     74.500  0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     75.000  0.500 56   15    8     4   0   0     0   -1  0.02   4
i 7     75.500  0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     76.000  0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     76.500  0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     77.000  0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     77.500  0.500 56   15    8     4   0   0     0   -1  0.02   4
i 7     78.000  0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     78.500  0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     79.000  0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     79.500  0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     80.000  0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     80.500  0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     81.000  0.500 56   15    8     4   0   0     0   -1  0.02   4
i 7     81.500  0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     82.000  0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     82.500  0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     83.000  0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     83.500  0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     84.000  0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     84.500  0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     85.000  0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     85.500  0.500 56   15    8     4   0   0     0   -1  0.02   4
i 7     86.000  0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     86.500  0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     87.000  0.500 56   15    8     4   0   0     0   -1  0.02   4
i 7     87.500  0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     88.000  0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     88.500  0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     89.000  0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     89.500  0.500 56   15    8     4   0   0     0   -1  0.02   4
i 7     90.000  0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     90.500  0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     91.000  0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     91.500  0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     92.000  0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     92.500  0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     93.000  0.500 56   15    8     4   0   0     0   -1  0.02   4
i 7     93.500  0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     94.000  0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     94.500  0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     95.000  0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     95.500  0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     96.000  0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     96.500  0.500 56   15    8     4   0   0     0   -1  0.02   4
i 7     97.000  0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     97.500  0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     98.000  0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     98.500  0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     99.000  0.500 56   15    8     4   0   0     0   -1  0.02   4
i 7     99.500  0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     100.000 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     100.500 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     101.000 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     101.500 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     102.000 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     102.500 0.500 56   15    8     4   0   0     0   -1  0.02   4
i 7     103.000 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     103.500 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     104.000 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     104.500 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     105.000 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     105.500 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     106.000 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     106.500 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     107.000 0.500 56   15    8     4   0   0     0   -1  0.02   4
i 7     107.500 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     108.000 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     108.500 0.500 56   15    8     4   0   0     0   -1  0.02   4
i 7     109.000 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     109.500 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     110.000 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     110.500 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     111.000 0.500 56   15    8     4   0   0     0   -1  0.02   4
i 7     111.500 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     112.000 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     112.500 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     113.000 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     113.500 0.500 56   15    8     4   0   0     0   -1  0.02   4
i 7     114.000 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     114.500 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     115.000 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     115.500 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     116.000 0.500 56   15    8     4   0   0     0   -1  0.02   4
i 7     116.500 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     117.000 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     117.500 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     118.000 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     118.500 0.500 56   15    8     4   0   0     0   -1  0.02   4
i 7     119.000 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     119.500 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     120.000 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     120.500 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     121.000 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     121.500 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     122.000 0.500 56   15    8     4   0   0     0   -1  0.02   4
i 7     122.500 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     123.000 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     123.500 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     124.000 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     124.500 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     125.000 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     125.500 0.500 56   15    8     4   0   0     0   -1  0.02   4
i 7     126.000 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     126.500 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     127.000 0.500 56   15    8     4   0   0     0   -1  0.02   4
i 7     127.500 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     128.000 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     128.500 0.500 56   15    8     4   0   0     0   -1  0.02   4
i 7     129.000 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     129.500 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     130.000 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     130.500 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     131.000 0.500 56   15    8     4   0   0     0   -1  0.02   4
i 7     131.500 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     132.000 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     132.500 0.500 56   15    8     4   0   0     0   -1  0.02   4
i 7     133.000 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     133.500 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     134.000 0.500 56   15    8     4   0   0     0   -1  0.02   4
i 7     134.500 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     135.000 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     135.500 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     136.000 0.500 56   14    9     4   0   0     0   -1  0.02   4
i 7     136.500 0.500 56   49    36    4   0   0     0   -1  0.02   4
i 7     137.000 0.500 56   14    9     4   0   0     0   -1  0.02   4

// 1   2         3    4    5    6    7    8    9    10   11   12   13   14   15
// instr    start          dur  loud pitch ratio    oct  end pitch oct  pan  endpan bright  end q     peak
i 5 130.000 9 100 9 8 7 9 8 7 -1 1 2 0.5 7.500

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan  attack bright
i 8     74.000  0.750 64   14    9     4   0   0     0   -0.8 0      2
i 8     74.750  0.750 64   49    36    5   0   0     0   -0.8 0      2
i 8     75.500  1.000 64   14    9     4   0   0     0   -0.8 0      2
i 8     76.500  0.750 64   14    9     4   0   0     0   -0.8 0      2
i 8     77.250  0.750 64   49    36    5   0   0     0   -0.8 0      2
i 8     78.000  1.000 64   14    9     4   0   0     0   -0.8 0      2
i 8     79.000  1.000 64   49    36    5   0   0     0   -0.8 0      2
i 8     80.000  0.750 64   14    9     4   0   0     0   -0.8 0      2
i 8     80.750  0.750 64   49    36    5   0   0     0   -0.8 0      2
i 8     81.500  1.000 64   14    9     4   0   0     0   -0.8 0      2
i 8     84.500  0.750 64   14    9     4   0   0     0   -0.8 0      2
i 8     85.250  0.750 64   49    36    5   0   0     0   -0.8 0      2
i 8     86.000  0.750 64   14    9     4   0   0     0   -0.8 0      2
i 8     86.750  0.750 64   49    36    5   0   0     0   -0.8 0      2
i 8     87.500  1.000 64   14    9     4   0   0     0   -0.8 0      2
i 8     88.500  0.750 64   14    9     4   0   0     0   -0.8 0      2
i 8     89.250  0.750 64   49    36    5   0   0     0   -0.8 0      2
i 8     90.000  1.000 64   14    9     4   0   0     0   -0.8 0      2
i 8     91.000  1.000 64   49    36    5   0   0     0   -0.8 0      2
i 8     95.500  0.750 64   14    9     4   0   0     0   -0.8 0      2
i 8     96.250  0.750 64   49    36    5   0   0     0   -0.8 0      2
i 8     97.000  1.000 64   14    9     4   0   0     0   -0.8 0      2
i 8     98.000  0.750 64   14    9     4   0   0     0   -0.8 0      2
i 8     98.750  0.750 64   49    36    5   0   0     0   -0.8 0      2
i 8     99.500  1.000 64   14    9     4   0   0     0   -0.8 0      2
i 8     100.500 1.000 64   49    36    5   0   0     0   -0.8 0      2
i 8     101.500 0.750 64   14    9     4   0   0     0   -0.8 0      2
i 8     102.250 0.750 64   49    36    5   0   0     0   -0.8 0      2
i 8     103.000 1.000 64   14    9     4   0   0     0   -0.8 0      2
i 8     110.000 0.750 64   14    9     4   0   0     0   -0.8 0      2
i 8     110.750 0.750 64   49    36    5   0   0     0   -0.8 0      2
i 8     111.500 1.000 64   14    9     4   0   0     0   -0.8 0      2
i 8     112.500 0.750 64   14    9     4   0   0     0   -0.8 0      2
i 8     113.250 0.750 64   49    36    5   0   0     0   -0.8 0      2
i 8     114.000 1.000 64   14    9     4   0   0     0   -0.8 0      2
i 8     115.000 0.750 64   14    9     4   0   0     0   -0.8 0      2
i 8     115.750 0.750 64   49    36    5   0   0     0   -0.8 0      2
i 8     116.500 1.000 64   14    9     4   0   0     0   -0.8 0      2
i 8     117.500 0.750 64   14    9     4   0   0     0   -0.8 0      2
i 8     118.250 0.750 64   49    36    5   0   0     0   -0.8 0      2
i 8     119.000 1.000 64   14    9     4   0   0     0   -0.8 0      2
i 8     120.000 1.000 64   49    36    5   0   0     0   -0.8 0      2

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan attack bright
i 9     74.000  1.500 64   12    7     3   0   0     0   0   0      5
i 9     75.500  1.000 64   9     7     3   0   0     0   0   0      5
i 9     76.500  1.500 64   12    7     3   0   0     0   0   0      5
i 9     78.000  1.000 64   12    7     3   0   0     0   0   0      5
i 9     79.000  1.000 64   9     7     3   0   0     0   0   0      5
i 9     80.000  1.500 64   12    7     3   0   0     0   0   0      5
i 9     81.500  1.000 64   12    7     3   0   0     0   0   0      5
i 9     82.500  1.000 64   9     7     3   0   0     0   0   0      5
i 9     83.500  1.000 64   1     1     4   0   0     0   0   0      5
i 9     84.500  1.500 64   12    7     3   0   0     0   0   0      5
i 9     86.000  1.500 64   12    7     3   0   0     0   0   0      5
i 9     87.500  1.000 64   9     7     3   0   0     0   0   0      5
i 9     88.500  1.500 64   12    7     3   0   0     0   0   0      5
i 9     90.000  1.000 64   12    7     3   0   0     0   0   0      5
i 9     91.000  1.000 64   9     7     3   0   0     0   0   0      5
i 9     92.000  3.500 64   1     1     4   0   0     0   0   0      5
i 9     95.500  1.500 64   12    7     3   0   0     0   0   0      5
i 9     97.000  1.000 64   9     7     3   0   0     0   0   0      5
i 9     98.000  1.500 64   12    7     3   0   0     0   0   0      5
i 9     99.500  1.000 64   12    7     3   0   0     0   0   0      5
i 9     100.500 1.000 64   9     7     3   0   0     0   0   0      5
i 9     101.500 1.500 64   12    7     3   0   0     0   0   0      5
i 9     103.000 1.000 64   12    7     3   0   0     0   0   0      5
i 9     104.000 1.000 64   9     7     3   0   0     0   0   0      5
i 9     105.000 5.000 64   1     1     4   0   0     0   0   0      5
i 9     110.000 1.500 64   12    7     3   0   0     0   0   0      5
i 9     111.500 1.000 64   9     7     3   0   0     0   0   0      5
i 9     112.500 1.500 64   12    7     3   0   0     0   0   0      5
i 9     114.000 1.000 64   9     7     3   0   0     0   0   0      5
i 9     115.000 1.500 64   12    7     3   0   0     0   0   0      5
i 9     116.500 1.000 64   9     7     3   0   0     0   0   0      5
i 9     117.500 1.500 64   12    7     3   0   0     0   0   0      5
i 9     119.000 1.000 64   12    7     3   0   0     0   0   0      5
i 9     120.000 1.000 64   9     7     3   0   0     0   0   0      5
i 9     121.000 3.500 64   1     1     4   0   0     0   0   0      5
i 9     124.500 5.500 64   1     1     4   0   0     0   0   0      5
i 9     130.000 7.500 64   14    9     2   0   0     0   0   0      5

// 1   2         3    4    5    6    7    8    9    10   11
//instr start   dur   loud pitch ratio oct end pitch oct pan
i 11    74.000  0.500 90   7     6     5   0   0     0   0.3
i 11    74.500  0.500 64   49    48    5   0   0     0   0.8
i 11    75.000  0.500 64   49    48    5   0   0     0   0.8
i 11    75.500  0.500 90   7     6     5   0   0     0   0.3
i 11    76.000  0.500 64   49    48    5   0   0     0   0.8
i 11    76.500  0.500 90   7     6     5   0   0     0   0.3
i 11    77.000  0.500 64   49    48    5   0   0     0   0.8
i 11    77.500  0.500 64   49    48    5   0   0     0   0.8
i 11    78.000  0.500 90   7     6     5   0   0     0   0.3
i 11    78.500  0.500 64   49    48    5   0   0     0   0.8
i 11    79.000  0.500 90   7     6     5   0   0     0   0.3
i 11    79.500  0.500 64   49    48    5   0   0     0   0.8
i 11    80.000  0.500 90   7     6     5   0   0     0   0.3
i 11    80.500  0.500 64   49    48    5   0   0     0   0.8
i 11    81.000  0.500 64   49    48    5   0   0     0   0.8
i 11    81.500  0.500 90   7     6     5   0   0     0   0.3
i 11    82.000  0.500 64   49    48    5   0   0     0   0.8
i 11    82.500  0.500 90   7     6     5   0   0     0   0.3
i 11    83.000  0.500 64   49    48    5   0   0     0   0.8
i 11    83.500  0.500 90   7     6     5   0   0     0   0.3
i 11    84.000  0.500 64   49    48    5   0   0     0   0.8
i 11    84.500  0.500 90   7     6     5   0   0     0   0.3
i 11    85.000  0.500 64   49    48    5   0   0     0   0.8
i 11    85.500  0.500 64   49    48    5   0   0     0   0.8
i 11    86.000  0.500 90   7     6     5   0   0     0   0.3
i 11    86.500  0.500 64   49    48    5   0   0     0   0.8
i 11    87.000  0.500 64   49    48    5   0   0     0   0.8
i 11    87.500  0.500 90   7     6     5   0   0     0   0.3
i 11    88.000  0.500 64   49    48    5   0   0     0   0.8
i 11    88.500  0.500 90   7     6     5   0   0     0   0.3
i 11    89.000  0.500 64   49    48    5   0   0     0   0.8
i 11    89.500  0.500 64   49    48    5   0   0     0   0.8
i 11    90.000  0.500 90   7     6     5   0   0     0   0.3
i 11    90.500  0.500 64   49    48    5   0   0     0   0.8
i 11    91.000  0.500 90   7     6     5   0   0     0   0.3
i 11    91.500  0.500 64   49    48    5   0   0     0   0.8
i 11    92.000  0.500 90   7     6     5   0   0     0   0.3
i 11    92.500  0.500 64   49    48    5   0   0     0   0.8
i 11    93.000  0.500 64   49    48    5   0   0     0   0.8
i 11    93.500  0.500 90   7     6     5   0   0     0   0.3
i 11    94.000  0.500 64   49    48    5   0   0     0   0.8
i 11    94.500  0.500 90   7     6     5   0   0     0   0.3
i 11    95.000  0.500 64   49    48    5   0   0     0   0.8
i 11    95.500  0.500 90   7     6     5   0   0     0   0.3
i 11    96.000  0.500 64   49    48    5   0   0     0   0.8
i 11    96.500  0.500 64   49    48    5   0   0     0   0.8
i 11    97.000  0.500 90   7     6     5   0   0     0   0.3
i 11    97.500  0.500 64   49    48    5   0   0     0   0.8
i 11    98.000  0.500 90   7     6     5   0   0     0   0.3
i 11    98.500  0.500 64   49    48    5   0   0     0   0.8
i 11    99.000  0.500 64   49    48    5   0   0     0   0.8
i 11    99.500  0.500 90   7     6     5   0   0     0   0.3
i 11    100.000 0.500 64   49    48    5   0   0     0   0.8
i 11    100.500 0.500 90   7     6     5   0   0     0   0.3
i 11    101.000 0.500 64   49    48    5   0   0     0   0.8
i 11    101.500 0.500 90   7     6     5   0   0     0   0.3
i 11    102.000 0.500 64   49    48    5   0   0     0   0.8
i 11    102.500 0.500 64   49    48    5   0   0     0   0.8
i 11    103.000 0.500 90   7     6     5   0   0     0   0.3
i 11    103.500 0.500 64   49    48    5   0   0     0   0.8
i 11    104.000 0.500 90   7     6     5   0   0     0   0.3
i 11    104.500 0.500 64   49    48    5   0   0     0   0.8
i 11    105.000 0.500 90   7     6     5   0   0     0   0.3
i 11    105.500 0.500 64   49    48    5   0   0     0   0.8
i 11    106.000 0.500 90   7     6     5   0   0     0   0.3
i 11    106.500 0.500 64   49    48    5   0   0     0   0.8
i 11    107.000 0.500 64   49    48    5   0   0     0   0.8
i 11    107.500 0.500 90   7     6     5   0   0     0   0.3
i 11    108.000 0.500 64   49    48    5   0   0     0   0.8
i 11    108.500 0.500 64   49    48    5   0   0     0   0.8
i 11    109.000 0.500 90   7     6     5   0   0     0   0.3
i 11    109.500 0.500 64   49    48    5   0   0     0   0.8
i 11    110.000 0.500 90   7     6     5   0   0     0   0.3
i 11    110.500 0.500 64   49    48    5   0   0     0   0.8
i 11    111.000 0.500 64   49    48    5   0   0     0   0.8
i 11    111.500 0.500 90   7     6     5   0   0     0   0.3
i 11    112.000 0.500 64   49    48    5   0   0     0   0.8
i 11    112.500 0.500 90   7     6     5   0   0     0   0.3
i 11    113.000 0.500 64   49    48    5   0   0     0   0.8
i 11    113.500 0.500 64   49    48    5   0   0     0   0.8
i 11    114.000 0.500 90   7     6     5   0   0     0   0.3
i 11    114.500 0.500 64   49    48    5   0   0     0   0.8
i 11    115.000 0.500 90   7     6     5   0   0     0   0.3
i 11    115.500 0.500 64   49    48    5   0   0     0   0.8
i 11    116.000 0.500 64   49    48    5   0   0     0   0.8
i 11    116.500 0.500 90   7     6     5   0   0     0   0.3
i 11    117.000 0.500 64   49    48    5   0   0     0   0.8
i 11    117.500 0.500 90   7     6     5   0   0     0   0.3
i 11    118.000 0.500 64   49    48    5   0   0     0   0.8
i 11    118.500 0.500 64   49    48    5   0   0     0   0.8
i 11    119.000 0.500 90   7     6     5   0   0     0   0.3
i 11    119.500 0.500 64   49    48    5   0   0     0   0.8
i 11    120.000 0.500 90   7     6     5   0   0     0   0.3
i 11    120.500 0.500 64   49    48    5   0   0     0   0.8
i 11    121.000 0.500 90   7     6     5   0   0     0   0.3
i 11    121.500 0.500 64   49    48    5   0   0     0   0.8
i 11    122.000 0.500 64   49    48    5   0   0     0   0.8
i 11    122.500 0.500 90   7     6     5   0   0     0   0.3
i 11    123.000 0.500 64   49    48    5   0   0     0   0.8
i 11    123.500 0.500 90   7     6     5   0   0     0   0.3
i 11    124.000 0.500 64   49    48    5   0   0     0   0.8
i 11    124.500 0.500 90   7     6     5   0   0     0   0.3
i 11    125.000 0.500 64   49    48    5   0   0     0   0.8
i 11    125.500 0.500 64   49    48    5   0   0     0   0.8
i 11    126.000 0.500 90   7     6     5   0   0     0   0.3
i 11    126.500 0.500 64   49    48    5   0   0     0   0.8
i 11    127.000 0.500 64   49    48    5   0   0     0   0.8
i 11    127.500 0.500 90   7     6     5   0   0     0   0.3
i 11    128.000 0.500 64   49    48    5   0   0     0   0.8
i 11    128.500 0.500 64   49    48    5   0   0     0   0.8
i 11    129.000 0.500 90   7     6     5   0   0     0   0.3
i 11    129.500 0.500 64   49    48    5   0   0     0   0.8
i 11    130.000 0.500 90   7     6     5   0   0     0   0.3
i 11    130.500 0.500 64   49    48    5   0   0     0   0.8
i 11    131.000 0.500 64   49    48    5   0   0     0   0.8
i 11    131.500 0.500 90   7     6     5   0   0     0   0.3
i 11    132.000 0.500 64   49    48    5   0   0     0   0.8
i 11    132.500 0.500 64   49    48    5   0   0     0   0.8
i 11    133.000 0.500 90   7     6     5   0   0     0   0.3
i 11    133.500 0.500 64   49    48    5   0   0     0   0.8
i 11    134.000 0.500 64   49    48    5   0   0     0   0.8
i 11    134.500 0.500 90   7     6     5   0   0     0   0.3
i 11    135.000 0.500 64   49    48    5   0   0     0   0.8
i 11    135.500 0.500 90   7     6     5   0   0     0   0.3
i 11    136.000 0.500 64   49    48    5   0   0     0   0.8
i 11    136.500 0.500 90   7     6     5   0   0     0   0.3
i 11    137.000 0.500 64   49    48    5   0   0     0   0.8

// 1   2         3    4    5    6    7    8    9    10   11
//instr start   dur   loud pitch ratio oct end pitch oct pan
i 13    74.000  1.000 90   3     2     5   0   0     0   -0.3
i 13    75.000  0.750 90   3     2     5   0   0     0   -0.3
i 13    75.750  0.750 64   21    16    5   0   0     0   -0.8
i 13    76.500  0.750 90   3     2     5   0   0     0   -0.3
i 13    77.250  0.750 64   21    16    5   0   0     0   -0.8
i 13    78.000  1.000 90   3     2     5   0   0     0   -0.3
i 13    79.000  1.000 90   3     2     5   0   0     0   -0.3
i 13    80.000  0.750 90   3     2     5   0   0     0   -0.3
i 13    80.750  0.750 64   21    16    5   0   0     0   -0.8
i 13    81.500  0.750 90   3     2     5   0   0     0   -0.3
i 13    82.250  0.750 64   21    16    5   0   0     0   -0.8
i 13    83.000  1.000 90   3     2     5   0   0     0   -0.3
i 13    84.000  1.000 90   3     2     5   0   0     0   -0.3
i 13    85.000  0.750 90   3     2     5   0   0     0   -0.3
i 13    85.750  0.750 64   21    16    5   0   0     0   -0.8
i 13    86.500  0.750 90   3     2     5   0   0     0   -0.3
i 13    87.250  0.750 64   21    16    5   0   0     0   -0.8
i 13    88.000  1.000 90   3     2     5   0   0     0   -0.3
i 13    89.000  1.000 90   3     2     5   0   0     0   -0.3
i 13    90.000  0.750 90   3     2     5   0   0     0   -0.3
i 13    90.750  0.750 64   21    16    5   0   0     0   -0.8
i 13    91.500  0.750 90   3     2     5   0   0     0   -0.3
i 13    92.250  0.750 64   21    16    5   0   0     0   -0.8
i 13    93.000  1.000 90   3     2     5   0   0     0   -0.3
i 13    94.000  1.000 90   3     2     5   0   0     0   -0.3
i 13    95.000  0.750 90   3     2     5   0   0     0   -0.3
i 13    95.750  0.750 64   21    16    5   0   0     0   -0.8
i 13    96.500  0.750 90   3     2     5   0   0     0   -0.3
i 13    97.250  0.750 64   21    16    5   0   0     0   -0.8
i 13    98.000  1.000 90   3     2     5   0   0     0   -0.3
i 13    99.000  1.000 90   3     2     5   0   0     0   -0.3
i 13    100.00  0.750 90   3     2     5   0   0     0   -0.3
i 13    100.750 0.750 64   21    16    5   0   0     0   -0.8
i 13    101.500 0.750 90   3     2     5   0   0     0   -0.3
i 13    102.250 0.750 64   21    16    5   0   0     0   -0.8
i 13    103.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    104.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    105.000 0.750 90   3     2     5   0   0     0   -0.3
i 13    105.750 0.750 64   21    16    5   0   0     0   -0.8
i 13    106.500 0.750 90   3     2     5   0   0     0   -0.3
i 13    107.250 0.750 64   21    16    5   0   0     0   -0.8
i 13    108.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    109.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    110.000 0.750 90   3     2     5   0   0     0   -0.3
i 13    110.750 0.750 64   21    16    5   0   0     0   -0.8
i 13    111.500 0.750 90   3     2     5   0   0     0   -0.3
i 13    112.250 0.750 64   21    16    5   0   0     0   -0.8
i 13    113.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    114.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    115.000 0.750 90   3     2     5   0   0     0   -0.3
i 13    115.750 0.750 64   21    16    5   0   0     0   -0.8
i 13    116.500 0.750 90   3     2     5   0   0     0   -0.3
i 13    117.250 0.750 64   21    16    5   0   0     0   -0.8
i 13    118.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    119.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    120.000 0.750 90   3     2     5   0   0     0   -0.3
i 13    120.750 0.750 64   21    16    5   0   0     0   -0.8
i 13    121.500 0.750 90   3     2     5   0   0     0   -0.3
i 13    122.250 0.750 64   21    16    5   0   0     0   -0.8
i 13    123.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    124.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    125.000 0.750 90   3     2     5   0   0     0   -0.3
i 13    125.750 0.750 64   21    16    5   0   0     0   -0.8
i 13    126.500 0.750 90   3     2     5   0   0     0   -0.3
i 13    127.250 0.750 64   21    16    5   0   0     0   -0.8
i 13    128.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    129.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    130.000 0.750 90   3     2     5   0   0     0   -0.3
i 13    130.750 0.750 64   21    16    5   0   0     0   -0.8
i 13    131.500 0.750 90   3     2     5   0   0     0   -0.3
i 13    132.250 0.750 64   21    16    5   0   0     0   -0.8
i 13    133.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    134.000 1.000 90   3     2     5   0   0     0   -0.3
i 13    135.000 0.750 90   3     2     5   0   0     0   -0.3
i 13    135.750 0.750 64   21    16    5   0   0     0   -0.8
i 13    136.500 0.750 90   3     2     5   0   0     0   -0.3
i 13    137.250 0.750 64   21    16    5   0   0     0   -0.8
e
</CsScore>
</CsoundSynthesizer>
