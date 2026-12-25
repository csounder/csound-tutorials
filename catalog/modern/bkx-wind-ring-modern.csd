<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-wind-ring-modern.csd: Wind Instrument and Ring Modulation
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

// ringmod.orc (in the global subdirectory on the CD-ROM)

// instr 80 - general wavetable wind instrument going to ring modulator
// instr 180 - global ring modulator

gseed@global:i = 0.5
gwtsin@global:i = 1
gring@global:a init 0
instr 80                             // general wind instrument going to ring modulator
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
  dur:i = p3                         // duration
  amp:i = p4                         // overall amplitude scaling factor
  ifreq:i = p5                       // pitch in Hertz
  ivibd:i = abs(p6 * ifreq / 100.0)  // vibrato depth relative to fund. freq
  att:i = p7                         // attack time
  dec:i = p8                         // decay time
  brite:i = tablei:i(p9, 2)          // lowpass filter cutoff frequency
  tablno:i = table:i(p10, 3)         // select first wavetable number for this
  // instrument (in table 3)
  sus:i = dur - att - dec - 0.005    // sustain time
  vibr1:i = 2.5 + gseed
  gseed = frac(gseed * 105.947)
  vibr2:i = 4.5 + gseed
  gseed = frac(gseed * 105.947)
  phase:i = gseed                    // use same phase for all wavetables
  gseed = frac(gseed * 105.947)
  // ___________________________________________________________; range-specific variables
  range:i = table:i(ifreq, tablno)   // frequency range of current note
  tabl2:i = tablno + 1
  iwt1:i = 1                         // wavetable numbers
  iwt2:i = table:i((range * 4), tabl2)
  iwt3:i = table:i((range * 4) + 1, tabl2)
  iwt4:i = table:i((range * 4) + 2, tabl2)
  norm:i = table:i((range * 4) + 3, tabl2) // normalization factor
  // ___________________________________________________________; vibrato block
  kvibd:k = linseg:k(0.1, 0.8 * dur, 1, 0.2 * dur, 0.7) // vibrato
  kvibd = kvibd * ivibd              // vibrato depth
  vibrat:k = linseg:k(vibr1, dur, vibr2) // time-varying vibrato rate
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
  filt:a = tone(sig, brite)          // lowpass filter for brightness control
  sig = balance(filt, sig)
  gring = gring + sig                // send signal to global ring modulator
  // out     asig                                      ; DO NOT OUTPUT asig
endin

instr 180                            // global ring modulator
  // parameters
  // p4 initial frequency for modulated cosine
  // p5 ending frequency for modulated cosine
  // p6 percent duration to wait before glissando
  // (e.g., p6=.1 means hold the initial frequency for 10% of the note duration before glissing)
  // p7 percent duration of glissando
  // (e.g., p7=.5 means gliss over half the note's duration)
  // p8 attenuation factor for the ring modulated signal
  // p9 wavetable number for the modulated waveform
  // p10 ring modulation switch:
  // 0=output original signal only (without ring modulation)
  // 1=output both original and ring modulated signals
  // 2=output ring modulated signal only (without original)

  dur:i = p3
  freq1:i = p4
  freq2:i = p5
  p6 = (p6 <= 0 ? 0.001 : p6)        // check for 0 values and fix them
  p7 = (p7 <= 0 ? 0.001 : p7)        // check for 0 values and fix them
  wait:i = p6 * dur                  // duration of wait before glissando
  gliss:i = p7 * dur                 // duration of glissando
  if (wait + gliss < dur) goto rm1
  wait = 0.99 * dur * wait / (wait + gliss)
  gliss = 0.99 * dur * gliss / (wait + gliss)
rm1:
  stay:i = dur - (wait + gliss)      // hold for remainder of note
  attn:i = p8
  wave:i = p9
  iswitch:i = p10

  if iswitch > 0 goto ringmod
  sig:a = gring                      // output original signal only
  goto rmend
ringmod:
  freq:k = linseg:k(freq1, wait, freq1, gliss, freq2, stay, freq2)
  mod:a = oscili:a(1, freq, wave, 0.25) // modulator
  rmsig:a = gring * mod              // ring modulated signal
  rmsig = attn * rmsig               // attenuate the ring modulated signal
  if iswitch == 1 goto rmboth
  sig = rmsig                        // output ring modulated signal only
  goto rmend
rmboth:
  sig = (rmsig + gring) / 2          // output combined signal

rmend:
  outall sig
  gring = 0
endin
</CsInstruments>
<CsScore>
// ringmod.sco (in the global subdirectory on the CD-ROM)
// Bach's Fugue #2 in C Minor for oboe duet

t 0 80
// P1   p2       p3      p4     p5        p6      p7      p8      p9  p10
//      start    dur     amp    Hertz     vibr    att     dec     br  in#
// bar 1
i 80 1.500 0.300 .923 523.200 0.700 0.045 0.150 9 3
i 80 1.750 0.300 .833 490.500 0.700 0.045 0.150 9 3
i 80 2.000 0.550 1.04 523.200 0.700 0.045 0.150 9 3
i 80 2.500 0.550 .923 392.400 0.700 0.045 0.150 9 3
i 80 3.000 0.550 1.15 418.560 0.700 0.045 0.150 9 3
i 80 3.500 0.300 .923 523.200 0.700 0.045 0.150 9 3
i 80 3.750 0.300 .833 490.500 0.700 0.045 0.150 9 3
i 80 4.000 0.550 1.04 523.200 0.700 0.045 0.150 9 3
i 80 4.500 0.550 .923 588.600 0.700 0.045 0.150 9 3
// bar 2
i 80 5.000 0.550 1.28 392.400 0.700 0.045 0.150 9 3
i 80 5.500 0.300 .923 523.200 0.700 0.045 0.150 9 3
i 80 5.750 0.300 .833 490.500 0.700 0.045 0.150 9 3
i 80 6.000 0.550 1.04 523.200 0.700 0.045 0.150 9 3
i 80 6.500 0.550 .923 588.600 0.700 0.045 0.150 9 3
i 80 7.000 0.300 1.15 348.800 0.700 0.045 0.150 9 3
i 80 7.250 0.300 .833 392.400 0.700 0.045 0.150 9 3
i 80 7.500 1.050 .923 418.560 0.700 0.045 0.150 9 3
i 80 8.500 0.300 .923 392.400 0.700 0.045 0.150 9 3
i 80 8.750 0.300 .833 348.800 0.700 0.045 0.150 9 3
// bar 3 (upper)
i 80 9.500  0.300 .923 784.800 0.700 0.045 0.150 9 3
i 80 9.750  0.300 .833 744.107 0.700 0.045 0.150 9 3
i 80 10.000 0.550 1.04 784.800 0.700 0.045 0.150 9 3
i 80 10.500 0.550 .923 523.200 0.700 0.045 0.150 9 3
i 80 11.000 0.550 1.15 627.840 0.700 0.045 0.150 9 3
i 80 11.500 0.300 .923 784.800 0.700 0.045 0.150 9 3
i 80 11.750 0.300 .833 744.107 0.700 0.045 0.150 9 3
i 80 12.000 0.550 1.04 784.800 0.700 0.045 0.150 9 3
i 80 12.500 0.550 .923 872.000 0.700 0.045 0.150 9 3
// bar 3 (lower)
i 80 9.000  0.300 1.28 313.920 0.700 0.045 0.150 9 3
i 80 9.250  0.300 .833 523.200 0.700 0.045 0.150 9 3
i 80 9.500  0.300 .923 490.500 0.700 0.045 0.150 9 3
i 80 9.750  0.300 .833 436.000 0.700 0.045 0.150 9 3
i 80 10.000 0.300 1.04 392.400 0.700 0.045 0.150 9 3
i 80 10.250 0.300 .833 348.800 0.700 0.045 0.150 9 3
i 80 10.500 0.300 .923 313.920 0.700 0.045 0.150 9 3
i 80 10.750 0.300 .833 294.300 0.700 0.045 0.150 9 3
i 80 11.000 0.550 1.15 261.600 0.700 0.045 0.150 9 3
i 80 11.500 0.550 .923 627.840 0.700 0.045 0.150 9 3
i 80 12.000 0.550 1.04 588.600 0.700 0.045 0.150 9 3
i 80 12.500 0.550 .923 523.200 0.700 0.045 0.150 9 3
// bar 4 (upper)
i 80 13.000 0.550 1.28 588.600 0.700 0.045 0.150 9 3
i 80 13.500 0.300 .923 784.800 0.700 0.045 0.150 9 3
i 80 13.750 0.300 .833 744.107 0.700 0.045 0.150 9 3
i 80 14.000 0.550 1.04 784.800 0.700 0.045 0.150 9 3
i 80 14.500 0.550 .923 872.000 0.700 0.045 0.150 9 3
i 80 15.000 0.300 1.15 523.200 0.700 0.045 0.150 9 3
i 80 15.250 0.300 .833 588.600 0.700 0.045 0.150 9 3
i 80 15.500 1.050 1.04 627.840 0.700 0.045 0.150 9 3
i 80 16.500 0.300 .923 588.600 0.700 0.045 0.150 9 3
i 80 16.750 0.300 .833 523.200 0.700 0.045 0.150 9 3
// bar 4 (lower)
i 80 13.000 0.550 1.28 470.080 0.700 0.045 0.150 9 3
i 80 13.500 0.550 .923 436.000 0.700 0.045 0.150 9 3
i 80 14.000 0.550 1.04 470.080 0.700 0.045 0.150 9 3
i 80 14.500 0.550 .923 523.200 0.700 0.045 0.150 9 3
i 80 15.000 0.550 1.15 372.053 0.700 0.045 0.150 9 3
i 80 15.500 0.550 .923 392.400 0.700 0.045 0.150 9 3
i 80 16.000 0.550 1.04 436.000 0.700 0.045 0.150 9 3
i 80 16.500 0.550 .923 372.053 0.700 0.045 0.150 9 3
// bar 5 (upper)
i 80 17.000 0.550 1.28 470.080 0.700 0.045 0.150 9 3
i 80 17.500 0.300 .923 627.840 0.700 0.045 0.150 9 3
i 80 17.750 0.300 .833 588.600 0.700 0.045 0.150 9 3
i 80 18.000 0.550 1.04 627.840 0.700 0.045 0.150 9 3
i 80 18.500 0.550 .923 392.400 0.700 0.045 0.150 9 3
i 80 19.000 0.550 1.15 418.560 0.700 0.045 0.150 9 3
i 80 19.500 0.300 .923 697.600 0.700 0.045 0.150 9 3
i 80 19.750 0.300 .833 627.840 0.700 0.045 0.150 9 3
i 80 20.000 0.550 1.04 697.600 0.700 0.045 0.150 9 3
i 80 20.500 0.550 .923 436.000 0.700 0.045 0.150 9 3
// bar 5 (lower)
i 80 17.000 1.050 1.28 392.400 0.700 0.045 0.150 9 3
i 80 18.250 0.300 .833 261.600 0.700 0.045 0.150 9 3
i 80 18.500 0.300 .923 294.300 0.700 0.045 0.150 9 3
i 80 18.750 0.300 .833 313.920 0.700 0.045 0.150 9 3
i 80 19.000 0.300 1.15 348.800 0.700 0.045 0.150 9 3
i 80 19.250 0.300 .833 392.400 0.700 0.045 0.150 9 3
i 80 19.500 0.800 .923 418.560 0.700 0.045 0.150 9 3
i 80 20.250 0.300 .833 294.300 0.700 0.045 0.150 9 3
i 80 20.500 0.300 .923 313.920 0.700 0.045 0.150 9 3
i 80 20.750 0.300 .833 348.800 0.700 0.045 0.150 9 3
// bar 6 (upper)
i 80 21.000 0.550 1.28 470.080 0.700 0.045 0.150 9 3
i 80 21.500 0.300 .923 784.800 0.700 0.045 0.150 9 3
i 80 21.750 0.300 .833 697.600 0.700 0.045 0.150 9 3
i 80 22.000 0.550 1.04 784.800 0.700 0.045 0.150 9 3
i 80 22.500 0.550 .923 490.500 0.700 0.045 0.150 9 3
i 80 23.000 0.550 1.15 523.200 0.700 0.045 0.150 9 3
i 80 23.500 0.300 .923 588.600 0.700 0.045 0.150 9 3
i 80 23.750 0.300 .833 627.840 0.700 0.045 0.150 9 3
i 80 24.000 2.050 1.04 697.600 0.700 0.045 0.150 9 3
// bar 6 (lower)
i 80 21.000 0.300 1.28 392.400 0.700 0.045 0.150 9 3
i 80 21.250 0.300 .833 436.000 0.700 0.045 0.150 9 3
i 80 21.500 0.800 .923 470.080 0.700 0.045 0.150 9 3
i 80 22.250 0.300 .833 313.920 0.700 0.045 0.150 9 3
i 80 22.500 0.300 .923 348.800 0.700 0.045 0.150 9 3
i 80 22.750 0.300 .833 392.400 0.700 0.045 0.150 9 3
i 80 23.000 0.300 1.15 418.560 0.700 0.045 0.150 9 3
i 80 23.250 0.300 .833 392.400 0.700 0.045 0.150 9 3
i 80 23.500 0.300 .923 348.800 0.700 0.045 0.150 9 3
i 80 23.750 0.300 .833 313.920 0.700 0.045 0.150 9 3
i 80 24.000 0.550 1.04 294.300 0.700 0.045 0.150 9 3
i 80 24.500 0.300 .923 523.200 0.700 0.045 0.150 9 3
i 80 24.750 0.300 .833 490.500 0.700 0.045 0.150 9 3
// bar 7 (lower)
i 80 25.000 1.050 1.28 523.200 0.700 0.045 0.150 9 3

// ring modulator
// P1    p2    p3      p4    p5    p6   p7    p8    p9   p10
//    start dur   freq1 freq2 wait gliss attn wave switch
i 180 1.5   24.55 1     200   .2   .7    .35  1    2  // ringmod signal only
// alternate examples:
// i180  1.5   24.55   1     200   .2   .7    1.00  1    0     ; original signal only
// i180  1.5   24.55   1     200   .2   .7     .30  1    1     ; ringmod and original signals
end
</CsScore>
</CsoundSynthesizer>
