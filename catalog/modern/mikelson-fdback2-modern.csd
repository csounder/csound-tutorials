<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-fdback2-modern.csd: Feedback on a Guitar Amplifier
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab6@global:i = ftgen(6, 0, 1025, 7, 1, 128, 1, 128, .8, 256, .6, 256, .1, 257, .01)

// a multi-effects system by hans mikelson

zakinit 30, 30

// noise
instr 4

  iamp:i = p4
  zout:i = p5
  kamp:k = linseg:k(0, 0.002, p4, p3 - 0.004, p4, 0.002, 0)

  rnd1:a = rand:a(kamp)                // random generator
  filt:a = tone(rnd1, 1000)            // low pass filter
  zawm filt, zout                      // mix to ZAK channel

endin

// feedback generator
instr 14

  gaini:i = p4                         // pre gain
  gainf:i = p5                         // post gain
  duty:i = p6                          // duty cycle shift
  tabd:i = p7                          // distortion table
  resfqc:i = p8                        // resonance frequency
  deltim:i = p9                        // feedback delay time
  feedbk:i = p10                       // feedback gain
  tabc:i = p11                         // limiter table
  zin:i = p12                          // input channel
  zout:i = p13                         // output channel

  sign:a init 0                        // initialize last value

  dclick:k = linseg:k(0, 0.1, 1, p3 - 0.3, 1, 0.2, 0) // ramp feedback in and out
  amp:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0) // declick

  sig:a = zar(zin)                     // read input channel

  fdbk:a = sig / 100                   // reduce original signal
  del1:a delayr deltim                 // feed back delay
  filt:a = butterbp(del1, resfqc, resfqc / 4) // filter the delayed signal
  amprms:k = rms(filt)                 // find RMS level
  ampn:k = amprms / 30000              // normalize RMS level 0-1.
  comp:k = tablei:k(ampn, tabc, 1, 0)  // look up compression value in table
  delayw fdbk + comp * feedbk * filt   // add limited feedback

  zaw del1, zout                       // write to the output channels

endin

// mixer section
instr 100

  sig1:a = zar(p4)                     // read input channel 1
  gl1:i = p5 * p6                      // left gain
  gr1:i = p5 * (1 - p6)                // right gain

  sig2:a = zar(p7)                     // read input channel 2
  gl2:i = p8 * p9                      // left gain
  gr2:i = p8 * (1 - p9)                // right gain

  dclick:k = linseg:k(0, 0.001, 1, p3 - 0.002, 1, 0.001, 0) // declick

  sigl:a = sig1 * gl1 + sig2 * gl2     // scale and sum
  sigr:a = sig1 * gr1 + sig2 * gr2

  outs (dclick * sigl) / 32768, (dclick * sigr) / 32768 // output stereo pair

endin

// clear audio & control channels
instr 110

  zacl 0, 30                           // clear audio channels 0 to 30
  zkcl 0, 30                           // clear control channels 0 to 30

endin
</CsInstruments>
<CsScore>
// NOISE FEEDBACK
//  Sta Dur Amp   OutCh
i 4 0.0 4.0 10000 1

// COMPRESSION CURVE

// FEEDBACK
//   Sta Dur PrAmp PstAmp Duty D-Tab Res Delay Fdbk C-Tab InCh OutCh
i 14 0   4   1     1      1    5     440 .02   1.4  6     1    3

// MIXER
//    Sta Dur Ch1 Gain Pan Ch2 Gain Pan
i 100 0   4   1   2    .5  3   2    .5

// CLEAR CHANNELS
//      Sta  Dur
i 110 0 4
</CsScore>
</CsoundSynthesizer>
