<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-wind-comb-modern.csd: Wind Instrument and Comb Filter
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

// comb.orc (in the global subdirectory on the CD-ROM)

// instr 82 - general wavetable wind instrument going to comb filter
// instr 182 - global comb filter

gseed@global:i = 0.5
gwtsin@global:i = 1
gcomb@global:a init 0
instr 82                             // general wind instrument going to comb filter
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
  gcomb = gcomb + sig                // send signal to global comb filter
  // out     asig                                      ; DO NOT OUTPUT asig
endin

instr 182                            // global comb filter 1
  // parameters
  // p4 attenuation factor for the comb filtered signal
  // p5 frequency of the comb filter
  // p6 ring time for comb filter
  // p7 percent of combed signal (1 means 100% comb 0% original, .5 means 50% comb 50% original)

  dur:i = p3
  amp:i = p4                         // set attenuation for output signal
  freq:i = p5                        // frequency for comb filter
  ring:i = p6                        // set ring time for comb filter
  icomb:i = p7                       // percent of combed signal (vs orginal)
  icomb = (icomb <= 0 ? 0.01 : icomb) // check for values between 0 and 1
  icomb = (icomb >= 1 ? 0.99 : icomb)
  orig:i = 1 - icomb                 // original signal is the rest
  p3 = p3 + 2 * ring                 // extend duration to avoid early cutoff
  loop:i = 1 / freq                  // loop time (loop time is 1/freq)

  acomb:a = comb(gcomb, ring, loop)  // args: sig, ring time, loop time
  sig:a = (orig * gcomb) + (icomb * acomb)
  outall amp * sig                   // output original and comb signals
  gcomb = 0
endin
</CsInstruments>
<CsScore>
// comb.sco (in the global subdirectory on the CD-ROM)
// Bach's Fugue #2 in C Minor for oboe duet

t 0 80
// P1   p2       p3      p4     p5        p6      p7      p8      p9  p10
//      start    dur     amp    Hertz     vibr    att     dec     br  in#
// bar 1
i 82 1.500 0.300 .22  523.200 0.700 0.045 0.150 9 3
i 82 1.750 0.300 .198 490.500 0.700 0.045 0.150 9 3
i 82 2.000 0.550 .247 523.200 0.700 0.045 0.150 9 3
i 82 2.500 0.550 .22  392.400 0.700 0.045 0.150 9 3
i 82 3.000 0.550 .275 418.560 0.700 0.045 0.150 9 3
i 82 3.500 0.300 .22  523.200 0.700 0.045 0.150 9 3
i 82 3.750 0.300 .198 490.500 0.700 0.045 0.150 9 3
i 82 4.000 0.550 .247 523.200 0.700 0.045 0.150 9 3
i 82 4.500 0.550 .22  588.600 0.700 0.045 0.150 9 3
// bar 2
i 82 5.000 0.550 .305 392.400 0.700 0.045 0.150 9 3
i 82 5.500 0.300 .22  523.200 0.700 0.045 0.150 9 3
i 82 5.750 0.300 .198 490.500 0.700 0.045 0.150 9 3
i 82 6.000 0.550 .247 523.200 0.700 0.045 0.150 9 3
i 82 6.500 0.550 .22  588.600 0.700 0.045 0.150 9 3
i 82 7.000 0.300 .275 348.800 0.700 0.045 0.150 9 3
i 82 7.250 0.300 .198 392.400 0.700 0.045 0.150 9 3
i 82 7.500 1.050 .22  418.560 0.700 0.045 0.150 9 3
i 82 8.500 0.300 .22  392.400 0.700 0.045 0.150 9 3
i 82 8.750 0.300 .198 348.800 0.700 0.045 0.150 9 3
// bar 3 (upper)
i 82 9.500  0.300 .22  784.800 0.700 0.045 0.150 9 3
i 82 9.750  0.300 .198 744.107 0.700 0.045 0.150 9 3
i 82 10.000 0.550 .247 784.800 0.700 0.045 0.150 9 3
i 82 10.500 0.550 .22  523.200 0.700 0.045 0.150 9 3
i 82 11.000 0.550 .275 627.840 0.700 0.045 0.150 9 3
i 82 11.500 0.300 .22  784.800 0.700 0.045 0.150 9 3
i 82 11.750 0.300 .198 744.107 0.700 0.045 0.150 9 3
i 82 12.000 0.550 .247 784.800 0.700 0.045 0.150 9 3
i 82 12.500 0.550 .22  872.000 0.700 0.045 0.150 9 3
// bar 3 (lower)
i 82 9.000  0.300 .305 313.920 0.700 0.045 0.150 9 3
i 82 9.250  0.300 .198 523.200 0.700 0.045 0.150 9 3
i 82 9.500  0.300 .22  490.500 0.700 0.045 0.150 9 3
i 82 9.750  0.300 .198 436.000 0.700 0.045 0.150 9 3
i 82 10.000 0.300 .247 392.400 0.700 0.045 0.150 9 3
i 82 10.250 0.300 .198 348.800 0.700 0.045 0.150 9 3
i 82 10.500 0.300 .22  313.920 0.700 0.045 0.150 9 3
i 82 10.750 0.300 .198 294.300 0.700 0.045 0.150 9 3
i 82 11.000 0.550 .275 261.600 0.700 0.045 0.150 9 3
i 82 11.500 0.550 .22  627.840 0.700 0.045 0.150 9 3
i 82 12.000 0.550 .247 588.600 0.700 0.045 0.150 9 3
i 82 12.500 0.550 .22  523.200 0.700 0.045 0.150 9 3
// bar 4 (upper)
i 82 13.000 0.550 .305 588.600 0.700 0.045 0.150 9 3
i 82 13.500 0.300 .22  784.800 0.700 0.045 0.150 9 3
i 82 13.750 0.300 .198 744.107 0.700 0.045 0.150 9 3
i 82 14.000 0.550 .247 784.800 0.700 0.045 0.150 9 3
i 82 14.500 0.550 .22  872.000 0.700 0.045 0.150 9 3
i 82 15.000 0.300 .275 523.200 0.700 0.045 0.150 9 3
i 82 15.250 0.300 .198 588.600 0.700 0.045 0.150 9 3
i 82 15.500 1.050 .247 627.840 0.700 0.045 0.150 9 3
i 82 16.500 0.300 .22  588.600 0.700 0.045 0.150 9 3
i 82 16.750 0.300 .198 523.200 0.700 0.045 0.150 9 3
// bar 4 (lower)
i 82 13.000 0.550 .305 470.080 0.700 0.045 0.150 9 3
i 82 13.500 0.550 .22  436.000 0.700 0.045 0.150 9 3
i 82 14.000 0.550 .247 470.080 0.700 0.045 0.150 9 3
i 82 14.500 0.550 .22  523.200 0.700 0.045 0.150 9 3
i 82 15.000 0.550 .275 372.053 0.700 0.045 0.150 9 3
i 82 15.500 0.550 .22  392.400 0.700 0.045 0.150 9 3
i 82 16.000 0.550 .247 436.000 0.700 0.045 0.150 9 3
i 82 16.500 0.550 .22  372.053 0.700 0.045 0.150 9 3
// bar 5 (upper)
i 82 17.000 0.550 .305 470.080 0.700 0.045 0.150 9 3
i 82 17.500 0.300 .22  627.840 0.700 0.045 0.150 9 3
i 82 17.750 0.300 .198 588.600 0.700 0.045 0.150 9 3
i 82 18.000 0.550 .247 627.840 0.700 0.045 0.150 9 3
i 82 18.500 0.550 .22  392.400 0.700 0.045 0.150 9 3
i 82 19.000 0.550 .275 418.560 0.700 0.045 0.150 9 3
i 82 19.500 0.300 .22  697.600 0.700 0.045 0.150 9 3
i 82 19.750 0.300 .198 627.840 0.700 0.045 0.150 9 3
i 82 20.000 0.550 .247 697.600 0.700 0.045 0.150 9 3
i 82 20.500 0.550 .22  436.000 0.700 0.045 0.150 9 3
// bar 5 (lower)
i 82 17.000 1.050 .305 392.400 0.700 0.045 0.150 9 3
i 82 18.250 0.300 .198 261.600 0.700 0.045 0.150 9 3
i 82 18.500 0.300 .22  294.300 0.700 0.045 0.150 9 3
i 82 18.750 0.300 .198 313.920 0.700 0.045 0.150 9 3
i 82 19.000 0.300 .275 348.800 0.700 0.045 0.150 9 3
i 82 19.250 0.300 .198 392.400 0.700 0.045 0.150 9 3
i 82 19.500 0.800 .22  418.560 0.700 0.045 0.150 9 3
i 82 20.250 0.300 .198 294.300 0.700 0.045 0.150 9 3
i 82 20.500 0.300 .22  313.920 0.700 0.045 0.150 9 3
i 82 20.750 0.300 .198 348.800 0.700 0.045 0.150 9 3
// bar 6 (upper)
i 82 21.000 0.550 .305 470.080 0.700 0.045 0.150 9 3
i 82 21.500 0.300 .22  784.800 0.700 0.045 0.150 9 3
i 82 21.750 0.300 .198 697.600 0.700 0.045 0.150 9 3
i 82 22.000 0.550 .247 784.800 0.700 0.045 0.150 9 3
i 82 22.500 0.550 .22  490.500 0.700 0.045 0.150 9 3
i 82 23.000 0.550 .275 523.200 0.700 0.045 0.150 9 3
i 82 23.500 0.300 .22  588.600 0.700 0.045 0.150 9 3
i 82 23.750 0.300 .198 627.840 0.700 0.045 0.150 9 3
i 82 24.000 2.050 .247 697.600 0.700 0.045 0.150 9 3
// bar 6 (lower)
i 82 21.000 0.300 .305 392.400 0.700 0.045 0.150 9 3
i 82 21.250 0.300 .198 436.000 0.700 0.045 0.150 9 3
i 82 21.500 0.800 .22  470.080 0.700 0.045 0.150 9 3
i 82 22.250 0.300 .198 313.920 0.700 0.045 0.150 9 3
i 82 22.500 0.300 .22  348.800 0.700 0.045 0.150 9 3
i 82 22.750 0.300 .198 392.400 0.700 0.045 0.150 9 3
i 82 23.000 0.300 .275 418.560 0.700 0.045 0.150 9 3
i 82 23.250 0.300 .198 392.400 0.700 0.045 0.150 9 3
i 82 23.500 0.300 .22  348.800 0.700 0.045 0.150 9 3
i 82 23.750 0.300 .198 313.920 0.700 0.045 0.150 9 3
i 82 24.000 0.550 .247 294.300 0.700 0.045 0.150 9 3
i 82 24.500 0.300 .22  523.200 0.700 0.045 0.150 9 3
i 82 24.750 0.300 .198 490.500 0.700 0.045 0.150 9 3
// bar 7 (lower)
i 82 25.000 1.050 .305 523.200 0.700 0.045 0.150 9 3

// comb filter
// P1    p2     p3     p4    p5       p6     p7
//       start  dur    amp   combFrq  ring   %comb
//i182 1.5 24.6 .25 246.9 .3 .5
i 182  1.5 24.6 .1  880   .3 1.0  // comb filter effect stronger
end
</CsScore>
</CsoundSynthesizer>
