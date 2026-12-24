<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-harmoniser-modern.csd: Harmoniser with Feedback
// Steven Cook. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4097, 7, 1, 4096, 0)  // Ramp
Tab2@global:i = ftgen(2, 0, 4097, 7, 0, 512, 1, 1536, 1, 512, 0)  // Trapezoid window

instr 1                                 // Stereo Harmoniser with Cross Feedback

  levl:i = p4                           // Output level
  shift1:i = p5 / 120                   // L Shift in 1/100th semitones +/-
  idelay1:i = p6 / 1000                 // L Delay in ms
  ifdbk1:i = p7                         // L feedback
  shift2:i = p8 / 120                   // R Shift in 1/100th semitones +/-
  idelay2:i = p9 / 1000                 // R Delay in ms
  ifdbk2:i = p10                        // R feedback
  fdbkx:i = p11                         // X feedback
  idelay:i = p12 / 1000                 // Base delay time in ms
  mix:i = p13                           // Mix: 0=Dry 1=Harmonized
  imin:i = 1 / kr                       // Minimum delay
  p3 = p3 + idelay                      // Compensate for base delay
  afdbk1:a init 0                       // Initialize L feedback
  afdbk2:a init 0                       // Initialize R feedback

  inL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  inR:a = inL

  in1:a = inL + afdbk1 * ifdbk1 + afdbk2 * fdbkx
  in2:a = inR + afdbk2 * ifdbk2 + afdbk1 * fdbkx
  saw1:a = oscili:a(idelay, shift1, 1)  // L Saw 0 degrees
  saw2:a = oscili:a(idelay, shift1, 1, 0.5) // L Saw 180 degrees
  saw3:a = oscili:a(idelay, shift2, 1)  // R Saw 0 degrees
  saw4:a = oscili:a(idelay, shift2, 1, 0.5) // R Saw 180 degrees
  ax:a delayr imin + idelay             // Create delay line
  tap1:a = deltap3(imin + saw1)         // L Tap 1
  tap2:a = deltap3(imin + saw2)         // L Tap 2
  delayw in1                            // Write L input into delay
  ay:a delayr imin + idelay             // Create delay line
  tap3:a = deltap3(imin + saw3)         // R Tap 1
  tap4:a = deltap3(imin + saw4)         // R Tap 2
  delayw in2                            // Write R input into delay
  win1:a = oscili:a(1, shift1, 2)       // L Window 0 degrees
  win2:a = oscili:a(1, shift1, 2, 0.5)  // L Window 180 degrees
  win3:a = oscili:a(1, shift2, 2)       // R Window 0 degrees
  win4:a = oscili:a(1, shift2, 2, 0.5)  // R Window 180 degrees
  hrm1:a = tap1 * win1 + tap2 * win2    // Sum L taps
  hrm2:a = tap3 * win3 + tap4 * win4    // Sum R taps
  adelay1:a = delay(hrm1, idelay1)      // L Delay
  adelay2:a = delay(hrm2, idelay2)      // R Delay
  afdbk1 = adelay1                      // L feedback
  afdbk2 = adelay2                      // R feedback
  out1:a = hrm1 * mix + in1 * (1 - mix) // L mix
  out2:a = hrm2 * mix + in2 * (1 - mix) // R mix
  outs1 out1 * levl                     // L level and output
  outs2 out2 * levl                     // R level and output

endin
</CsInstruments>
<CsScore>
// f2 0 4097 7 0 2048 1 2048 0 ; Up/down ramp window

// Shift in +-1/100 semitones
// Delay and Base in ms
// Mix: 0=Dry 1=Harmomized

// L R
//  Strt Leng Levl Shift Delay Fdbk Shift Delay Fdbk Xfdbk Base Mix
i 1 0.00 36   1.00 1500  075   0.01 -500  080   0.02 0.50  50   0.60
e
</CsScore>
</CsoundSynthesizer>
