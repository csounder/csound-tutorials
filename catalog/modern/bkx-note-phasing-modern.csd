<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-note-phasing-modern.csd: Phasing on Each Note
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
Tab22@global:i = ftgen(22, 0, 16384, -17, 0, 0, 611, 1, 1050, 2)  // flute wavetables
Tab23@global:i = ftgen(23, 0, 64, -2, 24, 25, 4, 1.026, 26, 27, 4, 0.953, 28, 4, 4, 0.992)
Tab24@global:i = ftgen(24, 0, 4097, -9, 2, 0.260, 0, 3, 0.118, 0)
Tab25@global:i = ftgen(25, 0, 4097, -9, 4, 0.085, 0, 5, 0.017, 0, 6, 0.014, 0)
Tab26@global:i = ftgen(26, 0, 4097, -9, 2, 0.090, 0, 3, 0.078, 0)
Tab27@global:i = ftgen(27, 0, 4097, -9, 4, 0.010, 0, 5, 0.013, 0)
Tab28@global:i = ftgen(28, 0, 4097, -9, 2, 0.029, 0, 3, 0.011, 0)
Tab29@global:i = ftgen(29, 0, 16384, -17, 0, 0, 355, 1, 503, 2, 888, 3)  // oboe wavetables
Tab30@global:i = ftgen(30, 0, 64, -2, 31, 32, 33, 4.683, 34, 35, 36, 6.794, 37, 38, 39, 3.331, 40, 41, 4, 1.369)
Tab31@global:i = ftgen(31, 0, 4097, -9, 2, 0.929, 0, 3, 0.953, 0)
Tab32@global:i = ftgen(32, 0, 4097, -9, 4, 0.881, 0, 5, 1.443, 0, 6, 0.676, 0, 7, 0.257, 0)
Tab33@global:i = ftgen(33, 0, 4097, -9, 8, 0.198, 0, 9, 0.100, 0, 10, 0.081, 0, 11, 0.113, 0, 12, 0.049, 0, 13, 0.092, 0, 14, 0.071, 0, 15, 0.038, 0)
Tab34@global:i = ftgen(34, 0, 4097, -9, 2, 1.460, 0, 3, 2.713, 0)
Tab35@global:i = ftgen(35, 0, 4097, -9, 4, 1.360, 0, 5, 1.192, 0, 6, 0.615, 0, 7, 0.256, 0)
Tab36@global:i = ftgen(36, 0, 4097, -9, 8, 0.228, 0, 9, 0.320, 0, 10, 0.158, 0, 11, 0.063, 0, 12, 0.039, 0, 13, 0.062, 0, 14, 0.047)
Tab37@global:i = ftgen(37, 0, 4097, -9, 2, 1.386, 0, 3, 1.370, 0)
Tab38@global:i = ftgen(38, 0, 4097, -9, 4, 0.360, 0, 5, 0.116, 0, 6, 0.106, 0, 7, 0.201, 0)
Tab39@global:i = ftgen(39, 0, 4097, -9, 8, 0.037, 0, 9, 0.019, 0)
Tab40@global:i = ftgen(40, 0, 4097, -9, 2, 0.646, 0, 3, 0.034, 0)
Tab41@global:i = ftgen(41, 0, 4097, -9, 4, 0.136, 0, 5, 0.026, 0)

// phasnote.orc (in the noteffct subdirectory on the CD-ROM)

// instr 155 - general wavetable wind instrument with phasing
// instr 194 - global reverb

gseed@global:i = 0.5
gwtsin@global:i = 1
grev@global:a init 0
instr 155                                 // general wind instrument with phasing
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
  // p11 offset from the original frequency for phased signals
  // should be near zero (e.g., in the range of .01 - .08)
  // p12 phasing switch: 0=output original signal only (without phasing), 1=output phased signal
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
  off1:i = p11
  off2:i = 2 * off1
  off3:i = 3 * off1
  off4:i = 4 * off1
  iswitch:i = p12                         // switch between normal tone and phasing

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
  // ___________________________________________________________; wavetable lookup with phasing
  if iswitch > 0 goto dophasing
  awt1:a = oscili:a(mp1, kfreq, iwt1, phase)
  awt2:a = oscili:a(mp2, kfreq, iwt2, phase)
  awt3:a = oscili:a(mp3, kfreq, iwt3, phase)
  awt4:a = oscili:a(mp4, kfreq, iwt4, phase)
  goto finish

dophasing:
  wt1a:a = oscili:a(mp1, kfreq, iwt1, phase)
  wt1b:a = oscili:a(mp1, kfreq + off1, iwt1, phase)
  wt1c:a = oscili:a(mp1, kfreq + off2, iwt1, phase)
  wt1d:a = oscili:a(mp1, kfreq + off3, iwt1, phase)
  wt1e:a = oscili:a(mp1, kfreq + off4, iwt1, phase)
  wt1f:a = oscili:a(mp1, kfreq - off1, iwt1, phase)
  wt1g:a = oscili:a(mp1, kfreq - off2, iwt1, phase)
  wt1h:a = oscili:a(mp1, kfreq - off3, iwt1, phase)
  wt1i:a = oscili:a(mp1, kfreq - off4, iwt1, phase)
  awt1 = (wt1a + wt1b + wt1c + wt1d + wt1e + wt1f + wt1g + wt1h + wt1i) / 9

  wt2a:a = oscili:a(mp2, kfreq, iwt2, phase)
  wt2b:a = oscili:a(mp2, kfreq + off1, iwt2, phase)
  wt2c:a = oscili:a(mp2, kfreq + off2, iwt2, phase)
  wt2d:a = oscili:a(mp2, kfreq + off3, iwt2, phase)
  wt2e:a = oscili:a(mp2, kfreq + off4, iwt2, phase)
  wt2f:a = oscili:a(mp2, kfreq - off1, iwt2, phase)
  wt2g:a = oscili:a(mp2, kfreq - off2, iwt2, phase)
  wt2h:a = oscili:a(mp2, kfreq - off3, iwt2, phase)
  wt2i:a = oscili:a(mp2, kfreq - off4, iwt2, phase)
  awt2 = (wt2a + wt2b + wt2c + wt2d + wt2e + wt2f + wt2g + wt2h + wt2i) / 9

  wt3a:a = oscili:a(mp3, kfreq, iwt3, phase)
  wt3b:a = oscili:a(mp3, kfreq + off1, iwt3, phase)
  wt3c:a = oscili:a(mp3, kfreq + off2, iwt3, phase)
  wt3d:a = oscili:a(mp3, kfreq + off3, iwt3, phase)
  wt3e:a = oscili:a(mp3, kfreq + off4, iwt3, phase)
  wt3f:a = oscili:a(mp3, kfreq - off1, iwt3, phase)
  wt3g:a = oscili:a(mp3, kfreq - off2, iwt3, phase)
  wt3h:a = oscili:a(mp3, kfreq - off3, iwt3, phase)
  wt3i:a = oscili:a(mp3, kfreq - off4, iwt3, phase)
  awt3 = (wt3a + wt3b + wt3c + wt3d + wt3e + wt3f + wt3g + wt3h + wt3i) / 9

  wt4a:a = oscili:a(mp4, kfreq, iwt4, phase)
  wt4b:a = oscili:a(mp4, kfreq + off1, iwt4, phase)
  wt4c:a = oscili:a(mp4, kfreq + off2, iwt4, phase)
  wt4d:a = oscili:a(mp4, kfreq + off3, iwt4, phase)
  wt4e:a = oscili:a(mp4, kfreq + off4, iwt4, phase)
  wt4f:a = oscili:a(mp4, kfreq - off1, iwt4, phase)
  wt4g:a = oscili:a(mp4, kfreq - off2, iwt4, phase)
  wt4h:a = oscili:a(mp4, kfreq - off3, iwt4, phase)
  wt4i:a = oscili:a(mp4, kfreq - off4, iwt4, phase)
  awt4 = (wt4a + wt4b + wt4c + wt4d + wt4e + wt4f + wt4g + wt4h + wt4i) / 9

finish:
  sig:a = (awt1 + awt2 + awt3 + awt4) * amp / norm
  filt:a = tone(sig, brite)               // lowpass filter for brightness control
  sig = balance(filt, sig)
  grev = grev + sig                       // send signal to global reverberator
  // out     asig                                      ; DO NOT OUTPUT asig
endin

instr 194                                 // global reverberation instrument
  // parameters
  // p4 reverb time
  // p5 % of reverb relative to source signal
  // p6 gain to control the final amplitude of the signal
  dur:i = p3
  revtime:i = p4                          // set duration of reverb time
  ireverb:i = p5                          // percent for reverberated signal
  igain:i = p6                            // gain for the final signal amplitude
  ireverb = (ireverb > 0.99 ? 0.99 : ireverb) // check limit
  ireverb = (ireverb < 0 ? 0 : ireverb)   // check limit
  acoustic:i = 1 - ireverb                // percent for acoustic signal
  p3 = p3 + revtime + 0.1                 // lengthen p3 to include reverb time

  ac1:a = comb(grev, revtime, 0.0297)
  ac2:a = comb(grev, revtime, 0.0371)
  ac3:a = comb(grev, revtime, 0.0411)
  ac4:a = comb(grev, revtime, 0.0437)
  acomb:a = ac1 + ac2 + ac3 + ac4
  ap1:a = alpass(acomb, 0.09683, 0.005)
  rev:a = alpass(ap1, 0.03292, 0.0017)
  aout:a = (acoustic * grev) + (ireverb * rev) // mix the signal
  outall aout * igain                     // attenuate and output the signal
  grev = 0                                // set garev to 0 to prevent feedback
endin
</CsInstruments>
<CsScore>
// phasnote.sco (in the noteffct subdirectory on the CD-ROM)
// note-specific phasing example (with flute and oboe)

t0 100
// flute timbre
// P1  p2     p3  p4   p5      p6    p7    p8   p9 10 p11    12
//    start  dur amp  Hertz   vibr  att   dec   br in offset sw
i 155 1.000  35  .354 558.080 1.000 0.230 0.100 5  2  .05    1
i 155 5.000  20  .443 279.040 1.000 0.230 0.100 5  2  .04    1
i 155 20.000 15  .443 837.120 1.000 0.230 0.100 5  2  .07    1
i 155 26.000 26  .443 697.600 1.000 0.230 0.100 5  2  .025   1
i 155 26.100 23  .443 976.640 1.000 0.230 0.100 5  2  .03    1
// reverb
// p1  p2    p3  p4      p5     p6
//    start dur revtime %revrb gain
i 194 0.500 53  1.5     .05    1.0
s

// oboe timbre
// P1  p2     p3  p4   p5      p6    p7    p8   p9 10 p11    12
//    start dur     amp  Hertz   vibr  att   dec   br in offset sw
i 155 1.000 12.1667 .354 558.080 1.000 0.230 0.100 5  3  .05    1
i 155 5.000 8.16667 .443 279.040 1.000 0.230 0.100 5  3  .04    1
// reverb
// p1  p2    p3  p4      p5     p6
//    start dur     revtime %revrb gain
i 194 0.500 12.6667 1.5     1.0    .1
end
</CsScore>
</CsoundSynthesizer>
