<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-string-phaser-modern.csd: String Phaser
// Sean Costello and Josep M. Comajuncosas. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)  // Sine wave for delay line modulation
Tab2@global:i = ftgen(2, 0, 8192, 9, 1, 1, .25)  // Cosine wave for gbuzz
Tab10@global:i = ftgen(10, 0, 32768, 10, 1)  // sine
Tab11@global:i = ftgen(11, 0, 32768, 7, 0, 15360, 1, 2048, -1, 15360, 0)  // saw up
Tab12@global:i = ftgen(12, 0, 32768, 7, 0, 15360, -1, 2048, 1, 15360, 0)  // saw down
Tab13@global:i = ftgen(13, 0, 32768, 7, 0, 8192, 1, 8192, 0, 8192, -1, 8192, 0)  // triangle
Tab71@global:i = ftgen(71, 0, 16, -2, -1116, -1188, -1277, -1356, -1422, -1491, -1557, -1617, 0.8, 0.79, 0.78, 0.77, 0.76, 0.75, 0.74, 0.73)
Tab72@global:i = ftgen(72, 0, 16, -2, -556, -441, -341, -225, 0.7, 0.72, 0.74, 0.76)

// by Sean Costello, August 23-26, 1999
// GUI and some additions by Josep M Comajuncosas, July 2001
// CsoundQt version by Andres Cabrera 2010

gsig2@global:a init 0     // global variable to send pulse waves to ensemble section
ga2@global:a init 0       // global variable to send output of ensemble to reverb

instr 1                   // Used to generate simple sawtooth-like waveforms

  freq:i = 440 * 2^((cpsmidinn(p4) - 69) / 12)

  harms:i = (sr * 0.4) / freq // Limits number of harmonics in bandlimited
  // pulse waveform

  sig:a = gbuzz(1, freq, harms, 1, 0.9, 2)
  env:k = madsr:k(1, 0, 1, 1.5)

  aout:a = env * sig * 0.45
  // The output of instr 19 is sent to the "ensemble" chorusing
  // section. None of the dry signal will be heard in the output.
  gsig2 = gsig2 + aout

endin

instr 22                  // Ensemble section. Takes static sawtooth waves,
  // and produces an animated flanged/chorused/vibratoed
  // output. The phase shifter follows the output
  // of the ensemble.

  Vcf1:k init 0.31999999  // Phaser: Vowel X, 0 to 2
  Vcf2:k init 7883.44824219 // Phaser: Vowel Y, 100 to 10000
  kLfoWave:k init 3       // LFO: Shape, 0 to 3: Sine | Saw Down | Saw Up | Triangle
  LfoDepth:k init 0.93    // LFO: Depth, 0 to 1
  LfoFreq:k init 18.2001  // LFO: Frequency, 0.001 to 20
  PhFreq:k init 7376      // Phaser: Frequency, 200 to 8000
  PhFdbk:k init 0.8918    // Phaser: Feedback, -0.99 to 0.95
  PhQ:k init 3.8125       // Phaser: Q, 0.25 to 4
  PhStages:k init 16      // Phaser: Order, 1 to 16
  PhSep:k init 3.55       // Phaser: Separation, 0.25 to 4

  vib:i = p4 * 0.00025    // Determines amount of pitch change/vibrato/
  // chorusing. A value of 1 gives moderately thick
  // chorusing, without excessive vibrato. Vary this
  // according to taste.

  // lfos
  timea:k = oscil:k(4, 0.33, 1)
  timeb:k = oscil:k(4, 0.33, 1, 0.333)
  timec:k = oscil:k(4, 0.33, 1, 0.667)

  timed:k = oscil:k(1, 5.5, 1)
  timee:k = oscil:k(1, 5.5, 1, 0.333)
  timef:k = oscil:k(1, 5.5, 1, 0.667)

  time1:k = (timea + timed) * vib
  time2:k = (timeb + timee) * vib
  time3:k = (timec + timef) * vib

  // Chorus
  dummy:a delayr 0.030
  sig1:a = deltap3(time1 + 0.012)
  sig2:a = deltap3(time2 + 0.012)
  sig3:a = deltap3(time3 + 0.012)
  delayw gsig2

  VcfIn:a = (sig1 + sig2 + sig3) * 0.01
  // Vcf
  klow:k = limit:k(1 - Vcf2, 0, 1)
  kband:k = mirror:k(Vcf2, 0, 1)
  khigh:k = limit:k(Vcf2 - 1, 0, 1)

  alow:a, ahigh:a, aband:a svfilter VcfIn, Vcf1, 10
  PhaserIn:a = mac(klow, alow, kband, aband, khigh, ahigh)

  outs aband * 0.48, aband * 0.48
  // Lfo
lfo:
  ilfowave:i = 10 + i(kLfoWave)
  lfofrq:k = oscil:k(LfoDepth, LfoFreq, ilfowave, -1)
  rigoto end
  // rireturn
  igoto skip0
  if ilfowave == kLfoWave kgoto skip0
  reinit lfo

skip0:
  mod:k = PhFreq * (1 + lfofrq)
  mod = limit:k(mod, 20, sr / 4)

  // Phaser
phaser:
  stages:i = i(PhStages)

  aphs:a = phaser2(PhaserIn, mod, PhQ, stages, 2, PhSep, PhFdbk)
  out2:a = (PhaserIn + aphs) * 0.5

  rireturn
  igoto skip1
  if stages == PhStages kgoto skip1
  reinit phaser
skip1:

  ga2 = ga2 + out2

  gsig2 = 0
end:
endin

instr 99                  // Simple implementation of Feedback Delay Network (FDN)
  // reverb, as described by John Stautner and Miller
  // Puckette, "Designing Multi-Channel Reverberators,"

  RevWet:k init 0.94      // Hard freeverb: D/w, 0 to 1
  RevSize:k init 0.9242   // Hard freeverb: Size, 0.05 to 0.99
  RevColor:k init 0.98    // Hard freeverb: Color, 0 to 1

  tap:a = multitap(ga2, 0.00043, 0.0215, 0.00268, 0.0298, 0.00485, 0.0572, 0.00595, 0.0708, 0.00741, 0.0797, 0.0142, 0.134, 0.0217, 0.181, 0.0272, 0.192, 0.0379, 0.346, 0.0841, 0.504)

  Rvb_FreeL:a, Rvb_FreeR:a freeverb ga2, ga2, RevSize, RevColor

  outs (Rvb_FreeL * RevWet + ga2 * (1 - RevWet)) * 0.48, (Rvb_FreeR * RevWet + ga2 * (1 - RevWet)) * 0.48

  ga2 = 0

endin
</CsInstruments>
<CsScore>
// several shapes for the lfo

// freeverb time constants, as direct (negative) sample, with arbitrary gains

// Global instrument for ensemble/phaser effect. p4 sets amount
// of pitch change in chorusing.

i 22 0 14 .9

// Global instrument for reverb.
i 99 0 14 .93 1.2 1 7000 1

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
