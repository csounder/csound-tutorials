<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-wind-multi-fx-modern.csd: Multi-Effects Processor 2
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
Tab76@global:i = ftgen(76, 0, 16384, -17, 0, 0, 70, 1, 99, 2, 140, 3, 198, 4)  // bassclar wavetables
Tab77@global:i = ftgen(77, 0, 64, -2, 78, 79, 80, 5.293, 81, 82, 83, 3.726, 84, 85, 86, 4.229, 87, 88, 89, 1.620, 90, 91, 92, 1.347)
Tab78@global:i = ftgen(78, 0, 4097, -9, 3, 1.148, 0)
Tab79@global:i = ftgen(79, 0, 4097, -9, 4, 0.027, 0, 5, 1.620, 0, 6, 0.023, 0, 7, 0.545, 0)
Tab81@global:i = ftgen(81, 0, 4097, -9, 2, 0.024, 0, 3, 0.985, 0)
Tab82@global:i = ftgen(82, 0, 4097, -9, 4, 0.039, 0, 5, 0.740, 0, 7, 0.178, 0)
Tab84@global:i = ftgen(84, 0, 4097, -9, 3, 0.492, 0)
Tab85@global:i = ftgen(85, 0, 4097, -9, 5, 0.730, 0, 6, 0.061, 0, 7, 0.678, 0)
Tab87@global:i = ftgen(87, 0, 4097, -9, 3, 0.084, 0)
Tab88@global:i = ftgen(88, 0, 4097, -9, 4, 0.025, 0, 5, 0.359, 0, 6, 0.072, 0, 7, 0.440, 0)
Tab89@global:i = ftgen(89, 0, 4097, -9, 9, 0.271, 0, 10, 0.087, 0, 11, 0.095, 0, 12, 0.079, 0, 13, 0.061, 0, 14, 0.093, 0, 15, 0.058, 0, 16, 0.045, 0, 18, 0.026, 0, 19, 0.027, 0, 22, 0.023, 0)
Tab90@global:i = ftgen(90, 0, 4097, -9, 2, 0.040, 0, 3, 0.354, 0)
Tab91@global:i = ftgen(91, 0, 4097, -9, 5, 0.178, 0, 6, 0.058, 0, 7, 0.294, 0)
Tab92@global:i = ftgen(92, 0, 4097, -9, 8, 0.081, 0, 9, 0.073, 0, 10, 0.230, 0, 11, 0.048, 0, 12, 0.052, 0, 13, 0.067, 0, 16, 0.028, 0)

// multpro2.orc (in the global subdirectory on the CD-ROM)

// instr 99 - general wavetable wind instrument going to multi-effect processor 2
// instr 199 - globabal multi-effect processor 2 (with ring modulation, filter, comb filter, spatialization)

gseed@global:i = 0.5
gwtsin@global:i = 1
gsig@global:a init 0
instr 99                                // general wind instrument going to multi-effect 2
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
  dur:i = p3                            // duration
  amp:i = p4                            // overall amplitude scaling factor
  ifreq:i = p5                          // pitch in Hertz
  ivibd:i = abs(p6 * ifreq / 100.0)     // vibrato depth relative to fund. freq
  att:i = p7                            // attack time
  dec:i = p8                            // decay time
  brite:i = tablei:i(p9, 2)             // lowpass filter cutoff frequency
  tablno:i = table:i(p10, 3)            // select first wavetable number for this
  // instrument (in table 3)
  sus:i = dur - att - dec - 0.005       // sustain time
  vibr1:i = 2.5 + gseed
  gseed = frac(gseed * 105.947)
  vibr2:i = 4.5 + gseed
  gseed = frac(gseed * 105.947)
  phase:i = gseed                       // use same phase for all wavetables
  gseed = frac(gseed * 105.947)
  // ___________________________________________________________; range-specific variables
  range:i = table:i(ifreq, tablno)      // frequency range of current note
  tabl2:i = tablno + 1
  iwt1:i = 1                            // wavetable numbers
  iwt2:i = table:i((range * 4), tabl2)
  iwt3:i = table:i((range * 4) + 1, tabl2)
  iwt4:i = table:i((range * 4) + 2, tabl2)
  norm:i = table:i((range * 4) + 3, tabl2) // normalization factor
  // ___________________________________________________________; vibrato block
  kvibd:k = linseg:k(0.1, 0.8 * dur, 1, 0.2 * dur, 0.7) // vibrato
  kvibd = kvibd * ivibd                 // vibrato depth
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
  filt:a = tone(sig, brite)             // lowpass filter for brightness control
  sig = balance(filt, sig)
  gsig = gsig + sig                     // send signal to global multi-effect 2
  // out     asig                                      ; DO NOT OUTPUT asig
endin

instr 199                               // global multi-effect processor 2
  // ring mod, filt, comb filt, spatialization
  // parameters
  // p4 initial frequency for modulated cosine
  // p5 ending frequency for modulated cosine
  // p6 ring modulation switch:
  // 0=output original signal only (without ring modulation)
  // 1=output both original and ring modulated signals

  // p7 frequency of the comb filter
  // p8 initial filter cutoff/center frequency
  // p9 ending filter cutoff/center frequency
  // p10 initial bandwidth for reson and areson filters
  // p11 ending bandwidth for reson and areson filters
  // p12 percent duration to wait before glissando
  // (e.g., p6=.1 means hold the initial frequency for 10% of the note duration before glissing)
  // p13 percent duration of glissando
  // (e.g., p7=.5 means gliss over half the note's duration)
  // p14 attenuation factor for the input signal
  // p15 ring time for comb filter
  // p16 filter switch (0=no filter, 1=LP filter, 2=BP filter, 3=notch filter, 4=HP filter, 5=comb filter)
  // p17 second comb filter switch (0=no second comb filter, 5=second comb filter)
  // p18    initial panning position (1 is full left, 0 is full right, and .5 is center)
  // p19    intermediate panning  position (1 is full left, 0 is full right, and .5 is center)
  // p20    ending panning position (1 is full left, 0 is full right, and .5 is center)
  // p21    percent duration of change from initial panning position to intermediate panning position
  // (e.g., .5 means make the first change over half the note's duration)
  // p22    initial reverb time
  // p23    intermediate reverb time
  // p24   final reverb time
  // p25   % of reverb relative to source signal at start of note
  // p26   % of reverb relative to source signal at middle of note (intermediate position)
  // p27   % of reverb relative to source signal at end of note

  dur:i = p3                            // set the duration at p3

  // initial variables for ring modulator:
  modfreq:i = p4                        // 1st frequency for ring mod (larger number gives more modulation)
  modfreq2:i = p5                       // last frequency for ring modulator
  modfreq = (modfreq <= 0 ? 0.01 : modfreq) // check for 0 values and fix them
  modfreq2 = (modfreq2 <= 0 ? 0.01 : modfreq2) // check for 0 values and fix them
  switch1:i = p6                        // switch chooses ring modulator (1 = modulator)
  wave:i = 1                            // sine wave (can try with other wavetables)

  // initial variables for filter:
  ifreq:i = p7                          // frequency for comb filter
  filt1:i = p8                          // first filter frequency
  ifilt2:i = p9                         // last filter frequency
  bw1:i = p10                           // first bandwidth for reson and areson filters
  bw2:i = p11                           // last bandwidth for reson and areson filters
  p12 = (p12 <= 0 ? 0.001 : p12)        // check for 0 values and fix them
  p13 = (p13 <= 0 ? 0.001 : p13)        // check for 0 values and fix them
  wait:i = p12 * dur                    // duration of wait before glissando
  gliss:i = p13 * dur                   // duration of glissando
  if (wait + gliss < dur) goto rm1
  wait = 0.99 * dur * wait / (wait + gliss)
  gliss = 0.99 * dur * gliss / (wait + gliss)
rm1:
  stay:i = dur - (wait + gliss)         // hold for remainder of note
  attn:i = p14                          // set attenuation for input signal
  ring:i = p15                          // ring time for comb filter
  switch2:i = p16                       // filter switch (0=none, 1=LP, 2=BP, 3=notch, 4=HP, 5=comb)
  switch3:i = p17                       // switch for 2nd comb (0=no second comb, 5=second comb)
  loop:i = 1 / ifreq                    // loop time (loop time is 1/freq)

  // initial variables for stereo panning:
  left1:i = p18                         // initial position for pan - percent left channel
  left2:i = p19                         // second position for pan - percent left channel
  left3:i = p20                         // end position for pan - percent left channel
  left1 = (left1 <= 0 ? 0.01 : left1)   // keep values between 0 and 1
  left1 = (left1 >= 1 ? 0.99 : left1)
  left2 = (left2 <= 0 ? 0.01 : left2)
  left2 = (left2 >= 1 ? 0.99 : left2)
  left3 = (left3 <= 0 ? 0.01 : left3)
  left3 = (left3 >= 1 ? 0.99 : left3)
  right1:i = 1 - left1                  // initial position for pan - percent right channel
  right2:i = 1 - left2                  // second position for pan - percent right channel
  right3:i = 1 - left3                  // end position for pan - percent right channel
  p21 = (p21 <= 0 ? 0.01 : p21)         // keep values between 0 and 1
  p21 = (p21 >= 1 ? 0.99 : p21)
  pan1:i = p21 * dur                    // time for first panning segment
  ipan2:i = dur - pan1                  // time for second panning segment

  // initial variables for reverb:
  revtime1:i = p22                      // set first duration of reverb time
  revtime2:i = p23                      // set middle duration of reverb time
  revtime3:i = p24                      // set final duration of reverb time
  rev1:i = p25                          // first percent for reverberated signal
  rev2:i = p26                          // middle percent for reverberated signal
  rev3:i = p27                          // last percent for reverberated signal
  rev1 = (rev1 <= 0 ? 0.01 : rev1)      // keep values between 0 and 1
  rev1 = (rev1 >= 1 ? 0.99 : rev1)
  rev2 = (rev2 <= 0 ? 0.01 : rev2)
  rev2 = (rev2 >= 1 ? 0.99 : rev2)
  rev3 = (rev3 <= 0 ? 0.01 : rev3)
  rev3 = (rev3 >= 1 ? 0.99 : rev3)
  unrev1:i = 1 - rev1
  unrev2:i = 1 - rev2
  unrev3:i = 1 - rev3
  ring2:i = (revtime3 > revtime2 ? revtime3 : revtime2)
  ring2 = (revtime1 > ring2 ? revtime1 : ring2)
  extend:i = (ring2 > 2 * ring ? ring2 : 2 * ring)
  p3 = p3 + extend                      // lengthen p3 by reverb time or comb time

  sig:a = gsig * attn                   // set and attenuate the input signal

ringmod:
  if switch1 == 0 goto filters
  modfr:k = linseg:k(modfreq, wait, modfreq, gliss, modfreq2, stay, modfreq2)
  mod:a = oscili:a(1, modfr, wave)      // modulator
  sig = sig * mod                       // ring modulated signal

filters:
  kfreq:k = linseg:k(filt1, wait, filt1, gliss, ifilt2, stay, ifilt2)
  kbw:k = linseg:k(bw1, wait, bw1, gliss, bw2, stay, bw2)

  if switch2 == 1 goto lowpass
  if switch2 == 2 goto bandpass
  if switch2 == 3 goto notch
  if switch2 == 4 goto highpass
  if switch2 == 5 goto comb
  goto comb2

lowpass:
  filt:a = tone(sig, kfreq)
  afilt2:a = tone(filt, kfreq)          // filter out high freqs: kfreq = half amplitude point
  goto filtbal

bandpass:
  filt = reson(sig, kfreq, kbw, 0)
  afilt2 = reson(filt, kfreq, kbw, 0)   // bandpass: kfreq = center frequency of passband
  goto filtbal

notch:
  filt = areson(sig, kfreq, kbw, 1)
  afilt2 = areson(filt, kfreq, kbw, 1)  // notch: kfreq = center frequency of notch
  goto filtbal

highpass:
  filt = atone(sig, kfreq)
  afilt2 = atone(filt, kfreq)           // filter out low freqs: kfreq = half amplitude point
  goto filtbal

filtbal:
  sig = balance(afilt2, sig)            // balance
  goto comb2

comb:
  acomb:a = comb(sig, ring, loop)       // args: sig, ring time, loop time
  sig = acomb
  goto comb2

comb2:
  if switch3 == 0 goto reverb
  acomb = comb(sig, ring, loop)         // args: sig, ring time, loop time
  sig = acomb

reverb:
  percent:a = linseg:a(rev1, pan1, rev2, ipan2, rev3, 1, rev3) // percent reverb
  unreverb:a = linseg:a(unrev1, pan1, unrev2, ipan2, unrev3, 1, unrev3) // remaining percent
  revtime:k = linseg:k(revtime1, pan1, revtime2, ipan2, revtime3, 1, revtime3) // reverb time
  ac1:a = comb(sig, revtime, 0.0297)    // reverberate the signal
  ac2:a = comb(sig, revtime, 0.0371)
  ac3:a = comb(sig, revtime, 0.0411)
  ac4:a = comb(sig, revtime, 0.0437)
  acomb = ac1 + ac2 + ac3 + ac4
  ap1:a = alpass(acomb, 0.09683, 0.005)
  rev:a = alpass(ap1, 03292, 0.0017)
  areverb:a = (unreverb * sig) + (percent * rev) // mix first percent of reverberated signal

leftchannel:
  panl:a = linseg:a(left1, pan1, left2, ipan2, left3, 1, left3) // amplitude envelope for left channel
  panl = sqrt(panl)
  sigl:a = panl * areverb

rightchannel:
  panr:a = linseg:a(right1, pan1, right2, ipan2, right3, 1, right3) // amplitude envelope for right channel
  panr = sqrt(panr)
  sigr:a = panr * areverb

  outs sigl, sigr                       // output reverberated stereo signal
  gsig = 0                              // set gasig to 0 to prevent feedback
endin
</CsInstruments>
<CsScore>
// multpro2.sco (in the global subdirectory on the CD-ROM)
// bass clarinet with ring modulation, filter, comb filter and spatialization

f 80 0 4097 -9 8 0.056 0 9 1.113 0 10 0.033 0 11 0.866 0 12 0.038 0 13 0.324 0 14 0.086 0 15 0.219 0
    16 0.127 0 17 0.057 0 18 0.026 0 19 0.029 0 20 0.081 0 21 0.133 0 22 0.123 0 23 0.157 0 24 0.232
    0 25 0.077 0 26 0.064 0 27 0.241 0 28 0.187 0 29 0.244 0 30 0.202 0 31 0.116 0 32 0.023 0 34
    0.081 0 35 0.157 0 36 0.106 0 37 0.158 0 38 0.036 0 39 0.095 0 41 0.117 0 43 0.048 0 44 0.025 0
f 83 0 4097 -9 9 0.093 0 10 0.050 0 11 0.285 0 12 0.083 0 13 0.317 0 14 0.137 0 15 0.400 0 16 0.047
    0 17 0.476 0 18 0.128 0 19 0.370 0 20 0.054 0 21 0.093 0 22 0.083 0 23 0.110 0 24 0.030 0 25
    0.061 0 26 0.056 0 27 0.113 0 28 0.225 0 29 0.050 0 30 0.091 0 31 0.022 0 32 0.034 0 34 0.055 0
    35 0.039 0
f 86 0 4097 -9 8 0.217 0 9 1.125 0 10 0.131 0 11 0.383 0 12 0.092 0 13 0.314 0 14 0.104 0 15 0.139 0
    16 0.135 0 17 0.218 0 18 0.044 0 19 0.135 0 20 0.283 0 21 0.046 0 22 0.150 0 24 0.059 0 25 0.029
    0 26 0.047 0 29 0.029 0 30 0.044 0 31 0.050 0 32 0.041 0

t 0 66
// P1   p2      p3      p4      p5        p6      p7      p8      p9  p10
//      start   dur     amp     Hertz     vibr    att     dec     br  in#
// pickup at score marking 6
i 99 1.340 0.150 .763 81.750 0.000 0.040 0.050 9 6
i 99 1.440 0.230 .763 93.013 0.000 0.040 0.070 9 6
i 99 1.670 0.330 .763 93.013 0.000 0.040 0.080 9 6
// bar 1 of solo
i 99 2.000 0.150 .763 81.750  0.000 0.040 0.050 9 6
i 99 2.100 0.150 .763 93.013  0.000 0.040 0.050 9 6
i 99 2.200 0.200 .763 93.013  0.000 0.040 0.050 9 6
i 99 2.400 0.200 .763 93.013  0.000 0.040 0.050 9 6
i 99 2.600 0.200 .763 93.013  0.000 0.040 0.050 9 6
i 99 2.800 0.200 .763 93.013  0.000 0.040 0.050 9 6
i 99 3.000 0.220 .763 93.013  0.000 0.040 0.050 9 6
i 99 3.125 0.220 .763 109.000 0.000 0.040 0.050 9 6
i 99 3.250 0.220 .763 163.500 0.000 0.040 0.050 9 6
i 99 3.375 0.220 .763 209.280 0.000 0.040 0.050 9 6
i 99 3.500 0.220 .763 186.027 0.000 0.040 0.050 9 6
i 99 3.625 0.220 .763 261.600 0.000 0.040 0.050 9 6
i 99 3.750 0.220 .763 163.500 0.000 0.040 0.050 9 6
i 99 3.875 0.220 .763 109.000 0.000 0.040 0.050 9 6
// bar 2 of solo
i 99 4.000 0.500 .763 93.013  0.000 0.040 0.100 9 6
i 99 4.500 0.170 .763 81.750  0.000 0.040 0.050 9 6
i 99 4.600 0.625 .763 93.013  0.000 0.050 0.100 9 6
i 99 5.125 0.220 .763 109.000 0.000 0.040 0.050 9 6
i 99 5.250 0.220 .763 163.500 0.000 0.040 0.050 9 6
i 99 5.375 0.220 .763 209.280 0.000 0.040 0.050 9 6
i 99 5.500 0.220 .702 186.027 0.000 0.040 0.050 9 6
i 99 5.625 0.220 .763 261.600 0.000 0.040 0.050 9 6
i 99 5.750 0.220 .763 163.500 0.000 0.040 0.050 9 6
i 99 5.875 0.220 .763 109.000 0.000 0.040 0.050 9 6
// bar 3 of solo
i 99 6.000 0.220 .763 93.013  0.000 0.040 0.050 9 6
i 99 6.125 0.220 .763 109.000 0.000 0.040 0.050 9 6
i 99 6.250 0.220 .763 163.500 0.000 0.040 0.050 9 6
i 99 6.375 0.220 .763 209.280 0.000 0.040 0.050 9 6
i 99 6.500 0.220 .763 186.027 0.000 0.040 0.050 9 6
i 99 6.625 0.220 .763 261.600 0.000 0.040 0.050 9 6
i 99 6.750 0.220 .763 163.500 0.000 0.040 0.050 9 6
i 99 6.875 0.220 .763 109.000 0.000 0.040 0.050 9 6
i 99 7.000 0.300 .763 93.013  0.000 0.040 0.070 9 6
i 99 7.250 0.150 .763 81.750  0.000 0.040 0.050 9 6
i 99 7.350 0.150 .763 93.013  0.000 0.040 0.050 9 6
i 99 7.500 0.250 .763 93.013  0.000 0.040 0.070 9 6
i 99 7.750 0.250 .763 93.013  0.000 0.040 0.070 9 6

// multiprocessor 2: use only ONE line (each line gives a different timbre for the preceding score)
// P1    p2 p3  p4    p5     p6  p7    p8    p9    p10  p11    p12  p13   p14  p15  p16 p17 p18  p19  p20  p21  p22   p23   p24   p25   p26   p27
// ringmod......... filters................................................... stereo............. reverb.............................
//       st dur mfr1  mfr2   sw1 cmbfr filt1 filt2 bw1  bw2    wait gliss attn ring sw2 sw3 pan1 pan2 pan3 dur1 rtim1 rtim2 rtim3 %rev1 %rev2 %rev3
// i199  0  9   0       0    0   220    55   1760   0      0   .1   .8    .5   0    0   0   1    0    1    .5   .1    1.1   .5    .05   .5    .05   ; no filt
// I199  0  9   0       0    0   220    55   1760   0      0   .1   .8    .5   0    1   0   1    0    1    .5   .1    1.1   .5    .05   .5    .05   ; lp
// I199  0  9   0       0    0   880    55   1760   1    100   .1   .8    .5   0    2   0   1    0    1    .5   .1    1.1   .5    .05   .5    .05   ; bp
// i199  0  9   0       0    0   220    55   1760   1   1000   .1   .8    .5   0    3   0   1    0    1    .5   .1    1.1   .5    .05   .5    .05   ; notch
// I199  0  9   0       0    0   880    55   1760   0      0   .1   .8    .5   0    4   0   1    0    1    .5   .1    1.1   .5    .05   .3    .05   ; hp
// i199  0  9   0       0    0   880    55   1760   0      0   .1   .8    .5   .3   5   0   1    0    1    .5   .1    1.1   .5    .05   .3    .05   ; comb

// I199  0  9   0       0    0   220    55   1760   0      0   .1   .8    .3   .3   1   5   1    0    1    .5   .1    1.1   .5    .05   .5    .05   ; lp
// I199  0  9   0       0    0   880    55   1760   1    100   .1   .8    .2   .3   2   5   1    0    1    .5   .1    1.1   .5    .05   .5    .05   ; bp
i 199 0 9 0 0 0 220 55 1760 1 1000 .1 .8 .3 .3 3 5 1 0 1 .5 .1 1.1 .5 .05 .5 .05  // notch
// I199  0  9   0       0    0   880    55   1760   0      0   .1   .8    .2   .3   4   5   1    0    1    .5   .1    1.1   .5    .05   .5    .05   ; hp
// i199  0  9   0       0    0   880    55   1760   0      0   .1   .8    .02  .3   5   5   1    0    1    .5   .1    1.1   .5    .05   .5    .05   ; comb

// i199  0  9   1     200    1   220    55   1760   0      0   .1   .8    .5   0    0   0   1    0    1    .5   .1    1.1   .5    .05   .5    .05   ; no filt
// I199  0  9   1     200    1   220    55   1760   0      0   .1   .8    .5   0    1   0   1    0    1    .5   .1    1.1   .5    .05   .5    .05   ; lp
// I199  0  9   1     200    1   880    55   1760   1    100   .1   .8    .5   0    2   0   1    0    1    .5   .1    1.1   .5    .05   .5    .05   ; bp
// i199  0  9   1     200    1   220    55   1760   1   1000   .1   .8    .5   0    3   0   1    0    1    .5   .1    1.1   .5    .05   .5    .05   ; notch
// I199  0  9   1     200    1   880    55   1760   0      0   .1   .8    .5   0    4   0   1    0    1    .5   .1    1.1   .5    .05   .5    .05   ; hp
// i199  0  9   1     200    1   880    55   1760   0      0   .1   .8    .04  .3   5   0   1    0    1    .5   .1    1.1   .5    .05   .5    .05   ; comb

// I199  0  9   1     200    1   220    55   1760   0      0   .1   .8    .1   .3   1   5   1    0    1    .5   .1    1.1   .5    .05   .5    .05   ; lp
// I199  0  9   1     200    1   880    55   1760   1    100   .1   .8    .2   .3   2   5   1    0    1    .5   .1    1.1   .5    .05   .5    .05   ; bp
// i199  0  9   1     200    1   220    55   1760   1   1000   .1   .8    .2   .3   3   5   1    0    1    .5   .1    1.1   .5    .05   .5    .05   ; notch
// I199  0  9   1     200    1   880    55   1760   0      0   .1   .8    .1   .3   4   5   1    0    1    .5   .1    1.1   .5    .05   .5    .05   ; hp
// i199  0  9   1     200    1   880    55   1760   0      0   .1   .8    .001 .3   5   5   1    0    1    .5   .1    1.1   .5    .05   .5    .05   ; comb
end
</CsScore>
</CsoundSynthesizer>
