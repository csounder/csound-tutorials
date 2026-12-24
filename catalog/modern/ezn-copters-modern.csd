<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ezn-copters-modern.csd: Two Helicopters and an Echo
// Hans Mikelson. From The Csound Catalog: The Csound Ezine. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, -7, 2, 128, 8, 128, 16, 128, 20, 128, 30, 128, 35, 128, 20, 128, 35, 128, 2)
Tab3@global:i = ftgen(3, 0, 1024, -7, 30, 256, 10, 128, 8, 256, 6, 128, 2, 256, 1)

// Copter
// Coded by Hans Mikelson April 2001
zakinit 50, 50                                            // Initialize the zak system

// Copter
instr 10

  dur:i = p3                                              // Duration
  iamp:i = p4                                             // Amplitude
  rtab:i = p5                                             // Rate table
  fcd:i = p6                                              // Fco depth
  phf:i = p7                                              // Fco phase
  iphs:i = p8                                             // Separation phase
  iq:i = p9                                               // Resonance
  imode:i = p10                                           // Low pass/High pass
  ibf:i = p11                                             // Base frequency
  outchl:i = p12
  outchr:i = p13

  anz:a = pinkish(1)

  kamp:k = linseg:k(0, dur * 0.25, iamp, dur * 0.5, iamp, dur * 0.25, 0) // Amp envelope

  krt:k = oscili:k(1, 1 / dur, rtab)                      // Controls modulation frequency
  sin1l:a = oscili:a(1, krt, 1, 0.5 + phf)                // Sine 1 is for filter Fco
  sin2l:a = oscili:a(1, krt / 2, 1)                       // Sine 2 is for amplitude modulation
  rezl:a = rezzy(anz, (sin1l + 1) * fcd * krt + ibf, iq, imode) // Make sine positive add base fqc
  outl:a = rezl * sin2l * 2                               // Modulate amplitude

  sin1r:a = oscili:a(1, krt, 1, 0.25 + phf)               // Controls modulation frequency
  sin2r:a = oscili:a(1, krt / 2, 1, 0.25)                 // Sine 1 is for filter Fco
  rezr:a = rezzy(anz, (sin1r + 1) * fcd * krt + ibf, iq, imode) // Make sine positive add base fqc
  outr:a = rezr * sin2r * 2                               // Modulate amplitude

  outs (outl * kamp) / 39961, (outr * kamp) / 39961       // Output the result

  zaw outl, outchl
  zaw outr, outchr

endin

// Copter 2
instr 11

  dur:i = p3                                              // Duration
  iamp:i = p4                                             // Amplitude
  rtab:i = p5                                             // Rate table
  fcd:i = p6                                              // Fco depth
  phf:i = p7                                              // Fco phase
  iphs:i = p8                                             // Separation phase
  iq:i = p9                                               // Resonance
  imode:i = p10                                           // Low pass/High pass
  ibf:i = p11                                             // Base frequency
  outchl:i = p12
  outchr:i = p13
  ramp:i = p14                                            // Fade in and out time
  hma:i = p15                                             // Hum amplitude

  anz:a = pinkish(1)

  kamp:k = linseg:k(0, dur * ramp, 1, dur * (1 - 2 * ramp), 1, dur * ramp, 0) // Amp envelope

  krt:k = oscili:k(1, 1 / dur, rtab)                      // Controls modulation frequency
  sin1l:a = oscili:a(1, krt, 1, 0.5 + phf)                // Sine 1 is for filter Fco
  sin2l:a = oscili:a(1, krt / 2, 1)                       // Sine 2 is for amplitude modulation
  rezl:a = rezzy(anz, (sin1l + 1) * fcd * krt + ibf, iq, imode) // Make sine positive add base fqc

  sin3l:a = oscili:a(1, 0.01 * krt, 1)
  shpl:a = 1 - tanh((sin1l + sin3l * 0.8) * 10)

  outl:a = rezl * sin2l * shpl                            // Modulate amplitude
  huml:a = buthp((shpl - 1) * hma, 20)                    // Take out DC

  sin1r:a = oscili:a(1, krt, 1, 0.25 + phf)               // Controls modulation frequency
  sin2r:a = oscili:a(1, krt / 2, 1, 0.25)                 // Sine 1 is for filter Fco
  rezr:a = rezzy(anz, (sin1r + 1) * fcd * krt + ibf, iq, imode) // Make sine positive add base fqc

  sin3r:a = oscili:a(1, 0.01 * krt, 1, phf)
  shpr:a = 1 - tanh((sin1r + sin3r * 0.8) * 10)

  outr:a = rezr * sin2r * shpr                            // Modulate amplitude
  humr:a = buthp((shpr - 1) * hma, 20)                    // Take out DC

  outs ((outl + humr) * kamp * iamp) / 39961, ((outr + huml) * kamp * iamp) / 39961 // Output the result

  zaw (outl + humr) * kamp, outchl
  zaw (outr + huml) * kamp, outchr

endin

// Simple Flanger
instr 50

  dur:i = p3                                              // Duration
  amp:i = p4                                              // Amplitude
  dpth:i = p5                                             // Depth
  rate:i = p6                                             // Rate
  fdbk:i = p7                                             // Feedback
  phas:i = p8                                             // L-R Phase difference
  imin:i = 0.1                                            // Minimum delay time
  iinch:i = p9                                            // Input channel

  offst:i = imin + dpth                                   // Offset

  outl:a init 0                                           // Need to initialize these
  outr:a init 0                                           // for the feedback path.

  dclk:k = linseg:k(0, 0.002, 1, dur - 0.004, 1, 0.002, 0) // Declick

  // asig rand iamp  ; Just a simple random number

  sig:a = zar(iinch)                                      // Read the input channel
  sig = sig * amp

  lfol:a = oscil:a(dpth, rate, 1)                         // Left LFO
  lfor:a = oscil:a(dpth, rate, 1, phas)                   // Right LFO

  del:a = delay(sig, offst / 1000)                        // Delay the original signal

  dell:a = vdelay3(sig + outl * fdbk, lfol + offst, offst * 2) // Delay left
  delr:a = vdelay3(sig + outr * fdbk, lfor + offst, offst * 2) // Delay right

  outl = del + dell
  outr = del + delr

  outs (dclk * dell * 0.5) / 39961, (dclk * delr * 0.5) / 39961 // Generate the sound

endin
</CsInstruments>
<CsScore>
//   Sta Dur Amp   FqcTab FcoDpth FcoPhs SepPhs Q LP/HP BaseFco OutChL OutChR Ramp HumAmp
i 11 0.0 40  25000 2      50      0      .25    5 0     60      1      2      .05  .3
i 11 0.0 40  2500  2      50      0      .25    5 1     300     3      4      .05  .2

// Flanger
//   Sta Dur Amp   Depth Rate Fdback Phase InCh
i 50 0   40  -7000 1     .05  .7     .25   1
i 50 0   40  -7000 1     .05  .7     .25   2
i 50 0   40  -2500 1     .05  .6     .25   3
i 50 0   40  -2500 1     .05  .6     .25   4
</CsScore>
</CsoundSynthesizer>
