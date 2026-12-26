<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-drone-iv-modern.csd: Drone IV
// Michael Gogins. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gslider1@global:k init 0
gslider2@global:k init 0
gslider3@global:k init 0
gslider4@global:k init 0
gslider5@global:k init 0
gbutt1@global:k init 0
gbutt2@global:k init 0
gbutt3@global:k init 0
gbutt4@global:k init 0
gbutt5@global:k init 0
gtrackpadx@global:k init 0
gtrackpady@global:k init 0
gaccelerometerx@global:k init 0
gaccelerometery@global:k init 0
gaccelerometerz@global:k init 0

gslider1 init 1           // Slider 1, 0 to 1

gslider2 init 0.5         // Slider 2, 0 to 1

gslider3 init (1 - 0.5) / (8 - 0.5) // slider3, 0 to 1

gslider4 init 0           // Slider 4, 0 to 1

gslider5 init 0           // Slider 5, 0 to 1

gtrackpadx init 0.5
gtrackpady init (0.75 - 0.5) / (1 - 0.5)

gbutt1 init 0             // butt1
gbutt2 init 0             // butt2
gbutt3 init 0             // butt3
gbutt4 init 0             // butt4
gbutt5 init 0             // butt5

connect "Bower", "outleft", "ReverbLeft", "inleft"
connect "Bower", "outright", "ReverbRight", "inright"
connect "phaser", "outleft", "ReverbLeft", "inleft"
connect "phaser", "outright", "ReverbRight", "inright"
connect "Droner", "outleft", "ReverbLeft", "inleft"
connect "Droner", "outright", "ReverbRight", "inright"
connect "Sweeper", "outleft", "ReverbLeft", "inleft"
connect "Sweeper", "outright", "ReverbRight", "inright"
connect "Buzzer", "outleft", "ReverbLeft", "inleft"
connect "Buzzer", "outright", "ReverbRight", "inright"
connect "Blower", "outleft", "ReverbLeft", "inleft"
connect "Blower", "outright", "ReverbRight", "inright"
connect "Shiner", "outleft", "ReverbLeft", "inleft"
connect "Shiner", "outright", "ReverbRight", "inright"
// connect "ReverbLeft", "outleft", "ParametricEQ", "inleft"
// connect "ReverbRight", "outright", "ParametricEQ", "inright"
// connect "ParametricEQ", "outleft", "MasterOutput", "inleft"
// connect "ParametricEQ", "outright", "MasterOutput", "inright"
connect "ReverbLeft", "outleft", "MasterOutput", "inleft"
connect "ReverbRight", "outright", "MasterOutput", "inright"

alwayson "Controls"

alwayson "VariablesForControls"
alwayson "ReverbLeft"
alwayson "ReverbRight"
alwayson "ParametricEQ"
alwayson "MasterOutput"

opcode hertz2midinn(hertz:i):i

  // m = 12*log2(fm/440 Hz) + 69
  ilog2:i = log(2)
  midinn:i = 12 * (log(hertz / 440) / ilog2) + 69

  xout midinn
endop
instr 1999                // the end
  event_i "e", 0, 408
endin

instr 101
  nsno:i = p1
  istart:i = p2
  duration:i = p3
  hertz:i = p4
  velocity:i = p5
  ipan:i = p6
  key:i = hertz2midinn(hertz)
  event_i "i", "Droner", 0, duration, key, velocity, 0, ipan
endin

instr 102
  nsno:i = p1
  istart:i = p2
  duration:i = p3
  hertz:i = p4
  velocity:i = p5
  ipan:i = p6
  key:i = hertz2midinn(hertz)
  event_i "i", "Buzzer", 0, duration, key, velocity, 0, ipan
endin

instr 103
  nsno:i = p1
  istart:i = p2
  duration:i = p3
  hertz:i = p4
  velocity:i = p5
  ipan:i = p6
  key:i = hertz2midinn(hertz)
  event_i "i", "Droner", 0, duration, key, velocity, 0, ipan
endin

instr 104
  nsno:i = p1
  istart:i = p2
  duration:i = p3
  hertz:i = p4
  velocity:i = p5
  ipan:i = p6
  key:i = hertz2midinn(hertz)
  event_i "i", "Blower", 0, duration, key, velocity, 0, ipan
endin

goverlap@global:i = 20

gDistortFactor@global:k init 0.4
gFirstHarmonic@global:k init 0.4
instr Droner
  nsno:i = p1
  istart:i = p2
  duration:i = p3
  key:i = p4
  velocity:i = p5
  phase:i = p6
  ipan:i = p7
  k1:k init 0.5
  k2:k init 0.05
  k3:k init 0.1
  k4:k init 0.2
  k5:k init 0.1
  k6:k init 0.05
  k7:k init 0.1
  k8:k init 0
  k9:k init 0
  k10:k init 0
  k3 = gslider1
  k4 = gslider2
  k5 = gslider3
  k6 = gslider4
  k7 = gslider5
  waveform:k init 0
  amp:i = ampdb(velocity)
  attack:i = goverlap
  decay:i = goverlap
  sustain:i = p3 - goverlap
  p3 = attack + sustain + decay
  envelope:k = transeg:k(0.0, attack / 2.0, 1.5, amp / 2.0, attack / 2.0, -1.5, amp, sustain, 0.0, amp, decay / 2.0, 1.5, amp / 2.0, decay / 2.0, -1.5, 0)
  hertz:i = cpsmidinn(key)

  sine:i = ftgenonce(0, 0, 65536, 10, 1, 0, 0.02)
  if waveform == 0 then
  signal:a = poscil3:a(1, hertz, sine)
  endif
  if waveform == 1 then
  signal = vco2(1, hertz, 8) // integrated saw
  endif
  if waveform == 2 then
  signal = vco2(1, hertz, 12) // triangle
  endif
  signal = chebyshevpoly(signal, 0, k1, k2, k3, k4, k5, k6, k7, k8, k9, k10)
  signal = signal * envelope * 10
  left:a, right:a pan2 signal, ipan
  damping:a = linseg:a(0, 0.03, 1, p3 - 0.1, 1, 0.07, 0)
  left = damping * left
  right = damping * right
  outleta "outleft", left
  outleta "outright", right
endin

instr Bower
  nsno:i = p1
  istart:i = p2
  duration:i = p3
  key:i = p4
  velocity:i = p5
  phase:i = p6
  ipan:i = p7
  iamp:i = ampdb(velocity) * 200
  attack:i = goverlap
  decay:i = goverlap
  sustain:i = p3 - goverlap
  p3 = attack + sustain + decay
  envelope:k = transeg:k(0.0, attack / 2.0, 1.5, iamp / 2.0, attack / 2.0, -1.5, iamp, sustain, 0.0, iamp, decay / 2.0, 1.5, iamp / 2.0, decay / 2.0, -1.5, 0)
  hertz:i = cpsmidinn(key)

  kamp:k = envelope
  freq:k = hertz
  pres:k = 0.25
  // krat rspline 0.006,0.988,0.1,0.4
  rat:k = rspline:k(0.006, 0.988, 1, 4)
  vibf:k = 4.5
  vibamp:k = 0
  minfreq:i = 20
  sine:i = ftgenonce(0, 0, 65536, 10, 1)
  Sig:a = wgbow(kamp, freq, pres, rat, vibf, vibamp, sine, minfreq)
  // aSig butlp aSig,2000
  // aSig pareq aSig,80,6,0.707
  left:a, right:a pan2 Sig / 7, ipan
  damping:a = linseg:a(0, 0.03, 1, p3 - 0.1, 1, 0.07, 0)
  left = damping * left
  right = damping * right
  outleta "outleft", left
  outleta "outright", right
endin

gratio1@global:k init 1
gratio2@global:k init 1 / 3
gindex1@global:k init 1
gindex2@global:k init 0.0125
instr Phaser
  nsno:i = p1
  istart:i = p2
  duration:i = p3
  key:i = p4
  velocity:i = p5
  phase:i = p6
  ipan:i = p7
  amp:i = ampdb(velocity) * 8
  attack:i = goverlap
  decay:i = goverlap
  sustain:i = p3 - goverlap
  p3 = attack + sustain + decay
  envelope:k = transeg:k(0.0, attack / 2.0, 1.5, amp / 2.0, attack / 2.0, -1.5, amp, sustain, 0.0, amp, decay / 2.0, 1.5, amp / 2.0, decay / 2.0, -1.5, 0)
  ihertz:i = cpsmidinn(key)

  sine:i = ftgenonce(0, 0, 65536, 10, 1)
  khertz:k = ihertz
  function1:i = sine
  function2:i = sine
  a1:a, a2:a crosspm gratio1, gratio2, gindex1, gindex2, khertz, function1, function2
  left:a, right:a pan2 a1 + a2, ipan
  damping:a = linseg:a(0, 0.03, 1, p3 - 0.1, 1, 0.07, 0)
  left = damping * left * envelope
  right = damping * right * envelope
  outleta "outleft", left
  outleta "outright", right
endin

gbritel@global:k init 0
gbriteh@global:k init 2.9
gbritels@global:k init 0.2 / 3
gbritehs@global:k init 2.5 / 2
instr Sweeper
  nsno:i = p1
  istart:i = p2
  duration:i = p3
  key:i = p4
  velocity:i = p5
  phase:i = p6
  ipan:i = p7

  iamp:i = ampdb(velocity)
  gsine@global:i = ftgenonce(0, 0, 65536, 10, 1)
  goctfn@global:i = ftgenonce(0, 0, 65536, -19, 1, 0.5, 270, 0.5)
  attack:i = goverlap
  decay:i = goverlap
  sustain:i = p3 - goverlap
  p3 = attack + sustain + decay
  envelope:k = transeg:k(0.0, attack / 2.0, 1.5, iamp / 2.0, attack / 2.0, -1.5, iamp, sustain, 0.0, iamp, decay / 2.0, 1.5, iamp / 2.0, decay / 2.0, -1.5, 0)
  hertz:i = cpsmidinn(key)

  cps:i = hertz
  kamp:k = expseg:k(0.001, 0.02, 0.2, p3 - 0.01, 0.001)
  tonemoddep:k = jspline:k(0.01, 0.05, 0.2)
  tonemodrte:k = jspline:k(6, 0.1, 0.2)
  ktone:k = poscil3:k(tonemoddep, tonemodrte, gsine)
  brite:k = rspline:k(gbritel, gbriteh, gbritels, gbritehs)
  basfreq:i = cps
  octcnt:i = 3
  iphs:i = 0
  // a1 hsboscil kamp, ktone, kbrite, ibasfreq, gisine, gioctfn, ioctcnt, iphs
  a1:a = hsboscil(envelope, ktone, brite, basfreq, gsine, goctfn, octcnt, iphs)
  mod:a = poscil3:a(0.25, basfreq * (1 / 3), gsine)
  arm:a = a1 * mod
  mix:k = expseg:k(0.001, 0.01, rnd(1), rnd(3) + 0.3, 0.001)
  mix = 0.25
  a1 = ntrpol:a(a1, arm, mix)
  // a1 pareq a1/10, 400, 15, .707
  // a1 tone a1, 500
  panrte:k = jspline:k(5, 0.05, 0.1)
  pandep:k = jspline:k(0.9, 0.2, 0.4)
  kpan:k = poscil3:k(pandep, panrte, gsine)
  a1, a2:a pan2 a1, kpan
  a1 = delay(a1, rnd(0.1))
  a2 = delay(a2, rnd(0.11))
  env:k = linsegr:k(1, 1, 0)
  env = envelope
  left:a = a1 * env * 0.02
  right:a = a2 * env * 0.02
  damping:a = linseg:a(0, 0.03, 1, p3 - 0.1, 1, 0.07, 0)
  left = damping * left
  right = damping * right
  outleta "outleft", left
  outleta "outright", right
endin

instr Buzzer
  nsno:i = p1
  istart:i = p2
  duration:i = p3
  key:i = p4
  velocity:i = p5
  phase:i = p6
  ipan:i = p7
  amp:i = ampdb(velocity) * 4
  attack:i = goverlap
  decay:i = goverlap
  sustain:i = p3 - goverlap
  p3 = attack + sustain + decay
  envelope:k = transeg:k(0.0, attack / 2.0, 1.5, amp / 2.0, attack / 2.0, -1.5, amp, sustain, 0.0, amp, decay / 2.0, 1.5, amp / 2.0, decay / 2.0, -1.5, 0)
  hertz:i = cpsmidinn(key)

  // asignal gbuzz kenvelope, ihertz, 3, gkFirstHarmonic, gkDistortFactor, gisine
  sine:i = ftgenonce(0, 0, 65536, 10, 1)
  gHarmonics@global:k = gslider1 * 20
  signal:a = buzz(envelope, hertz, gHarmonics, sine)
  signal = signal * 3
  // asignal vco2 kenvelope, ihertz, 12
  // asignal poscil3 kenvelope, ihertz, giharmonics
  // asignal distort asignal, gkDistortFactor * .4, giwaveshaping
  left:a, right:a pan2 signal, ipan
  damping:a = linseg:a(0, 0.03, 1, p3 - 0.1, 1, 0.07, 0)
  left = damping * left
  right = damping * right
  outleta "outleft", left
  outleta "outright", right
endin

instr Shiner
  nsno:i = p1
  istart:i = p2
  duration:i = p3
  key:i = p4
  velocity:i = p5
  phase:i = p6
  ipan:i = p7
  amp:i = ampdb(velocity) * 4
  attack:i = goverlap
  decay:i = goverlap
  sustain:i = p3 - goverlap
  p3 = attack + sustain + decay
  envelope:k = transeg:k(0.0, attack / 2.0, 1.5, amp / 2.0, attack / 2.0, -1.5, amp, sustain, 0.0, amp, decay / 2.0, 1.5, amp / 2.0, decay / 2.0, -1.5, 0)
  hertz:i = cpsmidinn(key)

  // asignal gbuzz kenvelope, ihertz, 3, gkFirstHarmonic, gkDistortFactor, gisine
  gHarmonics = gslider1 * 20
  // asignal buzz kenvelope, ihertz, gkHarmonics, gisine
  // asignal = asignal
  signal:a = vco2(envelope * 4, hertz, 12)
  // asignal poscil3 kenvelope, ihertz, giharmonics
  // asignal distort asignal, gkDistortFactor * .4, giwaveshaping
  left:a, right:a pan2 signal, ipan
  damping:a = linseg:a(0, 0.03, 1, p3 - 0.1, 1, 0.07, 0)
  left = damping * left
  right = damping * right
  outleta "outleft", left
  outleta "outright", right
endin

ggrainDensity@global:k init 150
ggrainDuration@global:k init 0.2
ggrainAmplitudeRange@global:k init 100
ggrainFrequencyRange@global:k init 0.033
instr Blower
  // ////////////////////////////////////////////
  // Original by Hans Mikelson.
  // Adapted by Michael Gogins.
  // ////////////////////////////////////////////
  pset 0, 0, 3600
  i_instrument:i = p1
  i_time:i = p2
  i_duration:i = p3
  i_midikey:i = p4
  i_midivelocity:i = p5
  i_phase:i = p6
  i_pan:i = p6
  i_depth:i = p8
  i_height:i = p9
  i_pitchclassset:i = p10
  i_homogeneity:i = p11
  frequency:i = cpsmidinn(i_midikey)
  amplitude:i = ampdb(i_midivelocity) / 200
  // f1 0 65536 1 "hahaha.aif" 0 4 0
  // f2 0 1024 7 0 224 1 800 0
  // f3 0 8192 7 1 8192 -1
  // f4 0 1024 7 0 512 1 512 0
  // f5 0 1024 10 1 .3 .1 0 .2 .02 0 .1 .04
  // f6 0 1024 10 1 0 .5 0 .33 0 .25 0 .2 0 .167
  // a0 14 50
  // p1 p2 p3 p4 p5 p6 p7 p8 p9 p10
  // Start Dur Amp Freq GrTab WinTab FqcRng Dens Fade
  // i1 0.0 6.5 700 9.00 5 4 .210 200 1.8
  // i1 3.2 3.5 800 7.08 . 4 .042 100 0.8
  // i1 5.1 5.2 600 7.10 . 4 .0320 100 0.9
  // i1 7.2 6.6 900 8.03 . 4 .021 150 1.6
  // i1 21.3 4.5 1000 9.00 . 4 .031 150 1.2
  // i1 26.5 13.5 1100 6.09 . 4 .121 150 1.5
  // i1 30.7 9.3 900 8.05 . 4 .014 150 2.5
  // i1 34.2 8.8 700 10.02 . 4 .14 150 1.6
  grtab:i = ftgenonce(0, 0, 65536, 10, 1, 0.3, 0.1, 0, 0.2, 0.02, 0, 0.1, 0.04)
  wintab:i = ftgenonce(0, 0, 65536, 10, 1, 0, 0.5, 0, 0.33, 0, 0.25, 0, 0.2, 0, 0.167)
  iHz:i = frequency
  hertz:i = iHz
  ip4:i = amplitude
  ip5:i = iHz
  ip6:i = grtab
  ip7:i = wintab
  ip8:i = 0.033
  ip8 = 0.002
  ip9:i = 150
  ip9 = 100
  ip10:i = 1.6
  ip10 = 3
  dur:i = p3
  iamp:i = amplitude      // p4

  fqc:i = iHz             // cpspch(p5)
  grtab = ip6
  wintab = ip7
  frng:i = ip8
  dens:i = ip9
  fade:i = ip10
  gdur:i = 0.2
  attack:i = goverlap
  decay:i = goverlap
  sustain:i = p3 - goverlap
  p3 = attack + sustain + decay
  envelope:k = transeg:k(0.0, attack / 2.0, 1.5, iamp / 2.0, attack / 2.0, -1.5, iamp, sustain, 0.0, iamp, decay / 2.0, 1.5, iamp / 2.0, decay / 2.0, -1.5, 0)
  // kamp linseg 0, ifade, 1, idur - 2 * ifade, 1, ifade, 0
  kamp:k = envelope
  // Amp Fqc Dense AmpOff PitchOff GrDur GrTable WinTable MaxGrDur
  outl:a = grain(ip4, fqc, ggrainDensity, ggrainAmplitudeRange, fqc * ggrainFrequencyRange, ggrainDuration, grtab, wintab, 5)
  outr:a = grain(ip4, fqc, ggrainDensity, ggrainAmplitudeRange, fqc * ggrainFrequencyRange, ggrainDuration, grtab, wintab, 5)
  left:a = outl * kamp * amplitude
  right:a = outr * kamp * amplitude
  damping:a = linseg:a(0, 0.03, 1, p3 - 0.1, 1, 0.07, 0)
  left = damping * left
  right = damping * right
  outleta "outleft", left
  outleta "outright", right

endin

gReverbFeedback@global:k init 0.975
gDelayModulation@global:k init 0.875

instr ReverbLeftDelays    // the longer version by Sean Costello, not played (the short one below is)
  // p4 = gain of reverb. Adjust empirically
  // for desired reverb time. .6 gives
  // a good small "live" room sound, .8
  // a small hall, .9 a large hall,
  // .99 an enormous stone cavern.

  // p5 = amount of random pitch modulation
  // for the delay lines. 1 is the "normal"
  // amount, but this may be too high for
  // held pitches such as piano tones.
  // Adjust to taste.

  // p6 = cutoff frequency of lowpass filters
  // in feedback loops of delay lines,
  // in Hz. Lower cutoff frequencies results
  // in a sound with more high-frequency
  // damping.

  // 8 delay line FDN reverb, with feedback matrix based upon
  // physical modeling scattering junction of 8 lossless waveguides
  // of equal characteristic impedance. Based on Julius O. Smith III,
  // "A New Approach to Digital Reverberation using Closed Waveguide
  // Networks," Proceedings of the International Computer Music
  // Conference 1985, p. 47-53 (also available as a seperate
  // publication from CCRMA), as well as some more recent papers by
  // Smith and others.
  // Coded by Sean Costello, October 1999
  itone:i = 16000
  signal:a = inleta("inleft")
  filt1:a init 0
  filt2:a init 0
  filt3:a init 0
  filt4:a init 0
  filt5:a init 0
  filt6:a init 0
  filt7:a init 0
  filt8:a init 0
  idel1:i = (2473.000 / sr)
  idel2:i = (2767.000 / sr)
  idel3:i = (3217.000 / sr)
  idel4:i = (3557.000 / sr)
  idel5:i = (3907.000 / sr)
  idel6:i = (4127.000 / sr)
  idel7:i = (2143.000 / sr)
  idel8:i = (1933.000 / sr)
  // k1-k8 are used to add random pitch modulation to the
  // delay lines. Helps eliminate metallic overtones
  // in the reverb sound.
  k1:k = randi:k(0.001, 3.1, 0.06)
  k2:k = randi:k(0.0011, 3.5, 0.9)
  k3:k = randi:k(0.0017, 1.11, 0.7)
  k4:k = randi:k(0.0006, 3.973, 0.3)
  k5:k = randi:k(0.001, 2.341, 0.63)
  k6:k = randi:k(0.0011, 1.897, 0.7)
  k7:k = randi:k(0.0017, 0.891, 0.9)
  k8:k = randi:k(0.0006, 3.221, 0.44)
  // apj is used to calculate "resultant junction pressure" for
  // the scattering junction of 8 lossless waveguides
  // of equal characteristic impedance. If you wish to
  // add more delay lines, simply add them to the following
  // equation, and replace the .25 by 2/N, where N is the
  // number of delay lines.
  apj:a = 0.25 * (filt1 + filt2 + filt3 + filt4 + filt5 + filt6 + filt7 + filt8)
  dum1:a delayr 1
  adel1:a = deltapi(idel1 + k1 * gDelayModulation)
  delayw signal + apj - filt1
  dum2:a delayr 1
  adel2:a = deltapi(idel2 + k2 * gDelayModulation)
  delayw signal + apj - filt2
  dum3:a delayr 1
  adel3:a = deltapi(idel3 + k3 * gDelayModulation)
  delayw signal + apj - filt3
  dum4:a delayr 1
  adel4:a = deltapi(idel4 + k4 * gDelayModulation)
  delayw signal + apj - filt4
  dum5:a delayr 1
  adel5:a = deltapi(idel5 + k5 * gDelayModulation)
  delayw signal + apj - filt5
  dum6:a delayr 1
  adel6:a = deltapi(idel6 + k6 * gDelayModulation)
  delayw signal + apj - filt6
  dum7:a delayr 1
  adel7:a = deltapi(idel7 + k7 * gDelayModulation)
  delayw signal + apj - filt7
  dum8:a delayr 1
  adel8:a = deltapi(idel8 + k8 * gDelayModulation)
  delayw signal + apj - filt8
  // 1st order lowpass filters in feedback
  // loops of delay lines.
  filt1 = tone(adel1 * gReverbFeedback, itone)
  filt2 = tone(adel2 * gReverbFeedback, itone)
  filt3 = tone(adel3 * gReverbFeedback, itone)
  filt4 = tone(adel4 * gReverbFeedback, itone)
  filt5 = tone(adel5 * gReverbFeedback, itone)
  filt6 = tone(adel6 * gReverbFeedback, itone)
  filt7 = tone(adel7 * gReverbFeedback, itone)
  filt8 = tone(adel8 * gReverbFeedback, itone)
  // The outputs of the delay lines are summed
  // and sent to the stereo outputs. This could
  // easily be modified for a 4 or 8-channel
  // sound system.
  out1:a = (filt1 + filt3 + filt5 + filt7)
  out2:a = (filt2 + filt4 + filt6 + filt8)
  left:a = out1 + out2
  // To the master output.
  outleta "outleft", left
endin

instr ReverbRightDelays   // the same for the right side
  // p4 = gain of reverb. Adjust empirically
  // for desired reverb time. .6 gives
  // a good small "live" room sound, .8
  // a small hall, .9 a large hall,
  // .99 an enormous stone cavern.

  // p5 = amount of random pitch modulation
  // for the delay lines. 1 is the "normal"
  // amount, but this may be too high for
  // held pitches such as piano tones.
  // Adjust to taste.

  // p6 = cutoff frequency of lowpass filters
  // in feedback loops of delay lines,
  // in Hz. Lower cutoff frequencies results
  // in a sound with more high-frequency
  // damping.

  // 8 delay line FDN reverb, with feedback matrix based upon
  // physical modeling scattering junction of 8 lossless waveguides
  // of equal characteristic impedance. Based on Julius O. Smith III,
  // "A New Approach to Digital Reverberation using Closed Waveguide
  // Networks," Proceedings of the International Computer Music
  // Conference 1985, p. 47-53 (also available as a seperate
  // publication from CCRMA), as well as some more recent papers by
  // Smith and others.
  // Coded by Sean Costello, October 1999
  itone:i = 16000
  signal:a = inleta("inright")
  filt1:a init 0
  filt2:a init 0
  filt3:a init 0
  filt4:a init 0
  filt5:a init 0
  filt6:a init 0
  filt7:a init 0
  filt8:a init 0
  idel1:i = (2473.000 / sr)
  idel2:i = (2767.000 / sr)
  idel3:i = (3217.000 / sr)
  idel4:i = (3557.000 / sr)
  idel5:i = (3907.000 / sr)
  idel6:i = (4127.000 / sr)
  idel7:i = (2143.000 / sr)
  idel8:i = (1933.000 / sr)
  // k1-k8 are used to add random pitch modulation to the
  // delay lines. Helps eliminate metallic overtones
  // in the reverb sound.
  k1:k = randi:k(0.001, 3.1, 0.06)
  k2:k = randi:k(0.0011, 3.5, 0.9)
  k3:k = randi:k(0.0017, 1.11, 0.7)
  k4:k = randi:k(0.0006, 3.973, 0.3)
  k5:k = randi:k(0.001, 2.341, 0.63)
  k6:k = randi:k(0.0011, 1.897, 0.7)
  k7:k = randi:k(0.0017, 0.891, 0.9)
  k8:k = randi:k(0.0006, 3.221, 0.44)
  // apj is used to calculate "resultant junction pressure" for
  // the scattering junction of 8 lossless waveguides
  // of equal characteristic impedance. If you wish to
  // add more delay lines, simply add them to the following
  // equation, and replace the .25 by 2/N, where N is the
  // number of delay lines.
  apj:a = 0.25 * (filt1 + filt2 + filt3 + filt4 + filt5 + filt6 + filt7 + filt8)
  dum1:a delayr 1
  adel1:a = deltapi(idel1 + k1 * gDelayModulation)
  delayw signal + apj - filt1
  dum2:a delayr 1
  adel2:a = deltapi(idel2 + k2 * gDelayModulation)
  delayw signal + apj - filt2
  dum3:a delayr 1
  adel3:a = deltapi(idel3 + k3 * gDelayModulation)
  delayw signal + apj - filt3
  dum4:a delayr 1
  adel4:a = deltapi(idel4 + k4 * gDelayModulation)
  delayw signal + apj - filt4
  dum5:a delayr 1
  adel5:a = deltapi(idel5 + k5 * gDelayModulation)
  delayw signal + apj - filt5
  dum6:a delayr 1
  adel6:a = deltapi(idel6 + k6 * gDelayModulation)
  delayw signal + apj - filt6
  dum7:a delayr 1
  adel7:a = deltapi(idel7 + k7 * gDelayModulation)
  delayw signal + apj - filt7
  dum8:a delayr 1
  adel8:a = deltapi(idel8 + k8 * gDelayModulation)
  delayw signal + apj - filt8
  // 1st order lowpass filters in feedback
  // loops of delay lines.
  filt1 = tone(adel1 * gReverbFeedback, itone)
  filt2 = tone(adel2 * gReverbFeedback, itone)
  filt3 = tone(adel3 * gReverbFeedback, itone)
  filt4 = tone(adel4 * gReverbFeedback, itone)
  filt5 = tone(adel5 * gReverbFeedback, itone)
  filt6 = tone(adel6 * gReverbFeedback, itone)
  filt7 = tone(adel7 * gReverbFeedback, itone)
  filt8 = tone(adel8 * gReverbFeedback, itone)
  // The outputs of the delay lines are summed
  // and sent to the stereo outputs. This could
  // easily be modified for a 4 or 8-channel
  // sound system.
  out1:a = (filt1 + filt3 + filt5 + filt7)
  out2:a = (filt2 + filt4 + filt6 + filt8)
  right:a = out1 + out2
  outleta "outright", right
endin

instr ReverbLeft
  left:a init 0
  zero:a init 0
  left = inleta("inleft")
  left, right:a reverbsc left, zero, gReverbFeedback, 15000.
  outleta "outleft", left
endin

instr ReverbRight
  left:a init 0
  zero:a init 0
  right:a = inleta("inright")
  left, right reverbsc zero, right, gReverbFeedback, 15000.0
  outleta "outright", right
endin

gCenterHz@global:k init 200
gGain@global:k init 1
gkQ@global:k init 0.7071067 // sqrt(.5)
instr ParametricEQ
  left:a = inleta("inleft")
  right:a = inleta("inright")
  left = pareq(left, gCenterHz, ampdb(gGain), gkQ, 0)
  right = pareq(right, gCenterHz, ampdb(gGain), gkQ, 0)
  outleta "outleft", left
  outleta "outright", right
endin

gMasterLevel@global:k init 4
instr MasterOutput
  left:a = inleta("inleft")
  right:a = inleta("inright")
  left *= gMasterLevel
  right *= gMasterLevel
  outs left / 1724632, right / 1724632
  idate:i = date:i()
  Sfilename:S = sprintf("Drone-IV-%d.wav", idate)

endin

instr Controls

  gslider1 init 0.582     // Slider 1 2, 0 to 1
  gslider2 init 0.444     // Slider 2 2, 0 to 1
  gslider3 init 0.219     // Slider 4 2, 0 to 1
  gslider4 init 0.171     // Slider 4 3, 0 to 1
  gslider5 init 0.0657371 // Slider 5 2, 0 to 1
  gbutt1 init 0           // butt1
  gbutt2 init 0           // butt2
  gbutt3 init 0           // butt3
  gbutt4 init 0           // butt4
  gbutt5 init 0           // butt5
  gtrackpadx init 0.675   // trackpad x
  gtrackpady init 0.429   // trackpad y
  gaccelerometerx init 0  // accelerometerX
  gaccelerometery init 0  // accelerometerY
  gaccelerometerz init 0  // accelerometerZ

  gslider1 init 0.582     // Slider 1 2, 0 to 1
  gslider2 init 0.444     // Slider 2 2, 0 to 1
  gslider3 init 0.219     // Slider 4 2, 0 to 1
  gslider4 init 0.171     // Slider 4 3, 0 to 1
  gslider5 init 0.0657371 // Slider 5 2, 0 to 1
  gbutt1 init 0           // butt1
  gbutt2 init 0           // butt2
  gbutt3 init 0           // butt3
  gbutt4 init 0           // butt4
  gbutt5 init 0           // butt5
  gtrackpadx init 0.675   // trackpad x
  gtrackpady init 0.429   // trackpad y
  gaccelerometerx = chnget:k("accelerometerX")
  gaccelerometery = chnget:k("accelerometerY")
  gaccelerometerz = chnget:k("accelerometerZ")

endin

instr VariablesForControls
  if gslider1 > 0 then
  gFirstHarmonic = gslider1 * 2
  ggrainDensity = gslider1 * 400
  gratio2 = gslider1      // 1/3
  endif
  if gslider2 > 0 then
  gDistortFactor = gslider2 * 2
  ggrainDuration = 0.005 + gslider2 / 2
  gindex1 = gslider2 * 4
  endif
  if gslider3 > 0 then
  gVolume@global:k = gslider3 * 5
  ggrainAmplitudeRange = gslider3 * 300
  gindex2 = gslider3      // 0.0125
  endif
  if gslider4 > 0 then
  ggrainFrequencyRange = gslider4 / 10
  endif
  if gtrackpady > 0 then
  gDelayModulation = gtrackpady * 2
  // gkGain = gktrackpady * 2 - 1
  endif
  if gtrackpadx > 0 then
  gReverbFeedback = (3 / 4) + (gtrackpadx / 4)
  // gkCenterHz = 100 + gktrackpadx * 3000
  endif
  butt1:k = trigger(gbutt1, 0.5, 0)
  if butt1 > 0 then
  gbritels = gbritels / 1.5
  gbritehs = gbritehs / 1.5
  // gkQ = gkQ / 2
  endif
  butt2:k = trigger(gbutt2, 0.5, 0)
  if butt2 > 0 then
  gbritels = gbritels * 1.5
  gbritehs = gbritehs * 1.5
  // gkQ = gkQ * 2
  endif

endin
</CsInstruments>
<CsScore>
i 1999 0 408  // stops after 408 seconds
// Change the tempo, if you like.
t 0 27

// p1 p2 p3 p4 p5 p6 p7 p8
// insno onset duration fundamental numerator denominator velocity pan

// C E B
// [numerator/denominator*fundamental*octave]
i 101 0 60 60  60 0.5
i 101 0 60 150 60 0
i 101 0 30 336 60 -0.5
// C Ab E B
i 104 30 30 96 60 0

i 102 60 60 90     60 0.5
i 102 60 60 168.75 60 0
i 102 60 30 336    60 -0.5
// G F B
i 102 90 30 240 60 0
// C E B
i 103 120 60 60  60 -0.5
i 103 120 60 150 60 0.5
i 103 120 30 224 60 0
i 103 150 30 300 60 0

i 1 0 10
</CsScore>
</CsoundSynthesizer>
