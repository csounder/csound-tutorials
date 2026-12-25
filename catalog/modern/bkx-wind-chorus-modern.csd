<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-wind-chorus-modern.csd: Wind Instrument and Chorus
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

// chorus.orc (in the global subdirectory on the CD-ROM)

// instr 77 - general wind instrument going to chorus
// instr 177 - global chorus

gseed@global:i = 0.5
gwtsin@global:i = 1
gchorus@global:a init 0
instr 77                                             // general wind instrument going to chorus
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
  dur:i = p3                                         // duration
  amp:i = p4                                         // overall amplitude scaling factor
  ifreq:i = p5                                       // pitch in Hertz
  ivibd:i = abs(p6 * ifreq / 100.0)                  // vibrato depth relative to fund. freq
  att:i = p7                                         // attack time
  dec:i = p8                                         // decay time
  brite:i = tablei:i(p9, 2)                          // lowpass filter cutoff frequency
  tablno:i = table:i(p10, 3)                         // select first wavetable number for this
  // instrument (in table 3)
  sus:i = dur - att - dec - 0.005                    // sustain time
  vibr1:i = 2.5 + gseed
  gseed = frac(gseed * 105.947)
  vibr2:i = 4.5 + gseed
  gseed = frac(gseed * 105.947)
  phase:i = gseed                                    // use same phase for all wavetables
  gseed = frac(gseed * 105.947)
  // ___________________________________________________________; range-specific variables
  range:i = table:i(ifreq, tablno)                   // frequency range of current note
  tabl2:i = tablno + 1
  iwt1:i = 1                                         // wavetable numbers
  iwt2:i = table:i((range * 4), tabl2)
  iwt3:i = table:i((range * 4) + 1, tabl2)
  iwt4:i = table:i((range * 4) + 2, tabl2)
  norm:i = table:i((range * 4) + 3, tabl2)           // normalization factor
  // ___________________________________________________________; vibrato block
  kvibd:k = linseg:k(0.1, 0.8 * dur, 1, 0.2 * dur, 0.7) // vibrato
  kvibd = kvibd * ivibd                              // vibrato depth
  vibrat:k = linseg:k(vibr1, dur, vibr2)             // time-varying vibrato rate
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
  filt:a = tone(sig, brite)                          // lowpass filter for brightness control
  sig = balance(filt, sig)
  gchorus = gchorus + sig                            // send signal to global chorus
  // out     asig                                      ; DO NOT OUTPUT asig
endin

instr 177                                            // global chorus with 1-5 voices
  // parameters
  // p4 maximum delay time   20-40ms
  // 20ms max delay keeps tight sound
  // 30-40ms max delay gives more broadening
  // p5 number of voices in chorus (2=doubling; 5 maximum)

  maxdt:i = p4
  voices:i = p5
  voices = (voices < 1 ? 1 : voices)                 // minimum 1 voice
  voices = (voices > 5 ? 5 : voices)                 // maximum 5 voices
  attn:i = 1 / voices                                // attenuation factor = 1/#voices
  mindt:i = 0.016                                    // minimum delay time
  maxdt = (maxdt < mindt + 0.0025 ? mindt + 0.0025 : maxdt) // maximum delay time
  delaylim:i = maxdt + 0.01
  p3 = p3 + delaylim                                 // increase dur to prevent cutoff of delayed signal
  sig:a = gchorus                                    // set asig to original signal

  if voices < 2 goto chorend                         // output only the original signal if 1 voice
  delay1a:i = (maxdt - mindt) * gseed + mindt        // in range [imindt, imaxdt]
  gseed = frac(gseed * 105.947)
  delay2a:i = 0.8 * delay1a + 0.4 * delay1a * gseed  // in range [.8*idelay1a, 1.2*idelay1a]
  gseed = frac(gseed * 105.947)
  deltime:k = linseg:k(delay1a, p3, delay2a)
  dump:a delayr delaylim
  adelay:a = deltapi(deltime)
  delayw gchorus
  gain1:i = 0.2 * gseed + 0.8                        // in range [.8, 1.0]
  gseed = frac(gseed * 105.947)
  sig = sig + (gain1 * adelay)

  if voices < 3 goto chorend
  delay1b:i = (maxdt - mindt) * gseed + mindt        // in range [imindt, imaxdt]
  gseed = frac(gseed * 105.947)
  delay2b:i = 0.8 * delay1b + 0.4 * delay1b * gseed  // in range [.8*idelay1b, 1.2*idelay1b]
  gseed = frac(gseed * 105.947)
  delay3b:i = 0.8 * delay1b + 0.4 * delay1b * gseed  // in range [.8*idelay1b, 1.2*idelay1b]
  gseed = frac(gseed * 105.947)
  deltime = linseg:k(delay1b, p3 / 2, delay2b, p3 / 2, delay3b)
  dump delayr delaylim
  adelay = deltapi(deltime)
  delayw gchorus
  gain2:i = 0.2 * gseed + 0.8                        // in range [.8, 1.0]
  gseed = frac(gseed * 105.947)
  sig = sig + (gain2 * adelay)

  if voices < 4 goto chorend
  delay1c:i = (maxdt - mindt) * gseed + mindt        // in range [imindt, imaxdt]
  gseed = frac(gseed * 105.947)
  delay2c:i = 0.8 * delay1c + 0.4 * delay1c * gseed  // in range [.8*idelay1c, 1.2*idelay1c]
  gseed = frac(gseed * 105.947)
  delay3c:i = 0.8 * delay1c + 0.4 * delay1c * gseed  // in range [.8*idelay1c, 1.2*idelay1c]
  gseed = frac(gseed * 105.947)
  deltime = linseg:k(delay1c, p3 / 2, delay2c, p3 / 2, delay3c)
  dump delayr delaylim
  adelay = deltapi(deltime)
  delayw gchorus
  gain3:i = 0.2 * gseed + 0.8                        // in range [.8, 1.0]
  gseed = frac(gseed * 105.947)
  sig = sig + (gain3 * adelay)

  if voices < 5 goto chorend
  delay1d:i = (maxdt - mindt) * gseed + mindt        // in range [imindt, imaxdt]
  gseed = frac(gseed * 105.947)
  delay2d:i = 0.8 * delay1d + 0.4 * delay1d * gseed  // in range [.8*idelay1d, 1.2*idelay1d]
  gseed = frac(gseed * 105.947)
  deltime = linseg:k(delay1d, p3, delay2d)
  dump delayr delaylim
  adelay = deltapi(deltime)
  delayw gchorus
  gain4:i = 0.2 * gseed + 0.8                        // in range [.8, 1.0]
  gseed = frac(gseed * 105.947)
  sig = sig + (gain4 * adelay)

chorend:
  sig = sig * attn                                   // attenuate the accumulated signal
  outall sig
  gchorus = 0
endin
</CsInstruments>
<CsScore>
// chorus.sco (in the global subdirectory on the CD-ROM)

// P1   p2      p3    p4      p5        p6      p7      p8      p9  p10
//   start  dur amp  Hertz   vibr  attk  dec   br inst
i 77 1.000  5   .305 558.080 1.000 0.230 0.100 5  2  // with chorus
i 77 5.000  10  .305 279.040 1.000 0.230 0.100 5  2
i 77 7.000  5   .305 837.120 1.000 0.230 0.100 5  2
i 77 9.000  6   .305 697.600 1.000 0.230 0.100 5  2
i 77 13.000 3   .305 976.640 1.000 0.130 0.100 5  2

// [two-second break between notes - the 16.5 second duration of i177 ends before the next note begins]

i 77 18.000 3 .305 976.640 1.000 0.130 0.100 5 2  // without chorus

// chorus (use only one line at a time)
//    start dur delay voices
i 177 1     15  0.04  5  // chorus (5 voices)
// i177   1     15    0.04    2      ; alternate example: doubling (2 voices)

i 177 18 3 0.00 1  // no chorus (1 voice)
end
</CsScore>
</CsoundSynthesizer>
