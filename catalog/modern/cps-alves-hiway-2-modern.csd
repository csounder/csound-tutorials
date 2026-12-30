<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-alves-hiway-2-modern.csd: Highway 70, Part 2
// Bill Alves. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 256, 7, -1, 100, -1, 56, 1, 100, 1)
Tab2@global:i = ftgen(2, 0, 4096, 8, 1, 2301, 0.86, 897, 0.55, 468, 0, 182, 0.01, 248, 0)
Tab3@global:i = ftgen(3, 0, 4096, 8, 1, 2048, 0.1, 1024, 0, 1024, 0)

// orchestra file for part 2 of highway 70 by bill alves (c)1997

gverbl@global:a init 0               // initialize the reverb globals
gverbr@global:a init 0
gpref@global:i = 17.777962           // initialize the pitch reference (d octave 1)
gtempo@global:i = 212.001            // for beat to second conversion
glevell@global:k init 0.6            // global level controls
glevelr@global:k init 0.6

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
instr 3                              // guitar sample combed & LP filtered
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    pan
  // p12      not used
  // p13      =    brightness
  oct:i = pow:i(2, (p7 - 2))
  origpch:i = 223                    // original freq of the guitar sample
  ipan:i = (p11 + 1) / 2             // convert pan from -1/1 to 0/1 range
  maxamp:i = 0.001                   // overall amp factor
  freq:i = gpref * oct * p5 / p6     // calculate frequency of note
  irelease:i = 0.08                  // to extend the release past p3
  p3 = p3 + irelease

  env:k = linseg:k(0, 0.01, p4, p3 - irelease, p4, irelease, 0)
  orig:a = diskin:a("gtrA4.aif", freq / origpch, 0)
  orig = orig * 32768
  filtenv:k = line:k(freq * p13, p3, freq * 2) // LP filter envelope
  filt:a = butterlp(orig, filtenv)
  filt = balance(filt, orig)         // normalize amplitude
  acomb:a = comb(orig, 9, 2 / freq)  // resonate upper octave
  acomb = balance(acomb, orig)       // normalize amplitude
  sig:a = (acomb + filt) * maxamp * env
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl / 218453, sigr / 218453
  gverbl = gverbl + sigl * 0.1
  gverbr = gverbr + sigr * 0.1
endin

// filter traffic noise
instr 4                              // filter traffic noise with portamento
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
  endp:i = gpref * endoct * p8 / p9  // ending pitch of note
  startq:i = p13                     // filter q at beginning of note
  endq:i = p14                       // filter q at end of note
  startpan:i = (p11 + 1) / 2         // convert pan from -1/1 to 0/1 range
  endpan:i = (p12 + 1) / 2           // pan at end of note
  maxamp:i = 0.002                   // overall amp factor
  ih1:i = ampdb(90) / 32000          // define relative amplitudes of
  ih3:i = ampdb(80) / 32000          // harmonics
  ih7:i = ampdb(90) / 32000
  ipeak:i = p15 * 60 / gtempo        // convert to seconds
  attack:i = p16 * 60 / gtempo       // convert to seconds
  decay:i = p17 * 60 / gtempo        // convert to seconds
  depth:i = 0.5                      // max depth of delays
  idelay1:i = linrand:i(depth)       // random delay time up to depth
  delay2:i = linrand:i(depth)
  delay3:i = linrand:i(depth)
  // triangular loudness envelope
  env:k = linseg:k(0, attack, p4, p3 - attack - decay, p4, decay, 0)
  freqndx:k = linseg:k(0, ipeak, 0.75, p3 - ipeak, 1) // lookup spline pitch envelope
  freq:k = tablei:k(freqndx, 3, 1)   // pitch envelope
  freq = freq * (startp - endp) + endp
  kq:k = expseg:k(startq, ipeak, endq, p3 - ipeak, endq) // q envelope
  kbw:k = freq / kq                  // convert to bandwidth
  kpan:k = linseg:k(startpan, ipeak, endpan, p3 - ipeak, endpan)
  speed:k = linseg:k(7.5 / ipeak, ipeak, 7.5 / ipeak, p3 - ipeak, (8.6 / (p3 - ipeak)) - (7.5 / ipeak)) // natural peak at 7.5 secs in sample
  samp:a = diskin:a("traffic.aif", speed) // read noisy sound file
  samp = samp * 32768

  res1:a = butterbp(samp, freq, kbw) // resonate each harmonic in parallel
  res3:a = butterbp(samp, freq * 3, kbw)
  res7:a = butterbp(samp, freq * 7, kbw)

  res:a = res1 * ih1 + res3 * ih3 + res7 * ih7 // mix the harmonics
  res = butterhp(res, freq / 2)      // make sure there is no rumble
  orig:a = balance(res, samp)        // normalize amplitude
  a0:a delayr depth                  // triple-tap delay line at random times
  a1:a = deltapi(idelay1)
  a2:a = deltapi(delay2)
  a3:a = deltapi(delay3)
  delayw orig
  sig:a = (orig + a1 + a2 + a3) * env * maxamp
  sigl:a = sig * kpan * glevell
  sigr:a = sig * (1 - kpan) * glevelr
  outs sigl / 218453, sigr / 218453
  gverbl = gverbl + sigl
  gverbr = gverbr + sigr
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
  startoct:i = pow:i(2, (p7 - 3))
  endoct:i = pow:i(2, (p10 - 3))
  startp:i = gpref * startoct * p5 / p6 // beginning pitch of note
  endp:i = gpref * endoct * p8 / p9  // ending pitch of note
  maxamp:i = 0.001                   // overall amp factor
  origpch:i = 376                    // original pitch of car horn fund.
  depth:i = p14                      // max depth of delay in seconds
  idelay1:i = linrand:i(depth)       // random delay times up to depth
  delay2:i = linrand:i(depth)
  delay3:i = linrand:i(depth)
  ipeak:i = p15 * 60 / gtempo        // convert to seconds
  // triangular loudness envelope
  env:k = linseg:k(0, ipeak, p4, p3 - ipeak, 0) // p4 is loudness, ipeak is peak time
  kpan:k = linseg:k((p11 + 1) / 2, ipeak, (p12 + 1) / 2, p3 - ipeak, (p12 + 1) / 2)
  freqndx:k = linseg:k(0, ipeak, 0.895, p3 - ipeak, 1) // lookup spline pitch envelope
  freq:k = tablei:k(freqndx, 2, 1)   // pitch envelope
  speed:k = (freq * (startp - endp) + endp) / origpch
  samp:a = diskin:a("carhorn.aif", speed)
  samp = samp * 32768
  filtenv:k = speed * origpch * p13 * (1 + env) / p4 // LP filter envelope
  res:a = butterlp(samp, filtenv)
  orig:a = balance(res, samp)        // normalize amplitude
  a0:a delayr depth                  // triple-tap delay line at random times
  a1:a = deltapi(idelay1)
  a2:a = deltapi(delay2)
  a3:a = deltapi(delay3)
  delayw orig
  sig:a = (orig + a1 + a2 + a3) * env * maxamp
  sigl:a = sig * kpan * glevell
  sigr:a = sig * (1 - kpan) * glevelr
  outs sigl / 218453, sigr / 218453
  gverbl = gverbl + sigl
  gverbr = gverbr + sigr
endin

// guitar 1
instr 6                              // instrument to play and modify distorted guitar sample
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    pan
  // p12      not used
  // p13      =    brightness
  oct:i = pow:i(2, (p7 - 3))
  origpch:i = 113                    // original freq of the guitar sample
  ipan:i = (p11 + 1) / 2             // convert pan from -1/1 to 0/1 range
  maxamp:i = 0.002                   // overall amp factor
  freq:i = gpref * oct * p5 / p6     // calculate frequency of note
  irelease:i = 0.08                  // to extend the release past p3
  p3 = p3 + irelease

  env:k = linseg:k(p4, p3 - irelease, p4, irelease, 0)
  filtenv:k = line:k(freq * p13, p3, freq / 5) // LP filter envelope
  samp:a = diskin:a("disgtrA4.aif", freq / origpch, 0)
  samp = samp * 32768
  acomb:a = comb(samp, 99, 1 / freq) // filter out everything but harmonics
  orig:a = diskin:a("disgtrA4.aif", origpch, 0)
  orig = orig * 32768
  anoise:a = comb(orig, p3, 1.4142 / origpch) // filter out all harmonics
  sig:a = anoise * 2 + acomb         // mix harmonics with noise
  sig = tone(sig, filtenv)           // LP filter
  sig = balance(sig, samp)           // normalize amplitude
  sig = sig * maxamp * env
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl / 218453, sigr / 218453
  gverbl = gverbl + sigl * 0.2
  gverbr = gverbr + sigr * 0.2
endin

// guitar 2
instr 7                              // instrument to play and modify distorted guitar sample
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    pan
  // p12           not used
  // p13      =    brightness
  oct:i = pow:i(2, (p7 - 2))
  origpch:i = 113                    // original freq of the guitar sample
  ipan:i = (p11 + 1) / 2             // convert pan from -1/1 to 0/1 range
  maxamp:i = 0.005                   // overall amp factor
  freq:i = gpref * oct * p5 / p6     // calculate frequency of note
  irelease:i = 0.08                  // to extend the release past p3
  p3 = p3 + irelease

  env:k = linseg:k(0, 0.03, p4, p3 - irelease - 0.01, p4, irelease, 0)
  samp:a = diskin:a("disgtrA4.aif", freq / origpch, 0)
  samp = samp * 32768
  acomb:a = comb(samp, 99, 1 / freq) // filter out everything but harmonics
  orig:a = diskin:a("disgtrA4.aif", origpch, 0)
  orig = orig * 32768
  anoise:a = comb(orig, 99, 1.4142 / origpch) // filter out harmonics
  sig:a = anoise + acomb * 3         // mix harmonics with noise
  sig = balance(sig, samp)           // normalize amplitude
  sig = butterlp(sig, freq * p13)    // LP filter, p13=brightness
  sig = balance(sig, samp)           // normalize amplitude
  sig = sig * maxamp * env
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl / 218453, sigr / 218453
  gverbl = gverbl + sigl * 0.2
  gverbr = gverbr + sigr * 0.2
endin

// guitar 3
instr 8                              // another instrument to modify distorted guitar sample
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    pan
  // p12           not used
  // p13      =    brightness
  oct:i = pow:i(2, (p7 - 2))
  origpch:i = 113                    // original freq of the guitar sample
  ipan:i = (p11 + 1) / 2             // convert pan from -1/1 to 0/1 range
  maxamp:i = 0.02                    // overall amp factor
  freq:i = gpref * oct * p5 / p6     // calculate frequency of note
  irelease:i = 0.08                  // to extend the release past p3
  p3 = p3 + irelease
  attack:i = 3 / freq                // adjust attack to frequency

  env:k = linseg:k(0, attack, p4, p3 - attack, 0)
  samp:a = diskin:a("disgtrA4.aif", freq / origpch, 0.5)
  samp = samp * 32768
  orig:a = diskin:a("disgtrA4.aif", origpch, 0)
  orig = orig * 32768
  anoise:a = comb(orig, 99, 1.4142 / origpch) // filter out harmonics
  sig:a = samp * 3 + anoise          // mix original with noise
  sig = butterlp(sig, freq * p13)    // LP filter the result
  sig = balance(sig, samp)           // normalize amplitude
  sig = sig * maxamp * env
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl / 218453, sigr / 218453
  gverbl = gverbl + sigl * 0.2
  gverbr = gverbr + sigr * 0.2
endin

// bass
instr 9                              // instrument to play and distort bass sample
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    start pan
  // p12      =    end pan
  // p13      =    brightness
  oct:i = pow:i(2, (p7 - 2))
  origpch:i = 113                    // original freq of the bass sample
  maxamp:i = 0.005                   // overall amp factor
  startpan:i = (p11 + 1) / 2         // convert pan from -1/1 to 0/1 range
  endpan:i = (p12 + 1) / 2           // pan at end of note
  freq:i = gpref * oct * p5 / p6     // calculate frequency of note
  irelease:i = 0.05                  // to extend the release past p3
  p3 = p3 + irelease

  kpan:k = linseg:k(startpan, p3, endpan)
  env:k = linseg:k(p4, p3 - irelease, p4, irelease, 0)
  sig:a = diskin:a("BassA3.aif", freq / origpch, 0)
  sig = sig * 32768
  samp:a = tablei:a(((sig / 32768) + 1) / 2, 1, 1) // non-linear distortion lookup
  filtenv:k = linseg:k(freq * p13, 0.5, freq * p13 / 8, 0.5, freq * p13, p3 - 1, freq * p13)
  res:a = butterlp(samp, filtenv)    // LP filter sweep (on long notes)
  orig:a = balance(res, samp)        // normalize amplitude
  sig = sig * maxamp * env
  sigl:a = sig * kpan * glevell
  sigr:a = sig * (1 - kpan) * glevelr
  outs sigl / 218453, sigr / 218453
  gverbl = gverbl + sigl * 0.5
  gverbr = gverbr + sigr * 0.5
endin

// glock
instr 10                             // instrument to play glock sample with long release & random pan
  // p4  =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-12         not used
  // p13 =    brightness
  oct:i = pow:i(2, (p7 + 1))
  origpch:i = 3520                   // original freq of the glock sample
  maxamp:i = 0.006                   // overall amp factor
  freq:i = gpref * oct * p5 / p6     // calculate frequency of note
  irelease:i = 5                     // to extend the release way past p3
  p3 = p3 + irelease
  ipan:i = linrand:i(1)              // random pan for each note

  env:k = linseg:k(p4, p3 - 0.1, p4, 0.1, 0)
  orig:a = diskin:a("glockA5.aif", freq / origpch, 0)
  orig = orig * 32768
  filtenv:k = line:k(freq * p13, p3, freq / 5) // LP filter envelope
  filt:a = tone(orig, filtenv)
  sig:a = balance(filt, orig)        // normalize amplitude
  sig = sig * maxamp * env
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl / 218453, sigr / 218453
  gverbl = gverbl + sigl * 1.5
  gverbr = gverbr + sigr * 1.5
endin

// car door
instr 11                             // drum-like sound
  // p4  =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11 =    pan
  oct:i = pow:i(2, (p7 - 2))
  origpch:i = 175                    // reference freq of the car door sample
  maxamp:i = 0.004                   // overall amp factor
  freq:i = gpref * oct * p5 / p6     // calculate frequency of note
  irelease:i = 0                     // to extend the release past p3
  p3 = p3 + irelease
  ipan:i = (p11 + 1) / 2             // convert pan from -1/1 to 0/1 range

  env:k = linseg:k(p4, p3 - 0.1, p4, 0.1, 0)
  orig:a = diskin:a("LoCarDr.aif", freq / origpch, 0)
  orig = orig * 32768
  sig:a = orig * maxamp * env
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl / 218453, sigr / 218453
  gverbl = gverbl + sigl * 0.01
  gverbr = gverbr + sigr * 0.01
endin

// gong
instr 12                             // instrument to play gong sample
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    pan
  oct:i = pow:i(2, (P7 - 2))
  origpch:i = 55                     // original freq of the gong sample
  maxamp:i = 0.002                   // overall amp factor
  freq:i = gpref * oct * p5 / p6     // calculate frequency of note
  irelease:i = 0                     // to extend the release past p3
  p3 = p3 + irelease
  ipan:i = (p11 + 1) / 2             // convert pan from -1/1 to 0/1 range

  env:k = linseg:k(p4, p3 - 0.1, p4, 0.1, 0)
  orig:a = diskin:a("Gong.aif", freq / origpch, 0)
  orig = orig * 32768
  sig:a = orig * maxamp * env
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl / 218453, sigr / 218453
  gverbl = gverbl + sigl
  gverbr = gverbr + sigr
endin

// mid car door
instr 13                             // drum-like sound
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    pan
  oct:i = pow:i(2, (p7 - 2))
  origpch:i = 175                    // reference freq of the car door sample
  maxamp:i = 0.003                   // overall amp factor
  freq:i = gpref * oct * p5 / p6     // calculate frequency of note
  irelease:i = 0                     // to extend the release past p3
  p3 = p3 + irelease
  ipan:i = (p11 + 1) / 2             // convert pan from -1/1 to 0/1 range

  env:k = linseg:k(p4, p3 - 0.1, p4, 0.1, 0)
  orig:a = diskin:a("MidCarDr.aif", freq / origpch, 0)
  orig = orig * 32768
  sig:a = orig * maxamp * env
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl / 218453, sigr / 218453
  gverbl = gverbl + sigl * 0.01
  gverbr = gverbr + sigr * 0.01
endin

// distorted guitar
instr 14                             // instrument to play distorted guitar sample
  // p4       =    loudness
  // p5-7     =    pitch num/den, oct
  // p8-10         not used
  // p11      =    pan
  // p12           not used
  // p13      =    brightness
  oct:i = pow:i(2, (p7 - 2))
  origpch:i = 113                    // original freq of the guitar sample
  ipan:i = (p11 + 1) / 2             // convert pan from -1/1 to 0/1 range
  maxamp:i = 0.002                   // overall amp factor
  freq:i = gpref * oct * p5 / p6     // calculate frequency of note
  irelease:i = 0.08                  // to extend the release past p3
  p3 = p3 + irelease

  env:k = linseg:k(p4, p3 * 0.5, p4, p3 * 0.5, 0)
  orig:a = diskin:a("disgtrA4.aif", freq / origpch, 0)
  orig = orig * 32768
  sig:a = orig * maxamp * env
  sig = tone(sig, freq * p13)        // lp filter, p13 is brightness
  sig = balance(sig, orig)
  sigl:a = sig * ipan * glevell
  sigr:a = sig * (1 - ipan) * glevelr
  outs sigl / 218453, sigr / 218453
  gverbl = gverbl + sigl
  gverbr = gverbr + sigr
endin

// reverb
instr 99
  verbl:a = reverb(gverbl, 2)
  verbr:a = reverb2(gverbr, 1.5, 0.3)
  outs (verbl * 0.2 + verbr * 0.05) / 218453, (verbl * 0.05 + verbr * 0.2) / 218453
  gverbl = 0
  gverbr = 0
endin
</CsInstruments>
<CsScore>
// Score file for part 2 of highway 70 by bill alves (c)1997

// DISTORTION LOOKUP FOR BASS INSTR
// SPLINE PITCH ENVELOPE FOR DOPPLER
// SPLINE PITCH ENVELOPE FOR SUSTAIN

t 0.000 212.001

// SECTION 2A -- MEASURE 70
i 1  0     0    17.777962  // PITCH REF = D 1ST OCTAVE (A=440)
i 1  34.50 0    15.555717  // PITCH REF = C FOR HARMONIC CHANGE
i 1  40.00 0    13.827304  // PITCH REF = BB FOR HARMONIC CHANGE
i 1  45.00 0    17.777962  // PITCH REF BACK TO D
i 2  0     0.01 0.6       0.6 0.6 0.6  // SET LEVELS
i 99 0     165  // TURN ON REVERB

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start  dur   loud pitch ratio oct end pitch oct pan endpan bright
i 3     45.000 4.500 64   7     4     7   0   0     0   1   0      5
i 3     45.000 4.500 64   7     4     8   0   0     0   -1  0      5
i 3     49.500 1.500 64   21    16    7   0   0     0   1   0      5
i 3     49.500 1.500 64   21    16    8   0   0     0   -1  0      5
i 3     51.000 3.000 64   3     2     7   0   0     0   1   0      5
i 3     51.000 3.000 64   3     2     8   0   0     0   -1  0      5
i 3     54.000 1.500 64   7     6     7   0   0     0   1   0      5
i 3     54.000 1.500 64   7     6     8   0   0     0   -1  0      5
i 3     55.500 3.000 64   21    16    7   0   0     0   1   0      5
i 3     55.500 3.000 64   21    16    8   0   0     0   -1  0      5
i 3     58.500 1.500 64   1     1     7   0   0     0   1   0      5
i 3     58.500 1.500 64   1     1     8   0   0     0   -1  0      5
i 3     60.000 1.500 64   7     6     7   0   0     0   1   0      5
i 3     60.000 1.500 64   7     6     8   0   0     0   -1  0      5
i 3     61.500 1.500 64   21    16    7   0   0     0   1   0      5
i 3     61.500 1.500 64   21    16    8   0   0     0   -1  0      5
i 3     63.000 4.500 64   7     4     7   0   0     0   1   0      5
i 3     63.000 4.500 64   7     4     8   0   0     0   -1  0      5
i 3     67.500 1.500 64   3     2     7   0   0     0   1   0      5
i 3     67.500 1.500 64   3     2     8   0   0     0   -1  0      5

// 1   2         3    4    5    6    7    8    9    10   11   12   13   14   15   16   17
// instr    start          dur  loud pitch ratio    oct  end pitch oct  pan  endpan bright  end q     peak attack    decay
i 4 0.000  34.50 150 1  1  3 1  1  3 1    0   5000 5000 10 5   5
i 4 45.000 24.00 64  1  1  2 1  1  2 -0.5 0.5 1000 50   3  3   1
i 4 10.500 4.500 64  7  4  7 7  4  7 0    0   2000 2000 7  0.1 0.5
i 4 15.000 1.500 64  21 16 7 21 16 7 0    0   2000 2000 7  0.1 0.5
i 4 16.500 3.000 64  3  2  7 3  2  7 0    0   2000 2000 7  0.1 0.5
i 4 19.500 1.500 64  7  6  7 7  6  7 0    0   2000 2000 7  0.1 0.5
i 4 21.000 3.000 64  21 16 7 21 16 7 0    0   2000 2000 7  0.1 0.5
i 4 24.000 1.500 64  1  1  7 1  1  7 0    0   2000 2000 7  0.1 0.5
i 4 25.500 1.500 64  7  6  7 7  6  7 0    0   2000 2000 7  0.1 0.5
i 4 27.000 1.500 64  21 16 7 21 16 7 0    0   2000 2000 7  0.1 0.5
i 4 28.500 4.500 64  7  4  7 7  4  7 0    0   2000 2000 7  0.1 0.5
i 4 33.000 1.500 64  3  2  7 3  2  7 0    0   2000 2000 7  0.1 0.5
i 4 34.500 3.000 64  7  6  8 7  6  8 0    0   2000 2000 7  0.1 0.5
i 4 37.500 1.500 64  1  1  8 1  1  8 0    0   2000 2000 7  0.1 0.5
i 4 39.000 1.000 64  7  4  7 7  4  7 0    0   2000 2000 7  0.1 0.5
i 4 40.500 3.000 64  7  6  8 7  6  8 0    0   2000 2000 7  0.1 0.5
i 4 43.500 1.500 64  12 7  7 12 7  7 0    0   2000 2000 7  0.1 0.5
i 4 45.000 4.500 64  1  1  7 1  1  7 0    0   2000 2000 7  0.1 0.5
i 4 45.000 4.500 64  21 16 7 21 16 7 0    0   2000 2000 7  0.1 0.5
i 4 45.000 4.500 64  7  4  7 7  4  7 0    0   2000 2000 7  0.1 0.5
i 4 49.500 1.500 64  1  1  7 1  1  7 0    0   2000 2000 7  0.1 0.5
i 4 49.500 4.500 64  7  6  7 7  6  7 0    0   2000 2000 7  0.1 0.5
i 4 49.500 1.500 64  21 16 7 21 16 7 0    0   2000 2000 7  0.1 0.5
i 4 51.000 3.000 64  7  4  6 7  4  6 0    0   2000 2000 7  0.1 0.5
i 4 51.000 3.000 64  3  2  7 3  2  7 0    0   2000 2000 7  0.1 0.5
i 4 54.000 1.500 64  1  1  7 1  1  7 0    0   2000 2000 7  0.1 0.5
i 4 54.000 1.500 64  7  6  7 7  6  7 0    0   2000 2000 7  0.1 0.5
i 4 55.500 3.000 64  3  2  6 3  2  6 0    0   2000 2000 7  0.1 0.5
i 4 55.500 3.000 64  7  4  6 7  4  6 0    0   2000 2000 7  0.1 0.5
i 4 55.500 3.000 64  21 16 7 21 16 7 0    0   2000 2000 7  0.1 0.5
i 4 58.500 1.500 64  1  1  7 1  1  7 0    0   2000 2000 7  0.1 0.5
i 4 60.000 1.500 64  7  6  7 7  6  7 0    0   2000 2000 7  0.1 0.5
i 4 61.500 6.000 64  21 16 7 21 16 7 0    0   2000 2000 7  0.1 0.5
i 4 63.000 4.500 64  7  6  7 7  6  7 0    0   2000 2000 7  0.1 0.5
i 4 63.000 4.500 64  7  4  7 7  4  7 0    0   2000 2000 7  0.1 0.5
i 4 67.500 1.500 64  1  1  7 1  1  7 0    0   2000 2000 7  0.1 0.5
i 4 67.500 1.500 64  21 16 7 21 16 7 0    0   2000 2000 7  0.1 0.5
i 4 67.500 1.500 64  3  2  7 3  2  7 0    0   2000 2000 7  0.1 0.5

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start  dur   loud pitch ratio oct end pitch oct pan endpan bright
i 6     10.500 4.500 100  7     4     7   0   0     0   0   0      2
i 6     15.000 1.500 100  21    16    7   0   0     0   0   0      2
i 6     16.500 3.000 100  3     2     7   0   0     0   0   0      2
i 6     19.500 1.500 100  7     6     7   0   0     0   0   0      2
i 6     21.000 3.000 100  21    16    7   0   0     0   0   0      2
i 6     24.000 1.500 100  1     1     7   0   0     0   0   0      2
i 6     25.500 1.500 100  7     6     7   0   0     0   0   0      2
i 6     27.000 1.500 100  21    16    7   0   0     0   0   0      2
i 6     28.500 4.500 100  7     4     7   0   0     0   0   0      2
i 6     33.000 1.500 100  3     2     7   0   0     0   0   0      2
i 6     34.500 3.000 100  7     6     8   0   0     0   0   0      2
i 6     37.500 1.500 100  1     1     8   0   0     0   0   0      2
i 6     39.000 1.000 100  7     4     7   0   0     0   0   0      2
i 6     40.500 3.000 100  7     6     8   0   0     0   0   0      2
i 6     43.500 1.500 100  12    7     7   0   0     0   0   0      2
i 6     45.000 4.500 100  1     1     7   0   0     0   0   0      2
i 6     45.000 4.500 100  21    16    7   0   0     0   0   0      2
i 6     45.000 4.500 100  7     4     7   0   0     0   0   0      2
i 6     49.500 1.500 100  1     1     7   0   0     0   0   0      2
i 6     49.500 4.500 100  7     6     7   0   0     0   0   0      2
i 6     49.500 1.500 100  21    16    7   0   0     0   0   0      2
i 6     51.000 3.000 100  7     4     6   0   0     0   0   0      2
i 6     51.000 3.000 100  3     2     7   0   0     0   0   0      2
i 6     54.000 1.500 100  1     1     7   0   0     0   0   0      2
i 6     54.000 1.500 100  7     6     7   0   0     0   0   0      2
i 6     55.500 3.000 100  3     2     6   0   0     0   0   0      2
i 6     55.500 3.000 100  7     4     6   0   0     0   0   0      2
i 6     55.500 3.000 100  21    16    7   0   0     0   0   0      2
i 6     58.500 1.500 100  1     1     7   0   0     0   0   0      2
i 6     60.000 1.500 100  7     6     7   0   0     0   0   0      2
i 6     61.500 6.000 100  21    16    7   0   0     0   0   0      2
i 6     63.000 4.500 100  7     6     7   0   0     0   0   0      2
i 6     63.000 4.500 100  7     4     7   0   0     0   0   0      2
i 6     67.500 1.500 80   1     1     7   0   0     0   0   0      2
i 6     67.500 1.500 80   21    16    7   0   0     0   0   0      2
i 6     67.500 1.500 80   3     2     7   0   0     0   0   0      2

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start  dur   loud pitch ratio oct end pitch oct pan endpan bright
i 7     0.000  0.500 42   1     1     6   0   0     0   1   0      2
i 7     0.500  0.500 42   7     6     6   0   0     0   1   0      2
i 7     1.000  0.500 42   21    16    6   0   0     0   1   0      2
i 7     1.500  0.500 42   7     6     6   0   0     0   1   0      2
i 7     2.000  0.500 42   3     2     6   0   0     0   1   0      2
i 7     2.500  0.500 42   1     1     6   0   0     0   1   0      2
i 7     3.000  0.500 42   7     6     6   0   0     0   1   0      2
i 7     3.500  0.500 42   21    16    6   0   0     0   1   0      2
i 7     4.000  0.500 42   7     6     6   0   0     0   1   0      2
i 7     4.500  0.500 42   3     2     6   0   0     0   1   0      2
i 7     5.000  0.500 42   1     1     6   0   0     0   1   0      2
i 7     5.500  0.500 42   7     6     6   0   0     0   1   0      2
i 7     6.000  0.500 42   21    16    6   0   0     0   1   0      2
i 7     6.500  0.500 42   7     6     6   0   0     0   1   0      2
i 7     7.000  0.500 42   3     2     6   0   0     0   1   0      2
i 7     7.500  0.500 42   1     1     6   0   0     0   1   0      2
i 7     8.000  0.500 42   7     6     6   0   0     0   1   0      2
i 7     8.500  0.500 42   21    16    6   0   0     0   1   0      2
i 7     9.000  0.500 42   7     6     6   0   0     0   1   0      2
i 7     9.500  0.500 42   3     2     6   0   0     0   1   0      2
i 7     10.000 0.500 42   1     1     6   0   0     0   1   0      2
i 7     10.500 0.500 42   7     6     6   0   0     0   1   0      2
i 7     11.000 0.500 42   21    16    6   0   0     0   1   0      2
i 7     11.500 0.500 42   7     6     6   0   0     0   1   0      2
i 7     12.000 0.500 42   3     2     6   0   0     0   1   0      2
i 7     12.500 0.500 42   1     1     6   0   0     0   1   0      2
i 7     13.000 0.500 42   7     6     6   0   0     0   1   0      2
i 7     13.500 0.500 42   21    16    6   0   0     0   1   0      2
i 7     14.000 0.500 42   7     6     6   0   0     0   1   0      2
i 7     14.500 0.500 42   3     2     6   0   0     0   1   0      2
i 7     15.000 0.500 42   1     1     6   0   0     0   1   0      2
i 7     15.500 0.500 42   7     6     6   0   0     0   1   0      2
i 7     16.000 0.500 42   21    16    6   0   0     0   1   0      2
i 7     16.500 0.500 42   7     6     6   0   0     0   1   0      2
i 7     17.000 0.500 42   3     2     6   0   0     0   1   0      2
i 7     17.500 0.500 42   1     1     6   0   0     0   1   0      2
i 7     18.000 0.500 42   7     6     6   0   0     0   1   0      2
i 7     18.500 0.500 42   21    16    6   0   0     0   1   0      2
i 7     19.000 0.500 42   7     6     6   0   0     0   1   0      2
i 7     19.500 0.500 42   3     2     6   0   0     0   1   0      2
i 7     20.000 0.500 42   1     1     6   0   0     0   1   0      2
i 7     20.500 0.500 42   7     6     6   0   0     0   1   0      2
i 7     21.000 0.500 42   21    16    6   0   0     0   1   0      2
i 7     21.500 0.500 42   7     6     6   0   0     0   1   0      2
i 7     22.000 0.500 42   3     2     6   0   0     0   1   0      2
i 7     22.500 0.500 42   1     1     6   0   0     0   1   0      2
i 7     23.000 0.500 42   7     6     6   0   0     0   1   0      2
i 7     23.500 0.500 42   21    16    6   0   0     0   1   0      2
i 7     24.000 0.500 42   7     6     6   0   0     0   1   0      2
i 7     24.500 0.500 42   3     2     6   0   0     0   1   0      2
i 7     25.000 0.500 42   1     1     6   0   0     0   1   0      2
i 7     25.500 0.500 42   7     6     6   0   0     0   1   0      2
i 7     26.000 0.500 42   21    16    6   0   0     0   1   0      2
i 7     26.500 0.500 42   7     6     6   0   0     0   1   0      2
i 7     27.000 0.500 42   3     2     6   0   0     0   1   0      2
i 7     27.500 0.500 42   1     1     6   0   0     0   1   0      2
i 7     28.000 0.500 42   7     6     6   0   0     0   1   0      2
i 7     28.500 0.500 42   21    16    6   0   0     0   1   0      2
i 7     29.000 0.500 42   7     6     6   0   0     0   1   0      2
i 7     29.500 0.500 42   3     2     6   0   0     0   1   0      2
i 7     30.000 0.500 42   1     1     6   0   0     0   1   0      2
i 7     30.500 0.500 42   7     6     6   0   0     0   1   0      2
i 7     31.000 0.500 42   21    16    6   0   0     0   1   0      2
i 7     31.500 0.500 42   7     6     6   0   0     0   1   0      2
i 7     32.000 0.500 42   3     2     6   0   0     0   1   0      2
i 7     32.500 0.500 42   1     1     6   0   0     0   1   0      2
i 7     33.000 0.500 42   7     6     6   0   0     0   1   0      2
i 7     33.500 0.500 42   21    16    6   0   0     0   1   0      2
i 7     34.000 0.500 42   7     6     6   0   0     0   1   0      2
i 7     34.500 0.500 42   3     2     6   0   0     0   1   0      2
i 7     35.000 0.500 42   1     1     6   0   0     0   1   0      2
i 7     35.500 0.500 42   7     6     6   0   0     0   1   0      2
i 7     36.000 0.500 42   21    16    6   0   0     0   1   0      2
i 7     36.500 0.500 42   7     6     6   0   0     0   1   0      2
i 7     37.000 0.500 42   3     2     6   0   0     0   1   0      2
i 7     37.500 0.500 42   1     1     6   0   0     0   1   0      2
i 7     38.000 0.500 42   7     6     6   0   0     0   1   0      2
i 7     38.500 0.500 42   21    16    6   0   0     0   1   0      2
i 7     39.000 0.500 42   7     6     6   0   0     0   1   0      2
i 7     39.500 0.500 42   3     2     6   0   0     0   1   0      2
i 7     40.000 0.500 42   1     1     6   0   0     0   1   0      2
i 7     40.500 0.500 42   7     6     6   0   0     0   1   0      2
i 7     41.000 0.500 42   21    16    6   0   0     0   1   0      2
i 7     41.500 0.500 42   7     6     6   0   0     0   1   0      2
i 7     42.000 0.500 42   3     2     6   0   0     0   1   0      2
i 7     42.500 0.500 42   1     1     6   0   0     0   1   0      2
i 7     43.000 0.500 42   7     6     6   0   0     0   1   0      2
i 7     43.500 0.500 42   21    16    6   0   0     0   1   0      2
i 7     44.000 0.500 42   7     6     6   0   0     0   1   0      2
i 7     44.500 0.500 42   3     2     6   0   0     0   1   0      2
i 7     45.000 0.500 42   1     1     6   0   0     0   1   0      2
i 7     45.500 0.500 42   7     6     6   0   0     0   1   0      2
i 7     46.000 0.500 42   21    16    6   0   0     0   1   0      2
i 7     46.500 0.500 42   7     6     6   0   0     0   1   0      2
i 7     47.000 0.500 42   3     2     6   0   0     0   1   0      2
i 7     47.500 0.500 42   1     1     6   0   0     0   1   0      2
i 7     48.000 0.500 42   7     6     6   0   0     0   1   0      2
i 7     48.500 0.500 42   21    16    6   0   0     0   1   0      2
i 7     49.000 0.500 42   7     6     6   0   0     0   1   0      2
i 7     49.500 0.500 42   3     2     6   0   0     0   1   0      2
i 7     50.000 0.500 42   1     1     6   0   0     0   1   0      2
i 7     50.500 0.500 42   7     6     6   0   0     0   1   0      2
i 7     51.000 0.500 42   21    16    6   0   0     0   1   0      2
i 7     51.500 0.500 42   7     6     6   0   0     0   1   0      2
i 7     52.000 0.500 42   3     2     6   0   0     0   1   0      2
i 7     52.500 0.500 42   1     1     6   0   0     0   1   0      2
i 7     53.000 0.500 42   7     6     6   0   0     0   1   0      2
i 7     53.500 0.500 42   21    16    6   0   0     0   1   0      2
i 7     54.000 0.500 42   7     6     6   0   0     0   1   0      2
i 7     54.500 0.500 42   3     2     6   0   0     0   1   0      2
i 7     55.000 0.500 42   1     1     6   0   0     0   1   0      2
i 7     55.500 0.500 42   7     6     6   0   0     0   1   0      2
i 7     56.000 0.500 42   21    16    6   0   0     0   1   0      2
i 7     56.500 0.500 42   7     6     6   0   0     0   1   0      2
i 7     57.000 0.500 42   3     2     6   0   0     0   1   0      2
i 7     57.500 0.500 42   1     1     6   0   0     0   1   0      2
i 7     58.000 0.500 42   7     6     6   0   0     0   1   0      2
i 7     58.500 0.500 42   21    16    6   0   0     0   1   0      2
i 7     59.000 0.500 42   7     6     6   0   0     0   1   0      2
i 7     59.500 0.500 42   3     2     6   0   0     0   1   0      2
i 7     60.000 0.500 42   1     1     6   0   0     0   1   0      2
i 7     60.500 0.500 42   7     6     6   0   0     0   1   0      2
i 7     61.000 0.500 42   21    16    6   0   0     0   1   0      2
i 7     61.500 0.500 42   7     6     6   0   0     0   1   0      2
i 7     62.000 0.500 42   3     2     6   0   0     0   1   0      2
i 7     62.500 0.500 42   1     1     6   0   0     0   1   0      2
i 7     63.000 0.500 42   7     6     6   0   0     0   1   0      2
i 7     63.500 0.500 42   21    16    6   0   0     0   1   0      2
i 7     64.000 0.500 42   7     6     6   0   0     0   1   0      2
i 7     64.500 0.500 42   3     2     6   0   0     0   1   0      2
i 7     65.000 0.500 42   1     1     6   0   0     0   1   0      2
i 7     65.500 0.500 42   7     6     6   0   0     0   1   0      2
i 7     66.000 0.500 42   21    16    6   0   0     0   1   0      2
i 7     66.500 0.500 42   7     6     6   0   0     0   1   0      2
i 7     67.000 0.500 42   3     2     6   0   0     0   1   0      2
i 7     67.500 0.500 42   1     1     6   0   0     0   1   0      2
i 7     68.000 0.500 42   7     6     6   0   0     0   1   0      2
i 7     68.500 0.500 42   21    16    6   0   0     0   1   0      2

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start  dur   loud pitch ratio oct end pitch oct pan endpan bright
i 8     0.000  0.500 42   1     1     5   0   0     0   -1  0      2
i 8     0.500  0.500 42   3     2     5   0   0     0   -1  0      2
i 8     1.000  0.500 42   7     4     5   0   0     0   -1  0      2
i 8     1.500  0.500 42   3     2     5   0   0     0   -1  0      2
i 8     2.000  0.500 42   7     4     5   0   0     0   -1  0      2
i 8     2.500  0.500 42   1     1     5   0   0     0   -1  0      2
i 8     3.000  0.500 42   3     2     5   0   0     0   -1  0      2
i 8     3.500  0.500 42   7     4     5   0   0     0   -1  0      2
i 8     4.000  0.500 42   3     2     5   0   0     0   -1  0      2
i 8     4.500  0.500 42   7     4     5   0   0     0   -1  0      2
i 8     5.000  0.500 42   1     1     5   0   0     0   -1  0      2
i 8     5.500  0.500 42   3     2     5   0   0     0   -1  0      2
i 8     6.000  0.500 42   7     4     5   0   0     0   -1  0      2
i 8     6.500  0.500 42   3     2     5   0   0     0   -1  0      2
i 8     7.000  0.500 42   7     4     5   0   0     0   -1  0      2
i 8     7.500  0.500 42   1     1     5   0   0     0   -1  0      2
i 8     8.000  0.500 42   3     2     5   0   0     0   -1  0      2
i 8     8.500  0.500 42   7     4     5   0   0     0   -1  0      2
i 8     9.000  0.500 42   3     2     5   0   0     0   -1  0      2
i 8     9.500  0.500 42   7     4     5   0   0     0   -1  0      2
i 8     10.000 0.500 42   1     1     5   0   0     0   -1  0      2
i 8     10.500 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     11.000 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     11.500 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     12.000 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     12.500 0.500 42   1     1     5   0   0     0   -1  0      2
i 8     13.000 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     13.500 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     14.000 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     14.500 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     15.000 0.500 42   1     1     5   0   0     0   -1  0      2
i 8     15.500 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     16.000 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     16.500 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     17.000 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     17.500 0.500 42   1     1     5   0   0     0   -1  0      2
i 8     18.000 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     18.500 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     19.000 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     19.500 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     20.000 0.500 42   1     1     5   0   0     0   -1  0      2
i 8     20.500 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     21.000 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     21.500 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     22.000 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     22.500 0.500 42   1     1     5   0   0     0   -1  0      2
i 8     23.000 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     23.500 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     24.000 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     24.500 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     25.000 0.500 42   1     1     5   0   0     0   -1  0      2
i 8     25.500 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     26.000 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     26.500 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     27.000 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     27.500 0.500 42   1     1     5   0   0     0   -1  0      2
i 8     28.000 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     28.500 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     29.000 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     29.500 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     30.000 0.500 42   1     1     5   0   0     0   -1  0      2
i 8     30.500 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     31.000 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     31.500 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     32.000 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     32.500 0.500 42   1     1     5   0   0     0   -1  0      2
i 8     33.000 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     33.500 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     34.000 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     34.500 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     35.000 0.500 42   1     1     5   0   0     0   -1  0      2
i 8     35.500 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     36.000 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     36.500 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     37.000 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     37.500 0.500 42   1     1     5   0   0     0   -1  0      2
i 8     38.000 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     38.500 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     39.000 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     39.500 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     40.000 0.500 42   1     1     5   0   0     0   -1  0      2
i 8     40.500 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     41.000 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     41.500 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     42.000 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     42.500 0.500 42   1     1     5   0   0     0   -1  0      2
i 8     43.000 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     43.500 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     44.000 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     44.500 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     45.000 0.500 42   1     1     5   0   0     0   -1  0      2
i 8     45.500 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     46.000 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     46.500 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     47.000 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     47.500 0.500 42   1     1     5   0   0     0   -1  0      2
i 8     48.000 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     48.500 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     49.000 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     49.500 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     50.000 0.500 42   1     1     5   0   0     0   -1  0      2
i 8     50.500 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     51.000 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     51.500 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     52.000 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     52.500 0.500 42   1     1     5   0   0     0   -1  0      2
i 8     53.000 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     53.500 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     54.000 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     54.500 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     55.000 0.500 42   1     1     5   0   0     0   -1  0      2
i 8     55.500 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     56.000 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     56.500 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     57.000 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     57.500 0.500 42   1     1     5   0   0     0   -1  0      2
i 8     58.000 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     58.500 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     59.000 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     59.500 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     60.000 0.500 42   1     1     5   0   0     0   -1  0      2
i 8     60.500 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     61.000 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     61.500 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     62.000 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     62.500 0.500 42   1     1     5   0   0     0   -1  0      2
i 8     63.000 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     63.500 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     64.000 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     64.500 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     65.000 0.500 42   1     1     5   0   0     0   -1  0      2
i 8     65.500 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     66.000 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     66.500 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     67.000 0.500 42   7     4     5   0   0     0   -1  0      2
i 8     67.500 0.500 42   1     1     5   0   0     0   -1  0      2
i 8     68.000 0.500 42   3     2     5   0   0     0   -1  0      2
i 8     68.500 0.500 42   7     4     5   0   0     0   -1  0      2

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start  dur   loud pitch ratio oct end pitch oct pan endpan bright
i 9     0.000  15.00 90   1     1     5   0   0     0   0   0      5
i 9     34.500 6.000 64   1     1     4   0   0     0   0   0      5
i 9     40.500 4.500 64   1     1     4   0   0     0   0   0      5
i 9     45.000 24.00 64   1     1     3   0   0     0   0   0      5

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start  dur   loud pitch ratio oct end pitch oct pan endpan bright
i 10    0.000  0.125 64   7     4     7   0   0     0   0   0      5
i 10    0.125  0.125 64   11    8     7   0   0     0   0   0      5
i 10    0.250  0.125 64   1     1     7   0   0     0   0   0      5
i 10    0.375  0.125 64   7     4     7   0   0     0   0   0      5
i 10    0.500  0.125 64   3     2     7   0   0     0   0   0      5
i 10    0.625  0.125 64   7     4     7   0   0     0   0   0      5
i 10    0.750  0.125 64   1     1     7   0   0     0   0   0      5
i 10    0.875  0.125 64   9     8     7   0   0     0   0   0      5
i 10    1.000  0.125 60   11    8     7   0   0     0   0   0      5
i 10    1.125  0.125 60   3     2     7   0   0     0   0   0      5
i 10    1.250  0.125 60   11    8     7   0   0     0   0   0      5
i 10    1.375  0.125 60   1     1     7   0   0     0   0   0      5
i 10    1.625  0.125 60   7     4     7   0   0     0   0   0      5
i 10    1.750  0.125 60   3     2     7   0   0     0   0   0      5
i 10    1.875  0.125 60   9     8     7   0   0     0   0   0      5
i 10    2.000  0.125 56   11    8     7   0   0     0   0   0      5
i 10    2.125  0.125 56   1     1     7   0   0     0   0   0      5
i 10    2.375  0.125 56   3     2     7   0   0     0   0   0      5
i 10    2.500  0.166 56   9     8     7   0   0     0   0   0      5
i 10    2.666  0.167 56   1     1     7   0   0     0   0   0      5
i 10    2.833  0.167 56   11    8     7   0   0     0   0   0      5
i 10    3.000  0.143 52   1     1     7   0   0     0   0   0      5
i 10    3.143  0.143 52   9     8     7   0   0     0   0   0      5
i 10    3.285  0.143 52   1     1     7   0   0     0   0   0      5
i 10    3.428  0.144 52   9     8     7   0   0     0   0   0      5
i 10    3.571  0.143 52   7     4     7   0   0     0   0   0      5
i 10    3.714  0.143 52   3     2     7   0   0     0   0   0      5
i 10    3.856  0.144 52   7     4     7   0   0     0   0   0      5
i 10    4.166  0.167 48   7     4     7   0   0     0   0   0      5
i 10    4.333  0.166 48   9     8     7   0   0     0   0   0      5
i 10    4.666  0.167 48   11    8     7   0   0     0   0   0      5
i 10    4.833  0.167 48   1     1     7   0   0     0   0   0      5
i 10    5.166  0.167 44   7     4     7   0   0     0   0   0      5
i 10    5.500  0.199 44   11    8     7   0   0     0   0   0      5
i 10    5.699  0.200 44   1     1     7   0   0     0   0   0      5
i 10    5.899  0.200 44   3     2     7   0   0     0   0   0      5
i 10    6.100  0.200 40   9     8     7   0   0     0   0   0      5
i 10    6.300  0.200 40   11    8     7   0   0     0   0   0      5
i 10    6.500  0.199 40   1     1     7   0   0     0   0   0      5
i 10    6.699  0.200 40   3     2     7   0   0     0   0   0      5
i 10    6.899  0.200 40   9     8     7   0   0     0   0   0      5
i 10    7.100  0.200 36   11    8     7   0   0     0   0   0      5
i 10    7.500  0.199 36   1     1     7   0   0     0   0   0      5
i 10    7.699  0.200 36   3     2     7   0   0     0   0   0      5
i 10    7.899  0.200 36   11    8     7   0   0     0   0   0      5
i 10    8.100  0.200 36   9     8     7   0   0     0   0   0      5
i 10    8.300  0.200 36   7     4     7   0   0     0   0   0      5
i 10    8.500  0.250 36   11    8     7   0   0     0   0   0      5
i 10    9.000  0.250 32   7     4     7   0   0     0   0   0      5
i 10    9.500  0.250 32   3     2     7   0   0     0   0   0      5
i 10    9.750  0.250 32   7     4     7   0   0     0   0   0      5
i 10    10.250 0.250 32   3     2     7   0   0     0   0   0      5
i 10    10.750 0.250 32   7     4     7   0   0     0   0   0      5
i 10    11.166 0.167 32   9     8     7   0   0     0   0   0      5
i 10    11.499 0.167 32   11    8     7   0   0     0   0   0      5
i 10    11.833 0.167 32   9     8     7   0   0     0   0   0      5

// 1   2         3    4    5    6    7    8    9    10   11
//instr start  dur   loud pitch ratio oct end pitch oct pan
i 11    0.000  0.500 90   1     1     5   0   0     0   0.5
i 11    0.500  0.500 64   7     4     4   0   0     0   1
i 11    1.000  0.500 64   7     4     4   0   0     0   1
i 11    1.500  0.500 90   1     1     5   0   0     0   0.5
i 11    2.000  0.500 64   7     4     4   0   0     0   1
i 11    2.500  0.500 90   1     1     5   0   0     0   0.5
i 11    3.000  0.500 64   7     4     4   0   0     0   1
i 11    3.500  0.500 64   7     4     4   0   0     0   1
i 11    4.000  0.500 90   1     1     5   0   0     0   0.5
i 11    4.500  0.500 64   7     4     4   0   0     0   1
i 11    5.000  0.500 90   1     1     5   0   0     0   0.5
i 11    5.500  0.500 64   7     4     4   0   0     0   1
i 11    6.000  0.500 64   7     4     4   0   0     0   1
i 11    6.500  0.500 90   1     1     5   0   0     0   0.5
i 11    7.000  0.500 64   7     4     4   0   0     0   1
i 11    7.500  0.500 90   1     1     5   0   0     0   0.5
i 11    8.000  0.500 64   7     4     4   0   0     0   1
i 11    8.500  0.500 64   7     4     4   0   0     0   1
i 11    9.000  0.500 90   1     1     5   0   0     0   0.5
i 11    9.500  0.500 64   7     4     4   0   0     0   1
i 11    10.000 0.500 90   1     1     5   0   0     0   0.5
i 11    10.500 0.500 64   7     4     4   0   0     0   1
i 11    11.000 0.500 64   7     4     4   0   0     0   1
i 11    11.500 0.500 90   1     1     5   0   0     0   0.5
i 11    12.000 0.500 64   7     4     4   0   0     0   1
i 11    12.500 0.500 90   1     1     5   0   0     0   0.5
i 11    13.000 0.500 64   7     4     4   0   0     0   1
i 11    13.500 0.500 64   7     4     4   0   0     0   1
i 11    14.000 0.500 90   1     1     5   0   0     0   0.5
i 11    14.500 0.500 64   7     4     4   0   0     0   1
i 11    15.000 0.500 90   1     1     5   0   0     0   0.5
i 11    15.500 0.500 64   7     4     4   0   0     0   1
i 11    16.000 0.500 64   7     4     4   0   0     0   1
i 11    16.500 0.500 90   1     1     5   0   0     0   0.5
i 11    17.000 0.500 64   7     4     4   0   0     0   1
i 11    17.500 0.500 90   1     1     5   0   0     0   0.5
i 11    18.000 0.500 64   7     4     4   0   0     0   1
i 11    18.500 0.500 64   7     4     4   0   0     0   1
i 11    19.000 0.500 90   1     1     5   0   0     0   0.5
i 11    19.500 0.500 64   7     4     4   0   0     0   1
i 11    20.000 0.500 90   1     1     5   0   0     0   0.5
i 11    20.500 0.500 64   7     4     4   0   0     0   1
i 11    21.000 0.500 64   7     4     4   0   0     0   1
i 11    21.500 0.500 90   1     1     5   0   0     0   0.5
i 11    22.000 0.500 64   7     4     4   0   0     0   1
i 11    22.500 0.500 90   1     1     5   0   0     0   0.5
i 11    23.000 0.500 64   7     4     4   0   0     0   1
i 11    23.500 0.500 64   7     4     4   0   0     0   1
i 11    24.000 0.500 90   1     1     5   0   0     0   0.5
i 11    24.500 0.500 64   7     4     4   0   0     0   1
i 11    25.000 0.500 90   1     1     5   0   0     0   0.5
i 11    25.500 0.500 64   7     4     4   0   0     0   1
i 11    26.000 0.500 64   7     4     4   0   0     0   1
i 11    26.500 0.500 90   1     1     5   0   0     0   0.5
i 11    27.000 0.500 64   7     4     4   0   0     0   1
i 11    27.500 0.500 90   1     1     5   0   0     0   0.5
i 11    28.000 0.500 64   7     4     4   0   0     0   1
i 11    28.500 0.500 64   7     4     4   0   0     0   1
i 11    29.000 0.500 90   1     1     5   0   0     0   0.5
i 11    29.500 0.500 64   7     4     4   0   0     0   1
i 11    30.000 0.500 90   1     1     5   0   0     0   0.5
i 11    30.500 0.500 64   7     4     4   0   0     0   1
i 11    31.000 0.500 64   7     4     4   0   0     0   1
i 11    31.500 0.500 90   1     1     5   0   0     0   0.5
i 11    32.000 0.500 64   7     4     4   0   0     0   1
i 11    32.500 0.500 90   1     1     5   0   0     0   0.5
i 11    33.000 0.500 64   7     4     4   0   0     0   1
i 11    33.500 0.500 64   7     4     4   0   0     0   1
i 11    34.000 0.500 90   1     1     5   0   0     0   0.5
i 11    34.500 0.500 64   7     4     4   0   0     0   1
i 11    35.000 0.500 90   1     1     5   0   0     0   0.5
i 11    35.500 0.500 64   7     4     4   0   0     0   1
i 11    36.000 0.500 64   7     4     4   0   0     0   1
i 11    36.500 0.500 90   1     1     5   0   0     0   0.5
i 11    37.000 0.500 64   7     4     4   0   0     0   1
i 11    37.500 0.500 90   1     1     5   0   0     0   0.5
i 11    38.000 0.500 64   7     4     4   0   0     0   1
i 11    38.500 0.500 64   7     4     4   0   0     0   1
i 11    39.000 0.500 90   1     1     5   0   0     0   0.5
i 11    39.500 0.500 64   7     4     4   0   0     0   1
i 11    40.000 0.500 90   1     1     5   0   0     0   0.5
i 11    40.500 0.500 64   7     4     4   0   0     0   1
i 11    41.000 0.500 64   7     4     4   0   0     0   1
i 11    41.500 0.500 90   1     1     5   0   0     0   0.5
i 11    42.000 0.500 64   7     4     4   0   0     0   1
i 11    42.500 0.500 90   1     1     5   0   0     0   0.5
i 11    43.000 0.500 64   7     4     4   0   0     0   1
i 11    43.500 0.500 64   7     4     4   0   0     0   1
i 11    44.000 0.500 90   1     1     5   0   0     0   0.5
i 11    44.500 0.500 64   7     4     4   0   0     0   1
i 11    45.000 0.500 90   1     1     5   0   0     0   0.5
i 11    45.500 0.500 64   7     4     4   0   0     0   1
i 11    46.000 0.500 64   7     4     4   0   0     0   1
i 11    46.500 0.500 90   1     1     5   0   0     0   0.5
i 11    47.000 0.500 64   7     4     4   0   0     0   1
i 11    47.500 0.500 90   1     1     5   0   0     0   0.5
i 11    48.000 0.500 64   7     4     4   0   0     0   1
i 11    48.500 0.500 64   7     4     4   0   0     0   1
i 11    49.000 0.500 90   1     1     5   0   0     0   0.5
i 11    49.500 0.500 64   7     4     4   0   0     0   1
i 11    50.000 0.500 90   1     1     5   0   0     0   0.5
i 11    50.500 0.500 64   7     4     4   0   0     0   1
i 11    51.000 0.500 64   7     4     4   0   0     0   1
i 11    51.500 0.500 90   1     1     5   0   0     0   0.5
i 11    52.000 0.500 64   7     4     4   0   0     0   1
i 11    52.500 0.500 90   1     1     5   0   0     0   0.5
i 11    53.000 0.500 64   7     4     4   0   0     0   1
i 11    53.500 0.500 64   7     4     4   0   0     0   1
i 11    54.000 0.500 90   1     1     5   0   0     0   0.5
i 11    54.500 0.500 64   7     4     4   0   0     0   1
i 11    55.000 0.500 90   1     1     5   0   0     0   0.5
i 11    55.500 0.500 64   7     4     4   0   0     0   1
i 11    56.000 0.500 64   7     4     4   0   0     0   1
i 11    56.500 0.500 90   1     1     5   0   0     0   0.5
i 11    57.000 0.500 64   7     4     4   0   0     0   1
i 11    57.500 0.500 90   1     1     5   0   0     0   0.5
i 11    58.000 0.500 64   7     4     4   0   0     0   1
i 11    58.500 0.500 64   7     4     4   0   0     0   1
i 11    59.000 0.500 90   1     1     5   0   0     0   0.5
i 11    59.500 0.500 64   7     4     4   0   0     0   1
i 11    60.000 0.500 90   1     1     5   0   0     0   0.5
i 11    60.500 0.500 64   7     4     4   0   0     0   1
i 11    61.000 0.500 64   7     4     4   0   0     0   1
i 11    61.500 0.500 90   1     1     5   0   0     0   0.5
i 11    62.000 0.500 64   7     4     4   0   0     0   1
i 11    62.500 0.500 90   1     1     5   0   0     0   0.5
i 11    63.000 0.500 64   7     4     4   0   0     0   1
i 11    63.500 0.500 64   7     4     4   0   0     0   1
i 11    64.000 0.500 90   1     1     5   0   0     0   0.5
i 11    64.500 0.500 64   7     4     4   0   0     0   1
i 11    65.000 0.500 90   1     1     5   0   0     0   0.5
i 11    65.500 0.500 64   7     4     4   0   0     0   1
i 11    66.000 0.500 64   7     4     4   0   0     0   1
i 11    66.500 0.500 90   1     1     5   0   0     0   0.5
i 11    67.000 0.500 64   7     4     4   0   0     0   1
i 11    67.500 0.500 90   1     1     5   0   0     0   0.5
i 11    68.000 0.500 64   7     4     4   0   0     0   1
i 11    68.500 0.500 64   7     4     4   0   0     0   1

// 1   2         3    4    5    6    7    8    9    10   11
//instr start dur    loud pitch ratio oct end pitch oct pan
i 12    0.000 14.000 120  1     1     3   0   0     0   0
i 12    0.000 14.000 120  1     1     4   0   0     0   0

// 1   2         3    4    5    6    7    8    9    10   11
//instr start  dur   loud pitch ratio oct end pitch oct pan
i 13    0.000  0.750 90   3     2     5   0   0     0   -0.5
i 13    0.750  0.750 64   21    16    5   0   0     0   -1
i 13    1.500  0.750 90   3     2     5   0   0     0   -0.5
i 13    2.250  0.750 64   21    16    5   0   0     0   -1
i 13    3.000  1.000 90   3     2     5   0   0     0   -0.5
i 13    4.000  1.000 90   3     2     5   0   0     0   -0.5
i 13    5.000  0.750 90   3     2     5   0   0     0   -0.5
i 13    5.750  0.750 64   21    16    5   0   0     0   -1
i 13    6.500  0.750 90   3     2     5   0   0     0   -0.5
i 13    7.250  0.750 64   21    16    5   0   0     0   -1
i 13    8.000  1.000 90   3     2     5   0   0     0   -0.5
i 13    9.000  1.000 90   3     2     5   0   0     0   -0.5
i 13    10.000 0.750 90   3     2     5   0   0     0   -0.5
i 13    10.750 0.750 64   21    16    5   0   0     0   -1
i 13    11.500 0.750 90   3     2     5   0   0     0   -0.5
i 13    12.250 0.750 64   21    16    5   0   0     0   -1
i 13    13.000 1.000 90   3     2     5   0   0     0   -0.5
i 13    14.000 1.000 90   3     2     5   0   0     0   -0.5
i 13    15.000 0.750 90   3     2     5   0   0     0   -0.5
i 13    15.750 0.750 64   21    16    5   0   0     0   -1
i 13    16.500 0.750 90   3     2     5   0   0     0   -0.5
i 13    17.250 0.750 64   21    16    5   0   0     0   -1
i 13    18.000 1.000 90   3     2     5   0   0     0   -0.5
i 13    19.000 1.000 90   3     2     5   0   0     0   -0.5
i 13    20.000 0.750 90   3     2     5   0   0     0   -0.5
i 13    20.750 0.750 64   21    16    5   0   0     0   -1
i 13    21.500 0.750 90   3     2     5   0   0     0   -0.5
i 13    22.250 0.750 64   21    16    5   0   0     0   -1
i 13    23.000 1.000 90   3     2     5   0   0     0   -0.5
i 13    24.000 1.000 90   3     2     5   0   0     0   -0.5
i 13    25.000 0.750 90   3     2     5   0   0     0   -0.5
i 13    25.750 0.750 64   21    16    5   0   0     0   -1
i 13    26.500 0.750 90   3     2     5   0   0     0   -0.5
i 13    27.250 0.750 64   21    16    5   0   0     0   -1
i 13    28.000 1.000 90   3     2     5   0   0     0   -0.5
i 13    29.000 1.000 90   3     2     5   0   0     0   -0.5
i 13    30.000 0.750 90   3     2     5   0   0     0   -0.5
i 13    30.750 0.750 64   21    16    5   0   0     0   -1
i 13    31.500 0.750 90   3     2     5   0   0     0   -0.5
i 13    32.250 0.750 64   21    16    5   0   0     0   -1
i 13    33.000 1.000 90   3     2     5   0   0     0   -0.5
i 13    34.000 1.000 90   3     2     5   0   0     0   -0.5
i 13    35.000 0.750 90   3     2     5   0   0     0   -0.5
i 13    35.750 0.750 64   21    16    5   0   0     0   -1
i 13    36.500 0.750 90   3     2     5   0   0     0   -0.5
i 13    37.250 0.750 64   21    16    5   0   0     0   -1
i 13    38.000 1.000 90   3     2     5   0   0     0   -0.5
i 13    39.000 1.000 90   3     2     5   0   0     0   -0.5
i 13    40.000 0.750 90   3     2     5   0   0     0   -0.5
i 13    40.750 0.750 64   21    16    5   0   0     0   -1
i 13    41.500 0.750 90   3     2     5   0   0     0   -0.5
i 13    42.250 0.750 64   21    16    5   0   0     0   -1
i 13    43.000 1.000 90   3     2     5   0   0     0   -0.5
i 13    44.000 1.000 90   3     2     5   0   0     0   -0.5
i 13    45.000 0.750 90   3     2     5   0   0     0   -0.5
i 13    45.750 0.750 64   21    16    5   0   0     0   -1
i 13    46.500 0.750 90   3     2     5   0   0     0   -0.5
i 13    47.250 0.750 64   21    16    5   0   0     0   -1
i 13    48.000 1.000 90   3     2     5   0   0     0   -0.5
i 13    49.000 1.000 90   3     2     5   0   0     0   -0.5
i 13    50.000 0.750 90   3     2     5   0   0     0   -0.5
i 13    50.750 0.750 64   21    16    5   0   0     0   -1
i 13    51.500 0.750 90   3     2     5   0   0     0   -0.5
i 13    52.250 0.750 64   21    16    5   0   0     0   -1
i 13    53.000 1.000 90   3     2     5   0   0     0   -0.5
i 13    54.000 1.000 90   3     2     5   0   0     0   -0.5
i 13    55.000 0.750 90   3     2     5   0   0     0   -0.5
i 13    55.750 0.750 64   21    16    5   0   0     0   -1
i 13    56.500 0.750 90   3     2     5   0   0     0   -0.5
i 13    57.250 0.750 64   21    16    5   0   0     0   -1
i 13    58.000 1.000 90   3     2     5   0   0     0   -0.5
i 13    59.000 1.000 90   3     2     5   0   0     0   -0.5
i 13    60.000 0.750 90   3     2     5   0   0     0   -0.5
i 13    60.750 0.750 64   21    16    5   0   0     0   -1
i 13    61.500 0.750 90   3     2     5   0   0     0   -0.5
i 13    62.250 0.750 64   21    16    5   0   0     0   -1
i 13    63.000 1.000 90   3     2     5   0   0     0   -0.5
i 13    64.000 1.000 90   3     2     5   0   0     0   -0.5
i 13    65.000 0.750 90   3     2     5   0   0     0   -0.5
i 13    65.750 0.750 64   21    16    5   0   0     0   -1
i 13    66.500 0.750 90   3     2     5   0   0     0   -0.5
i 13    67.250 0.750 64   21    16    5   0   0     0   -1
i 13    68.000 1.000 90   3     2     5   0   0     0   -0.5

// SECTION 2B -- MEASURE 98
// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan   endpan bright
i 9     78.000  0.500 101  1     1     7   0   0     0   1     0      0.5
i 9     78.000  0.500 101  7     6     7   0   0     0   1     0      0.5
i 9     78.000  0.500 101  21    16    7   0   0     0   1     0      0.5
i 9     78.000  0.500 101  3     2     7   0   0     0   1     0      0.5
i 9     78.000  0.500 101  7     4     7   0   0     0   1     0      0.5
i 9     78.000  0.500 101  1     1     8   0   0     0   1     0      0.5
i 9     79.500  0.500 101  9     8     7   0   0     0   -1    0      0.5
i 9     79.500  0.500 101  7     6     7   0   0     0   -1    0      0.5
i 9     79.500  0.500 101  21    16    7   0   0     0   -1    0      0.5
i 9     79.500  0.500 101  3     2     7   0   0     0   -1    0      0.5
i 9     79.500  0.500 101  7     4     7   0   0     0   -1    0      0.5
i 9     79.500  0.500 101  9     8     8   0   0     0   -1    0      0.5
i 9     80.500  0.500 101  1     1     7   0   0     0   1     0      0.5
i 9     80.500  0.500 101  7     6     7   0   0     0   1     0      0.5
i 9     80.500  0.500 101  21    16    7   0   0     0   1     0      0.5
i 9     80.500  0.500 101  3     2     7   0   0     0   1     0      0.5
i 9     80.500  0.500 101  7     4     7   0   0     0   1     0      0.5
i 9     80.500  0.500 101  1     1     8   0   0     0   1     0      0.5
i 9     82.000  0.500 101  9     8     7   0   0     0   -1    0      0.5
i 9     82.000  0.500 101  7     6     7   0   0     0   -1    0      0.5
i 9     82.000  0.500 101  21    16    7   0   0     0   -1    0      0.5
i 9     82.000  0.500 101  3     2     7   0   0     0   -1    0      0.5
i 9     82.000  0.500 101  7     4     7   0   0     0   -1    0      0.5
i 9     82.000  0.500 101  9     8     8   0   0     0   -1    0      0.5
i 9     83.000  0.500 101  1     1     7   0   0     0   1     0      0.5
i 9     83.000  0.500 101  7     6     7   0   0     0   1     0      0.5
i 9     83.000  0.500 101  21    16    7   0   0     0   1     0      0.5
i 9     83.000  0.500 101  3     2     7   0   0     0   1     0      0.5
i 9     83.000  0.500 101  7     4     7   0   0     0   1     0      0.5
i 9     83.000  0.500 101  1     1     8   0   0     0   1     0      0.5
i 9     88.500  0.500 101  1     1     7   0   0     0   1     0      0.5
i 9     88.500  0.500 101  7     6     7   0   0     0   1     0      0.5
i 9     88.500  0.500 101  21    16    7   0   0     0   1     0      0.5
i 9     88.500  0.500 101  3     2     7   0   0     0   1     0      0.5
i 9     88.500  0.500 101  7     4     7   0   0     0   1     0      0.5
i 9     88.500  0.500 101  1     1     8   0   0     0   1     0      0.5
i 9     90.000  0.500 101  9     8     7   0   0     0   1     0      0.5
i 9     90.000  0.500 101  7     6     7   0   0     0   -1    0      0.5
i 9     90.000  0.500 101  21    16    7   0   0     0   -1    0      0.5
i 9     90.000  0.500 101  3     2     7   0   0     0   -1    0      0.5
i 9     90.000  0.500 101  7     4     7   0   0     0   -1    0      0.5
i 9     90.000  0.500 101  9     8     8   0   0     0   -1    0      0.5
i 9     91.000  0.500 101  1     1     7   0   0     0   1     0      0.5
i 9     91.000  0.500 101  7     6     7   0   0     0   1     0      0.5
i 9     91.000  0.500 101  21    16    7   0   0     0   1     0      0.5
i 9     91.000  0.500 101  3     2     7   0   0     0   1     0      0.5
i 9     91.000  0.500 101  7     4     7   0   0     0   1     0      0.5
i 9     91.000  0.500 101  1     1     8   0   0     0   1     0      0.5
i 9     92.500  0.500 101  9     8     7   0   0     0   -1    0      0.5
i 9     92.500  0.500 101  7     6     7   0   0     0   -1    0      0.5
i 9     92.500  0.500 101  21    16    7   0   0     0   -1    0      0.5
i 9     92.500  0.500 101  3     2     7   0   0     0   -1    0      0.5
i 9     92.500  0.500 101  7     4     7   0   0     0   -1    0      0.5
i 9     92.500  0.500 101  9     8     8   0   0     0   -1    0      0.5
i 9     93.500  0.500 101  1     1     7   0   0     0   1     0      0.5
i 9     93.500  0.500 101  7     6     7   0   0     0   1     0      0.5
i 9     93.500  0.500 101  21    16    7   0   0     0   1     0      0.5
i 9     93.500  0.500 101  3     2     7   0   0     0   1     0      0.5
i 9     93.500  0.500 101  7     4     7   0   0     0   1     0      0.5
i 9     93.500  0.500 101  1     1     8   0   0     0   1     0      0.5
i 9     94.500  0.500 101  1     1     7   0   0     0   1     0      0.5
i 9     94.500  0.500 101  7     6     7   0   0     0   1     0      0.5
i 9     94.500  0.500 101  21    16    7   0   0     0   1     0      0.5
i 9     94.500  0.500 101  3     2     7   0   0     0   1     0      0.5
i 9     94.500  0.500 101  7     4     7   0   0     0   1     0      0.5
i 9     94.500  0.500 101  1     1     8   0   0     0   1     0      0.5
i 9     96.000  0.500 101  9     8     7   0   0     0   -1    0      0.5
i 9     96.000  0.500 101  7     6     7   0   0     0   -1    0      0.5
i 9     96.000  0.500 101  21    16    7   0   0     0   -1    0      0.5
i 9     96.000  0.500 101  3     2     7   0   0     0   -1    0      0.5
i 9     96.000  0.500 101  7     4     7   0   0     0   -1    0      0.5
i 9     96.000  0.500 101  9     8     8   0   0     0   -1    0      0.5
i 9     97.000  0.500 101  1     1     7   0   0     0   0     0      0.5
i 9     97.000  0.500 101  7     6     7   0   0     0   0     0      0.5
i 9     97.000  0.500 101  21    16    7   0   0     0   0     0      0.5
i 9     97.000  0.500 101  3     2     7   0   0     0   0     0      0.5
i 9     97.000  0.500 101  7     4     7   0   0     0   0     0      0.5
i 9     97.000  0.500 101  1     1     8   0   0     0   0     0      0.5
i 9     98.000  0.500 101  7     4     6   0   0     0   1     0      0.5
i 9     98.000  0.500 101  7     6     7   0   0     0   1     0      0.5
i 9     98.000  0.500 101  21    16    7   0   0     0   1     0      0.5
i 9     98.000  0.500 101  3     2     7   0   0     0   1     0      0.5
i 9     98.000  0.500 101  7     4     7   0   0     0   1     0      0.5
i 9     99.000  1.500 101  14    9     6   0   0     0   1     0      0.5
i 9     100.500 1.000 101  3     2     6   0   0     0   0     0      0.5
i 9     101.500 1.000 101  49    36    6   0   0     0   -1    0      0.5
i 9     107.000 0.500 101  1     1     7   0   0     0   1     0      0.5
i 9     107.000 0.500 101  7     6     7   0   0     0   1     0      0.5
i 9     107.000 0.500 101  21    16    7   0   0     0   1     0      0.5
i 9     107.000 0.500 101  3     2     7   0   0     0   1     0      0.5
i 9     107.000 0.500 101  7     4     7   0   0     0   1     0      0.5
i 9     107.000 0.500 101  1     1     8   0   0     0   1     0      0.5
i 9     108.500 0.500 101  9     8     7   0   0     0   -1    0      0.5
i 9     108.500 0.500 101  7     6     7   0   0     0   -1    0      0.5
i 9     108.500 0.500 101  21    16    7   0   0     0   -1    0      0.5
i 9     108.500 0.500 101  3     2     7   0   0     0   -1    0      0.5
i 9     108.500 0.500 101  7     4     7   0   0     0   -1    0      0.5
i 9     108.500 0.500 101  9     8     8   0   0     0   -1    0      0.5
i 9     109.500 0.500 101  1     1     7   0   0     0   1     0      0.5
i 9     109.500 0.500 101  7     6     7   0   0     0   1     0      0.5
i 9     109.500 0.500 101  21    16    7   0   0     0   1     0      0.5
i 9     109.500 0.500 101  3     2     7   0   0     0   1     0      0.5
i 9     109.500 0.500 101  7     4     7   0   0     0   1     0      0.5
i 9     109.500 0.500 101  1     1     8   0   0     0   1     0      0.5
i 9     111.000 1.000 101  1     1     7   0   0     0   0     0      0.5
i 9     111.000 1.000 101  1     1     8   0   0     0   0     0      0.5
i 9     112.000 1.000 101  7     6     7   0   0     0   -0.5  0      0.5
i 9     112.000 1.000 101  7     6     8   0   0     0   -0.5  0      0.5
i 9     113.000 1.500 101  14    9     7   0   0     0   -1    0      0.5
i 9     113.000 1.500 101  14    9     8   0   0     0   -1    0      0.5
i 9     114.500 1.500 101  3     2     7   0   0     0   -0.5  0      0.5
i 9     114.500 1.500 101  3     2     8   0   0     0   -0.5  0      0.5
i 9     116.000 1.500 101  49    36    7   0   0     0   0     0      0.5
i 9     116.000 1.500 101  49    36    8   0   0     0   0     0      0.5
i 9     117.500 1.000 101  21    16    7   0   0     0   0.5   0      0.5
i 9     117.500 1.000 101  21    16    8   0   0     0   0.5   0      0.5
i 9     118.500 0.500 101  1     1     7   0   0     0   1     0      0.5
i 9     118.500 0.500 101  7     6     7   0   0     0   1     0      0.5
i 9     118.500 0.500 101  21    16    7   0   0     0   1     0      0.5
i 9     118.500 0.500 101  3     2     7   0   0     0   1     0      0.5
i 9     118.500 0.500 101  7     4     7   0   0     0   1     0      0.5
i 9     118.500 0.500 101  1     1     8   0   0     0   1     0      0.5
i 9     120.000 0.500 101  9     8     7   0   0     0   -1    0      0.5
i 9     120.000 0.500 101  7     6     7   0   0     0   -1    0      0.5
i 9     120.000 0.500 101  21    16    7   0   0     0   -1    0      0.5
i 9     120.000 0.500 101  3     2     7   0   0     0   -1    0      0.5
i 9     120.000 0.500 101  7     4     7   0   0     0   -1    0      0.5
i 9     120.000 0.500 101  9     8     8   0   0     0   -1    0      0.5
i 9     121.000 0.500 101  1     1     7   0   0     0   1     0      0.5
i 9     121.000 0.500 101  7     6     7   0   0     0   1     0      0.5
i 9     121.000 0.500 101  21    16    7   0   0     0   1     0      0.5
i 9     121.000 0.500 101  3     2     7   0   0     0   1     0      0.5
i 9     121.000 0.500 101  7     4     7   0   0     0   1     0      0.5
i 9     121.000 0.500 101  1     1     8   0   0     0   1     0      0.5
i 9     122.500 0.500 101  9     8     7   0   0     0   -1    0      0.5
i 9     122.500 0.500 101  7     6     7   0   0     0   -1    0      0.5
i 9     122.500 0.500 101  21    16    7   0   0     0   -1    0      0.5
i 9     122.500 0.500 101  3     2     7   0   0     0   -1    0      0.5
i 9     122.500 0.500 101  7     4     7   0   0     0   -1    0      0.5
i 9     122.500 0.500 101  9     8     8   0   0     0   -1    0      0.5
i 9     123.500 0.500 101  1     1     7   0   0     0   1     0      0.5
i 9     123.500 0.500 101  7     6     7   0   0     0   1     0      0.5
i 9     123.500 0.500 101  21    16    7   0   0     0   1     0      0.5
i 9     123.500 0.500 101  3     2     7   0   0     0   1     0      0.5
i 9     123.500 0.500 101  7     4     7   0   0     0   1     0      0.5
i 9     123.500 0.500 101  1     1     8   0   0     0   1     0      0.5
i 9     124.500 0.500 101  1     1     7   0   0     0   1     0      0.5
i 9     124.500 0.500 101  7     6     7   0   0     0   1     0      0.5
i 9     124.500 0.500 101  21    16    7   0   0     0   1     0      0.5
i 9     124.500 0.500 101  3     2     7   0   0     0   1     0      0.5
i 9     124.500 0.500 101  7     4     7   0   0     0   1     0      0.5
i 9     124.500 0.500 101  1     1     8   0   0     0   1     0      0.5
i 9     126.000 0.500 101  9     8     7   0   0     0   -1    0      0.5
i 9     126.000 0.500 101  7     6     7   0   0     0   -1    0      0.5
i 9     126.000 0.500 101  21    16    7   0   0     0   -1    0      0.5
i 9     126.000 0.500 101  3     2     7   0   0     0   -1    0      0.5
i 9     126.000 0.500 101  7     4     7   0   0     0   -1    0      0.5
i 9     126.000 0.500 101  9     8     8   0   0     0   -1    0      0.5
i 9     127.000 0.500 101  1     1     7   0   0     0   1     0      0.5
i 9     127.000 0.500 101  7     6     7   0   0     0   1     0      0.5
i 9     127.000 0.500 101  21    16    7   0   0     0   1     0      0.5
i 9     127.000 0.500 101  3     2     7   0   0     0   1     0      0.5
i 9     127.000 0.500 101  7     4     7   0   0     0   1     0      0.5
i 9     127.000 0.500 101  1     1     8   0   0     0   1     0      0.5
i 9     128.500 0.500 101  9     8     7   0   0     0   -1    0      0.5
i 9     128.500 0.500 101  7     6     7   0   0     0   -1    0      0.5
i 9     128.500 0.500 101  21    16    7   0   0     0   -1    0      0.5
i 9     128.500 0.500 101  3     2     7   0   0     0   -1    0      0.5
i 9     128.500 0.500 101  7     4     7   0   0     0   -1    0      0.5
i 9     128.500 0.500 101  9     8     8   0   0     0   -1    0      0.5
i 9     129.500 0.500 101  1     1     7   0   0     0   1     0      0.5
i 9     129.500 0.500 101  7     6     7   0   0     0   1     0      0.5
i 9     129.500 0.500 101  21    16    7   0   0     0   1     0      0.5
i 9     129.500 0.500 101  3     2     7   0   0     0   1     0      0.5
i 9     129.500 0.500 101  7     4     7   0   0     0   1     0      0.5
i 9     129.500 0.500 101  1     1     8   0   0     0   1     0      0.5
i 9     131.000 0.500 101  9     8     7   0   0     0   -1    0      0.5
i 9     131.000 0.500 101  7     6     7   0   0     0   -1    0      0.5
i 9     131.000 0.500 101  21    16    7   0   0     0   -1    0      0.5
i 9     131.000 0.500 101  3     2     7   0   0     0   -1    0      0.5
i 9     131.000 0.500 101  7     4     7   0   0     0   -1    0      0.5
i 9     131.000 0.500 101  9     8     8   0   0     0   -1    0      0.5
i 9     132.000 0.500 101  1     1     7   0   0     0   1     0      0.5
i 9     132.000 0.500 101  7     6     7   0   0     0   1     0      0.5
i 9     132.000 0.500 101  21    16    7   0   0     0   1     0      0.5
i 9     132.000 0.500 101  3     2     7   0   0     0   1     0      0.5
i 9     132.000 0.500 101  7     4     7   0   0     0   1     0      0.5
i 9     132.000 0.500 101  1     1     8   0   0     0   1     0      0.5
i 9     133.500 1.000 101  1     1     7   0   0     0   1     0      0.5
i 9     133.500 1.000 101  1     1     8   0   0     0   1     0      0.5
i 9     134.500 1.000 101  7     6     7   0   0     0   0     0      0.5
i 9     134.500 1.000 101  7     6     8   0   0     0   0     0      0.5
i 9     135.500 1.500 101  14    9     7   0   0     0   -1    0      0.5
i 9     135.500 1.500 101  14    9     8   0   0     0   -1    0      0.5
i 9     137.000 1.500 101  3     2     7   0   0     0   -0.5  0      0.5
i 9     137.000 1.500 101  3     2     8   0   0     0   -0.5  0      0.5
i 9     138.500 1.000 101  49    36    7   0   0     0   0     0      0.5
i 9     138.500 1.000 101  49    36    8   0   0     0   0     0      0.5
i 9     139.500 1.500 101  14    9     7   0   0     0   -1    0      0.5
i 9     139.500 1.500 101  14    9     8   0   0     0   -1    0      0.5
i 9     141.000 1.500 101  3     2     7   0   0     0   -0.6  0      0.5
i 9     141.000 1.500 101  3     2     8   0   0     0   -0.6  0      0.5
i 9     142.500 1.500 101  49    36    7   0   0     0   -0.2  0      0.5
i 9     142.500 1.500 101  49    36    8   0   0     0   -0.2  0      0.5
i 9     144.000 1.000 101  21    16    7   0   0     0   0.2   0      0.5
i 9     144.000 1.000 101  21    16    8   0   0     0   0.2   0      0.5
i 9     145.000 1.000 101  9     7     7   0   0     0   0.6   0      0.5
i 9     145.000 1.000 101  9     7     8   0   0     0   0.6   0      0.5
i 9     146.500 1.500 101  14    9     7   0   0     0   -1    0      0.5
i 9     146.500 1.500 101  14    9     8   0   0     0   -1    0      0.5
i 9     148.000 1.500 101  3     2     7   0   0     0   -0.65 0      0.5
i 9     148.000 1.500 101  3     2     8   0   0     0   -0.65 0      0.5
i 9     149.500 1.500 101  49    36    7   0   0     0   -0.3  0      0.5
i 9     149.500 1.500 101  49    36    8   0   0     0   -0.3  0      0.5
i 9     151.000 1.500 101  21    16    7   0   0     0   0.05  0      0.5
i 9     151.000 1.500 101  21    16    8   0   0     0   0.05  0      0.5
i 9     152.500 1.500 101  9     7     7   0   0     0   0.4   0      0.5
i 9     152.500 1.500 101  9     7     8   0   0     0   0.4   0      0.5
i 9     154.000 1.500 101  7     6     7   0   0     0   0.75  0      0.5
i 9     154.000 1.500 101  7     6     8   0   0     0   0.75  0      0.5

// 1   2         3    4    5    6    7    8    9    10   11   12   13   14   15   16   17
// instr    start          dur  loud pitch ratio    oct  end pitch oct  pan  endpan bright  end q     peak attack    decay
i 4 69.000 9.1 200 1  1  7 1  1  7 1    0 1000 50 9 9 0.09
i 4 69.000 9.1 200 7  4  6 7  4  6 -1   0 1000 50 9 9 0.09
i 4 69.000 9.1 200 3  2  6 3  2  6 0.8  0 1000 50 9 9 0.09
i 4 69.000 9.1 200 21 16 6 21 16 6 -0.8 0 1000 50 9 9 0.09
i 4 69.000 9.1 200 7  6  6 7  6  6 0.8  0 1000 50 9 9 0.09

i 4 139.50 19 80 7  6  8 1.221316 1 5 0.5 -0.5 50 2000 16 16 2.5
i 4 139.50 19 80 7  4  7 1.861053 1 5 0.5 -0.5 50 2000 16 16 2.5
i 4 139.50 19 80 21 16 7 1.861053 1 5 0.5 -0.5 50 2000 16 16 2.5
i 4 139.50 19 80 14 9  6 1.39579  1 6 0.5 -0.5 50 2000 16 16 2.5
i 4 139.50 19 80 1  1  6 1.085614 1 7 0.5 -0.5 50 2000 16 16 2.5

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start  dur loud pitch ratio oct end pitch oct pan endpan bright
i 14    69.000 9   120  1     1     4   0   0     0   0   0      5

// 1   2         3    4    5    6    7    8    9    10   11   12   13   14   15
//instr start   dur   loud pitch ratio oct end      pitch oct pan endpan bright depth peak
i 5     99.000  5.000 101  14    9     7   7        6     7   1   -1     2      0.5   3.500
i 5     146.500 11.00 101  14    9     7   1.424869 1     7   -1  1      2      0.5   9.000

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan endpan bright
i 6     10.500  4.500 100  7     4     7   0   0     0   -1  0      2
i 6     69.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     69.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     70.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     70.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     71.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     71.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     72.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     72.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     73.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     73.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     74.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     74.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     75.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     75.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     76.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     76.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     77.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     77.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     78.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     78.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     79.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     79.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     80.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     80.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     81.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     81.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     82.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     82.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     83.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     83.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     84.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     84.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     85.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     85.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     86.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     86.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     87.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     87.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     88.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     88.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     89.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     89.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     90.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     90.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     91.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     91.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     92.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     92.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     93.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     93.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     94.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     94.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     95.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     95.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     96.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     96.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     97.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     97.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     98.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     98.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     99.000  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     99.500  0.500 101  1     1     7   0   0     0   -1  0      2
i 6     100.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     100.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     101.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     101.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     102.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     102.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     103.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     103.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     104.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     104.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     105.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     105.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     106.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     106.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     107.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     107.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     108.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     108.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     109.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     109.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     110.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     110.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     111.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     111.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     112.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     112.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     113.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     113.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     114.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     114.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     115.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     115.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     116.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     116.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     117.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     117.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     118.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     118.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     119.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     119.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     120.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     120.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     121.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     121.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     122.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     122.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     123.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     123.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     124.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     124.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     125.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     125.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     126.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     126.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     127.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     127.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     128.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     128.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     129.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     129.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     130.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     130.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     131.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     131.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     132.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     132.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     133.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     133.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     134.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     134.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     135.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     135.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     136.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     136.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     137.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     137.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     138.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     138.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     139.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     139.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     140.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     140.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     141.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     141.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     142.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     142.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     143.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     143.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     144.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     144.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     145.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     145.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     146.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     146.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     147.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     147.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     148.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     148.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     149.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     149.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     150.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     150.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     151.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     151.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     152.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     152.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     153.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     153.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     154.000 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     154.500 0.500 101  1     1     7   0   0     0   -1  0      2
i 6     155.000 0.500 101  1     1     7   0   0     0   -1  0      2

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan endpan bright
i 9     69.000  0.500 95   1     1     6   0   0     0   1   0      1
i 9     69.500  0.500 95   3     2     5   0   0     0   1   0      1
i 9     70.000  0.500 95   7     4     5   0   0     0   1   0      1
i 9     70.500  0.500 95   1     1     6   0   0     0   1   0      1
i 9     71.000  0.500 95   3     2     5   0   0     0   1   0      1
i 9     71.500  0.500 95   7     4     5   0   0     0   1   0      1
i 9     72.000  0.500 95   1     1     6   0   0     0   1   0      1
i 9     72.500  0.500 95   3     2     5   0   0     0   1   0      1
i 9     73.000  0.500 95   7     4     5   0   0     0   1   0      1
i 9     73.500  0.500 95   1     1     6   0   0     0   1   0      1
i 9     74.000  0.500 95   3     2     5   0   0     0   1   0      1
i 9     74.500  0.500 95   7     4     5   0   0     0   1   0      1
i 9     75.000  0.500 95   1     1     6   0   0     0   1   0      1
i 9     75.500  0.500 95   3     2     5   0   0     0   1   0      1
i 9     76.000  0.500 95   7     4     5   0   0     0   1   0      1
i 9     76.500  0.500 95   1     1     6   0   0     0   1   0      1
i 9     77.000  0.500 95   3     2     5   0   0     0   1   0      1
i 9     77.500  0.500 95   7     4     5   0   0     0   1   0      1
i 9     78.000  0.500 95   1     1     6   0   0     0   1   0      1
i 9     78.500  0.500 95   3     2     5   0   0     0   1   0      1
i 9     79.000  0.500 95   7     4     5   0   0     0   1   0      1
i 9     79.500  0.500 95   9     8     6   0   0     0   1   0      1
i 9     80.000  0.500 95   3     2     5   0   0     0   1   0      1
i 9     80.500  0.500 95   1     1     6   0   0     0   1   0      1
i 9     81.000  0.500 95   3     2     5   0   0     0   1   0      1
i 9     81.500  0.500 95   7     4     5   0   0     0   1   0      1
i 9     82.000  0.500 95   9     8     6   0   0     0   1   0      1
i 9     82.500  0.500 95   3     2     5   0   0     0   1   0      1
i 9     83.000  0.500 95   1     1     6   0   0     0   1   0      1
i 9     83.500  0.500 95   3     2     5   0   0     0   1   0      1
i 9     84.000  0.500 95   1     1     6   0   0     0   1   0      1
i 9     84.500  0.500 95   3     2     5   0   0     0   1   0      1
i 9     85.000  0.500 95   7     4     5   0   0     0   1   0      1
i 9     85.500  0.500 95   1     1     6   0   0     0   1   0      1
i 9     86.000  0.500 95   3     2     5   0   0     0   1   0      1
i 9     86.500  0.500 95   7     4     5   0   0     0   1   0      1
i 9     87.000  0.500 95   1     1     6   0   0     0   1   0      1
i 9     87.500  0.500 95   3     2     5   0   0     0   1   0      1
i 9     88.000  0.500 95   7     4     5   0   0     0   1   0      1
i 9     88.500  0.500 95   1     1     6   0   0     0   1   0      1
i 9     89.000  0.500 95   3     2     5   0   0     0   1   0      1
i 9     89.500  0.500 95   7     4     5   0   0     0   1   0      1
i 9     90.000  0.500 95   9     8     6   0   0     0   1   0      1
i 9     90.500  0.500 95   3     2     5   0   0     0   1   0      1
i 9     91.000  0.500 95   1     1     6   0   0     0   1   0      1
i 9     91.500  0.500 95   3     2     5   0   0     0   1   0      1
i 9     92.000  0.500 95   7     4     5   0   0     0   1   0      1
i 9     92.500  0.500 95   9     8     6   0   0     0   1   0      1
i 9     93.000  0.500 95   3     2     5   0   0     0   1   0      1
i 9     93.500  0.500 95   1     1     6   0   0     0   1   0      1
i 9     94.000  0.500 95   3     2     5   0   0     0   1   0      1
i 9     94.500  0.500 95   1     1     6   0   0     0   1   0      1
i 9     95.000  0.500 95   3     2     5   0   0     0   1   0      1
i 9     95.500  0.500 95   7     4     5   0   0     0   1   0      1
i 9     96.000  0.500 95   9     8     6   0   0     0   1   0      1
i 9     96.500  0.500 95   3     2     5   0   0     0   1   0      1
i 9     97.000  0.500 95   1     1     6   0   0     0   1   0      1
i 9     97.500  0.500 95   3     2     5   0   0     0   1   0      1
i 9     98.000  0.500 95   7     4     5   0   0     0   1   0      1
i 9     98.500  0.500 95   3     2     5   0   0     0   1   0      1
i 9     99.000  0.500 95   7     6     6   0   0     0   1   0      1
i 9     99.500  0.500 95   14    9     5   0   0     0   1   0      1
i 9     100.000 0.500 95   7     4     5   0   0     0   1   0      1
i 9     100.500 0.500 95   7     6     6   0   0     0   1   0      1
i 9     101.000 0.500 95   14    9     5   0   0     0   1   0      1
i 9     101.500 0.500 95   7     6     6   0   0     0   1   0      1
i 9     102.000 0.500 95   14    9     5   0   0     0   1   0      1
i 9     102.500 0.500 95   1     1     6   0   0     0   1   0      1
i 9     103.000 0.500 95   3     2     5   0   0     0   1   0      1
i 9     103.500 0.500 95   7     4     5   0   0     0   1   0      1
i 9     104.000 0.500 95   1     1     6   0   0     0   1   0      1
i 9     104.500 0.500 95   3     2     5   0   0     0   1   0      1
i 9     105.000 0.500 95   7     4     5   0   0     0   1   0      1
i 9     105.500 0.500 95   1     1     6   0   0     0   1   0      1
i 9     106.000 0.500 95   3     2     5   0   0     0   1   0      1
i 9     106.500 0.500 95   7     4     5   0   0     0   1   0      1
i 9     107.000 0.500 95   1     1     6   0   0     0   1   0      1
i 9     107.500 0.500 95   3     2     5   0   0     0   1   0      1
i 9     108.000 0.500 95   7     4     5   0   0     0   1   0      1
i 9     108.500 0.500 95   9     8     6   0   0     0   1   0      1
i 9     109.000 0.500 95   3     2     5   0   0     0   1   0      1
i 9     109.500 0.500 95   1     1     6   0   0     0   1   0      1
i 9     110.000 0.500 95   3     2     5   0   0     0   1   0      1
i 9     110.500 0.500 95   7     4     5   0   0     0   1   0      1
i 9     111.000 0.500 95   9     8     6   0   0     0   1   0      1
i 9     111.500 0.500 95   3     2     5   0   0     0   1   0      1
i 9     112.000 0.500 95   1     1     6   0   0     0   1   0      1
i 9     112.500 0.500 95   3     2     5   0   0     0   1   0      1
i 9     113.000 0.500 95   7     6     6   0   0     0   1   0      1
i 9     113.500 0.500 95   14    9     5   0   0     0   1   0      1
i 9     114.000 0.500 95   7     4     5   0   0     0   1   0      1
i 9     114.500 0.500 95   7     6     6   0   0     0   1   0      1
i 9     115.000 0.500 95   14    9     5   0   0     0   1   0      1
i 9     115.500 0.500 95   7     4     5   0   0     0   1   0      1
i 9     116.000 0.500 95   7     6     6   0   0     0   1   0      1
i 9     116.500 0.500 95   14    9     5   0   0     0   1   0      1
i 9     117.000 0.500 95   7     4     5   0   0     0   1   0      1
i 9     117.500 0.500 95   7     6     6   0   0     0   1   0      1
i 9     118.000 0.500 95   14    9     5   0   0     0   1   0      1
i 9     118.500 0.500 95   1     1     6   0   0     0   1   0      1
i 9     119.000 0.500 95   3     2     5   0   0     0   1   0      1
i 9     119.500 0.500 95   7     4     5   0   0     0   1   0      1
i 9     120.000 0.500 95   9     8     6   0   0     0   1   0      1
i 9     120.500 0.500 95   3     2     5   0   0     0   1   0      1
i 9     121.000 0.500 95   1     1     6   0   0     0   1   0      1
i 9     121.500 0.500 95   3     2     5   0   0     0   1   0      1
i 9     122.000 0.500 95   7     4     5   0   0     0   1   0      1
i 9     122.500 0.500 95   9     8     6   0   0     0   1   0      1
i 9     123.000 0.500 95   3     2     5   0   0     0   1   0      1
i 9     123.500 0.500 95   1     1     6   0   0     0   1   0      1
i 9     124.000 0.500 95   3     2     5   0   0     0   1   0      1
i 9     124.500 0.500 95   1     1     6   0   0     0   1   0      1
i 9     125.000 0.500 95   3     2     5   0   0     0   1   0      1
i 9     125.500 0.500 95   7     4     5   0   0     0   1   0      1
i 9     126.000 0.500 95   9     8     6   0   0     0   1   0      1
i 9     126.500 0.500 95   3     2     5   0   0     0   1   0      1
i 9     127.000 0.500 95   1     1     6   0   0     0   1   0      1
i 9     127.500 0.500 95   3     2     5   0   0     0   1   0      1
i 9     128.000 0.500 95   7     4     5   0   0     0   1   0      1
i 9     128.500 0.500 95   9     8     6   0   0     0   1   0      1
i 9     129.000 0.500 95   3     2     5   0   0     0   1   0      1
i 9     129.500 0.500 95   1     1     6   0   0     0   1   0      1
i 9     130.000 0.500 95   3     2     5   0   0     0   1   0      1
i 9     130.500 0.500 95   7     4     5   0   0     0   1   0      1
i 9     131.000 0.500 95   9     8     6   0   0     0   1   0      1
i 9     131.500 0.500 95   3     2     5   0   0     0   1   0      1
i 9     132.000 0.500 95   1     1     6   0   0     0   1   0      1
i 9     132.500 0.500 95   3     2     5   0   0     0   1   0      1
i 9     133.000 0.500 95   7     4     5   0   0     0   1   0      1
i 9     133.500 0.500 95   9     8     6   0   0     0   1   0      1
i 9     134.000 0.500 95   3     2     5   0   0     0   1   0      1
i 9     134.500 0.500 95   1     1     6   0   0     0   1   0      1
i 9     135.000 0.500 95   3     2     5   0   0     0   1   0      1
i 9     135.500 0.500 95   7     6     6   0   0     0   1   0      1
i 9     136.000 0.500 95   14    9     5   0   0     0   1   0      1
i 9     136.500 0.500 95   7     4     5   0   0     0   1   0      1
i 9     137.000 0.500 95   7     6     6   0   0     0   1   0      1
i 9     137.500 0.500 95   14    9     5   0   0     0   1   0      1
i 9     138.000 0.500 95   7     4     5   0   0     0   1   0      1
i 9     138.500 0.500 95   7     6     6   0   0     0   1   0      1
i 9     139.000 0.500 95   14    9     5   0   0     0   1   0      1
i 9     139.500 0.500 95   7     6     6   0   0     0   1   0      1
i 9     140.000 0.500 95   14    9     5   0   0     0   1   0      1
i 9     140.500 0.500 95   7     4     5   0   0     0   1   0      1
i 9     141.000 0.500 95   7     6     6   0   0     0   1   0      1
i 9     141.500 0.500 95   14    9     5   0   0     0   1   0      1
i 9     142.000 0.500 95   7     4     5   0   0     0   1   0      1
i 9     142.500 0.500 95   7     6     6   0   0     0   1   0      1
i 9     143.000 0.500 95   14    9     5   0   0     0   1   0      1
i 9     143.500 0.500 95   7     4     5   0   0     0   1   0      1
i 9     144.000 0.500 95   7     6     6   0   0     0   1   0      1
i 9     144.500 0.500 95   14    9     5   0   0     0   1   0      1
i 9     145.000 0.500 95   7     4     5   0   0     0   1   0      1
i 9     145.500 0.500 95   7     6     6   0   0     0   1   0      1
i 9     146.000 0.500 95   14    9     5   0   0     0   1   0      1
i 9     146.500 0.500 95   7     6     6   0   0     0   1   0      1
i 9     147.000 0.500 95   14    9     5   0   0     0   1   0      1
i 9     147.500 0.500 95   7     4     5   0   0     0   1   0      1
i 9     148.000 0.500 95   7     6     6   0   0     0   1   0      1
i 9     148.500 0.500 95   14    9     5   0   0     0   1   0      1
i 9     149.000 0.500 95   7     4     5   0   0     0   1   0      1
i 9     149.500 0.500 95   7     6     6   0   0     0   1   0      1
i 9     150.000 0.500 95   14    9     5   0   0     0   1   0      1
i 9     150.500 0.500 95   7     4     5   0   0     0   1   0      1
i 9     151.000 0.500 95   7     6     6   0   0     0   1   0      1
i 9     151.500 0.500 95   14    9     5   0   0     0   1   0      1
i 9     152.000 0.500 95   7     4     5   0   0     0   1   0      1
i 9     152.500 0.500 95   7     6     6   0   0     0   1   0      1
i 9     153.000 0.500 95   14    9     5   0   0     0   1   0      1
i 9     153.500 0.500 95   7     4     5   0   0     0   1   0      1
i 9     154.000 0.500 95   7     6     6   0   0     0   1   0      1
i 9     154.500 0.500 95   14    9     5   0   0     0   1   0      1
i 9     155.000 0.500 95   7     4     5   0   0     0   1   0      1

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan endpan bright
i 9     69.000  0.500 80   7     6     5   0   0     0   0   0      1
i 9     69.500  0.500 80   21    16    5   0   0     0   0   0      1
i 9     70.000  0.500 80   1     1     5   0   0     0   0   0      1
i 9     70.500  0.500 80   7     6     5   0   0     0   0   0      1
i 9     71.000  0.500 80   21    16    5   0   0     0   0   0      1
i 9     71.500  0.500 80   1     1     5   0   0     0   0   0      1
i 9     72.000  0.500 80   7     6     5   0   0     0   0   0      1
i 9     72.500  0.500 80   21    16    5   0   0     0   0   0      1
i 9     73.000  0.500 80   1     1     5   0   0     0   0   0      1
i 9     73.500  0.500 80   7     6     5   0   0     0   0   0      1
i 9     74.000  0.500 80   21    16    5   0   0     0   0   0      1
i 9     74.500  0.500 80   1     1     5   0   0     0   0   0      1
i 9     75.000  0.500 80   7     6     5   0   0     0   0   0      1
i 9     75.500  0.500 80   21    16    5   0   0     0   0   0      1
i 9     76.000  0.500 80   1     1     5   0   0     0   0   0      1
i 9     76.500  0.500 80   7     6     5   0   0     0   0   0      1
i 9     77.000  0.500 80   21    16    5   0   0     0   0   0      1
i 9     77.500  0.500 80   1     1     5   0   0     0   0   0      1
i 9     78.000  0.500 80   7     6     5   0   0     0   0   0      1
i 9     78.500  0.500 80   21    16    5   0   0     0   0   0      1
i 9     79.000  0.500 80   1     1     5   0   0     0   0   0      1
i 9     79.500  0.500 80   7     6     5   0   0     0   0   0      1
i 9     80.000  0.500 80   21    16    5   0   0     0   0   0      1
i 9     80.500  0.500 80   7     6     5   0   0     0   0   0      1
i 9     81.000  0.500 80   21    16    5   0   0     0   0   0      1
i 9     81.500  0.500 80   1     1     5   0   0     0   0   0      1
i 9     82.000  0.500 80   7     6     5   0   0     0   0   0      1
i 9     82.500  0.500 80   21    16    5   0   0     0   0   0      1
i 9     83.000  0.500 80   7     6     5   0   0     0   0   0      1
i 9     83.500  0.500 80   21    16    5   0   0     0   0   0      1
i 9     84.000  0.500 80   7     6     5   0   0     0   0   0      1
i 9     84.500  0.500 80   21    16    5   0   0     0   0   0      1
i 9     85.000  0.500 80   1     1     5   0   0     0   0   0      1
i 9     85.500  0.500 80   7     6     5   0   0     0   0   0      1
i 9     86.000  0.500 80   21    16    5   0   0     0   0   0      1
i 9     86.500  0.500 80   1     1     5   0   0     0   0   0      1
i 9     87.000  0.500 80   7     6     5   0   0     0   0   0      1
i 9     87.500  0.500 80   21    16    5   0   0     0   0   0      1
i 9     88.000  0.500 80   1     1     5   0   0     0   0   0      1
i 9     88.500  0.500 80   7     6     5   0   0     0   0   0      1
i 9     89.000  0.500 80   21    16    5   0   0     0   0   0      1
i 9     89.500  0.500 80   1     1     5   0   0     0   0   0      1
i 9     90.000  0.500 80   7     6     5   0   0     0   0   0      1
i 9     90.500  0.500 80   21    16    5   0   0     0   0   0      1
i 9     91.000  0.500 80   7     6     5   0   0     0   0   0      1
i 9     91.500  0.500 80   21    16    5   0   0     0   0   0      1
i 9     92.000  0.500 80   1     1     5   0   0     0   0   0      1
i 9     92.500  0.500 80   7     6     5   0   0     0   0   0      1
i 9     93.000  0.500 80   21    16    5   0   0     0   0   0      1
i 9     93.500  0.500 80   7     6     5   0   0     0   0   0      1
i 9     94.000  0.500 80   21    16    5   0   0     0   0   0      1
i 9     94.500  0.500 80   7     6     5   0   0     0   0   0      1
i 9     95.000  0.500 80   21    16    5   0   0     0   0   0      1
i 9     95.500  0.500 80   1     1     5   0   0     0   0   0      1
i 9     96.000  0.500 80   7     6     5   0   0     0   0   0      1
i 9     96.500  0.500 80   21    16    5   0   0     0   0   0      1
i 9     97.000  0.500 80   7     6     5   0   0     0   0   0      1
i 9     97.500  0.500 80   21    16    5   0   0     0   0   0      1
i 9     98.000  0.500 80   7     6     5   0   0     0   0   0      1
i 9     98.500  0.500 80   21    16    5   0   0     0   0   0      1
i 9     99.000  0.500 80   14    9     4   0   0     0   0   0      1
i 9     99.500  0.500 80   7     4     4   0   0     0   0   0      1
i 9     100.000 0.500 80   7     6     5   0   0     0   0   0      1
i 9     100.500 0.500 80   14    9     4   0   0     0   0   0      1
i 9     101.000 0.500 80   7     4     4   0   0     0   0   0      1
i 9     101.500 0.500 80   14    9     4   0   0     0   0   0      1
i 9     102.000 0.500 80   7     4     4   0   0     0   0   0      1
i 9     102.500 0.500 80   7     6     5   0   0     0   0   0      1
i 9     103.000 0.500 80   21    16    5   0   0     0   0   0      1
i 9     103.500 0.500 80   1     1     5   0   0     0   0   0      1
i 9     104.000 0.500 80   7     6     5   0   0     0   0   0      1
i 9     104.500 0.500 80   21    16    5   0   0     0   0   0      1
i 9     105.000 0.500 80   1     1     5   0   0     0   0   0      1
i 9     105.500 0.500 80   7     6     5   0   0     0   0   0      1
i 9     106.000 0.500 80   21    16    5   0   0     0   0   0      1
i 9     106.500 0.500 80   1     1     5   0   0     0   0   0      1
i 9     107.000 0.500 80   7     6     5   0   0     0   0   0      1
i 9     107.500 0.500 80   21    16    5   0   0     0   0   0      1
i 9     108.000 0.500 80   1     1     5   0   0     0   0   0      1
i 9     108.500 0.500 80   7     6     5   0   0     0   0   0      1
i 9     109.000 0.500 80   21    16    5   0   0     0   0   0      1
i 9     109.500 0.500 80   7     6     5   0   0     0   0   0      1
i 9     110.000 0.500 80   21    16    5   0   0     0   0   0      1
i 9     110.500 0.500 80   1     1     5   0   0     0   0   0      1
i 9     111.000 0.500 80   7     6     5   0   0     0   0   0      1
i 9     111.500 0.500 80   21    16    5   0   0     0   0   0      1
i 9     112.000 0.500 80   7     6     5   0   0     0   0   0      1
i 9     112.500 0.500 80   21    16    5   0   0     0   0   0      1
i 9     113.000 0.500 80   14    9     4   0   0     0   0   0      1
i 9     113.500 0.500 80   7     4     4   0   0     0   0   0      1
i 9     114.000 0.500 80   7     6     5   0   0     0   0   0      1
i 9     114.500 0.500 80   14    9     4   0   0     0   0   0      1
i 9     115.000 0.500 80   7     4     4   0   0     0   0   0      1
i 9     115.500 0.500 80   7     6     5   0   0     0   0   0      1
i 9     116.000 0.500 80   14    9     4   0   0     0   0   0      1
i 9     116.500 0.500 80   7     4     4   0   0     0   0   0      1
i 9     117.000 0.500 80   7     6     5   0   0     0   0   0      1
i 9     117.500 0.500 80   14    9     4   0   0     0   0   0      1
i 9     118.000 0.500 80   7     4     4   0   0     0   0   0      1
i 9     118.500 0.500 80   7     6     5   0   0     0   0   0      1
i 9     119.000 0.500 80   21    16    5   0   0     0   0   0      1
i 9     119.500 0.500 80   1     1     5   0   0     0   0   0      1
i 9     120.000 0.500 80   7     6     5   0   0     0   0   0      1
i 9     120.500 0.500 80   21    16    5   0   0     0   0   0      1
i 9     121.000 0.500 80   7     6     5   0   0     0   0   0      1
i 9     121.500 0.500 80   21    16    5   0   0     0   0   0      1
i 9     122.000 0.500 80   1     1     5   0   0     0   0   0      1
i 9     122.500 0.500 80   7     6     5   0   0     0   0   0      1
i 9     123.000 0.500 80   21    16    5   0   0     0   0   0      1
i 9     123.500 0.500 80   7     6     5   0   0     0   0   0      1
i 9     124.000 0.500 80   21    16    5   0   0     0   0   0      1
i 9     124.500 0.500 80   7     6     5   0   0     0   0   0      1
i 9     125.000 0.500 80   21    16    5   0   0     0   0   0      1
i 9     125.500 0.500 80   1     1     5   0   0     0   0   0      1
i 9     126.000 0.500 80   7     6     5   0   0     0   0   0      1
i 9     126.500 0.500 80   21    16    5   0   0     0   0   0      1
i 9     127.000 0.500 80   7     6     5   0   0     0   0   0      1
i 9     127.500 0.500 80   21    16    5   0   0     0   0   0      1
i 9     128.000 0.500 80   1     1     5   0   0     0   0   0      1
i 9     128.500 0.500 80   7     6     5   0   0     0   0   0      1
i 9     129.000 0.500 80   21    16    5   0   0     0   0   0      1
i 9     129.500 0.500 80   7     6     5   0   0     0   0   0      1
i 9     130.000 0.500 80   21    16    5   0   0     0   0   0      1
i 9     130.500 0.500 80   1     1     5   0   0     0   0   0      1
i 9     131.000 0.500 80   7     6     5   0   0     0   0   0      1
i 9     131.500 0.500 80   21    16    5   0   0     0   0   0      1
i 9     132.000 0.500 80   7     6     5   0   0     0   0   0      1
i 9     132.500 0.500 80   21    16    5   0   0     0   0   0      1
i 9     133.000 0.500 80   1     1     5   0   0     0   0   0      1
i 9     133.500 0.500 80   7     6     5   0   0     0   0   0      1
i 9     134.000 0.500 80   21    16    5   0   0     0   0   0      1
i 9     134.500 0.500 80   7     6     5   0   0     0   0   0      1
i 9     135.000 0.500 80   21    16    5   0   0     0   0   0      1
i 9     135.500 0.500 80   14    9     4   0   0     0   0   0      1
i 9     136.000 0.500 80   7     4     4   0   0     0   0   0      1
i 9     136.500 0.500 80   7     6     5   0   0     0   0   0      1
i 9     137.000 0.500 80   14    9     4   0   0     0   0   0      1
i 9     137.500 0.500 80   7     4     4   0   0     0   0   0      1
i 9     138.000 0.500 80   7     6     5   0   0     0   0   0      1
i 9     138.500 0.500 80   14    9     4   0   0     0   0   0      1
i 9     139.000 0.500 80   7     4     4   0   0     0   0   0      1
i 9     139.500 0.500 80   14    9     4   0   0     0   0   0      1
i 9     140.000 0.500 80   7     4     4   0   0     0   0   0      1
i 9     140.500 0.500 80   7     6     5   0   0     0   0   0      1
i 9     141.000 0.500 80   14    9     4   0   0     0   0   0      1
i 9     141.500 0.500 80   7     4     4   0   0     0   0   0      1
i 9     142.000 0.500 80   7     6     5   0   0     0   0   0      1
i 9     142.500 0.500 80   14    9     4   0   0     0   0   0      1
i 9     143.000 0.500 80   7     4     4   0   0     0   0   0      1
i 9     143.500 0.500 80   7     6     5   0   0     0   0   0      1
i 9     144.000 0.500 80   14    9     4   0   0     0   0   0      1
i 9     144.500 0.500 80   7     4     4   0   0     0   0   0      1
i 9     145.000 0.500 80   7     6     5   0   0     0   0   0      1
i 9     145.500 0.500 80   14    9     4   0   0     0   0   0      1
i 9     146.000 0.500 80   7     4     4   0   0     0   0   0      1
i 9     146.500 0.500 80   14    9     4   0   0     0   0   0      1
i 9     147.000 0.500 80   7     4     4   0   0     0   0   0      1
i 9     147.500 0.500 80   7     6     5   0   0     0   0   0      1
i 9     148.000 0.500 80   14    9     4   0   0     0   0   0      1
i 9     148.500 0.500 80   7     4     4   0   0     0   0   0      1
i 9     149.000 0.500 80   7     6     5   0   0     0   0   0      1
i 9     149.500 0.500 80   14    9     4   0   0     0   0   0      1
i 9     150.000 0.500 80   7     4     4   0   0     0   0   0      1
i 9     150.500 0.500 80   7     6     5   0   0     0   0   0      1
i 9     151.000 0.500 80   14    9     4   0   0     0   0   0      1
i 9     151.500 0.500 80   7     4     4   0   0     0   0   0      1
i 9     152.000 0.500 80   7     6     5   0   0     0   0   0      1
i 9     152.500 0.500 80   14    9     4   0   0     0   0   0      1
i 9     153.000 0.500 80   7     4     4   0   0     0   0   0      1
i 9     153.500 0.500 80   7     6     5   0   0     0   0   0      1
i 9     154.000 0.500 80   14    9     4   0   0     0   0   0      1
i 9     154.500 0.500 80   7     4     4   0   0     0   0   0      1
i 9     155.000 0.500 80   7     6     5   0   0     0   0   0      1

// 1   2         3    4    5    6    7    8    9    10   11   12   13
//instr start   dur   loud pitch ratio oct end pitch oct pan endpan bright
i 9     78.000  0.500 120  1     1     4   0   0     0   0   0      5
i 9     79.500  0.500 120  9     8     4   0   0     0   0   0      5
i 9     80.500  0.500 120  1     1     4   0   0     0   0   0      5
i 9     82.000  0.500 120  9     8     4   0   0     0   0   0      5
i 9     83.000  1.000 120  1     1     4   0   0     0   0   0      5
i 9     84.000  4.500 120  1     1     4   0   0     0   0   0      5
i 9     88.500  0.500 120  1     1     4   0   0     0   0   0      5
i 9     90.000  0.500 120  9     8     4   0   0     0   0   0      5
i 9     91.000  0.500 120  1     1     4   0   0     0   0   0      5
i 9     92.500  0.500 120  9     8     4   0   0     0   0   0      5
i 9     93.500  0.500 120  1     1     4   0   0     0   0   0      5
i 9     94.500  0.500 120  1     1     4   0   0     0   0   0      5
i 9     96.000  0.500 120  9     8     4   0   0     0   0   0      5
i 9     97.000  0.500 120  1     1     4   0   0     0   0   0      5
i 9     98.000  0.500 120  7     4     3   0   0     0   0   0      5
i 9     99.000  1.500 120  14    9     4   0   0     0   0   0      5
i 9     100.500 1.000 120  3     2     4   0   0     0   0   0      5
i 9     101.500 1.000 120  49    36    4   0   0     0   0   0      5
i 9     102.500 5.000 200  1     1     3   0   0     0   0   0      5
i 9     107.000 0.500 120  1     1     4   0   0     0   0   0      5
i 9     108.500 0.500 120  9     8     4   0   0     0   0   0      5
i 9     109.500 0.500 120  1     1     4   0   0     0   0   0      5
i 9     111.000 0.500 120  9     8     4   0   0     0   0   0      5
i 9     112.000 0.500 120  1     1     4   0   0     0   0   0      5
i 9     113.000 1.500 120  14    9     4   0   0     0   0   0      5
i 9     114.500 1.500 120  3     2     4   0   0     0   0   0      5
i 9     116.000 1.500 120  49    36    4   0   0     0   0   0      5
i 9     117.500 1.000 120  21    16    4   0   0     0   0   0      5
i 9     118.500 0.500 120  1     1     4   0   0     0   0   0      5
i 9     120.000 0.500 120  9     8     4   0   0     0   0   0      5
i 9     121.000 0.500 120  1     1     4   0   0     0   0   0      5
i 9     122.500 0.500 120  9     8     4   0   0     0   0   0      5
i 9     123.500 0.500 120  1     1     4   0   0     0   0   0      5
i 9     124.500 0.500 120  1     1     4   0   0     0   0   0      5
i 9     126.000 0.500 120  9     8     4   0   0     0   0   0      5
i 9     127.000 0.500 120  1     1     4   0   0     0   0   0      5
i 9     128.500 0.500 120  9     8     4   0   0     0   0   0      5
i 9     129.500 0.500 120  1     1     4   0   0     0   0   0      5
i 9     131.000 0.500 120  9     8     4   0   0     0   0   0      5
i 9     132.000 0.500 120  1     1     4   0   0     0   0   0      5
i 9     133.500 0.500 120  9     8     4   0   0     0   0   0      5
i 9     134.500 0.500 120  1     1     4   0   0     0   0   0      5
i 9     135.500 1.500 120  14    9     4   0   0     0   0   0      5
i 9     137.000 1.500 120  3     2     4   0   0     0   0   0      5
i 9     138.500 1.000 120  49    36    4   0   0     0   0   0      5
i 9     139.500 1.500 120  14    9     4   0   0     0   0   0      5
i 9     141.000 1.500 120  3     2     4   0   0     0   0   0      5
i 9     142.500 1.500 120  49    36    4   0   0     0   0   0      5
i 9     144.000 1.500 120  21    16    4   0   0     0   0   0      5
i 9     145.500 1.000 120  9     7     4   0   0     0   0   0      5
i 9     146.500 1.500 120  14    9     4   0   0     0   0   0      5
i 9     148.000 1.500 120  3     2     4   0   0     0   0   0      5
i 9     149.500 1.500 120  49    36    4   0   0     0   0   0      5
i 9     151.000 1.500 120  21    16    4   0   0     0   0   0      5
i 9     152.500 1.500 120  9     7     4   0   0     0   0   0      5
i 9     154.000 1.500 120  7     6     4   0   0     0   0   0      5

// 1   2         3    4    5    6    7    8    9    10   11
//instr start   dur   loud pitch ratio oct end pitch oct pan
i 11    69.000  0.500 150  9     8     5   0   0     0   -0.4
i 11    69.500  0.500 100  7     4     4   0   0     0   0.2
i 11    70.000  0.500 100  7     4     4   0   0     0   0.2
i 11    70.500  0.500 150  9     8     5   0   0     0   -0.4
i 11    71.000  0.500 100  7     4     4   0   0     0   0.2
i 11    71.500  0.500 100  7     4     4   0   0     0   0.2
i 11    72.000  0.500 150  9     8     5   0   0     0   -0.4
i 11    72.500  0.500 100  7     4     4   0   0     0   0.2
i 11    73.000  0.500 100  7     4     4   0   0     0   0.2
i 11    73.500  0.500 150  9     8     5   0   0     0   -0.4
i 11    74.000  0.500 100  7     4     4   0   0     0   0.2
i 11    74.500  0.500 100  7     4     4   0   0     0   0.2
i 11    75.000  0.500 150  9     8     5   0   0     0   -0.4
i 11    75.500  0.500 100  7     4     4   0   0     0   0.2
i 11    76.000  0.500 100  7     4     4   0   0     0   0.2
i 11    76.500  0.500 150  9     8     5   0   0     0   -0.4
i 11    77.000  0.500 100  7     4     4   0   0     0   0.2
i 11    77.500  0.500 100  7     4     4   0   0     0   0.2
i 11    78.000  0.500 150  9     8     5   0   0     0   -0.4
i 11    78.500  0.500 100  7     4     4   0   0     0   0.2
i 11    79.000  0.500 100  7     4     4   0   0     0   0.2
i 11    79.500  0.500 150  9     8     5   0   0     0   -0.4
i 11    80.000  0.500 100  7     4     4   0   0     0   0.2
i 11    80.500  0.500 150  9     8     5   0   0     0   -0.4
i 11    81.000  0.500 100  7     4     4   0   0     0   0.2
i 11    81.500  0.500 100  7     4     4   0   0     0   0.2
i 11    82.000  0.500 150  9     8     5   0   0     0   -0.4
i 11    82.500  0.500 100  7     4     4   0   0     0   0.2
i 11    83.000  0.500 150  9     8     5   0   0     0   -0.4
i 11    83.500  0.500 100  7     4     4   0   0     0   0.2
i 11    84.000  0.500 150  9     8     5   0   0     0   -0.4
i 11    84.500  0.500 100  7     4     4   0   0     0   0.2
i 11    85.000  0.500 100  7     4     4   0   0     0   0.2
i 11    85.500  0.500 150  9     8     5   0   0     0   -0.4
i 11    86.000  0.500 100  7     4     4   0   0     0   0.2
i 11    86.500  0.500 100  7     4     4   0   0     0   0.2
i 11    87.000  0.500 150  9     8     5   0   0     0   -0.4
i 11    87.500  0.500 100  7     4     4   0   0     0   0.2
i 11    88.000  0.500 100  7     4     4   0   0     0   0.2
i 11    88.500  0.500 150  9     8     5   0   0     0   -0.4
i 11    89.000  0.500 100  7     4     4   0   0     0   0.2
i 11    89.500  0.500 100  7     4     4   0   0     0   0.2
i 11    90.000  0.500 150  9     8     5   0   0     0   -0.4
i 11    90.500  0.500 100  7     4     4   0   0     0   0.2
i 11    91.000  0.500 150  9     8     5   0   0     0   -0.4
i 11    91.500  0.500 100  7     4     4   0   0     0   0.2
i 11    92.000  0.500 100  7     4     4   0   0     0   0.2
i 11    92.500  0.500 150  9     8     5   0   0     0   -0.4
i 11    93.000  0.500 100  7     4     4   0   0     0   0.2
i 11    93.500  0.500 150  9     8     5   0   0     0   -0.4
i 11    94.000  0.500 100  7     4     4   0   0     0   0.2
i 11    94.500  0.500 150  9     8     5   0   0     0   -0.4
i 11    95.000  0.500 100  7     4     4   0   0     0   0.2
i 11    95.500  0.500 100  7     4     4   0   0     0   0.2
i 11    96.000  0.500 150  9     8     5   0   0     0   -0.4
i 11    96.500  0.500 100  7     4     4   0   0     0   0.2
i 11    97.000  0.500 150  9     8     5   0   0     0   -0.4
i 11    97.500  0.500 100  7     4     4   0   0     0   0.2
i 11    98.000  0.500 150  9     8     5   0   0     0   -0.4
i 11    98.500  0.500 100  7     4     4   0   0     0   0.2
i 11    99.000  0.500 150  9     8     5   0   0     0   -0.4
i 11    99.500  0.500 100  7     4     4   0   0     0   0.2
i 11    100.000 0.500 100  7     4     4   0   0     0   0.2
i 11    100.500 0.500 150  9     8     5   0   0     0   -0.4
i 11    101.000 0.500 100  7     4     4   0   0     0   0.2
i 11    101.500 0.500 150  9     8     5   0   0     0   -0.4
i 11    102.000 0.500 100  7     4     4   0   0     0   0.2
i 11    102.500 0.500 150  9     8     5   0   0     0   -0.4
i 11    103.000 0.500 100  7     4     4   0   0     0   0.2
i 11    103.500 0.500 100  7     4     4   0   0     0   0.2
i 11    104.000 0.500 150  9     8     5   0   0     0   -0.4
i 11    104.500 0.500 100  7     4     4   0   0     0   0.2
i 11    105.000 0.500 100  7     4     4   0   0     0   0.2
i 11    105.500 0.500 150  9     8     5   0   0     0   -0.4
i 11    106.000 0.500 100  7     4     4   0   0     0   0.2
i 11    106.500 0.500 100  7     4     4   0   0     0   0.2
i 11    107.000 0.500 150  9     8     5   0   0     0   -0.4
i 11    107.500 0.500 100  7     4     4   0   0     0   0.2
i 11    108.000 0.500 100  7     4     4   0   0     0   0.2
i 11    108.500 0.500 150  9     8     5   0   0     0   -0.4
i 11    109.000 0.500 100  7     4     4   0   0     0   0.2
i 11    109.500 0.500 150  9     8     5   0   0     0   -0.4
i 11    110.000 0.500 100  7     4     4   0   0     0   0.2
i 11    110.500 0.500 100  7     4     4   0   0     0   0.2
i 11    111.000 0.500 150  9     8     5   0   0     0   -0.4
i 11    111.500 0.500 100  7     4     4   0   0     0   0.2
i 11    112.000 0.500 150  9     8     5   0   0     0   -0.4
i 11    112.500 0.500 100  7     4     4   0   0     0   0.2
i 11    113.000 0.500 150  9     8     5   0   0     0   -0.4
i 11    113.500 0.500 100  7     4     4   0   0     0   0.2
i 11    114.000 0.500 100  7     4     4   0   0     0   0.2
i 11    114.500 0.500 150  9     8     5   0   0     0   -0.4
i 11    115.000 0.500 100  7     4     4   0   0     0   0.2
i 11    115.500 0.500 100  7     4     4   0   0     0   0.2
i 11    116.000 0.500 150  9     8     5   0   0     0   -0.4
i 11    116.500 0.500 100  7     4     4   0   0     0   0.2
i 11    117.000 0.500 100  7     4     4   0   0     0   0.2
i 11    117.500 0.500 150  9     8     5   0   0     0   -0.4
i 11    118.000 0.500 100  7     4     4   0   0     0   0.2
i 11    118.500 0.500 150  9     8     5   0   0     0   -0.4
i 11    119.000 0.500 100  7     4     4   0   0     0   0.2
i 11    119.500 0.500 100  7     4     4   0   0     0   0.2
i 11    120.000 0.500 150  9     8     5   0   0     0   -0.4
i 11    120.500 0.500 100  7     4     4   0   0     0   0.2
i 11    121.000 0.500 150  9     8     5   0   0     0   -0.4
i 11    121.500 0.500 100  7     4     4   0   0     0   0.2
i 11    122.000 0.500 100  7     4     4   0   0     0   0.2
i 11    122.500 0.500 150  9     8     5   0   0     0   -0.4
i 11    123.000 0.500 100  7     4     4   0   0     0   0.2
i 11    123.500 0.500 150  9     8     5   0   0     0   -0.4
i 11    124.000 0.500 100  7     4     4   0   0     0   0.2
i 11    124.500 0.500 150  9     8     5   0   0     0   -0.4
i 11    125.000 0.500 100  7     4     4   0   0     0   0.2
i 11    125.500 0.500 100  7     4     4   0   0     0   0.2
i 11    126.000 0.500 150  9     8     5   0   0     0   -0.4
i 11    126.500 0.500 100  7     4     4   0   0     0   0.2
i 11    127.000 0.500 150  9     8     5   0   0     0   -0.4
i 11    127.500 0.500 100  7     4     4   0   0     0   0.2
i 11    128.000 0.500 100  7     4     4   0   0     0   0.2
i 11    128.500 0.500 150  9     8     5   0   0     0   -0.4
i 11    129.000 0.500 100  7     4     4   0   0     0   0.2
i 11    129.500 0.500 150  9     8     5   0   0     0   -0.4
i 11    130.000 0.500 100  7     4     4   0   0     0   0.2
i 11    130.500 0.500 100  7     4     4   0   0     0   0.2
i 11    131.000 0.500 150  9     8     5   0   0     0   -0.4
i 11    131.500 0.500 100  7     4     4   0   0     0   0.2
i 11    132.000 0.500 150  9     8     5   0   0     0   -0.4
i 11    132.500 0.500 100  7     4     4   0   0     0   0.2
i 11    133.000 0.500 100  7     4     4   0   0     0   0.2
i 11    133.500 0.500 150  9     8     5   0   0     0   -0.4
i 11    134.000 0.500 100  7     4     4   0   0     0   0.2
i 11    134.500 0.500 150  9     8     5   0   0     0   -0.4
i 11    135.000 0.500 100  7     4     4   0   0     0   0.2
i 11    135.500 0.500 150  9     8     5   0   0     0   -0.4
i 11    136.000 0.500 100  7     4     4   0   0     0   0.2
i 11    136.500 0.500 100  7     4     4   0   0     0   0.2
i 11    137.000 0.500 150  9     8     5   0   0     0   -0.4
i 11    137.500 0.500 100  7     4     4   0   0     0   0.2
i 11    138.000 0.500 100  7     4     4   0   0     0   0.2
i 11    138.500 0.500 150  9     8     5   0   0     0   -0.4
i 11    139.000 0.500 100  7     4     4   0   0     0   0.2
i 11    139.500 0.500 150  9     8     5   0   0     0   -0.4
i 11    140.000 0.500 100  7     4     4   0   0     0   0.2
i 11    140.500 0.500 100  7     4     4   0   0     0   0.2
i 11    141.000 0.500 150  9     8     5   0   0     0   -0.4
i 11    141.500 0.500 100  7     4     4   0   0     0   0.2
i 11    142.000 0.500 100  7     4     4   0   0     0   0.2
i 11    142.500 0.500 150  9     8     5   0   0     0   -0.4
i 11    143.000 0.500 100  7     4     4   0   0     0   0.2
i 11    143.500 0.500 100  7     4     4   0   0     0   0.2
i 11    144.000 0.500 150  9     8     5   0   0     0   -0.4
i 11    144.500 0.500 100  7     4     4   0   0     0   0.2
i 11    145.000 0.500 100  7     4     4   0   0     0   0.2
i 11    145.500 0.500 150  9     8     5   0   0     0   -0.4
i 11    146.000 0.500 100  7     4     4   0   0     0   0.2
i 11    146.500 0.500 150  9     8     5   0   0     0   -0.4
i 11    147.000 0.500 100  7     4     4   0   0     0   0.2
i 11    147.500 0.500 100  7     4     4   0   0     0   0.2
i 11    148.000 0.500 150  9     8     5   0   0     0   -0.4
i 11    148.500 0.500 100  7     4     4   0   0     0   0.2
i 11    149.000 0.500 100  7     4     4   0   0     0   0.2
i 11    149.500 0.500 150  9     8     5   0   0     0   -0.4
i 11    150.000 0.500 100  7     4     4   0   0     0   0.2
i 11    150.500 0.500 100  7     4     4   0   0     0   0.2
i 11    151.000 0.500 150  9     8     5   0   0     0   -0.4
i 11    151.500 0.500 100  7     4     4   0   0     0   0.2
i 11    152.000 0.500 100  7     4     4   0   0     0   0.2
i 11    152.500 0.500 150  9     8     5   0   0     0   -0.4
i 11    153.000 0.500 100  7     4     4   0   0     0   0.2
i 11    153.500 0.500 100  7     4     4   0   0     0   0.2
i 11    154.000 0.500 150  9     8     5   0   0     0   -0.4
i 11    154.500 0.500 100  7     4     4   0   0     0   0.2
i 11    155.000 0.500 100  7     4     4   0   0     0   0.2
</CsScore>
</CsoundSynthesizer>
