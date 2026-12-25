<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-wind-reorder-modern.csd: Effects in a New Order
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

// reorder.orc  (in the global subdirectory on the CD-ROM)
// (similar to multpro1.orc, but with ring modulation after comb filter 2)

// instr 80 - general wavetable wind instrument (going to filter)
// instr 181 - global lowpass, highpass, bandpass and notch filters (going to comb2)
// instr 183 - global comb filter 2 (going to ring modulator)
// instr 197 - global ring modulator (going to spatialization) [renumbered from i180]
// instr 198 - global spatialization (reverb & stereo panning

gseed@global:i = 0.5
gwtsin@global:i = 1
gring@global:a init 0
gfilt@global:a init 0
gcomb2@global:a init 0
grev@global:a init 0
instr 80                               // general wind instrument going to ring modulator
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
  dur:i = p3                           // duration
  amp:i = p4                           // overall amplitude scaling factor
  ifreq:i = p5                         // pitch in Hertz
  ivibd:i = abs(p6 * ifreq / 100.0)    // vibrato depth relative to fund. freq
  att:i = p7                           // attack time
  dec:i = p8                           // decay time
  brite:i = tablei:i(p9, 2)            // lowpass filter cutoff frequency
  tablno:i = table:i(p10, 3)           // select first wavetable number for this
  // instrument (in table 3)
  sus:i = dur - att - dec - 0.005      // sustain time
  vibr1:i = 2.5 + gseed
  gseed = frac(gseed * 105.947)
  vibr2:i = 4.5 + gseed
  gseed = frac(gseed * 105.947)
  phase:i = gseed                      // use same phase for all wavetables
  gseed = frac(gseed * 105.947)
  // ___________________________________________________________; range-specific variables
  range:i = table:i(ifreq, tablno)     // frequency range of current note
  tabl2:i = tablno + 1
  iwt1:i = 1                           // wavetable numbers
  iwt2:i = table:i((range * 4), tabl2)
  iwt3:i = table:i((range * 4) + 1, tabl2)
  iwt4:i = table:i((range * 4) + 2, tabl2)
  norm:i = table:i((range * 4) + 3, tabl2) // normalization factor
  // ___________________________________________________________; vibrato block
  kvibd:k = linseg:k(0.1, 0.8 * dur, 1, 0.2 * dur, 0.7) // vibrato
  kvibd = kvibd * ivibd                // vibrato depth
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
  filt:a = tone(sig, brite)            // lowpass filter for brightness control
  sig = balance(filt, sig)
  gfilt = gfilt + sig                  // send signal to global filter
  // out     asig                                      ; DO NOT OUTPUT asig
endin

instr 181                              // global filter: LP, HP, BP, Notch
  // parameters
  // p4 initial filter frequency
  // p5 ending filter frequency
  // p6 initial bandwidth for reson and areson filters
  // p7 ending bandwidth for reson and areson filters
  // p8 percent duration to wait before frequency change
  // (e.g., .1 means use the initial frequency for 10% of the note duration before beginning freq. change)
  // p9 percent duration for frequency change
  // (e.g., .5 means make the change over half the note's duration)
  // p10 attenuation factor for filtered signal
  // p11 filter switch (0=no filter, 1=LP filter, 2=BP filter, 3=notch filter, 4=HP filter)

  dur:i = p3
  ifilt1:i = p4                        // first filter frequency
  ifilt2:i = p5                        // last filter frequency
  bw1:i = p6                           // first bandwidth for reson and areson filters
  bw2:i = p7                           // last bandwidth for reson and areson filters
  p8 = (p8 <= 0 ? 0.001 : p8)          // check for 0 values and fix them
  p9 = (p9 <= 0 ? 0.001 : p9)          // check for 0 values and fix them
  wait:i = p8 * dur                    // duration of wait before glissando
  gliss:i = p9 * dur                   // duration of glissando
  if (wait + gliss < dur) goto filt1
  wait = 0.99 * dur * wait / (wait + gliss)
  gliss = 0.99 * dur * gliss / (wait + gliss)
filt1:
  stay:i = dur - (wait + gliss)        // hold for remainder of note
  attn:i = p10                         // set attenuation for output signal
  iswitch:i = p11                      // switch chooses filter
  // (1=lowpass, 2=bandpass, 3=notch, 4=highpass)
  sig:a = gfilt
  if iswitch == 0 goto filtend
  freq:k = linseg:k(ifilt1, wait, ifilt1, gliss, ifilt2, stay, ifilt2)
  kbw:k = linseg:k(bw1, wait, bw1, gliss, bw2, stay, bw2)
  if iswitch == 1 goto lowpass
  if iswitch == 2 goto bandpass
  if iswitch == 3 goto notch
  if iswitch == 4 goto highpass

lowpass:
  filt:a = tone(sig, freq)
  afilt2:a = tone(filt, freq)          // filter out high freqs: kfreq = half amplitude point
  goto filtbal

bandpass:
  filt = reson(sig, freq, kbw, 0)
  afilt2 = reson(filt, freq, kbw, 0)   // bandpass: kfreq = center frequency of passband
  goto filtbal

notch:
  filt = areson(sig, freq, kbw, 1)
  afilt2 = areson(filt, freq, kbw, 1)  // notch: kfreq = center frequency of notch
  goto filtbal

highpass:
  filt = atone(sig, freq)
  afilt2 = atone(filt, freq)           // filter out low freqs: kfreq = half amplitude point

filtbal:
  sig = balance(afilt2, gfilt * attn)  // balance and attenuate amplitude

filtend:
  gcomb2 = gcomb2 + sig                // send signal to global comb filter 2
  // out     asig                                      ; DO NOT OUTPUT asig
  gfilt = 0
endin

instr 183                              // global comb filter 2
  // parameters
  // p4 attenuation factor for the comb filtered signal
  // p5 frequency of the comb filter
  // p6 initial highpass filter cutoff frequency
  // p7 ending highpass filter cutoff frequency
  // p8 percent duration to wait before cutoff frequency changes
  // (e.g., .1 means use the initial cutoff frequency for 10% of the note duration before beginning change)
  // p9 percent duration of cutoff frequency change
  // (e.g., .5 means make the change over half the note's duration)
  // p10 ring time for comb filter
  // p11 percent duration from beginning of note to intermediate position (for change in % comb)
  // (e.g., .5 means half the note's duration)
  // p12 percent of combed signal at start of note
  // (1 means 100% comb 0% original, .5 means 50% comb 50% original)
  // p13 percent of combed signal at "middle" (p13*p3) of note
  // p14 percent of combed signal at end of note

  dur:i = p3
  amp:i = p4                           // set attenuation for output signal
  ifreq:i = p5                         // frequency for comb filter
  loop:i = 1 / ifreq                   // loop time (loop time is 1/freq)
  filt1:i = p6                         // initial HP filter cutoff frequency
  ifilt2:i = p7                        // ending filter cutoff frequency
  p8 = (p8 <= 0 ? 0.001 : p8)          // check for 0 values and fix them
  p9 = (p9 <= 0 ? 0.001 : p9)          // check for 0 values and fix them
  wait:i = p8 * dur                    // duration of wait before cutoff gliss
  gliss:i = p9 * dur                   // duration of cutoff gliss
  if (wait + gliss < dur) goto comb2a
  wait = 0.99 * dur * wait / (wait + gliss)
  gliss = 0.99 * dur * gliss / (wait + gliss)
comb2a:
  stay:i = dur - (wait + gliss)        // hold for remainder of note
  ring:i = p10                         // set ring time for comb filter
  p3 = p3 + 2 * ring                   // extend duration to avoid early cutoff
  p11 = (p11 <= 0 ? 0.01 : p11)        // keep values between 0 and 1
  p11 = (p11 >= 1 ? 0.99 : p11)
  dur1:i = p11 * dur                   // time for first %comb segment
  dur2:i = dur - dur1                  // time for second %comb segment
  comb1:i = p12                        // first percent for combed signal (vs orginal)
  comb2:i = p13                        // middle percent for combed signal (vs orginal)
  comb3:i = p14                        // last percent for combed signal (vs orginal)
  comb1 = (comb1 <= 0 ? 0.01 : comb1)  // check for values between 0 and 1
  comb1 = (comb1 >= 1 ? 0.99 : comb1)
  comb2 = (comb2 <= 0 ? 0.01 : comb2)
  comb2 = (comb2 >= 1 ? 0.99 : comb2)
  comb3 = (comb3 <= 0 ? 0.01 : comb3)
  comb3 = (comb3 >= 1 ? 0.99 : comb3)
  orig1:i = 1 - comb1                  // original signal is the rest
  orig2:i = 1 - comb2
  orig3:i = 1 - comb3

  kfreq:k = linseg:k(filt1, wait, filt1, gliss, ifilt2, stay, ifilt2)
  filt:a = atone(gcomb2, kfreq)        // HP filter
  afilt2:a = atone(filt, kfreq)        // HP filter
  bal:a = balance(afilt2, gcomb2)      // balance amplitude

  acomb:a = comb(bal, ring, loop)      // args: sig, ring time, loop time
  percent:a = linseg:a(comb1, dur1, comb2, dur2, comb3, ring, comb3) // percent reverb
  orig:a = linseg:a(orig1, dur1, orig2, dur2, orig3, ring, orig3) // remaining percent
  sig:a = amp * ((orig * gcomb2) + (percent * acomb))
  gring = gring + sig                  // send signal to global ring modulator
  // out     asig                                      ; DO NOT OUTPUT asig
  gcomb2 = 0
endin

instr 197                              // global ring modulator
  // parameters
  // p4 initial frequency for modulated cosine
  // p5 ending frequency for modulated cosine
  // p6 percent duration to wait before glissando
  // (e.g., p6=.1 means hold the initial frequency for 10% of the note duration before glissing)
  // p7 percent duration of glissando
  // (e.g., p7=.5 means gliss over half the note's duration)
  // p8 attenuation factor for the ring modulated signal
  // p9 wavetable number for the modulated waveform
  // p10 percent duration from beginning of note to intermediate position (for change in % ring modulation)
  // (e.g., .5 means half the note's duration)
  // p11 % of ring modulation relative to source signal at start of note
  // p12 % of ring modulation relative to source signal at "middle" of note (at p10*p3)
  // p13 % of ring modulation relative to source signal at end of note

  dur:i = p3
  ifreq:i = p4
  freq2:i = p5
  p6 = (p6 <= 0 ? 0.001 : p6)          // check for 0 values and fix them
  p7 = (p7 <= 0 ? 0.001 : p7)          // check for 0 values and fix them
  wait:i = p6 * dur                    // duration of wait before glissando
  gliss:i = p7 * dur                   // duration of glissando
  if (wait + gliss < dur) goto rm1
  wait = 0.99 * dur * wait / (wait + gliss)
  gliss = 0.99 * dur * gliss / (wait + gliss)
rm1:
  stay:i = dur - (wait + gliss)        // hold for remainder of note
  attn:i = p8
  wave:i = p9
  p10 = (p10 <= 0 ? 0.01 : p10)        // check for values between 0 and 1
  p10 = (p10 >= 1 ? 0.99 : p10)        // check for values between 0 and 1
  dur1:i = p10 * dur
  dur2:i = dur - dur1
  mod1:i = p11                         // initial percent of ring modulated signal
  mod2:i = p12                         // middle percent of ring modulated signal
  mod3:i = p13                         // ending percent of ring modulated signal
  mod1 = (mod1 <= 0 ? 0.01 : mod1)     // check for values between 0 and 1
  mod1 = (mod1 >= 1 ? 0.99 : mod1)
  mod2 = (mod2 <= 0 ? 0.01 : mod2)
  mod2 = (mod2 >= 1 ? 0.99 : mod2)
  mod3 = (mod3 <= 0 ? 0.01 : mod3)
  mod3 = (mod3 >= 1 ? 0.99 : mod3)
  unmod1:i = 1 - mod1
  unmod2:i = 1 - mod2
  unmod3:i = 1 - mod3

  kfreq:k = linseg:k(ifreq, wait, ifreq, gliss, freq2, stay, freq2)
  mod:a = oscili:a(1, kfreq, wave, 0.25) // modulator
  rmsig:a = gring * mod                // ring modulated signal
  rmsig = attn * rmsig                 // attenuate the ring modulated signal
  percent:a = linseg:a(mod1, dur1, mod2, dur2, mod3) // percent ring modulation
  unmod:a = linseg:a(unmod1, dur1, unmod2, dur2, unmod3) // remaining percent
  sig:a = (unmod * gring) + (percent * rmsig) // mix percent of modulated signal

  grev = grev + sig                    // send signal to global spatialization
  // out     asig                                      ; DO NOT OUTPUT asig
  gring = 0
endin

instr 198                              // global spatialization instrument
  // parameters
  // p4    initial panning position (1 is full left, 0 is full right, and .5 is center)
  // p5    intermediate panning  position (1 is full left, 0 is full right, and .5 is center)
  // p6    ending panning position (1 is full left, 0 is full right, and .5 is center)
  // p7    percent duration of change from initial panning position to intermediate panning position
  // (e.g., .5 means make the first change over half the note's duration)
  // p8    initial reverb time
  // p9    intermediate reverb time
  // p10   final reverb time
  // p11   % of reverb relative to source signal at start of note
  // p12   % of reverb relative to source signal at middle of note (intermediate position)
  // p13   % of reverb relative to source signal at end of note
  // p14   gain to control the final amplitude of the signal

  dur:i = p3                           // set the duration at p3
  left1:i = p4                         // initial position for pan - percent left channel
  left2:i = p5                         // second position for pan - percent left channel
  left3:i = p6                         // ending position for pan - percent left channel
  left1 = (left1 <= 0 ? 0.01 : left1)
  left1 = (left1 >= 1 ? 0.99 : left1)
  left2 = (left2 <= 0 ? 0.01 : left2)
  left2 = (left2 >= 1 ? 0.99 : left2)
  left3 = (left3 <= 0 ? 0.01 : left3)
  left3 = (left3 >= 1 ? 0.99 : left3)
  right1:i = 1 - left1                 // initial position for pan - percent right channel
  right2:i = 1 - left2                 // second position for pan - percent right channel
  right3:i = 1 - left3                 // ending position for pan - percent right channel
  p7 = (p7 <= 0 ? 0.01 : p7)           // keep values between 0 and 1
  p7 = (p7 >= 1 ? 0.99 : p7)
  pan1:i = p7 * dur                    // time for first panning segment
  ipan2:i = dur - pan1                 // time for second panning segment

  revtime1:i = p8                      // set first duration of reverb time
  revtime2:i = p9                      // set middle duration of reverb time
  revtime3:i = p10                     // set final duration of reverb time
  rev1:i = p11                         // first percent for reverberated signal
  rev2:i = p12                         // middle percent for reverberated signal
  rev3:i = p13                         // last percent for reverberated signal
  attn:i = p14                         // attenuation
  rev1 = (rev1 <= 0 ? 0.01 : rev1)     // check for 0 values and fix them
  rev1 = (rev1 >= 1 ? 0.99 : rev1)
  rev2 = (rev2 <= 0 ? 0.01 : rev2)
  rev2 = (rev2 >= 1 ? 0.99 : rev2)
  rev3 = (rev3 <= 0 ? 0.01 : rev3)
  rev3 = (rev3 >= 1 ? 0.99 : rev3)
  unrev1:i = 1 - rev1
  unrev2:i = 1 - rev2
  unrev3:i = 1 - rev3
  ring:i = (revtime3 > revtime2 ? revtime3 : revtime2)
  ring = (revtime1 > ring ? revtime1 : ring)
  p3 = p3 + ring                       // lengthen p3 by longest reverb time

reverb:
  percent:a = linseg:a(rev1, pan1, rev2, ipan2, rev3, 1, rev3) // percent reverb
  unreverb:a = linseg:a(unrev1, pan1, unrev2, ipan2, unrev3, 1, unrev3) // remaining percent
  revtime:k = linseg:k(revtime1, pan1, revtime2, ipan2, revtime3, 1, revtime3) // reverb time
  ac1:a = comb(grev, revtime, 0.0297)  // reverberate the signal
  ac2:a = comb(grev, revtime, 0.0371)
  ac3:a = comb(grev, revtime, 0.0411)
  ac4:a = comb(grev, revtime, 0.0437)
  acomb:a = ac1 + ac2 + ac3 + ac4
  ap1:a = alpass(acomb, 0.09683, 0.005)
  rev:a = alpass(ap1, 03292, 0.0017)
  areverb:a = (unreverb * grev) + (percent * rev) // mix first percent of reverberated signal
  areverb = areverb * attn             // attenuation

leftchannel:
  panl:a = linseg:a(left1, pan1, left2, ipan2, left3, 1, left3) // amplitude envelope for left channel
  panl = sqrt(panl)
  sigl:a = panl * areverb

rightchannel:
  panr:a = linseg:a(right1, pan1, right2, ipan2, right3, 1, right3) // amplitude envelope for right channel
  panr = sqrt(panr)
  sigr:a = panr * areverb

  outs sigl, sigr                      // output reverberated stereo signal
  grev = 0                             // set garev to 0 to prevent feedback
endin
</CsInstruments>
<CsScore>
// reorder.sco (in the global subdirectory on the CD-ROM)
// (similar to multpro1.sco, but with ring modulation after comb filter 2)
// Bach's Fugue #2 in C Minor for oboe duet

t 0 80
// P1   p2       p3      p4     p5        p6      p7      p8      p9  p10
//      start    dur     amp    Hertz     vibr    att     dec     br  in#
// bar 1
i 80 1.500 0.300 .22  523.200 0.700 0.045 0.150 9 3
i 80 1.750 0.300 .198 490.500 0.700 0.045 0.150 9 3
i 80 2.000 0.550 .247 523.200 0.700 0.045 0.150 9 3
i 80 2.500 0.550 .22  392.400 0.700 0.045 0.150 9 3
i 80 3.000 0.550 .275 418.560 0.700 0.045 0.150 9 3
i 80 3.500 0.300 .22  523.200 0.700 0.045 0.150 9 3
i 80 3.750 0.300 .198 490.500 0.700 0.045 0.150 9 3
i 80 4.000 0.550 .247 523.200 0.700 0.045 0.150 9 3
i 80 4.500 0.550 .22  588.600 0.700 0.045 0.150 9 3
// bar 2
i 80 5.000 0.550 .305 392.400 0.700 0.045 0.150 9 3
i 80 5.500 0.300 .22  523.200 0.700 0.045 0.150 9 3
i 80 5.750 0.300 .198 490.500 0.700 0.045 0.150 9 3
i 80 6.000 0.550 .247 523.200 0.700 0.045 0.150 9 3
i 80 6.500 0.550 .22  588.600 0.700 0.045 0.150 9 3
i 80 7.000 0.300 .275 348.800 0.700 0.045 0.150 9 3
i 80 7.250 0.300 .198 392.400 0.700 0.045 0.150 9 3
i 80 7.500 1.050 .22  418.560 0.700 0.045 0.150 9 3
i 80 8.500 0.300 .22  392.400 0.700 0.045 0.150 9 3
i 80 8.750 0.300 .198 348.800 0.700 0.045 0.150 9 3
// bar 3 (upper)
i 80 9.500  0.300 .22  784.800 0.700 0.045 0.150 9 3
i 80 9.750  0.300 .198 744.107 0.700 0.045 0.150 9 3
i 80 10.000 0.550 .247 784.800 0.700 0.045 0.150 9 3
i 80 10.500 0.550 .22  523.200 0.700 0.045 0.150 9 3
i 80 11.000 0.550 .275 627.840 0.700 0.045 0.150 9 3
i 80 11.500 0.300 .22  784.800 0.700 0.045 0.150 9 3
i 80 11.750 0.300 .198 744.107 0.700 0.045 0.150 9 3
i 80 12.000 0.550 .247 784.800 0.700 0.045 0.150 9 3
i 80 12.500 0.550 .22  872.000 0.700 0.045 0.150 9 3
// bar 3 (lower)
i 80 9.000  0.300 .305 313.920 0.700 0.045 0.150 9 3
i 80 9.250  0.300 .198 523.200 0.700 0.045 0.150 9 3
i 80 9.500  0.300 .22  490.500 0.700 0.045 0.150 9 3
i 80 9.750  0.300 .198 436.000 0.700 0.045 0.150 9 3
i 80 10.000 0.300 .247 392.400 0.700 0.045 0.150 9 3
i 80 10.250 0.300 .198 348.800 0.700 0.045 0.150 9 3
i 80 10.500 0.300 .22  313.920 0.700 0.045 0.150 9 3
i 80 10.750 0.300 .198 294.300 0.700 0.045 0.150 9 3
i 80 11.000 0.550 .275 261.600 0.700 0.045 0.150 9 3
i 80 11.500 0.550 .22  627.840 0.700 0.045 0.150 9 3
i 80 12.000 0.550 .247 588.600 0.700 0.045 0.150 9 3
i 80 12.500 0.550 .22  523.200 0.700 0.045 0.150 9 3
// bar 4 (upper)
i 80 13.000 0.550 .305 588.600 0.700 0.045 0.150 9 3
i 80 13.500 0.300 .22  784.800 0.700 0.045 0.150 9 3
i 80 13.750 0.300 .198 744.107 0.700 0.045 0.150 9 3
i 80 14.000 0.550 .247 784.800 0.700 0.045 0.150 9 3
i 80 14.500 0.550 .22  872.000 0.700 0.045 0.150 9 3
i 80 15.000 0.300 .275 523.200 0.700 0.045 0.150 9 3
i 80 15.250 0.300 .198 588.600 0.700 0.045 0.150 9 3
i 80 15.500 1.050 .247 627.840 0.700 0.045 0.150 9 3
i 80 16.500 0.300 .22  588.600 0.700 0.045 0.150 9 3
i 80 16.750 0.300 .198 523.200 0.700 0.045 0.150 9 3
// bar 4 (lower)
i 80 13.000 0.550 .305 470.080 0.700 0.045 0.150 9 3
i 80 13.500 0.550 .22  436.000 0.700 0.045 0.150 9 3
i 80 14.000 0.550 .247 470.080 0.700 0.045 0.150 9 3
i 80 14.500 0.550 .22  523.200 0.700 0.045 0.150 9 3
i 80 15.000 0.550 .275 372.053 0.700 0.045 0.150 9 3
i 80 15.500 0.550 .22  392.400 0.700 0.045 0.150 9 3
i 80 16.000 0.550 .247 436.000 0.700 0.045 0.150 9 3
i 80 16.500 0.550 .22  372.053 0.700 0.045 0.150 9 3
// bar 5 (upper)
i 80 17.000 0.550 .305 470.080 0.700 0.045 0.150 9 3
i 80 17.500 0.300 .22  627.840 0.700 0.045 0.150 9 3
i 80 17.750 0.300 .198 588.600 0.700 0.045 0.150 9 3
i 80 18.000 0.550 .247 627.840 0.700 0.045 0.150 9 3
i 80 18.500 0.550 .22  392.400 0.700 0.045 0.150 9 3
i 80 19.000 0.550 .275 418.560 0.700 0.045 0.150 9 3
i 80 19.500 0.300 .22  697.600 0.700 0.045 0.150 9 3
i 80 19.750 0.300 .198 627.840 0.700 0.045 0.150 9 3
i 80 20.000 0.550 .247 697.600 0.700 0.045 0.150 9 3
i 80 20.500 0.550 .22  436.000 0.700 0.045 0.150 9 3
// bar 5 (lower)
i 80 17.000 1.050 .305 392.400 0.700 0.045 0.150 9 3
i 80 18.250 0.300 .198 261.600 0.700 0.045 0.150 9 3
i 80 18.500 0.300 .22  294.300 0.700 0.045 0.150 9 3
i 80 18.750 0.300 .198 313.920 0.700 0.045 0.150 9 3
i 80 19.000 0.300 .275 348.800 0.700 0.045 0.150 9 3
i 80 19.250 0.300 .198 392.400 0.700 0.045 0.150 9 3
i 80 19.500 0.800 .22  418.560 0.700 0.045 0.150 9 3
i 80 20.250 0.300 .198 294.300 0.700 0.045 0.150 9 3
i 80 20.500 0.300 .22  313.920 0.700 0.045 0.150 9 3
i 80 20.750 0.300 .198 348.800 0.700 0.045 0.150 9 3
// bar 6 (upper)
i 80 21.000 0.550 .305 470.080 0.700 0.045 0.150 9 3
i 80 21.500 0.300 .22  784.800 0.700 0.045 0.150 9 3
i 80 21.750 0.300 .198 697.600 0.700 0.045 0.150 9 3
i 80 22.000 0.550 .247 784.800 0.700 0.045 0.150 9 3
i 80 22.500 0.550 .22  490.500 0.700 0.045 0.150 9 3
i 80 23.000 0.550 .275 523.200 0.700 0.045 0.150 9 3
i 80 23.500 0.300 .22  588.600 0.700 0.045 0.150 9 3
i 80 23.750 0.300 .198 627.840 0.700 0.045 0.150 9 3
i 80 24.000 2.050 .247 697.600 0.700 0.045 0.150 9 3
// bar 6 (lower)
i 80 21.000 0.300 .305 392.400 0.700 0.045 0.150 9 3
i 80 21.250 0.300 .198 436.000 0.700 0.045 0.150 9 3
i 80 21.500 0.800 .22  470.080 0.700 0.045 0.150 9 3
i 80 22.250 0.300 .198 313.920 0.700 0.045 0.150 9 3
i 80 22.500 0.300 .22  348.800 0.700 0.045 0.150 9 3
i 80 22.750 0.300 .198 392.400 0.700 0.045 0.150 9 3
i 80 23.000 0.300 .275 418.560 0.700 0.045 0.150 9 3
i 80 23.250 0.300 .198 392.400 0.700 0.045 0.150 9 3
i 80 23.500 0.300 .22  348.800 0.700 0.045 0.150 9 3
i 80 23.750 0.300 .198 313.920 0.700 0.045 0.150 9 3
i 80 24.000 0.550 .247 294.300 0.700 0.045 0.150 9 3
i 80 24.500 0.300 .22  523.200 0.700 0.045 0.150 9 3
i 80 24.750 0.300 .198 490.500 0.700 0.045 0.150 9 3
// bar 7 (lower)
i 80 25.000 1.050 .305 523.200 0.700 0.045 0.150 9 3

// filter
// P1     p2    p3     p4    p5      p6     p7    p8   p9    p10  p11
//    start dur  filt1 filt2 bw1 bw2 wait gliss attn switch
i 181 1.5   24.6 55    1760  0   0   .1   .4    1    0  // no filter
// i181   1.5   24.6    55   1760      0      0   .1   .4    1    1   ; lowpass filter
// i181   1.5   24.6   220   7040      1    100   .1   .4    1    2   ; bandpass filter
// i181   1.5   24.6    55    220      1   1000   .2   .5    1    3   ; notch filter
// i181   1.5   24.6   220   7040      0      0   .2   .4    1    4   ; highpass filter

// comb filter 2
// P1   p2    p3    p4   p5     p6    p7    p8   p9    p10   p11   p12    p13    p14
//    start dur  amp combfr filt1 filt2 wait gliss ring dur1 %comb1 %comb2 %comb3
i 183 1.5   24.6 .25 880    220   7040  .1   .4    .3   .5   .5     1      .01

// ring modulator
// P1     p2    p3     p4    p5    p6   p7    p8    p9    p10   p11   p12   p13
//    start dur  freq1 freq2 wait gliss attn wave dur1 %mod1 %mod2 %mod3
i 197 1.5   24.6 1     200   .2   .7    .5   1    .5   .5    1     .01

// spatial (stereo and reverb)
// P1   p2    p3    p4   p5   p6   p7   p8       p9       p10      p11   p12   p13   p14
//    start dur  pan1 pan2 pan3 dur1 revtime1 revtime2 revtime3 %rev1 %rev2 %rev3 gain
i 198 1.5   24.6 1    0    1    .5   .05      1.5      .5       .01   .5    .01   .9
end
</CsScore>
</CsoundSynthesizer>
