<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ckc-articulations-modern.csd: Five Ways to Shape a Note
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

// season.orc (in the season subdirectory on the CD-ROM)

// instr 15  - wind.orc instrument - used in grace.sco
// instr 102 - articulation instrument
// instr 107 - dynamic levels and beat scaling instrument
// instr 103 - instrument with dynamic changes
// instr 104 - slur instrument
// instr 105 - trill instrument
// instr 106 - tremolo instrument
// instr 194 - reverb

gbaseamp@global:i = 1000                 // global base amplitudefor pp (i107)
gampfact@global:i = 1.5                  // global amplitude scaling factor (i107)
gbeatsc@global:i = 0.9                   // global beat scaling factor (i107)
gseed@global:i = 0.5
gwtsin@global:i = 1
grev@global:a init 0
instr 102                                // general wavetable wind instrument with articulation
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
  // p11 articulation type (0=sustain, 1=cresc, 2=decr, 3=fp, 4=swell)
  // ___________________________________________________________; initial variables
  dur:i = p3                             // duration
  amp:i = p4                             // overall amplitude scaling factor
  ifreq:i = p5                           // pitch in Hertz
  ivibd:i = abs(p6 * ifreq / 100.0)      // vibrato depth relative to fund. freq
  att:i = p7                             // attack time
  dec:i = p8                             // decay time
  brite:i = tablei:i(p9, 2)              // lowpass filter cutoff frequency
  tablno:i = table:i(p10, 3)             // select first wavetable number for this
  // instrument (in table 3)
  artic:i = p11                          // articulation type
  sus:i = dur - att - dec - 0.005        // sustain time
  vibr1:i = 2.5 + gseed
  gseed = frac(gseed * 105.947)
  vibr2:i = 4.5 + gseed
  gseed = frac(gseed * 105.947)
  phase:i = gseed                        // use same phase for all wavetables
  gseed = frac(gseed * 105.947)
  // ___________________________________________________________; range-specific variables
  range:i = table:i(ifreq, tablno)       // frequency range of current note
  tabl2:i = tablno + 1
  iwt1:i = 1                             // wavetable numbers
  iwt2:i = table:i((range * 4), tabl2)
  iwt3:i = table:i((range * 4) + 1, tabl2)
  iwt4:i = table:i((range * 4) + 2, tabl2)
  norm:i = table:i((range * 4) + 3, tabl2) // normalization factor
  // ___________________________________________________________; vibrato block
  kvibd:k = linseg:k(0.1, 0.8 * dur, 1, 0.2 * dur, 0.7) // vibrato
  kvibd = kvibd * ivibd                  // vibrato depth
  vibrat:k = linseg:k(vibr1, dur, vibr2) // time-varying vibrato rate
  vib:k = oscil:k(kvibd, vibrat, 1)
  kfreq:k = ifreq + vib
  // ___________________________________________________________; amplitude envelopes
  if artic == 0 goto artic0
  if artic == 1 goto artic1
  if artic == 2 goto artic2
  if artic == 3 goto artic3
  if artic == 4 goto artic4
artic0:                                  // sustained articulation
  mp1:a = linseg:a(0, 0.001, 0, 0.5 * att, 0.5, 0.5 * att, 0.9, 0.5 * sus, 1, 0.5 * sus, 0.9, 0.5 * dec, 0.3, 0.5 * dec, 0, 1, 0)
  goto articend
artic1:                                  // cresc. articulation
  mp1 = linseg:a(0, 0.001, 0, 0.5 * att, 0.2, 0.5 * att, 0.5, 0.5 * sus, 0.7, 0.4 * sus, 1, 0.1 * sus, 0.9, 0.5 * dec, 0.4, 0.5 * dec, 0, 1, 0)
  goto articend
artic2:                                  // decr. articulation
  mp1 = linseg:a(0, 0.001, 0, 0.5 * att, 0.6, 0.5 * att, 1, 0.5 * sus, 0.7, 0.5 * sus, 0.5, 0.5 * dec, 0.2, 0.5 * dec, 0, 1, 0)
  goto articend
artic3:                                  // fp articulation
  mp1 = linseg:a(0, 0.001, 0, 0.5 * att, 0.6, 0.5 * att, 1, 0.1 * sus, 0.7, 0.4 * sus, 0.5, 0.5 * sus, 0.45, 0.5 * dec, 0.2, 0.5 * dec, 0, 1, 0)
  goto articend
artic4:                                  // swell articulation
  mp1 = linseg:a(0, 0.001, 0, 0.5 * att, 0.2, 0.5 * att, 0.5, 0.5 * sus, 1, 0.5 * sus, 0.5, 0.5 * dec, 0.4, 0.5 * dec, 0, 1, 0)
articend:
  mp2:a = mp1 * mp1
  mp3:a = mp2 * mp1
  mp4:a = mp3 * mp1
  // ___________________________________________________________; wavetable lookup
  awt1:a = oscili:a(mp1, kfreq, iwt1, phase)
  awt2:a = oscili:a(mp2, kfreq, iwt2, phase)
  awt3:a = oscili:a(mp3, kfreq, iwt3, phase)
  awt4:a = oscili:a(mp4, kfreq, iwt4, phase)
  sig:a = (awt1 + awt2 + awt3 + awt4) * amp / norm
  filt:a = tone(sig, brite)              // lowpass filter for brightness control
  sig = balance(filt, sig)
  grev = grev + sig                      // send signal to global reverberator
  // out     asig                                      ; DO NOT OUTPUT asig
endin

instr 194                                // global reverberation instrument
  // parameters
  // p4 reverb time
  // p5 % of reverb relative to source signal
  // p6 gain to control the final amplitude of the signal
  dur:i = p3
  revtime:i = p4                         // set duration of reverb time
  ireverb:i = p5                         // percent for reverberated signal
  igain:i = p6                           // gain for the final signal amplitude
  ireverb = (ireverb > 0.99 ? 0.99 : ireverb) // check limit
  ireverb = (ireverb < 0 ? 0 : ireverb)  // check limit
  acoustic:i = 1 - ireverb               // percent for acoustic signal
  p3 = p3 + revtime + 0.1                // lengthen p3 to include reverb time

  ac1:a = comb(grev, revtime, 0.0297)
  ac2:a = comb(grev, revtime, 0.0371)
  ac3:a = comb(grev, revtime, 0.0411)
  ac4:a = comb(grev, revtime, 0.0437)
  acomb:a = ac1 + ac2 + ac3 + ac4
  ap1:a = alpass(acomb, 0.09683, 0.005)
  rev:a = alpass(ap1, 0.03292, 0.0017)
  aout:a = (acoustic * grev) + (ireverb * rev) // mix the signal
  outall aout * igain                    // attenuate and output the signal
  grev = 0                               // set garev to 0 to prevent feedback
endin
</CsInstruments>
<CsScore>
// artic.sco - use with season.orc (in the season subdirectory on the CD-ROM)

// artic.sco - use with season.orc (in the season subdirectory on the CD-ROM)

// P1    p2  p3  p4      p5     p6   p7      p8      p9  p10 p11
//    st dur amp  Hertz vibr att   dec   br ins artic
i 102 0  2   .854 740   0    0.116 0.100 9  1   0  // sustain
i 102 2  2   .854 740   0    0.116 0.100 9  1   1  // cresc
i 102 4  2   .854 740   0    0.116 0.100 9  1   2  // decr
i 102 6  2   .854 740   0    0.116 0.100 9  1   3  // fp
i 102 8  2   .854 740   0    0.116 0.100 9  1   4  // swell

// reverb
// p1   p2  p3  p4      p5      p6
//    st dur revtime %reverb gain
i 194 0  10  0       0       1.0
end
</CsScore>
</CsoundSynthesizer>
