<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-note-multi-fx-modern.csd: Many Effects on Each Note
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

// multnote.orc (in the noteffct subdirectory on the CD-ROM)

// instr 176 - general wavetable wind instrument with multiprocessing

gseed@global:i = 0.5
gwtsin@global:i = 1
instr 176                                 // general wavetable wind instrument with multiprocessing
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
  // p12 flanging depth ("amount" of flanging): 0=minimum amount, 1=maximum
  // p13 minimum delay time; range: .001-.008" (must be greater than zero)
  // p14 maximum delay time, e.g. .003-.016" (must be greater than minimum delay time)
  // p15 flanging rate (rate of change between minimum and maximum delay times)
  // set so that flanger sweeps up and down every few seconds
  // typical values range from .25 (4" sweeps) to .5 (2" sweeps)
  // p16 % of feedback, typical values vary from .1 to .5
  // 0=no feedback, values close to 1.0 produce video game effects
  // p17 phasing-flanging-ringModulation switch
  // 0=no flanging (original signal only without phasing, flanging, or ring modulation)
  // 1=phasing only, 2=ring modulation, 3=flanging and ring modulation, 4=flanging
  // p18 initial frequency for modulated cosine
  // p19 ending frequency for modulated cosine
  // p20 initial filter cutoff/center frequency
  // p21 ending filter cutoff/center frequency
  // p22 initial bandwidth for reson and areson filters
  // p23 ending bandwidth for reson and areson filters
  // p24 percent duration to wait before glissando
  // (e.g., p6=.1 means hold the initial frequency for 10% of the note duration before glissing)
  // p25 percent duration of glissando
  // (e.g., p7=.5 means gliss over half the note's duration)
  // p26 attenuation factor for the input signal
  // p27 ring time for comb filter
  // p28 filter switch (0=no filter, 1=LP filter, 2=BP filter, 3=notch filter, 4=HP filter, 5=comb filter)
  // p29 initial panning position (1 is full left, 0 is full right, and .5 is center)
  // p30 intermediate panning  position (1 is full left, 0 is full right, and .5 is center)
  // p31 ending panning position (1 is full left, 0 is full right, and .5 is center)
  // p32 percent duration of change from initial panning position to intermediate panning position
  // (e.g., .5 means make the first change over half the note's duration)
  // p33 initial reverb time
  // p34 intermediate reverb time
  // p35 final reverb time
  // p36 % of reverb relative to source signal at start of note
  // p37 % of reverb relative to source signal at middle of note (intermediate position)
  // p38 % of reverb relative to source signal at end of note
  // p39 amplitude scaler for echos (amount each echo is attenuated)
  // p40 echo time (should be greater than 40ms to be heard as a discrete echo)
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
  // ___________________________________________________________; phasing initial variables
  off1:i = p11
  off2:i = 2 * off1
  off3:i = 3 * off1
  off4:i = 4 * off1
  // ___________________________________________________________; flanging initial variables
  depth:i = p12
  depth = (depth < 0 ? 0 : depth)
  depth = (depth > 1 ? 1 : depth)
  mindt:i = p13
  maxdt:i = p14
  mindt = (p13 > p14 ? p14 : mindt)
  maxdt = (p13 > p14 ? p13 : maxdt)
  mindt = (mindt < 0.001 ? 0.001 : mindt)
  mindt = (mindt > 0.008 ? 0.008 : mindt)
  maxdt = (maxdt < mindt + 0.002 ? mindt + 0.002 : maxdt)
  rate:i = p15
  rate = (rate < 0.000001 ? 0.000001 : rate)
  feedback:i = p16
  feedback = (feedback < 0.01 ? 0.01 : feedback)
  feedback = (feedback > 0.99 ? 0.99 : feedback)
  switch1:i = p17
  delaylim:i = maxdt + 0.01
  add:i = maxdt * log(0.001) / log(feedback) // extend duration to avoid early cutoff
  p3 = (switch1=3 ? p3 + add : p3)
  p3 = (switch1=4 ? p3 + add : p3)
  // ___________________________________________________________; ring modulation initial variables
  modfreq:i = p18
  modfreq2:i = p19
  wave:i = 1                              // sine wave (can try with other wavetables)
  // ___________________________________________________________; filter initial variables
  ifilt1:i = p20                          // first filter frequency
  ifilt2:i = p21                          // last filter frequency
  bw1:i = p22                             // first bandwidth for reson and areson filters
  bw2:i = p23                             // last bandwidth for reson and areson filters
  p24 = (p24 <= 0 ? 0.001 : p24)          // check for 0 values and fix them
  p25 = (p25 <= 0 ? 0.001 : p25)          // check for 0 values and fix them
  wait:i = p24 * dur                      // duration of wait before glissando
  gliss:i = p25 * dur                     // duration of glissando
  if (wait + gliss < dur) goto filt1
  wait = 0.99 * dur * wait / (wait + gliss)
  gliss = 0.99 * dur * gliss / (wait + gliss)
filt1:
  stay:i = dur - (wait + gliss)           // hold for remainder of note
  attn:i = p26                            // set attenuation factor for input signal
  ring:i = p27                            // ring time for comb filter
  switch2:i = p28                         // switch chooses filter
  // (1=LP, 2=BP, 3=notch, 4=HP, 5=comb)
  loop:i = 1 / (ifreq)                    // comb loop time (loop time is 1/fundFreq)
  p3 = (switch2=5 ? p3 + 2 * ring : p3)   // extend comb duration to avoid early cutoff
  // ___________________________________________________________; spatialization initial variables
  left1:i = p29                           // initial position for pan - percent left channel
  left2:i = p30                           // second position for pan - percent left channel
  left3:i = p31                           // ending position for pan - percent left channel
  left1 = (left1 <= 0 ? 0.01 : left1)
  left1 = (left1 >= 1 ? 0.99 : left1)
  left2 = (left2 <= 0 ? 0.01 : left2)
  left2 = (left2 >= 1 ? 0.99 : left2)
  left3 = (left3 <= 0 ? 0.01 : left3)
  left3 = (left3 >= 1 ? 0.99 : left3)
  right1:i = 1 - left1                    // initial position for pan - percent right channel
  right2:i = 1 - left2                    // second position for pan - percent right channel
  right3:i = 1 - left3                    // ending position for pan - percent right channel
  p32 = (p32 <= 0 ? 0.01 : p32)           // keep values between 0 and 1
  p32 = (p32 >= 1 ? 0.99 : p32)
  time1:i = p32 * dur                     // time for first panning/rev segment
  time2:i = dur - time1                   // time for second panning/rev segment

  revtime1:i = p33                        // set first duration of reverb time
  revtime2:i = p34                        // set middle duration of reverb time
  revtime3:i = p35                        // set final duration of reverb time
  rev1:i = p36                            // first percent for reverberated signal
  rev2:i = p37                            // middle percent for reverberated signal
  rev3:i = p38                            // last percent for reverberated signal
  rev1 = (rev1 <= 0 ? 0.01 : rev1)        // keep values between 0 and 1
  rev1 = (rev1 >= 1 ? 0.99 : rev1)
  rev2 = (rev2 <= 0 ? 0.01 : rev2)
  rev2 = (rev2 >= 1 ? 0.99 : rev2)
  rev3 = (rev3 <= 0 ? 0.01 : rev3)
  rev3 = (rev3 >= 1 ? 0.99 : rev3)
  unrev1:i = 1 - rev1
  unrev2:i = 1 - rev2
  unrev3:i = 1 - rev3
  ring = (revtime3 > revtime2 ? revtime3 : revtime2)
  ring = (revtime1 > ring ? revtime1 : ring)
  p3 = p3 + ring                          // lengthen p3 by longest reverb time

  feedback = p39                          // echo amplitude scale
  iecho:i = p40                           // echo time
  p3 = p3 + iecho * log(0.0001) / log(feedback) // also extend duration to avoid echo cutoff

  // ___________________________________________________________; other initial variables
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
  if switch1 == 1 goto dophasing
  awt1:a = oscili:a(mp1, kfreq, iwt1, phase)
  awt2:a = oscili:a(mp2, kfreq, iwt2, phase)
  awt3:a = oscili:a(mp3, kfreq, iwt3, phase)
  awt4:a = oscili:a(mp4, kfreq, iwt4, phase)
  goto endphasing
  // ___________________________________________________________; phasing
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

endphasing:
  sig:a = (awt1 + awt2 + awt3 + awt4) * amp / norm
  filt:a = tone(sig, brite)               // lowpass filter for brightness control
  sig = balance(filt, sig)
  // ___________________________________________________________; flanging
  if switch1 < 3 goto flangend
  if switch1 > 4 goto flangend
  input:a = sig                           // set ainput to original signal
  deltime:k = oscil:k(0.5, rate, gwtsin, gseed) // sweeping
  gseed = frac(gseed * 105.947)
  deltime = deltime + 0.5                 // normalize to [0, 1]
  deltime = deltime * (maxdt - mindt) + mindt
  dump:a delayr delaylim
  adelay:a = deltapi(deltime)
  // add any custom feedback modifications (e.g. lowpass filtering) to adelay here
  source:a = input + feedback * adelay
  delayw source
  flange:a = depth * adelay
  sig = sig + flange                      // add flanged signal
flangend:
  // ___________________________________________________________; ring modulation
  if switch1 < 2 goto rmend               // no ring modulation
  if switch1 > 3 goto rmend               // no ring modulation
  input = sig                             // set ainput to original signal
  modfr:k = linseg:k(modfreq, wait, modfreq, gliss, modfreq2, stay, modfreq2)
  mod:a = oscili:a(1, modfr, wave, 0.25)  // modulator
  rmsig:a = input * mod                   // ring modulated signal
  sig = (rmsig + input) / 2               // output combined signal
rmend:
  // ___________________________________________________________; filtering
  sig = sig * attn                        // attenuation
  kfreq = linseg:k(ifilt1, wait, ifilt1, gliss, ifilt2, stay, ifilt2)
  kbw:k = linseg:k(bw1, wait, bw1, gliss, bw2, stay, bw2)

  if switch2 == 1 goto lowpass
  if switch2 == 2 goto bandpass
  if switch2 == 3 goto notch
  if switch2 == 4 goto highpass
  if switch2 == 5 goto comb
  goto filtend

lowpass:
  filt = tone(sig, kfreq)
  afilt2:a = tone(filt, kfreq)            // filter out high freqs: kfreq = half amplitude point
  goto filtbal

bandpass:
  filt = reson(sig, kfreq, kbw, 0)
  afilt2 = reson(filt, kfreq, kbw, 0)     // bandpass: kfreq = center frequency of passband
  goto filtbal

notch:
  filt = areson(sig, kfreq, kbw, 1)
  afilt2 = areson(filt, kfreq, kbw, 1)    // notch: kfreq = center frequency of notch
  goto filtbal

highpass:
  filt = atone(sig, kfreq)
  afilt2 = atone(filt, kfreq)             // filter out low freqs: kfreq = half amplitude point
  goto filtbal

filtbal:
  sig = balance(afilt2, sig)              // balance
  goto filtend

comb:
  acomb:a = comb(sig, ring, loop)         // args: sig, ring time, loop time
  sig = acomb
  goto filtend
filtend:
  // ___________________________________________________________; spatialization
reverb:
  percent:a = linseg:a(rev1, time1, rev2, time2, rev3, 1, rev3) // percent reverb
  unreverb:a = linseg:a(unrev1, time1, unrev2, time2, unrev3, 1, unrev3) // remaining percent
  revtime:k = linseg:k(revtime1, time1, revtime2, time2, revtime3, 1, revtime3) // reverb time
  ac1:a = comb(sig, revtime, 0.0297)
  ac2:a = comb(sig, revtime, 0.0371)
  ac3:a = comb(sig, revtime, 0.0411)
  ac4:a = comb(sig, revtime, 0.0437)
  acomb = ac1 + ac2 + ac3 + ac4
  ap1:a = alpass(acomb, 0.09683, 0.005)
  rev:a = alpass(ap1, 0.03292, 0.0017)
  sig = (unreverb * sig) + (percent * rev) // mix the signal

echo:
  input = sig                             // set ainput to original signal
  adelay delayr iecho
  // add any custom feedback modifications (e.g. lowpass filtering) to adelay here
  source = input + feedback * adelay
  delayw source
  sig = sig + adelay                      // add echo signal

panning:
  panl:a = linseg:a(left1, time1, left2, time2, left3, 1, left3) // amplitude envelope for left channel
  panr:a = linseg:a(right1, time1, right2, time2, right3, 1, right3) // amplitude envelope for right channel
  panl = sqrt(panl)
  panr = sqrt(panr)
  sigl:a = panl * sig                     // signal for left channel
  sigr:a = panr * sig                     // signal for right channel

  outs sigl, sigr                         // output stereo signal
endin
</CsInstruments>
<CsScore>
// multnote.sco (in the noteffct subdirectory on the CD-ROM)
// note-specific multi-effect processor example (with flute)

t0 100
// no effects (except spatialization)
// P1  p2     p3   p4   p5      p6    p7    p8   p9 10 p11  p12 p13   p14   p15   p16  p17 p18  p19  p20  p21  p22 p23  p24  p25 p26 p27  p28 p29 p30 p31 p32  p33   p34   p35   p36   p37   p38   p39   p40
// phas flanging...................... ringmod.. filters................................. spatialization..................................................
// start dur amp Hertz vibr att dec br in off dep mindt maxdt rate feed sw1 mfr1 mfr2 flt1 flt2 bw1 bw2 wait gls att ring sw2 pn1 pn2 pn3 dur1 rtim1 rtim2 rtim3 %rev1 %rev2 %rev3 eamp etime
i 176 1.000 5.5 .0137 558.080 1.000 0.230 0.100 5 2 .05 .5 .005 0.008 0.333 0.5 0 1 200 55 1760 0 0
    .1 .4 .2 0 1 .59 0 1 .5 0.091 0.441 0.927 0.123 0.290 0.443 0.415 0.231  // LP
i 176 5.000 9 .0137 279.040 1.000 0.230 0.100 5 2 .04 .5 .0025 0.008 0.333 0.6 . 1 200 220 7040 1
    100 .1 .4 .2 0 2 .59 0 1 .5 0.541 0.444 0.838 0.359 0.307 0.310 0.528 0.250  // BP
i 176 7.000 5 .0137 837.120 1.000 0.230 0.100 5 2 .07 .5 .0045 0.008 0.333 0.4 . 1 200 55 220 1 1000
    .2 .5 .2 0 3 .59 0 1 .5 0.960 0.708 0.243 0.284 0.280 0.853 0.485 0.186  // notch
i 176 9.000 6 .0137 697.600 1.000 0.230 0.100 5 2 .025 .5 .0025 0.008 0.333 0.85 . 1 200 220 7040 0
    0 .2 .4 .2 0 4 .59 0 1 .5 0.682 0.107 0.380 0.960 0.382 0.440 0.419 0.209  // HP
i 176 13.100 10 .0137 976.640 1.000 0.230 0.100 5 2 .03 .5 .003 0.008 0.333 0.2 . 1 200 220 7040 0 0
    .1 .4 .2 .3 5 .59 0 1 .5 0.873 0.570 0.973 0.745 0.915 0.652 0.527 0.264  // comb
s

// phasing
i 176 1.000 5.5 .0137 558.080 1.000 0.230 0.100 5 2 .05 .5 .005 0.008 0.333 0.5 1 1 200 55 1760 0 0
    .1 .4 .2 0 1 .59 0 1 .5 0.091 0.441 0.927 0.123 0.290 0.443 0.415 0.231  // LP
i 176 5.000 9 .0137 279.040 1.000 0.230 0.100 5 2 .04 .5 .0025 0.008 0.333 0.6 . 1 200 220 7040 1
    100 .1 .4 .2 0 2 .59 0 1 .5 0.541 0.444 0.838 0.359 0.307 0.310 0.528 0.250  // BP
i 176 7.000 5 .0137 837.120 1.000 0.230 0.100 5 2 .07 .5 .0045 0.008 0.333 0.4 . 1 200 55 220 1 1000
    .2 .5 .2 0 3 .59 0 1 .5 0.960 0.708 0.243 0.284 0.280 0.853 0.485 0.186  // notch
i 176 9.000 6 .0137 697.600 1.000 0.230 0.100 5 2 .025 .5 .0025 0.008 0.333 0.85 . 1 200 220 7040 0
    0 .2 .4 .2 0 4 .59 0 1 .5 0.682 0.107 0.380 0.960 0.382 0.440 0.419 0.209  // HP
i 176 13.100 10 .0137 976.640 1.000 0.230 0.100 5 2 .03 .5 .003 0.008 0.333 0.2 . 1 200 220 7040 0 0
    .1 .4 .2 .3 5 .59 0 1 .5 0.873 0.570 0.973 0.745 0.915 0.652 0.527 0.264  // comb
s

// ring modulation
i 176 1.000 5.5 .0137 558.080 1.000 0.230 0.100 5 2 .05 .5 .005 0.008 0.333 0.5 2 1 200 55 1760 0 0
    .1 .4 .2 0 1 .59 0 1 .5 0.091 0.441 0.927 0.123 0.290 0.443 0.415 0.231  // LP
i 176 5.000 9 .0137 279.040 1.000 0.230 0.100 5 2 .04 .5 .0025 0.008 0.333 0.6 . 1 200 220 7040 1
    100 .1 .4 .2 0 2 .59 0 1 .5 0.541 0.444 0.838 0.359 0.307 0.310 0.528 0.250  // BP
i 176 7.000 5 .0137 837.120 1.000 0.230 0.100 5 2 .07 .5 .0045 0.008 0.333 0.4 . 1 200 55 220 1 1000
    .2 .5 .2 0 3 .59 0 1 .5 0.960 0.708 0.243 0.284 0.280 0.853 0.485 0.186  // notch
i 176 9.000 6 .0137 697.600 1.000 0.230 0.100 5 2 .025 .5 .0025 0.008 0.333 0.85 . 1 200 220 7040 0
    0 .2 .4 .2 0 4 .59 0 1 .5 0.682 0.107 0.380 0.960 0.382 0.440 0.419 0.209  // HP
i 176 13.100 10 .0137 976.640 1.000 0.230 0.100 5 2 .03 .5 .003 0.008 0.333 0.2 . 1 200 220 7040 0 0
    .1 .4 .2 .3 5 .59 0 1 .5 0.873 0.570 0.973 0.745 0.915 0.652 0.527 0.264  // comb

// flanging

// flanging and ring modulation
</CsScore>
</CsoundSynthesizer>
