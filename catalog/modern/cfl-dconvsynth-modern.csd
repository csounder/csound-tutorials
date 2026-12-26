<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-dconvsynth-modern.csd: Direct Convolution Synth
// Takahiko Tsuchiya. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

gft1@global:i = ftgen(1, 0, 32, -2, 0.5, 0.564398, 0.626921, 0.685768, 0.739277, 0.785993, 0.82472, 0.854571, 0.875, 0.823321, 0.76222, 0.692243, 0.614277, 0.529518, 0.439421, 0.345648, -0.25, -0.345648, -0.439421, -0.529518, -0.614277, -0.692243, -0.76222, -0.823321, -0.875, -0.854571, -0.82472, -0.785992, -0.739277, -0.685768, -0.626921, -0.564398)

gactive@global:k init 0

instr 1
  // voice stealing
  polyphony:k init 8  // Polyphony, 1 to 18

  if active:i(1) > 8 then
  turnoff
  endif

  gain_:k init -12    // Amplitude gain, -96 to 0
  kgain:k = gain_
  kgain = ampdbfs(kgain)
  ampvel:i = 1 * p5 / 127
  atk:i = 0.05        // Amplitude attack, 0.002 to 8
  dcy:i = 0.002       // Amplitude decay, 0.002 to 8
  sus:i = 1           // Amplitude sustain, 0 to 1
  rel:i = 0.5         // Amplitude release, 0.008 to 8
  ampenv:a = madsr:a(atk, dcy, sus, rel)
  amp:k = kgain * ampvel * 0.06

  ifrq:i = cpsmidinn(p4)
  pchbnd:k init 0

  pbrng:i = 2         // Pitchbend range, 0 to 12
  kfrq:k = ifrq * powoftwo(pchbnd * pbrng / 12)

  stereo:i = 0        // Toggle 3, 0 to 1
  LPFswitch:i = 0     // Toggle, 0 to 1
  bandwidth:k init 10 // Bandpass bandwidth, 1 to 20000

  if stereo == 0 then
  sig:a = rand:a(amp)
  if LPFswitch == 1 then
  sig = resonr(sig, kfrq, bandwidth)
  sig = sig * exp(bandwidth / 6000) * 0.025
  endif
  sig = dconv:a(sig, 32, 1)
  sig = sig * ampenv
  sigL:a = sig
  sigR:a = sig
  else
  sigL = rand:a(amp, 1)
  sigR = rand:a(amp, 2)
  if LPFswitch == 1 then
  sigL = resonr(sigL, kfrq, bandwidth)
  sigR = resonr(sigR, kfrq, bandwidth)
  sigL = sigL * exp(bandwidth / 6000) * 0.025
  sigR = sigR * exp(bandwidth / 6000) * 0.025
  endif
  sigL = dconv:a(sigL, 32, 1)
  sigR = dconv:a(sigR, 32, 1)
  sigL = sigL * ampenv
  sigR = sigR * ampenv
  endif

  sigL = clip(sigL, 1, 0.9)
  sigR = clip(sigR, 1, 0.9)

  outs sigL * 4.7, sigR * 4.7

endin
</CsInstruments>
<CsScore>
t 0 60  // BPM
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
