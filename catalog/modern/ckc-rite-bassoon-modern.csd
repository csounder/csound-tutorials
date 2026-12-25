<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ckc-rite-bassoon-modern.csd: Bassoon Solo from The Rite of Spring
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
Tab93@global:i = ftgen(93, 0, 16384, -17, 0, 0, 86, 1, 129, 2, 194, 3, 291, 4, 436, 5)  // bassoon wavetables
Tab94@global:i = ftgen(94, 0, 64, -2, 95, 96, 97, 11.900, 98, 99, 100, 18.823, 101, 102, 103, 18.635, 104, 105, 106, 5.404, 107, 108, 109, 5.624, 110, 111, 4, 2.081)
Tab95@global:i = ftgen(95, 0, 4097, -9, 2, 1.339, 0, 3, 1.324, 0)
Tab96@global:i = ftgen(96, 0, 4097, -9, 4, 1.567, 0, 5, 1.602, 0, 6, 1.777, 0, 7, 1.143, 0)
Tab98@global:i = ftgen(98, 0, 4097, -9, 2, 1.348, 0, 3, 2.896, 0)
Tab99@global:i = ftgen(99, 0, 4097, -9, 4, 4.100, 0, 5, 6.159, 0, 6, 3.342, 0, 7, 0.109, 0)
Tab101@global:i = ftgen(101, 0, 4097, -9, 2, 6.037, 0, 3, 6.737, 0)
Tab102@global:i = ftgen(102, 0, 4097, -9, 4, 6.752, 0, 5, 1.300, 0, 6, 0.536, 0, 7, 0.339, 0)
Tab104@global:i = ftgen(104, 0, 4097, -9, 2, 3.912, 0, 3, 1.245, 0)
Tab105@global:i = ftgen(105, 0, 4097, -9, 4, 0.301, 0, 5, 0.537, 0, 6, 0.827, 0, 7, 0.161, 0)
Tab107@global:i = ftgen(107, 0, 4097, -9, 2, 4.071, 0, 3, 1.026, 0)
Tab108@global:i = ftgen(108, 0, 4097, -9, 4, 0.618, 0, 5, 0.186, 0, 6, 0.153, 0, 7, 0.026, 0)
Tab109@global:i = ftgen(109, 0, 4097, -9, 8, 0.056, 0, 9, 0.070, 0, 10, 0.040, 0, 11, 0.026, 0, 12, 0.026, 0)
Tab110@global:i = ftgen(110, 0, 4097, -9, 2, 0.759, 0, 3, 0.568, 0)
Tab111@global:i = ftgen(111, 0, 4097, -9, 4, 0.374, 0, 5, 0.052, 0)

// season.orc (in the season subdirectory on the CD-ROM)

// instr 15  - wind.orc instrument - used in grace.sco
// instr 102 - articulation instrument
// instr 107 - dynamic levels and beat scaling instrument
// instr 103 - instrument with dynamic changes
// instr 104 - slur instrument
// instr 105 - trill instrument
// instr 106 - tremolo instrument
// instr 194 - reverb

gbaseamp@global:i = 1000                  // global base amplitudefor pp (i107)
gampfact@global:i = 1.5                   // global amplitude scaling factor (i107)
gbeatsc@global:i = 0.9                    // global beat scaling factor (i107)
gseed@global:i = 0.5
gwtsin@global:i = 1
grev@global:a init 0
instr 15                                  // general wavetable wind instrument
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
  grev = grev + sig                       // send signal to global reverberator
  // out     asig                                      ; DO NOT OUTPUT asig
endin

instr 103                                 // general wavetable wind instrument with dynamic changes
  // parameters
  // p4 initial amplitude scaling factor
  // p5 percent duration of change from initial amplitude to intermediate amplitude
  // p6 intermediate amplitude scaling factor
  // p7 ending amplitude scaling factor
  // p8 pitch in Hertz
  // p9 percent vibrato depth, recommended values in range [0, 1]
  // 0 = no vibrato, 1 = 1% vibrato depth
  // p10 attack time in seconds, recommended values in range [.03, .1]
  // p11 decay time in seconds, recommended values in range [.04, .2]
  // p12 overall brightness / filter cutoff factor
  // 1 -> least bright / lowest filter cutoff frequency (40 Hz)
  // 9 -> brightest / highest filter cutoff frequency (10,240Hz)
  // p13 wind instrument number (1 = piccolo, 2 = flute, etc.)
  // ___________________________________________________________; initial variables
  dur:i = p3                              // duration
  iamp1:i = p4                            // initial amplitude
  p5 = (p5 <= 0 ? 0.01 : p5)              // keep values between 0 and 1
  p5 = (p5 >= 1 ? 0.99 : p5)
  time1:i = p5 * p3                       // time for change from initial to middle amplitude
  time2:i = p3 - time1                    // time for change from middle to endling amplitude
  iamp2:i = p6                            // intermediate amplitude
  iamp3:i = p7                            // ending amplitude
  dynam:a = linseg:a(iamp1, time1, iamp2, time2, iamp3, 1, iamp3) // overall dynamic change
  ifreq:i = p8                            // pitch in Hertz
  ivibd:i = abs(p9 * ifreq / 100.0)       // vibrato depth relative to fund. freq
  att:i = p10                             // attack time
  dec:i = p11                             // decay time
  brite:i = tablei:i(p12, 2)              // lowpass filter cutoff frequency
  tablno:i = table:i(p13, 3)              // select first wavetable number for this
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
  sig:a = (awt1 + awt2 + awt3 + awt4) * dynam / norm
  filt:a = tone(sig, brite)               // lowpass filter for brightness control
  sig = balance(filt, sig)
  grev = grev + sig                       // send signal to global reverberator
  // out     asig                                      ; DO NOT OUTPUT asig
endin

instr 104                                 // general wavetable wind instrument with dynamic changes & function table slurs
  // parameters
  // p4 initial amplitude scaling factor
  // p5 percent duration of change from initial amplitude to intermediate amplitude
  // p6 intermediate amplitude scaling factor
  // p7 ending amplitude scaling factor
  // p8 pitch in Hertz
  // p9 percent vibrato depth, recommended values in range [0, 1]
  // 0 = no vibrato, 1 = 1% vibrato depth
  // p10 attack time in seconds, recommended values in range [.03, .1]
  // p11 decay time in seconds, recommended values in range [.04, .2]
  // p12 overall brightness / filter cutoff factor
  // 1 -> least bright / lowest filter cutoff frequency (40 Hz)
  // 9 -> brightest / highest filter cutoff frequency (10,240Hz)
  // p13 wind instrument number (1 = piccolo, 2 = flute, etc.)
  // p14 function table number for slur
  // ___________________________________________________________; initial variables
  dur:i = p3                              // duration
  iamp1:i = p4                            // initial amplitude
  p5 = (p5 <= 0 ? 0.01 : p5)              // keep values between 0 and 1
  p5 = (p5 >= 1 ? 0.99 : p5)
  time1:i = p5 * p3                       // time for change from initial to middle amplitude
  time2:i = p3 - time1                    // time for change from middle to ending amplitude
  iamp2:i = p6                            // intermediate amplitude
  iamp3:i = p7                            // ending amplitude
  dynam:a = linseg:a(iamp1, time1, iamp2, time2, iamp3, 1, iamp3) // overall dynamic change
  ifreq:i = p8                            // highest pitch in Hertz
  ivibd:i = abs(p9 * ifreq / 100.0)       // vibrato depth relative to fund. freq
  att:i = p10                             // attack time
  dec:i = p11                             // decay time
  brite:i = tablei:i(p12, 2)              // lowpass filter cutoff frequency
  tablno:i = table:i(p13, 3)              // select first wavetable number for this
  // instrument (in table 3)
  frtabl:i = p14                          // function table number for slur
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
  pctdur:k = phasor:k(1.0 / p3)           // current time (in percentage of total duration)
  kfreq:k = table:k(100 * pctdur, frtabl, 0) // frequency from frequency table
  kfreq = kfreq + vib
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
  sig:a = (awt1 + awt2 + awt3 + awt4) * dynam / norm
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
// grace.sco - use with season.orc (in the season subdirectory on the CD-ROM)
// Stravinsky - The Rite of Spring - opening bassoon solo

f 97 0 4097 -9 8 0.746 0 9 1.231 0 10 1.618 0 11 0.823 0 12 0.572 0 13 0.282 0 14 0.421 0 15 0.419 0
    16 0.470 0 17 0.126 0 18 0.722 0 19 0.609 0 20 0.402 0 21 0.273 0 22 0.272 0 23 0.351 0 24 0.152
    0 25 0.087 0 26 0.067 0 27 0.189 0 28 0.172 0 29 0.227 0 30 0.152 0 31 0.114 0 32 0.060 0 33
    0.059 0 34 0.069 0 35 0.084 0 36 0.073 0 37 0.054 0 38 0.025 0 39 0.038 0 40 0.070 0 41 0.064 0
    42 0.055 0 43 0.032 0 44 0.027 0 45 0.051 0 46 0.034 0 47 0.041 0 48 0.056 0 49 0.026 0 53 0.024
    0
f 100 0 4097 -9 8 1.577 0 9 0.756 0 10 0.745 0 11 0.781 0 12 1.175 0 13 1.204 0 14 0.572 0 15 1.003
    0 16 0.430 0 17 0.166 0 18 0.488 0 19 0.212 0 20 0.142 0 21 0.077 0 22 0.047 0 23 0.059 0 24
    0.094 0 25 0.048 0 26 0.041 0 27 0.035 0 28 0.022 0 29 0.062 0 30 0.167 0 31 0.200 0 32 0.100 0
    33 0.037 0 34 0.023 0 36 0.061 0 37 0.030 0 38 0.100 0 39 0.125 0 40 0.098 0 41 0.053 0 42 0.073
    0 43 0.073 0 44 0.063 0 45 0.046 0 47 0.030 0 48 0.042 0
f 103 0 4097 -9 8 1.719 0 9 1.347 0 10 0.866 0 11 0.753 0 12 0.238 0 13 0.346 0 14 0.169 0 15 0.190
    0 16 0.063 0 17 0.084 0 18 0.258 0 19 0.181 0 20 0.076 0 21 0.069 0 22 0.087 0 23 0.085 0 24
    0.116 0 25 0.107 0 26 0.195 0 27 0.096 0 28 0.086 0 29 0.093 0 30 0.036 0 31 0.074 0 32 0.052 0
    33 0.052 0 34 0.040 0 35 0.046 0 36 0.039 0
f 106 0 4097 -9 8 0.258 0 9 0.205 0 10 0.129 0 11 0.060 0 12 0.080 0 13 0.131 0 14 0.094 0 15 0.054
    0 16 0.057 0 17 0.061 0 18 0.054 0 19 0.026 0 20 0.021 0 21 0.024 0 22 0.024 0

// P1    p2      p3      p4      p5        p6      p7      p8      p9  p10
//       start   dur     amp     Hertz     vibr    att     dec     br  inst
// bar 1
// I15   1.000   3.200   10000   523.200   1.000   0.040   0.350   7   7

// P1    p2      p3    p4      p5    p6     p7     p8      p9      p10     p11     p12 p13
//    start dur amp1 time1 amp2 amp3 Hertz vibr  att   dec   br inst
i 103 1.000 3.2 .305 .15   .244 .183 523.2 1.000 0.030 0.350 9  7

// I15   4.100   0.200   10000   490.500   1.000   0.030   0.040   9   7
// I15   4.200   0.200   10000   523.200   1.000   0.030   0.040   9   7
// I15   4.300   0.300   10000   490.500   1.000   0.040   0.100   9   7

// fn    start   points gen  time/pitch etc.
f 355 4.100 128 -17 0 490.50 20 523.20 40 490.50

// P1    p2      p3    p4     p5    p6     p7     p8      p9      p10     p11     p12 p13 p14
//    start dur amp1 time1 amp2 amp3 Hertz vibr  att   dec   br ins ftab
i 104 4.100 0.5 .183 .40   .244 .183 523.2 1.000 0.030 0.030 9  7   355

i 15 4.500 0.350 .168 392.400 1.000 0.040 0.100 9 7
i 15 4.750 0.400 .153 327.000 1.000 0.040 0.100 9 7
i 15 5.050 0.450 .137 490.500 1.000 0.040 0.100 9 7
// I15   5.400   2.250   7000   436.000   1.000   0.040   0.100   9   7

// P1    p2      p3      p4     p5     p6     p7     p8       p9      p10     p11     p12 p13
//    start dur   amp1 time1 amp2 amp3 Hertz  vibr  att   dec   br inst
i 103 5.400 2.250 .214 .333  .244 .153 436.00 1.000 0.030 0.100 9  7

i 15 7.550 0.450 .183 523.200 1.000 0.040 0.100 9 7

// I15   7.900   0.200   10000   490.500   1.000   0.030   0.040   9   7
// I15   8.000   0.200   10000   523.200   1.000   0.030   0.040   9   7
// I15   8.100   0.400   10000   490.500   1.000   0.040   0.100   9   7

// fn    start   points gen  time/pitch etc.
f 355 7.900 128 -17 0 490.50 16 523.2 33 490.5

// P1    p2      p3    p4     p5      p6     p7     p8      p9      p10     p11     p12 p13 p14
//    start dur amp1 time1 amp2 amp3 Hertz vibr  att   dec   br ins ftab
i 104 7.900 0.6 .153 .3333 .183 .153 523.2 1.000 0.030 0.100 9  7   355

i 15 8.400 0.450 .214 392.400 1.000 0.040 0.100 9 7
i 15 8.750 0.450 .183 327.000 1.000 0.040 0.100 9 7
i 15 9.100 0.500 .183 490.500 1.000 0.040 0.100 9 7
// bar 2
i 15 9.500 0.900 .305 436.000 1.000 0.040 0.100 9 7

// I15   10.300   0.500   5000   523.200   1.000   0.040   0.150   7   7

// P1    p2       p3      p4     p5   p6     p7     p8        p9      p10     p11     p12 p13
//    start  dur   amp1 tim1 amp2 amp3 Hertz   vibr  att   dec   br inst
i 103 10.300 0.500 .153 .5   .122 .107 523.200 1.000 0.040 0.150 9  7

// I15   10.700   0.200   10000   490.500   1.000   0.030   0.040   9   7
// I15   10.800   0.200   10000   523.200   1.000   0.030   0.040   9   7
// I15   10.900   0.600   10000   490.500   1.000   0.040   0.100   9   7

// fn    start    points gen  time/pitch etc.
f 355 10.700 128 -17 0 490.50 12 523.20 25 490.50

// P1    p2       p3    p4     p5    p6     p7     p8       p9      p10     p11     p12 p13 p14
//    start  dur amp1 time1 amp2 amp3 Hertz  vibr  att   dec   br ins ftab
i 104 10.700 0.8 .183 .25   .244 .183 523.20 1.000 0.030 0.150 9  7   355

i 15 11.400 0.600 .153 436.000 1.000 0.040 0.150 9 7

i 15 11.900 0.550 .244 588.600 1.000 0.040 0.300 9 7
// I15   12.350   0.250   10000   392.400   1.000   0.040   0.100   9   7
// I15   12.500   0.700   10000   436.000   1.000   0.040   0.150   9   7

// fn    start    points gen  time/pitch etc.
f 355 12.350 128 -17 0 392.400 17 436

// P1    p2       p3     p4     p5      p6     p7     p8        p9      p10     p11     p12 p13 p14
//    start  dur  amp1 time1 amp2 amp3 Hertz   vibr  att   dec   br ins ftab
i 104 12.350 0.85 .153 .1765 .183 .153 588.600 1.000 0.030 0.150 9  7   355
// bar 3
i 15 13.100 0.400 .305 523.200 1.000 0.040 0.100 9 7

// I15   13.400   0.200   10000   490.500   1.000   0.030   0.040   9   7
// I15   13.500   0.200   10000   523.200   1.000   0.030   0.040   9   7
// I15   13.600   0.300   10000   490.500   1.000   0.040   0.100   9   7

// fn    start    points gen  time/pitch etc.
f 355 13.400 128 -17 0 490.50 20 523.2 40 490.5

// P1    p2       p3    p4     p5    p6     p7     p8      p9      p10     p11     p12 p13 p14
//    start  dur amp1 time1 amp2 amp3 Hertz vibr  att   dec   br ins ftab
i 104 13.400 0.5 .183 .40   .244 .198 523.2 1.000 0.030 0.100 9  7   355

i 15 13.800 0.300 .183 392.400 1.000 0.040 0.100 9 7
i 15 14.000 0.300 .168 327.000 1.000 0.040 0.100 9 7
i 15 14.200 0.300 .153 490.500 1.000 0.040 0.100 9 7
// I15   14.400   4.400   6000   436.000   1.000   0.040   0.350   9   7

// P1    p2       p3      p4     p5     p6     p7     p8        p9      p10     p11     p12 p13
//    start  dur   amp1 time1 amp2 amp3 Hertz   vibr  att   dec   br inst
i 103 14.400 4.400 .183 .273  .214 .153 436.000 1.000 0.040 0.350 9  7

// I15   18.800   2.700   10000   523.200   1.000   0.040   0.100   7   7

// P1    p2       p3      p4     p5     p6      p7     p8        p9      p10     p11     p12 p13
//    start  dur   amp1 time1 amp2 amp3 Hertz   vibr  att   dec   br inst
i 103 18.800 2.700 .214 .273  .305 .153 523.200 1.000 0.040 0.100 9  7
// bar 4
// I15   21.400   0.200   10000   490.500   1.000   0.030   0.040   9   7
// I15   21.500   0.200   10000   523.200   1.000   0.030   0.040   9   7
// I15   21.600   0.300   10000   490.500   1.000   0.040   0.100   9   7

// fn    start    points gen  time/pitch etc.
f 355 21.400 128 -17 0 490.50 20 523.2 40 490.5

// P1    p2       p3    p4     p5    p6     p7     p8      p9      p10     p11     p12 p13 p14
//    start  dur amp1 time1 amp2 amp3 Hertz vibr  att   dec   br ins ftab
i 104 21.400 0.5 .183 .40   .244 .183 523.2 1.000 0.030 0.100 9  7   355

i 15 21.800 0.300 .168 392.400 1.000 0.040 0.100 9 7
i 15 22.000 0.300 .153 490.500 1.000 0.040 0.100 9 7

// I15   22.200   0.200   10000   523.200   1.000   0.030   0.040   9   7
// I15   22.300   0.400   10000   470.080   1.000   0.040   0.100   9   7
// bar 5

// fn    start    points gen  time/pitch etc.
f 355 22.200 128 -17 0 523.20 20 470.08

// P1    p2       p3    p4     p5    p6     p7     p8      p9      p10     p11     p12 p13 p14
//    start  dur amp1 time1 amp2 amp3 Hertz vibr  att   dec   br ins ftab
i 104 22.200 0.5 .183 .20   .244 .153 523.2 1.000 0.030 0.100 9  7   355

i 15 22.600 0.400 .305 436.000 1.000 0.040 0.100 9 7

// I15   22.900   0.200   10000   523.200   1.000   0.030   0.040   9   7
// I15   23.000   0.300   10000   470.080   1.000   0.040   0.100   9   7

// fn    start    points gen  time/pitch etc.
f 355 22.900 128 -17 0 523.20 25 470.08

// P1    p2       p3    p4     p5     p6     p7     p8      p9      p10     p11     p12 p13 p14
//    start  dur amp1 time1 amp2 amp3 Hertz vibr  att   dec   br ins ftab
i 104 22.900 0.4 .183 .250  .244 .183 523.2 1.000 0.030 0.100 9  7   355

i 15 23.200 0.450 .153 436.000 1.000 0.040 0.100 9 7
i 15 23.550 0.650 .183 372.053 1.000 0.040 0.100 9 7
i 15 24.100 0.800 .122 523.200 1.000 0.040 0.350 9 7

// reverb
// p1   p2    p3    p4       p5       p6
//    start dur  revtime %reverb gain
i 194 1.0   23.9 1.5     .1      1.0
end
</CsScore>
</CsoundSynthesizer>
