<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ckc-piccolo-ratios-modern.csd: A Scale of Whole-Number Ratios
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
Tab11@global:i = ftgen(11, 0, 16384, -17, 0, 0, 843, 1, 1202, 2, 1696, 3, 2400, 4)  // piccolo wavetables
Tab12@global:i = ftgen(12, 0, 64, -2, 13, 14, 15, .990, 16, 17, 4, .89, 18, 19, 4, .941, 20, 4, 4, .99, 21, 4, 4, .996)
Tab13@global:i = ftgen(13, 0, 8193, -9, 2, 0.151, 0, 3, 0.234, 0)
Tab14@global:i = ftgen(14, 0, 8193, -9, 4, 0.145, 0, 5, 0.039, 0, 6, 0.022, 0, 7, 0.014, 0)
Tab15@global:i = ftgen(15, 0, 8193, -9, 8, 0.012, 0, 9, 0.022, 0)
Tab16@global:i = ftgen(16, 0, 8193, -9, 2, 0.078, 0, 3, 0.159, 0)
Tab17@global:i = ftgen(17, 0, 8193, -9, 4, 0.039, 0, 5, 0.028, 0)
Tab18@global:i = ftgen(18, 0, 8193, -9, 2, 0.040, 0, 3, 0.079, 0)
Tab19@global:i = ftgen(19, 0, 8193, -9, 4, 0.020, 0, 5, 0.012, 0)
Tab20@global:i = ftgen(20, 0, 8193, -9, 2, 0.030, 0, 3, 0.015, 0)
Tab21@global:i = ftgen(21, 0, 8193, -9, 2, 0.019, 0, 3, 0.009, 0)

// custom.orc - general wavetable wind instrument with custom pitch in Octave.Pitch Class
// (in the pitch subdirectory on the CD-ROM)

gseed@global:i = 0.5
gwtsin@global:i = 1
grev@global:a init 0
instr 7                                                   // general wind instrument with custom pitch in Octave.Pitch Class
  // parameters
  // p4 overall amplitude scaling factor
  // p5 custom pitch in Octave.Pitch Class
  // p6 percent vibrato depth, recommended values in range [0, 1]
  // 0 = no vibrato, 1 = 1% vibrato depth
  // p7 attack time in seconds, recommended values in range [.03, .1]
  // p8 decay time in seconds, recommended values in range [.04, .2]
  // p9 overall brightness / filter cutoff factor
  // 1 -> least bright / lowest filter cutoff frequency (40 Hz)
  // 9 -> brightest / highest filter cutoff frequency (10,240Hz)
  // p10 wind instrument number (1 = piccolo, 2 = flute, etc.)
  // ___________________________________________________________; initial variables
  dur:i = p3                                              // duration
  amp:i = p4                                              // overall amplitude scaling factor
  ipitch:i = frac(p5)                                     // fractional part from octave.pitch class
  oct:i = int(p5)                                         // integer part from octave.pitch class
  vibfac:i = p6                                           // percent vibrato depth
  att:i = p7                                              // attack time
  dec:i = p8                                              // decay time
  brite:i = tablei:i(p9, 2)                               // lowpass filter cutoff frequency
  tablno:i = table:i(p10, 3)                              // select first wavetable number for this
  // instrument (in table 3)
  // octave
  ifreq:i = 0
  ifreq = (oct=4 ? 16.35 : ifreq)                         // C0
  ifreq = (oct=5 ? 32.7 : ifreq)                          // C1
  ifreq = (oct=6 ? 65.4 : ifreq)                          // C2
  ifreq = (oct=7 ? 130.8 : ifreq)                         // C3
  ifreq = (oct=8 ? 261.6 : ifreq)                         // C4
  ifreq = (oct=9 ? 523.2 : ifreq)                         // C5
  ifreq = (oct=10 ? 1046.4 : ifreq)                       // C6
  ifreq = (oct=11 ? 2092.8 : ifreq)                       // C7
  ifreq = (oct=12 ? 4185.6 : ifreq)                       // C8
  ifreq = (oct=13 ? 8371.2 : ifreq)                       // C9

  // pitch (1/1 is the default)
  ifreq = (ipitch >= 0.005 && ipitch < 0.015 ? ifreq * 1.0667 : ifreq) // 16/15
  ifreq = (ipitch >= 0.015 && ipitch < 0.025 ? ifreq * 1.125 : ifreq) // 9/8
  ifreq = (ipitch >= 0.025 && ipitch < 0.035 ? ifreq * 1.2 : ifreq) // 6/5
  ifreq = (ipitch >= 0.035 && ipitch < 0.045 ? ifreq * 1.25 : ifreq) // 5/4
  ifreq = (ipitch >= 0.045 && ipitch < 0.055 ? ifreq * 1.3333 : ifreq) // 4/3
  ifreq = (ipitch >= 0.055 && ipitch < 0.065 ? ifreq * 1.4 : ifreq) // 7/5
  ifreq = (ipitch >= 0.065 && ipitch < 0.075 ? ifreq * 1.5 : ifreq) // 3/2
  ifreq = (ipitch >= 0.075 && ipitch < 0.085 ? ifreq * 1.6 : ifreq) // 8/5
  ifreq = (ipitch >= 0.085 && ipitch < 0.095 ? ifreq * 1.6667 : ifreq) // 5/3
  ifreq = (ipitch >= 0.095 && ipitch < 0.105 ? ifreq * 1.8 : ifreq) // 9/5
  ifreq = (ipitch >= 0.105 && ipitch < 0.115 ? ifreq * 1.875 : ifreq) // 15/8

  ivibd:i = abs(vibfac * ifreq / 100.0)                   // calculate vibrato depth relative to fundamental freq

  sus:i = dur - att - dec - 0.005                         // sustain time
  vibr1:i = 2.5 + gseed
  gseed = frac(gseed * 105.947)
  vibr2:i = 4.5 + gseed
  gseed = frac(gseed * 105.947)
  phase:i = gseed                                         // use same phase for all wavetables
  gseed = frac(gseed * 105.947)
  // ___________________________________________________________; range-specific variables
  range:i = table:i(ifreq, tablno)                        // frequency range of current note
  tabl2:i = tablno + 1
  iwt1:i = 1                                              // wavetable numbers
  iwt2:i = table:i((range * 4), tabl2)
  iwt3:i = table:i((range * 4) + 1, tabl2)
  iwt4:i = table:i((range * 4) + 2, tabl2)
  norm:i = table:i((range * 4) + 3, tabl2)                // normalization factor
  // ___________________________________________________________; vibrato block
  kvibd:k = linseg:k(0.1, 0.8 * dur, 1, 0.2 * dur, 0.7)   // vibrato
  kvibd = kvibd * ivibd                                   // vibrato depth
  vibrat:k = linseg:k(vibr1, dur, vibr2)                  // time-varying vibrato rate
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
  filt:a = tone(sig, brite)                               // lowpass filter for brightness control
  sig = balance(filt, sig)
  grev = grev + sig                                       // send signal to global reverberator
  // out     asig                                      ; DO NOT OUTPUT asig
endin

instr 194                                                 // global reverberation instrument
  // parameters
  // p4 reverb time
  // p5 % of reverb relative to source signal
  // p6 gain to control the final amplitude of the signal
  dur:i = p3
  revtime:i = p4                                          // set duration of reverb time
  ireverb:i = p5                                          // percent for reverberated signal
  igain:i = p6                                            // gain for the final signal amplitude
  ireverb = (ireverb > 0.99 ? 0.99 : ireverb)             // check limit
  ireverb = (ireverb < 0 ? 0 : ireverb)                   // check limit
  acoustic:i = 1 - ireverb                                // percent for acoustic signal
  p3 = p3 + revtime + 0.1                                 // lengthen p3 to include reverb time

  ac1:a = comb(grev, revtime, 0.0297)
  ac2:a = comb(grev, revtime, 0.0371)
  ac3:a = comb(grev, revtime, 0.0411)
  ac4:a = comb(grev, revtime, 0.0437)
  acomb:a = ac1 + ac2 + ac3 + ac4
  ap1:a = alpass(acomb, 0.09683, 0.005)
  rev:a = alpass(ap1, 0.03292, 0.0017)
  aout:a = (acoustic * grev) + (ireverb * rev)            // mix the signal
  outall aout * igain                                     // attenuate and output the signal
  grev = 0                                                // set garev to 0 to prevent feedback
endin
</CsInstruments>
<CsScore>
// artic.sco - use with season.orc (in the season subdirectory on the CD-ROM)

// artic.sco - use with season.orc (in the season subdirectory on the CD-ROM)

// score written for this library
// a scale of whole-number ratios, then a melody in it
i 7   0     .5    .244 9.00  0  .05 .08 9 1
i 7   0.45  .5    .244 9.01  0  .05 .08 9 1
i 7   0.9   .5    .244 9.02  0  .05 .08 9 1
i 7   1.35  .5    .244 9.03  0  .05 .08 9 1
i 7   1.8   .5    .244 9.04  0  .05 .08 9 1
i 7   2.25  .5    .244 9.05  0  .05 .08 9 1
i 7   2.7   .5    .244 9.06  0  .05 .08 9 1
i 7   3.15  .5    .244 9.07  0  .05 .08 9 1
i 7   3.6   .5    .244 9.08  0  .05 .08 9 1
i 7   4.05  .5    .244 9.09  0  .05 .08 9 1
i 7   4.5   .5    .244 9.10  0  .05 .08 9 1
i 7   4.95  .5    .244 9.11  0  .05 .08 9 1
i 7   5.4   .5    .244 10.00 0  .05 .08 9 1
i 7   6.25  0.525 .244 9.07  .5 .05 .1  9 1
i 7   6.75  0.525 .244 9.04  .5 .05 .1  9 1
i 7   7.25  0.525 .244 9.00  .5 .05 .1  9 1
i 7   7.75  0.525 .244 9.04  .5 .05 .1  9 1
i 7   8.25  1.05  .244 9.07  .5 .05 .1  9 1
i 7   9.25  0.525 .244 9.06  .5 .05 .1  9 1
i 7   9.75  0.525 .244 9.07  .5 .05 .1  9 1
i 7   10.25 1.05  .244 9.10  .5 .05 .1  9 1
i 7   11.25 0.525 .244 9.09  .5 .05 .1  9 1
i 7   11.75 0.525 .244 9.07  .5 .05 .1  9 1
i 7   12.25 1.68  .244 10.00 .5 .05 .1  9 1
i 194 0     13.85 1    .1    1
e
</CsScore>
</CsoundSynthesizer>
