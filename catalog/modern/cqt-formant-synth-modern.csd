<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cqt-formant-synth-modern.csd: Formant Synth with Glottal Parameters
// Andreas Bergsland. From The Csound Catalog: CsoundQt Examples. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// formant synthesizer with glottal parameters
// Andreas Bergsland, 2009

gSine@global:i = ftgen(0, 0, 1024, 10, 1)

// trigger instrument
instr 1999             // the end
  event_i "e", 0, 30
endin

instr 1
  // Get value for global source
  OpenQ:k init 0.835   // Open quotient, 0.01 to 0.99
  SpeedQ:k init 2.933  // Speed quotient, 0.8 to 4
  // On value
  kon:k init 0         // On
  // Trigger play instrument
  onchanged:k = changed(kon)
  trig:k = kon * onchanged // only turn on when it's 1 and its just changed to 1
  schedkwhen trig, 0, 2, 10, 0, 100, OpenQ, SpeedQ

  if (onchanged == 1 && kon == 0) then
  turnoff2 10, 2, 0
  endif

  // Turn off MIDI triggered note
  status:k, chan:k, data1:k, data2:k midiin
  if (status == 128) then
  turnoff2 10, 2, 0
  endif

  spectrum:k init 0    // Spectrum, 0 to 1
  kchanged:k = changed(spectrum)
  if (kchanged == 1 || (onchanged == 1 && kon == 0) || status == 144) then
  if (spectrum == 1) then

  else

  endif
  endif
endin

instr 2                // MIDI trigger
  // turn off sound from button

  turnoff2 10, 1, 0

  cps:i = cpsmidinn(p4)

  OpenQ:k init 0.835   // Open quotient, 0.01 to 0.99
  SpeedQ:k init 2.933  // Speed quotient, 0.8 to 4
  schedkwhen 1, 0, 2, 10, 0, 100, OpenQ, SpeedQ
  turnoff
endin

// formant synthesizer instrument
instr 10

  // Get formant parameters
  cutoff1:k = 1143     // Formant 1: Frequency, 250 to 1200
  reson1:k init 20.855 // Formant 1: Resonance, 0.5 to 30
  cutoff2:k = 2816     // Formant 2: Frequency, 800 to 3200
  reson2:k init 30     // Formant 2: Resonance, 0.5 to 30
  cutoff3:k = 3500     // Formant 3: Frequency, 2400 to 3500
  reson3:k init 30     // Formant 3: Resonance, 0.5 to 30
  cutoff4:k = 4955     // Formant 4: Frequency, 3500 to 5000
  reson4:k init 50     // Formant 4: Resonance, 0.5 to 50

  flen:i = 4096

  // Get glottal parameters
  OpenQ:i = p4
  iSQ:i = p5 * 12 / 14 // Speed quotient - compensate for the number of open vs closed segments in the ftable linseg

  Open:i = OpenQ * flen
  Close:i = flen - Open
  ip:i = Open / 26     // Calculate duration for segments in the open phase
  iO:i = ip * iSQ      // Apply speed quotient for opening
  iC:i = ip / iSQ      // and closing phase

  iOp:i = 14 * iO      // Scale so that values fits the open phase
  iCl:i = 12 * iC
  iT:i = (iOp + iCl) / Open

  iO = iO / iT         // Calulate open
  iC = iC / iT         // and closed segments

  // Values for a glottal waveform taken from Inger Karlsson (1988), "Glottal waveform parameters for different speaker types" (Could be mapped more accurately)
  i0:i = 0             // t1
  i1:i = 0.02
  i2:i = 0.05
  i3:i = 0.1
  i4:i = 0.15
  i5:i = 0.24
  i6:i = 0.33
  i7:i = 0.45
  i8:i = 0.575
  i9:i = 0.645
  i10:i = 0.775
  i11:i = 0.845
  i12:i = 0.945
  i13:i = 0.985
  i14:i = 0.99         // ca.t2
  i15:i = 0.95
  i16:i = 0.8
  i17:i = 0.57
  i18:i = 0.3          // ca.t3
  i19:i = 0.11
  i20:i = 0.06
  i21:i = 0.04
  i22:i = 0.02
  i23:i = 0.01
  i24:i = 0.002
  i25:i = 0.001
  i26:i = 0            // t4

  // Make ftable for glottal waveform
  source:i = ftgen(102, 0, flen, 7, i0, iO, i1, iO, i2, iO, i3, iO, i4, iO, i5, iO, i6, iO, i7, iO, i8, iO, i9, iO, i10, iO, i11, iO, i12, iO, i13, iO, i14, iC, i15, iC, i16, iC, i17, iC, i18, iC, i19, iC, i20, iC, i21, iC, i22, iC, i23, iC, i24, iC, i25, iC, i26, Close, 0)

  kf0:k init 220       // Pitch in Hz, 90 to 800
  amp:k = linen:k(0.598, 0.2, p3, 0.35)

  // JITTER, three different opcodes
  cpsMin:k = 8
  kcpsMax:k = 20
  jitamp:k = 0.025
  jit1:k = jspline:k(jitamp, cpsMin, kcpsMax)

  jitamp = 0.027
  cpsMin = 2
  kcpsMax = 20
  jit2:k = jitter(2.7, 2, 20)

  totamp:k = 0.027
  amp1:k = 0.2
  cps1:k = 1.5
  amp2:k = 0.25
  cps2:k = 4.5
  amp3:k = 0.3
  cps3:k = 15.5
  jit3:k = jitter2(totamp, amp1, cps1, amp2, cps2, amp3, cps3)

  jitOn:k init 0       // Jit on, 0 to 1
  jit:k = jit3 * jitOn

  // vibrato

  vibamp:k = expseg:k(0.001, p3 * 0.3, 1.5, p3 * 0.7, 2.5)
  ivibfrek:i = 5.6
  vibrand:k = randh:k(0.1, ivibfrek)
  kvibfrek:k = ivibfrek + vibrand

  vibOn:k init 1       // Vibrato, 0 to 1
  vib:k = oscil:k(vibamp * vibOn, kvibfrek, gSine)

  // shimmer

  ShimOn:k init 0      // Shimmer on, 0 to 1
  avgshim:i = (ampdb(0.39) / ampdb(0)) - 1

  shimamp:k = amp * avgshim * ShimOn
  cpsMin = 8
  kcpsMAx:k = 20
  shim:k = jspline:k(shimamp, cpsMin, kcpsMax)

  // Overshoot

  kOShoot:k init 0     // O shoot, 0 to 1
  if0:i = i(kf0)
  iOShoot:i = i(kOShoot)
  amount:i = 0.08 * if0 * iOShoot

  kOShoot = linseg:k(amount, 0.06, 0, p3 - 0.05, 0)

  // make source sound

  // Noise
  kNoise:k init 0.108  // Noise, 0 to 0.2
  anoise:a = rand:a(amp * kNoise)
  anoise = butbp(anoise, 4500, 4000)

  // Glottal pulses
  voiced:a = oscili:a(amp + shim, kf0 + (jit * kf0) + vib + kOShoot, source)

  lyd:a = voiced + anoise
  // FORMANT FILTERS - reson with double filtering

  form1:a = reson(lyd, cutoff1, reson1 * cutoff1 / 100)
  form1 = reson(form1, cutoff1, reson1 * cutoff1 / 100)
  form2:a = reson(lyd, cutoff2, reson2 * cutoff2 / 100)
  form2 = reson(form2, cutoff2, reson2 * cutoff2 / 100)
  form3:a = reson(lyd, cutoff3, reson3 * cutoff3 / 100)
  form3 = reson(form3, cutoff3, reson3 * cutoff3 / 100)
  form4:a = reson(lyd, cutoff4, reson4 * cutoff4 / 100)
  form4 = reson(form4, cutoff4, reson4 * cutoff4 / 100)

  // add formant jitter (experimental)
  cutoff1 = cutoff1 + cutoff1 * jit3 * 0.3
  cutoff2 = cutoff2 + cutoff2 * jit3 * 0.3
  cutoff3 = cutoff3 + cutoff3 * jit3 * 0.3
  cutoff4 = cutoff4 + cutoff4 * jit3 * 0.3

  // aform4 reson   alyd,   kcutoff4, kreson4 * kcutoff4 / 100
  // aform3 reson   aform4, kcutoff3, kreson3 * kcutoff3 / 100
  // aform2 reson   aform3, kcutoff2, kreson2 * kcutoff2 / 100
  // aform1 reson   aform2, kcutoff1, kreson1 * kcutoff1 / 100

  // balance
  bal1:a = balance(form1, lyd)
  bal2:a = balance(form2, lyd)
  bal3:a = balance(form3, lyd)
  bal4:a = balance(form4, lyd)

  // get formant amps
  Famp1:k init 0.68    // Formant 1: Level, 0 to 1
  Famp2:k init 0.1     // Formant 2: Level, 0 to 1
  Famp3:k init 0.04    // Formant 3: Level, 0 to 1
  Famp4:k init 0.02    // Formant 4: Level, 0 to 1

  // Mix
  filt:a = bal1 * Famp1 + bal2 * Famp2 + bal3 * Famp3 + bal4 * Famp4

  // Master Volume
  MasterVol:k init 0.505051 // Volume, 0 to 1
  aout:a = filt * MasterVol

  // View spectrum

  outs aout, aout

endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
i 1    0 14
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.66 48 100
i 2 0.6 0.66 55 80
i 2 1.2 0.66 60 90
i 2 1.8 0.66 63 85
i 2 2.4 0.66 67 95
i 2 3   0.66 72 110
i 2 3.6 0.66 70 90
i 2 4.2 1.32 67 80
i 2 5.4 3    48 85
i 2 5.4 3    60 85
i 2 5.4 3    63 85
i 2 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
