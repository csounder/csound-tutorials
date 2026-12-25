<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-wind-echo-modern.csd: Wind Instrument and Echo
// Andrew Horner and Lydia Ayers. From The Csound Catalog: Cooking with Csound, by Horner and Ayers. Modern (Csound 7) style.
// From the book Cooking with Csound by Horner and Ayers (A-R Editions): https://www.areditions.com/horner-cooking-with-csound-das018.html

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, -9, 1, 1.000, 0)  // sine wave
Tab2@global:i = ftgen(2, 0, 16, -2, 40, 40, 80, 160, 320, 640, 1280, 2560, 5120, 10240, 10240)  // filter cutoff table
Tab3@global:i = ftgen(3, 0, 64, -2, 0, 11, 22, 29, 42, 57, 76, 93, 111, 131, 152, 171, 191, 211, 239, 258, 275, 297, 311)  // instr wt# table
Tab4@global:i = ftgen(4, 0, 5, -9, 1, 0.0, 0)  // zero-amp sine wave
Tab275@global:i = ftgen(275, 0, 2048, -17, 0, 0, 85, 1, 114, 2, 153, 3, 204, 4, 272, 5, 364, 6, 486, 7)  // horn wavetables
Tab276@global:i = ftgen(276, 0, 64, -2, 277, 278, 279, 52.476, 280, 281, 282, 18.006, 283, 284, 285, 11.274, 286, 287, 288, 6.955, 289, 290, 291, 2.260, 292, 293, 4, 1.171, 294, 295, 4, 1.106, 296, 4, 4, 1.019)
Tab277@global:i = ftgen(277, 0, 4097, -9, 2, 6.236, 0, 3, 12.827, 0)
Tab278@global:i = ftgen(278, 0, 4097, -9, 4, 21.591, 0, 5, 11.401, 0, 6, 3.570, 0, 7, 2.833, 0)
Tab279@global:i = ftgen(279, 0, 4097, -9, 8, 3.070, 0, 9, 1.053, 0, 10, 0.773, 0, 11, 1.349, 0, 12, 0.819, 0, 13, 0.369, 0, 14, 0.362, 0, 15, 0.165, 0, 16, 0.124, 0, 18, 0.026, 0, 19, 0.042, 0)
Tab280@global:i = ftgen(280, 0, 4097, -9, 2, 3.236, 0, 3, 6.827, 0)
Tab281@global:i = ftgen(281, 0, 4097, -9, 4, 5.591, 0, 5, 2.401, 0, 6, 1.870, 0, 7, 0.733, 0)
Tab282@global:i = ftgen(282, 0, 4097, -9, 8, 0.970, 0, 9, 0.553, 0, 10, 0.373, 0, 11, 0.549, 0, 12, 0.319, 0, 13, 0.119, 0, 14, 0.092, 0, 15, 0.045, 0, 16, 0.034, 0)
Tab283@global:i = ftgen(283, 0, 4097, -9, 2, 5.019, 0, 3, 4.281, 0)
Tab284@global:i = ftgen(284, 0, 4097, -9, 4, 2.091, 0, 5, 1.001, 0, 6, 0.670, 0, 7, 0.233, 0)
Tab285@global:i = ftgen(285, 0, 4097, -9, 8, 0.200, 0, 9, 0.103, 0, 10, 0.073, 0, 11, 0.089, 0, 12, 0.059, 0, 13, 0.029, 0)
Tab286@global:i = ftgen(286, 0, 4097, -9, 2, 4.712, 0, 3, 1.847, 0)
Tab287@global:i = ftgen(287, 0, 4097, -9, 4, 0.591, 0, 5, 0.401, 0, 6, 0.270, 0, 7, 0.113, 0)
Tab288@global:i = ftgen(288, 0, 4097, -9, 8, 0.060, 0, 9, 0.053, 0, 10, 0.023, 0)
Tab289@global:i = ftgen(289, 0, 4097, -9, 2, 1.512, 0, 3, 0.247, 0)
Tab290@global:i = ftgen(290, 0, 4097, -9, 4, 0.121, 0, 5, 0.101, 0, 6, 0.030, 0, 7, 0.053, 0)
Tab291@global:i = ftgen(291, 0, 4097, -9, 8, 0.030, 0)
Tab292@global:i = ftgen(292, 0, 4097, -9, 2, 0.412, 0, 3, 0.087, 0)
Tab293@global:i = ftgen(293, 0, 4097, -9, 4, 0.071, 0, 5, 0.021, 0)
Tab294@global:i = ftgen(294, 0, 4097, -9, 2, 0.309, 0, 3, 0.067, 0)
Tab295@global:i = ftgen(295, 0, 4097, -9, 4, 0.031, 0)
Tab296@global:i = ftgen(296, 0, 4097, -9, 2, 0.161, 0, 3, 0.047, 0)

// echo.orc (in the global subdirectory on the CD-ROM)

// instr 79 - general wind instrument going to echo
// instr 179 - global ech

gseed@global:i = 0.5
gwtsin@global:i = 1
gecho@global:a init 0
instr 79                                  // general wind instrument going to echo
  // parameters
  // p4 overall amplitude scaling factor
  // p5 pitch in Hertz
  // p6 percent vibrato depth, recommended values in range [0, 1]
  // 0 = no vibrato, 1 = 1% vibrato depth
  // p7 attack time in seconds, recommended values in range [.03, .1]
  // p8 decay time in seconds, recommended values in range [.04, .2]
  // p9 overall brightness / filter cutoff factor
  // 1 -> least bright / lowest filter cutoff frequency (40 Hz)
  // 9 -> brightest / highest filter cutoff frequency (10,240Hz)
  // p10 wind instrument number (1 = piccolo, 2 = flute, etc.)
  // ___________________________________________________________; initial variables
  dur:i = p3                              // duration
  amp:i = p4                              // overall amplitude scaling factor
  ifreq:i = p5                            // pitch in Hertz
  ivibd:i = abs(p6 * ifreq / 100.0)       // vibrato depth relative to fund. freq
  att:i = p7                              // attack time
  dec:i = p8                              // decay time
  brite:i = tablei:i(p9, 2)               // lowpass filter cutoff frequency
  tablno:i = table:i(p10, 3)              // select first wavetable number for this
  // instrument (in table 3)
  sus:i = dur - att - dec - 0.005         // sustain time
  vibr1:i = 2.5 + gseed
  gseed = frac(gseed * 105.947)
  vibr2:i = 4.5 + gseed
  gseed = frac(gseed * 105.947)
  phase:i = gseed                         // use same phase for all wavetables
  gseed = frac(gseed * 105.947)
  // ___________________________________________________________; range-specific variables
  range:i = table:i(ifreq, tablno)        // frequency range of current note
  tabl2:i = tablno + 1
  iwt1:i = 1                              // wavetable numbers
  iwt2:i = table:i((range * 4), tabl2)
  iwt3:i = table:i((range * 4) + 1, tabl2)
  iwt4:i = table:i((range * 4) + 2, tabl2)
  norm:i = table:i((range * 4) + 3, tabl2) // normalization factor
  // ___________________________________________________________; vibrato block
  kvibd:k = linseg:k(0.1, 0.8 * dur, 1, 0.2 * dur, 0.7) // vibrato
  kvibd = kvibd * ivibd                   // vibrato depth
  vibrat:k = linseg:k(vibr1, dur, vibr2)  // time-varying vibrato rate
  vib:k = oscil:k(kvibd, vibrat, 1)
  kfreq:k = ifreq + vib
  // ___________________________________________________________; amplitude envelopes
  mp1:a = linseg:a(0, 0.001, 0, 0.5 * att, 0.5, 0.5 * att, 0.9, 0.5 * sus, 1, 0.5 * sus, 0.9, 0.5 * dec, 0.3, 0.5 * dec, 0, 1, 0)
  mp2:a = mp1 * mp1
  mp3:a = mp2 * mp1
  mp4:a = mp3 * mp1
  // ___________________________________________________________; wavetable lookup
  awt1:a = oscili:a(mp1, kfreq, iwt1, phase)
  awt2:a = oscili:a(mp2, kfreq, iwt2, phase)
  awt3:a = oscili:a(mp3, kfreq, iwt3, phase)
  awt4:a = oscili:a(mp4, kfreq, iwt4, phase)
  sig:a = (awt1 + awt2 + awt3 + awt4) * amp / norm
  filt:a = tone(sig, brite)               // lowpass filter for brightness control
  sig = balance(filt, sig)
  gecho = gecho + sig                     // send signal to global echo
  // out     asig                                      ; DO NOT OUTPUT asig
endin

instr 179                                 // global echo (multiple echos)
  // parameters
  // p4 amplitude scaler for echos    amount each echo is attenuated
  // p5 echo time                     should be greater than 40ms to be heard as a discrete echo

  feedback:i = p4                         // amplitude scalar for echos
  feedback = (feedback < 0 ? 0 : feedback)
  feedback = (feedback > 0.999 ? 0.999 : feedback)
  echo:i = p5                             // echo time
  echo = (echo < 1 / kr ? 1 / kr : echo)
  p3 = p3 + echo * log(0.0001) / log(feedback) // extend duration to avoid echo cutoff
  sig:a = gecho

  adelay:a delayr echo
  // add any custom feedback modifications (e.g. lowpass filtering) to adelay here
  source:a = gecho + feedback * adelay
  delayw source
  sig = sig + adelay                      // add echo signal
  outall sig
  gecho = 0
endin
</CsInstruments>
<CsScore>
// echo.sco (in the global subdirectory on the CD-ROM)

// P1   p2      p3     p4     p5        p6      p7     p8      p9     p10
//   start  dur  amp  Hertz   vibr  attk dec   br inst
i 79 1.000  .25  .305 558.080 1.000 0.10 0.100 5  16  // with echo
i 79 5.000  .35  .305 279.040 1.000 0.17 0.100 5  16
i 79 7.000  .25  .305 837.120 1.000 0.10 0.100 5  16
i 79 9.000  .25  .305 697.600 1.000 0.10 0.100 5  16
i 79 13.000 3.00 .305 976.640 1.000 0.13 0.100 5  16

// [four-second break between notes - the 16-second duration of i179 (plus echotime) ends before next note]

i 79 20.00 3.00 .381 976.640 1.000 0.13 0.100 5 16  // no sound! (i179 off)

//                     amp     echo
//    start dur scale time
i 179 1.0   15  .5    .2  // echo
end
</CsScore>
</CsoundSynthesizer>
