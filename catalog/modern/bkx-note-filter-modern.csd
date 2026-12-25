<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-note-filter-modern.csd: A Filter on Each Note
// Andrew Horner and Lydia Ayers. From The Csound Catalog: Cooking with Csound, by Horner and Ayers. Modern (Csound 7) style.
// From the book Cooking with Csound by Horner and Ayers (A-R Editions): https://www.areditions.com/horner-cooking-with-csound-das018.html

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, -9, 1, 1.000, 0)  // sine wave
Tab2@global:i = ftgen(2, 0, 16, -2, 40, 40, 80, 160, 320, 640, 1280, 2560, 5120, 10240, 10240)  // filter cutoff table
Tab3@global:i = ftgen(3, 0, 64, -2, 0, 11, 22, 29, 42, 57, 76, 93, 111, 131, 152, 171, 191, 211, 239, 258, 275, 297, 311)  // instr wt# table
Tab4@global:i = ftgen(4, 0, 5, -9, 1, 0.0, 0)  // zero-amp sine wave
Tab111@global:i = ftgen(111, 0, 16384, -17, 0, 0, 42, 1, 57, 2, 76, 3, 101, 4, 136, 5)  // contrabassoon wavetables
Tab112@global:i = ftgen(112, 0, 64, -2, 113, 114, 115, 254, 116, 117, 118, 15.412, 119, 120, 121, 70.299, 122, 123, 124, 35.023, 125, 126, 127, 22.423, 128, 129, 130, 12.339)
Tab113@global:i = ftgen(113, 0, 4097, -9, 2, 14.555, 0, 3, 25.859, 0)
Tab114@global:i = ftgen(114, 0, 4097, -9, 4, 25.932, 0, 5, 55.018, 0, 6, 61.778, 0, 7, 9.391, 0)
Tab116@global:i = ftgen(116, 0, 4097, -9, 2, 1.575, 0, 3, 1.889, 0)
Tab117@global:i = ftgen(117, 0, 4097, -9, 4, 4.725, 0, 5, 1.501, 0, 6, 6.094, 0, 7, 0.271, 0)
Tab119@global:i = ftgen(119, 0, 4097, -9, 2, 7.873, 0, 3, 9.447, 0)
Tab120@global:i = ftgen(120, 0, 4097, -9, 4, 23.625, 0, 5, 7.506, 0, 6, 30.469, 0, 7, 1.356, 0)
Tab122@global:i = ftgen(122, 0, 4097, -9, 2, 8.036, 0, 3, 11.208, 0)
Tab123@global:i = ftgen(123, 0, 4097, -9, 4, 5.508, 0, 5, 1.684, 0, 6, 0.464, 0, 7, 5.992, 0)
Tab124@global:i = ftgen(124, 0, 4097, -10, 0, 0, 0, 0, 0, 0, 0, 5.732, 2.540, 3.028, 2.852, 1.680, 1.556, 0.628, 0.644, 0.280, 0.340, 0.288, 0.220, 0.668, 0.676, 0.460, 0.000, 0.404, 0.228, 0.116, 0.176, 0.104, 0.124)
Tab125@global:i = ftgen(125, 0, 4097, -9, 2, 3.566, 0, 3, 4.243, 0)
Tab126@global:i = ftgen(126, 0, 4097, -9, 4, 7.499, 0, 5, 2.625, 0, 6, 7.361, 0, 7, 0.622, 0)
Tab127@global:i = ftgen(127, 0, 4097, -10, 0, 0, 0, 0, 0, 0, 0, 0.513, 0.226, 0.402, 0.598, 0.707, 0.390, 0.217, 0.070, 0.038, 0.050, 0.132, 0.185, 0.141, 0.053, 0.047, 0.023, 0.009, 0.009, 0.035, 0.012)
Tab128@global:i = ftgen(128, 0, 4097, -9, 2, 6.144, 0, 3, 4.640, 0)
Tab129@global:i = ftgen(129, 0, 4097, -9, 4, 1.257, 0, 5, 1.976, 0, 6, 0.378, 0, 7, 0.399, 0)

// filtnote.orc (in the noteffct subdirectory on the CD-ROM)

// instr 157 - general wavetable wind instrument with ring modulation
// instr 194 - global reverb

gseed@global:i = 0.5
gwtsin@global:i = 1
grev@global:a init 0
instr 157                              // general wind instrument with filtering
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
  // p11 initial filter frequency
  // p12 ending filter frequency
  // p13 initial bandwidth for reson and areson filters
  // p14 ending bandwidth for reson and areson filters
  // p15 percent duration to wait before frequency change
  // (e.g., .1 means use the initial frequency for 10% of the note duration before beginning freq. change)
  // p16 percent duration for frequency change
  // (e.g., .5 means make the change over half the note's duration)
  // p17 attenuation factor for filtered signal
  // p18 filter switch (0=no filter, 1=LP filter, 2=BP filter, 3=notch filter, 4=HP filter)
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
  ifilt1:i = p11                       // first filter frequency
  ifilt2:i = p12                       // last filter frequency
  bw1:i = p13                          // first bandwidth for reson and areson filters
  bw2:i = p14                          // last bandwidth for reson and areson filters
  p15 = (p15 <= 0 ? 0.001 : p15)       // check for 0 values and fix them
  p16 = (p16 <= 0 ? 0.001 : p16)       // check for 0 values and fix them
  wait:i = p15 * dur                   // duration of wait before glissando
  gliss:i = p16 * dur                  // duration of glissando
  if (wait + gliss < dur) goto filt1
  wait = 0.99 * dur * wait / (wait + gliss)
  gliss = 0.99 * dur * gliss / (wait + gliss)
filt1:
  stay:i = dur - (wait + gliss)        // hold for remainder of note
  attn:i = p17                         // set attenuation for output signal
  iswitch:i = p18                      // switch chooses filter
  // (1=lowpass, 2=bandpass, 3=notch, 4=highpass)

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
  // ___________________________________________________________; filtering
  input:a = sig                        // set ainput to original signal
  if iswitch == 0 goto filtend
  kfreq = linseg:k(ifilt1, wait, ifilt1, gliss, ifilt2, stay, ifilt2)
  kbw:k = linseg:k(bw1, wait, bw1, gliss, bw2, stay, bw2)
  if iswitch == 1 goto lowpass
  if iswitch == 2 goto bandpass
  if iswitch == 3 goto notch
  if iswitch == 4 goto highpass

lowpass:
  filt = tone(sig, kfreq)
  afilt2:a = tone(filt, kfreq)         // filter out high freqs: kfreq = half amplitude point
  goto filtbal

bandpass:
  filt = reson(sig, kfreq, kbw, 0)
  afilt2 = reson(filt, kfreq, kbw, 0)  // bandpass: kfreq = center frequency of passband
  goto filtbal

notch:
  filt = areson(sig, kfreq, kbw, 1)
  afilt2 = areson(filt, kfreq, kbw, 1) // notch: kfreq = center frequency of notch
  goto filtbal

highpass:
  filt = atone(sig, kfreq)
  afilt2 = atone(filt, kfreq)          // filter out low freqs: kfreq = half amplitude point

filtbal:
  sig = balance(afilt2, input * attn)  // balance and attenuate amplitude

filtend:
  grev = grev + sig                    // send signal to global reverberator
  // out     asig                                      ; DO NOT OUTPUT asig
endin

instr 194                              // global reverberation instrument
  // parameters
  // p4 reverb time
  // p5 % of reverb relative to source signal
  // p6 gain to control the final amplitude of the signal
  dur:i = p3
  revtime:i = p4                       // set duration of reverb time
  ireverb:i = p5                       // percent for reverberated signal
  igain:i = p6                         // gain for the final signal amplitude
  ireverb = (ireverb > 0.99 ? 0.99 : ireverb) // check limit
  ireverb = (ireverb < 0 ? 0 : ireverb) // check limit
  acoustic:i = 1 - ireverb             // percent for acoustic signal
  p3 = p3 + revtime + 0.1              // lengthen p3 to include reverb time

  ac1:a = comb(grev, revtime, 0.0297)
  ac2:a = comb(grev, revtime, 0.0371)
  ac3:a = comb(grev, revtime, 0.0411)
  ac4:a = comb(grev, revtime, 0.0437)
  acomb:a = ac1 + ac2 + ac3 + ac4
  ap1:a = alpass(acomb, 0.09683, 0.005)
  rev:a = alpass(ap1, 0.03292, 0.0017)
  aout:a = (acoustic * grev) + (ireverb * rev) // mix the signal
  outall aout * igain                  // attenuate and output the signal
  grev = 0                             // set garev to 0 to prevent feedback
endin
</CsInstruments>
<CsScore>
// filtnote.sco (in the noteffct subdirectory on the CD-ROM)
// note-specific filtering example (with contrabassoon)

f 115 0 4097 -10 0 0 0 0 0 0 0 62.144 15.432 7.345 12.448 4.482 8.831 20.487 7.613 2.144 4.507 8.246
    2.850 2.192 0.487 0.719 1.145 0.719 1.681 1.608 0.743 0.378 0.499 1.864 1.742 1.620 1.048 0.390
    0.865 0.414 0.329 0.414 0.037 0.097 0.146 0.597 0.365 0.256 0.938 0.585 0.378 0.207 0.292 0.280
    0.341 0.719 0.365 0.499 0.414 0.402 0.305 0.475 0.122 0.122 0.171 0.122 0.183 0.037 0.171 0.073
    0.134 0.146 0.134 0.073 0.000 0.256 0.158 0.122 0.171 0.158 0.207 0.097 0.146 0.037 0.317 0.219
    0.073 0.256 0.085 0.122 0.122 0.085 0.012 0.061 0.024 0.097 0.122 0.012 0.158 0.183 0.073 0.122
    0.122 0.158 0.183 0.183 0.195 0.280 0.171 0.097 0.110 0.122 0.110 0.122 0.219 0.183 0.183 0.219
    0.183 0.158 0.231 0.219 0.268 0.219 0.183 0.231 0.183 0.195 0.085 0.097 0.110 0.085 0.049 0.024
    0.061 0.097 0.085 0.037 0.122 0.097 0.061 0.183 0.073 0.146 0.024 0.219 0.146 0.085 0.158 0.097
    0.134 0.061 0.073 0.097 0.073 0.049 0.085 0.061 0.049 0.097 0.110 0.073 0.049 0.061 0.037 0.061
    0.097 0.085 0.061 0.085 0.085 0.049 0.097 0.085 0.085 0.049 0.012 0.049 0.037 0.037 0.012 0.024
    0.024 0.024 0.073 0.024 0.024 0.037 0.061 0.061 0.037 0.085 0.061 0.037 0.037 0.049 0.049 0.012
    0.012 0.024 0.012
f 118 0 4097 -10 0 0 0 0 0 0 0 0.104 0.132 1.420 0.796 0.806 0.951 1.587 0.342 0.153 0.030 0.580
    0.627 0.289 0.194 0.098 0.114 0.138 0.193 0.188 0.188 0.084 0.005 0.022 0.066 0.073 0.150 0.130
    0.094 0.031 0.069 0.098 0.107 0.039 0.114 0.019 0.021 0.015 0.018 0.008 0.008 0.018 0.017 0.028
    0.017 0.027 0.018 0.028 0.018 0.027 0.035 0.018 0.008 0.032 0.037 0.008 0.012 0.027 0.028 0.015
    0.006 0.017 0.008 0.005 0.019 0.006 0.006 0.010 0.023 0.031 0.014 0.030 0.026 0.019 0.017 0.018
    0.028 0.023 0.024 0.021 0.009 0.018 0.028 0.013 0.018 0.012 0.017 0.027 0.012 0.006
f 121 0 4097 -10 0 0 0 0 0 0 0 0.521 0.662 7.102 3.978 0.765 1.632 1.967 4.749 0.868 0.572 0.424
    0.469 0.540 0.405 0.829 1.215 0.604 0.720 0.617 0.514 0.758 0.225 0.231 0.148 0.276 0.315 0.167
    0.360 0.270 0.051 0.051 0.154 0.064 0.103 0.116 0.064
f 130 0 4097 -9 8 0.241 0 9 0.487 0 10 0.096 0 11 0.077 0 12 0.189 0 13 0.050 0 14 0.268 0 15 0.048
    0 16 0.027 0 17 0.155 0 18 0.081 0 19 0.054 0 20 0.110 0 21 0.050 0 22 0.041 0 23 0.020 0 24
    0.039 0

t0 100
// the lowpass and highpass filter don't use p14 and p15
// P1  p2     p3  p4   p5     p6    p7    p8   p9 10 p11   p12   p13 p14  p15  p16 p17  p18
//    start  dur amp  Hertz  vibr  att   dec   br in filt1 filt2 bw1 bw2  wait gls attn sw
i 157 1.000  5   .238 139.52 1.000 0.230 0.100 5  8  55    220   0   0    .1   .4  .75  1  // LP
i 157 5.000  10  .397 69.76  1.000 0.230 0.100 5  8  220   880   1   100  .1   .4  .75  2  // BP
i 157 7.000  5   .397 104.14 1.000 0.230 0.100 5  8  55    220   1   1000 .2   .5  .75  3  // notch
i 157 9.000  6   .397 87.20  1.000 0.230 0.100 5  8  880   7040  0   0    .2   .4  .75  4  // HP
i 157 13.100 3   .397 122.08 1.000 0.130 0.100 5  8  220   880   1   100  .1   .4  .75  2  // BP

// reverb
// p1  p2    p3  p4      p5      p6
//    start dur revtime %reverb gain
i 194 0.5   18  1.5     .05     1.0
end
</CsScore>
</CsoundSynthesizer>
