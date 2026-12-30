<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-gogins-drone-2-modern.csd: Drone II
// Michael Gogins. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// sr = 48000
// ksmps = 10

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

gMasterLevel@global:k init 1.0
gDistortFactor@global:k init 0.4
gFirstHarmonic@global:k init 0.4
gVolume@global:k init 0.15
gReverbscFeedback@global:k init 0.92
gpitchmod@global:k init 1.0
gbritel@global:k init -2
gbriteh@global:k init 3
gbritels@global:k init 0.0002
gbritehs@global:k init 2.5

greverb1@global:a init 0
greverb2@global:a init 0
gzero@global:a init 0

connect "ChebyDrone", "outleft", "ReverbLeft", "inleft"
connect "ChebyDrone", "outright", "ReverbRight", "inright"
connect "Chebyshev", "outleft", "ReverbLeft", "inleft"
connect "Chebyshev", "outright", "ReverbRight", "inright"
connect "Hboscil", "outleft", "ReverbLeft", "inleft"
connect "Hboscil", "outright", "ReverbRight", "inright"
connect "Xanadu1", "outleft", "ReverbLeft", "inleft"
connect "Xanadu1", "outright", "ReverbRight", "inright"
connect "ReverbLeft", "outleft", "MasterOutput", "inleft"
connect "ReverbRight", "outright", "MasterOutput", "inright"

alwayson "Controls"
alwayson "VariablesForControls"
alwayson "ReverbLeft"
alwayson "ReverbRight"
alwayson "MasterOutput"

gsine@global:i = ftgen(0, 0, 65536, 10, 1)
goctfn@global:i = ftgen(0, 0, 65536, -19, 1, 0.5, 270, 0.5)
gharmonics@global:i = ftgen(0, 0, 65536, 10, 3, 0, 2, 1, 0, 2, 0, 2)
gwaveshaping@global:i = ftgen(0, 0, 65536, 13, 1, 1, 0, 1, 0, 2, 2, 1)
instr 1999               // the end
  event_i "e", 0, 180
endin

instr ChebyDrone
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
  k1 = gslider1
  k2 = gslider2
  k3 = gslider3
  k4 = gslider4
  k5 = gslider5
  waveform:k init 0
  attack:i = 40.0
  decay:i = 40.0
  sustain:i = p3 - attack
  p3 = p3 + decay
  // print p1, p2, p3, p4, p5, p6
  fundamental:i = p4
  numerator:i = p5
  denominator:i = p6
  velocity:i = p7
  ipan:i = p8
  ratio:i = numerator / denominator
  hertz:i = fundamental * ratio
  amp:i = ampdb(velocity)
  envelope:k = transeg:k(0.0, attack / 2.0, 2.5, amp / 2.0, attack / 2.0, -2.5, amp, sustain, 0.0, amp, decay / 2.0, 2.5, amp / 2.0, decay / 2.0, -2.5, 0.)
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
  signal = signal * envelope
  left:a, right:a pan2 signal, ipan
  outleta "outleft", left
  outleta "outright", right
endin

instr Hboscil
  attack:i = 40.0
  decay:i = 40.0
  sustain:i = p3 - attack
  p3 = p3 + decay
  fundamental:i = p4
  numerator:i = p5
  denominator:i = p6
  velocity:i = p7
  ipan:i = p8
  ratio:i = numerator / denominator
  hertz:i = fundamental * ratio * 3
  iamp:i = ampdb(velocity) / 2
  envelope:k = transeg:k(0.0, attack / 2.0, 2.5, iamp / 2.0, attack / 2.0, -2.5, iamp, sustain, 0.0, iamp, decay / 2.0, 2.5, iamp / 2.0, decay / 2.0, -2.5, 0.0)
  cps:i = hertz
  kamp:k = expseg:k(0.001, 0.02, 0.2, p3 - 0.01, 0.001)
  tonemoddep:k = jspline:k(0.01, 0.05, 0.2)
  tonemodrte:k = jspline:k(6, 0.1, 0.2)
  ktone:k = poscil3:k(tonemoddep, tonemodrte, gsine)
  brite:k = rspline:k(gbritel, gbriteh, gbritels, gbritehs)
  basfreq:i = cps
  octcnt:i = 3.5
  iphs:i = 0
  // a1 hsboscil kamp, ktone, kbrite, ibasfreq, gisine, gioctfn, ioctcnt, iphs
  a1:a = hsboscil(envelope, ktone, brite, basfreq, gsine, goctfn, octcnt, iphs)
  mod:a = poscil3:a(0.25, basfreq * 0.3, gsine)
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
  a1 = a1 * env * 0.0037
  a2 = a2 * env * 0.0038
  outleta "outleft", a1
  outleta "outright", a2
endin

instr Chebyshev
  attack:i = 40.0
  decay:i = 40.0
  sustain:i = p3 - attack
  p3 = p3 + decay
  fundamental:i = p4
  numerator:i = p5
  denominator:i = p6
  velocity:i = p7
  ipan:i = p8
  ratio:i = numerator / denominator
  hertz:i = fundamental * ratio
  amp:i = ampdb(velocity) * 2
  envelope:k = transeg:k(0.0, attack / 2.0, 2.5, amp / 2.0, attack / 2.0, -2.5, amp, sustain, 0.0, amp, decay / 2.0, 2.5, amp / 2.0, decay / 2.0, -2.5, 0.0)
  signal:a = gbuzz(envelope, hertz, 3, gFirstHarmonic, gDistortFactor, gsine)
  signal = signal * gVolume
  // asignal vco2 kenvelope, ihertz, 12
  // asignal poscil3 kenvelope, ihertz, giharmonics
  // asignal distort asignal, gkDistortFactor * .4, giwaveshaping
  left:a, right:a pan2 signal, ipan
  outleta "outleft", left
  outleta "outright", right
endin

instr ReverbscLeft
  left:a init 0
  left = inleta("inleft")
  left, right:a reverbsc left, gzero, gReverbscFeedback, 15000.
  outleta "outleft", left
endin

instr ReverbscRight
  left:a init 0
  right:a = inleta("inright")
  left, right reverbsc gzero, right, gReverbscFeedback, 15000.0
  outleta "outright", right
endin

instr MasterOutput
  left:a = inleta("inleft")
  right:a = inleta("inright")
  left *= gMasterLevel
  right *= gMasterLevel
  outs left / 66873, right / 66873
endin

instr ReverbLeft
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
  adel1:a = deltapi(idel1 + k1 * gpitchmod)
  delayw signal + apj - filt1
  dum2:a delayr 1
  adel2:a = deltapi(idel2 + k2 * gpitchmod)
  delayw signal + apj - filt2
  dum3:a delayr 1
  adel3:a = deltapi(idel3 + k3 * gpitchmod)
  delayw signal + apj - filt3
  dum4:a delayr 1
  adel4:a = deltapi(idel4 + k4 * gpitchmod)
  delayw signal + apj - filt4
  dum5:a delayr 1
  adel5:a = deltapi(idel5 + k5 * gpitchmod)
  delayw signal + apj - filt5
  dum6:a delayr 1
  adel6:a = deltapi(idel6 + k6 * gpitchmod)
  delayw signal + apj - filt6
  dum7:a delayr 1
  adel7:a = deltapi(idel7 + k7 * gpitchmod)
  delayw signal + apj - filt7
  dum8:a delayr 1
  adel8:a = deltapi(idel8 + k8 * gpitchmod)
  delayw signal + apj - filt8
  // 1st order lowpass filters in feedback
  // loops of delay lines.
  filt1 = tone(adel1 * gReverbscFeedback, itone)
  filt2 = tone(adel2 * gReverbscFeedback, itone)
  filt3 = tone(adel3 * gReverbscFeedback, itone)
  filt4 = tone(adel4 * gReverbscFeedback, itone)
  filt5 = tone(adel5 * gReverbscFeedback, itone)
  filt6 = tone(adel6 * gReverbscFeedback, itone)
  filt7 = tone(adel7 * gReverbscFeedback, itone)
  filt8 = tone(adel8 * gReverbscFeedback, itone)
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

instr ReverbRight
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
  adel1:a = deltapi(idel1 + k1 * gpitchmod)
  delayw signal + apj - filt1
  dum2:a delayr 1
  adel2:a = deltapi(idel2 + k2 * gpitchmod)
  delayw signal + apj - filt2
  dum3:a delayr 1
  adel3:a = deltapi(idel3 + k3 * gpitchmod)
  delayw signal + apj - filt3
  dum4:a delayr 1
  adel4:a = deltapi(idel4 + k4 * gpitchmod)
  delayw signal + apj - filt4
  dum5:a delayr 1
  adel5:a = deltapi(idel5 + k5 * gpitchmod)
  delayw signal + apj - filt5
  dum6:a delayr 1
  adel6:a = deltapi(idel6 + k6 * gpitchmod)
  delayw signal + apj - filt6
  dum7:a delayr 1
  adel7:a = deltapi(idel7 + k7 * gpitchmod)
  delayw signal + apj - filt7
  dum8:a delayr 1
  adel8:a = deltapi(idel8 + k8 * gpitchmod)
  delayw signal + apj - filt8
  // 1st order lowpass filters in feedback
  // loops of delay lines.
  filt1 = tone(adel1 * gReverbscFeedback, itone)
  filt2 = tone(adel2 * gReverbscFeedback, itone)
  filt3 = tone(adel3 * gReverbscFeedback, itone)
  filt4 = tone(adel4 * gReverbscFeedback, itone)
  filt5 = tone(adel5 * gReverbscFeedback, itone)
  filt6 = tone(adel6 * gReverbscFeedback, itone)
  filt7 = tone(adel7 * gReverbscFeedback, itone)
  filt8 = tone(adel8 * gReverbscFeedback, itone)
  // The outputs of the delay lines are summed
  // and sent to the stereo outputs. This could
  // easily be modified for a 4 or 8-channel
  // sound system.
  out1:a = (filt1 + filt3 + filt5 + filt7)
  out2:a = (filt2 + filt4 + filt6 + filt8)
  right:a = out1 + out2
  outleta "outright", right
endin

instr Controls
  gslider1 init 0.771    // Slider 2, 0 to 1
  gslider2 init 0.663    // Slider 3, 0 to 1
  gslider3 init 0.494    // Slider 4, 0 to 1
  gslider4 init 0.972    // Slider 4 2, 0 to 1
  gslider5 init 0.90239  // Slider 5, 0 to 1
  gbutt1 init 0          // butt1
  gbutt2 init 0          // butt2
  gbutt3 init 0          // butt3
  gbutt4 init 0          // butt4
  gbutt5 init 0          // butt5
  gtrackpadx init 0.586  // trackpad x
  gtrackpady init 0.541  // trackpad y
  gaccelerometerx@global:k = chnget:k("accelerometerX")
  gaccelerometery@global:k = chnget:k("accelerometerY")
  gaccelerometerz@global:k = chnget:k("accelerometerZ")
endin

instr VariablesForControls
  if gslider1 > 0 then
  gFirstHarmonic = gslider1 * 2
  endif
  if gslider2 > 0 then
  gDistortFactor = gslider2 * 2
  endif
  if gslider3 > 0 then
  gVolume = gslider3 * 5
  endif
  if gtrackpady > 0 then
  gpitchmod = gtrackpady * 2
  endif
  if gtrackpadx > 0 then
  gReverbscFeedback = (2 / 3) + (gtrackpadx / 3)
  endif
  butt1:k = trigger(gbutt1, 0.5, 0)
  if butt1 > 0 then
  gbritels = gbritels / 1.5
  gbritehs = gbritehs / 1.5
  endif
  butt2:k = trigger(gbutt2, 0.5, 0)
  if butt2 > 0 then
  gbritels = gbritels * 1.5
  gbritehs = gbritehs * 1.5
  endif
endin
</CsInstruments>
<CsScore>
i 1999 0 180  // stops after 180 seconds
// Change the tempo, if you like.
t 0 30

// p1 p2 p3 p4 p5 p6 p7 p8
// insno onset duration fundamental numerator denominator velocity pan

// What I want here is just intonation C major 7, G major 7, G 7, C major with voice leading.

i 1 0 60 60 1  1  60 -0.875
i 1 0 180 60 3  2  60 0.000
i 1 0 60 60 28 15 60 0.875
// i 1 0 60 60 28 8 60 0.5

i 2 60 60 60 9  8 60 0.875
i 2 60 30 60 10 7 64 -0.875
i 2 90 30 60 4  3 68 0.875

i 3 120 60 60 1  1  64 -0.875
i 3 120 60 60 10 4  56 0.25
i 3 120 60 60 2  1  58 0.875
i 3 120 60 60 28 15 30 -0.25
s 10.0
</CsScore>
</CsoundSynthesizer>
