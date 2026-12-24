<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-freqshift-modern.csd: Stereo Frequency Shifter
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 8193, 7, 0, 2048, -1, 4096, 1, 2048, 0)  // Triangle
Tab3@global:i = ftgen(3, 0, 8193, 7, -1, 8192, 1)  // Ramp Up
Tab4@global:i = ftgen(4, 0, 8193, 7, 1, 8192, -1)  // Ramp Down

instr 1                                    // Stereo Frequency Shifter with delays
  setksmps 1

  levl:i = p4                              // Output level
  shftl:i = p5                             // L shift (Hz)
  shftr:i = p6                             // R shift (Hz)
  depth:i = p7 / 2                         // LFO depth (Hz)
  rate1:i = p8                             // L LFO rate (Hz)
  rate2:i = p9                             // R LFO rate (Hz)
  phse:i = p10                             // R LFO phase
  wave:i = p11                             // LFO waveform
  fdbk:i = p12                             // Feedback
  dell:i = p13 / 1000                      // L delay time (ms)
  delr:i = p14 / 1000                      // R delay time (ms)
  fdel:i = p15                             // Delay feedback
  xfdel:i = p16                            // Delay cross-feedback
  mix:i = p17                              // Mix: 0=Input 1=Output
  feedl:a init 0                           // L feedback initialize
  feedr:a init 0                           // R feedback initialize
  fdell:a init 0                           // L delay initialize
  fdelr:a init 0                           // R delay initialize

  // al, ar   soundin  "beat1.aif"
  al:a = soundin("guitar.aif")
  ar:a = al

  lfol:k = oscili:k(depth, rate1, wave)    // l LFO
  lfol = lfol + depth                      // Make unipolar
  lfor:k = oscili:k(depth, rate2, wave)    // r LFO
  lfor = lfor + depth                      // Make unipolar
  a1l:a, a2l:a hilbert al + feedl + fdell  // L hilbert transform
  a1r:a, a2r:a hilbert ar + feedr + fdelr  // R hilbert transform
  sinl:a = oscili:a(1, shftl + lfol, 1)    // L sine
  cosl:a = oscili:a(1, shftl + lfol, 1, 0.25) // L cosine
  sinr:a = oscili:a(1, shftr + lfor, 1)    // R sine
  cosr:a = oscili:a(1, shftr + lfor, 1, 0.25) // R cosine
  shiftl:a = (a1l * cosl + a2l * sinl) * 0.8 // L shift
  shiftr:a = (a1r * cosr + a2r * sinr) * 0.8 // R shift
  feedl = shiftl * fdbk                    // L shift feedback
  feedr = shiftr * fdbk                    // R shift feedback
  delayl:a = delay(shiftl, dell)           // L Delay
  adelayr:a = delay(shiftr, delr)          // R delay
  fdell = delayl * fdel + delayl * xfdel   // L Delay feedback
  fdelr = adelayr * fdel + adelayr * xfdel // R Delay feedback
  outl:a = shiftl * mix + al * (1 - mix)   // L mix
  outr:a = shiftr * mix + ar * (1 - mix)   // R mix
  outs1 outl * levl                        // L output
  outs2 outr * levl                        // R output

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl ShftL ShftR Depth RateL RateR Phase Wave Fdbk DelL DelR Fdbk XFdbk Mix
i 1 0.00 5.91 0.90 0.16  -0.16 0.00  1.00  1.00  0.50  01   0.75 1000 1000 0.00 0.00  1.00
e
</CsScore>
</CsoundSynthesizer>
