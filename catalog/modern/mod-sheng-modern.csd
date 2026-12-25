<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-sheng-modern.csd: Sheng: A Chinese Mouth Organ
// After Andrew Horner and Lydia Ayers. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.
// After the book Cooking with Csound by Horner and Ayers (A-R Editions): https://www.areditions.com/horner-cooking-with-csound-das018.html

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 16, -2, 40, 40, 80, 160, 320, 640, 1280, 2560, 5120, 10240, 10240)
Tab11@global:i = ftgen(11, 0, 4097, -10, 1)
Tab31@global:i = ftgen(31, 0, 4097, -9, 2, 1, 0, 3, .16, 0, 4, 1.16, 0, 5, .45, 0, 6, .33, 0)
Tab33@global:i = ftgen(33, 0, 4097, -9, 7, .21, 0, 8, .33, 0, 9, .36, 0, 10, .3, 0, 11, .76, 0, 12, .38, 0, 13, .5, 0, 14, .07, 0)
Tab34@global:i = ftgen(34, 0, 4097, -9, 7, .43, 0, 8, 1.2, 0, 9, .4, 0, 10, .3, 0, 11, .1, 0)
Tab35@global:i = ftgen(35, 0, 4097, -9, 2, .58, 0, 3, .83, 0, 4, .83, 0)
Tab36@global:i = ftgen(36, 0, 4097, -9, 5, 2.1, 0, 6, 1.2, 0, 7, .4, 0)

// sheng.orc

// instr 11 - sheng
// instr 194 - reverb

gseed@global:i = 0.5
gwtsin@global:i = 11
grev@global:a init 0

instr 11                                          // sheng

  // parameters
  // p4 overall amplitude scaling factor
  // p5 pitch in Hertz (normal pitch range: G4 - F6)
  // p6 percent vibrato depth, recommended values in range [-1., +1.]
  // 0.0 -> no vibrato
  // +1. -> 1% vibrato depth, where vibrato rate increases slightly
  // 1. -> 1% vibrato depth, where vibrato rate decreases slightly
  // p7 attack time in seconds
  // recommended value:  .1 (.03 for short notes)
  // p8 decay time in seconds
  // recommended value: .2 (.04 for short notes)
  // p9 overall brightness / filter cutoff factor
  // 1 -> least bright / minimum filter cutoff frequency (40 Hz)
  // 9 -> brightest / maximum filter cutoff frequency (10,240Hz)

  // initial variables
  ampscale:i = p4                                 // overall amplitude scaling factor
  ifreq:i = cpspch(p5)                            // pitch in Hertz
  ivibdepth:i = abs(p6 * ifreq / 100.0)           // vibrato depth relative to fundamental frequency
  attack:i = p7 * (1.1 - 0.2 * gseed)             // attack time with up to +-10% random deviation
  gseed = frac(gseed * 105.947)                   // reset giseed
  decay:i = p8 * (1.1 - 0.2 * gseed)              // decay time with up to +-10% random deviation
  gseed = frac(gseed * 105.947)
  filtcut:i = tablei:i(p9, 2)                     // lowpass filter cutoff frequency

  attack = (attack < 6 / kr ? 6 / kr : attack)    // minimal attack length
  decay = (decay < 6 / kr ? 6 / kr : decay)       // minimal decay length
  sustain:i = p3 - attack - decay
  p3 = (sustain < 5 / kr ? attack + decay + 5 / kr : p3) // minimal sustain length
  sustain = (sustain < 5 / kr ? 5 / kr : sustain)
  att:i = attack / 6
  sus:i = sustain / 4
  dec:i = decay / 6
  phase:i = gseed                                 // use same phase for all wavetables
  gseed = frac(gseed * 105.947)

  // vibrato block
  kvibdepth:k = linseg:k(0.1, 0.8 * 0.625, 1, 0.2 * 0.625, 0.7)
  kvibdepth = kvibdepth * ivibdepth               // vibrato depth
  vibdepthr:k = randi:k(0.1 * kvibdepth, 5, gseed) // up to 10% vibrato depth variation
  gseed = frac(gseed * 105.947)
  kvibdepth = kvibdepth + vibdepthr
  vibr1:i = gseed                                 // vibrato rate
  gseed = frac(gseed * 105.947)
  vibr2:i = gseed
  gseed = frac(gseed * 105.947)

  if p6 < 0 goto vibrato1
  vibrate:k = linseg:k(2.5 + vibr1, 0.625, 4.5 + vibr2, 1, 4.5 + vibr2) // if p6 positive vibrato gets faster
  goto vibrato2
vibrato1:
  vibr3:i = gseed
  gseed = frac(gseed * 105.947)
  vibrate = linseg:k(3.5 + vibr1, 0.1, 4.5 + vibr2, 0.625 - 0.1, 2.5 + vibr3, 1, 2.5 + vibr3) // if p6 negative vibrato gets slower
vibrato2:
  vibrater:k = randi:k(0.1 * vibrate, 5, gseed)   // up to 10% vibrato rate variation
  gseed = frac(gseed * 105.947)
  vibrate = vibrate + vibrater
  vib:k = oscil:k(kvibdepth, vibrate, gwtsin)

  fdev1:i = -0.03 * gseed                         // frequency deviation
  gseed = frac(gseed * 105.947)
  fdev2:i = 0.003 * gseed
  gseed = frac(gseed * 105.947)
  fdev3:i = -0.0015 * gseed
  gseed = frac(gseed * 105.947)
  fdev4:i = 0.012 * gseed
  gseed = frac(gseed * 105.947)
  freqr:k = linseg:k(fdev1, attack, fdev2, sustain, fdev3, decay, fdev4)
  kfreq:k = ifreq * (1 + freqr) + vib

  mp1:a = linseg:a(0, 0.20 * attack, 2000, 0.40 * attack, 2050, 0.4 * attack, 2250, 0.18 * sustain, 2500, 0.78 * sustain, 2300, 0.04 * sustain, 2000, 1.0 * decay, 0, 1, 0)
  mp2:a = linseg:a(0, 0.11 * attack, 100, 0.12 * attack, 5000, 0.12 * attack, 7500, 0.3 * attack, 9500, 0.35 * attack, 10500, 0.18 * sustain, 12000, 0.3 * sustain, 11000, 0.48 * sustain, 10000, 0.04 * sustain, 9000, 0.23 * decay, 7000, 0.67 * decay, 0, 1, 0)
  mp3:a = linseg:a(0, 0.18 * attack, 10, 0.15 * attack, 1250, 0.2 * attack, 1800, 0.24 * attack, 1900, 0.23 * attack, 2200, 0.03 * sustain, 2600, 0.2 * sustain, 2900, 0.35 * sustain, 2700, 0.23 * sustain, 2400, 0.15 * sustain, 2000, 0.04 * sustain, 1800, 0.23 * decay, 1200, 0.42 * decay, 20, 0.15 * decay, 0, 1, 0)

  if ifreq < 538 goto range0                      // E4 - C5
  if ifreq < 760 goto range1                      // Db5 - Gb5
  if ifreq < 1025 goto range2                     // G5 - B5
  goto range3                                     // C6 - G6

  // wavetable amplitude envelopes
range0:                                           // for low range tones
  iwt1:i = 11
  iwt2:i = 31
  iwt3:i = 32
  norm:i = 34991
  goto end

range1:                                           // for low middle range tones
  iwt1 = 11
  iwt2 = 31
  iwt3 = 33
  norm = 32586
  goto end

range2:                                           // for high middle range tones
  iwt1 = 11
  iwt2 = 31
  iwt3 = 34
  norm = 35331
  goto end

range3:                                           // for high range tones
  iwt1 = 11
  mp1 = mp1 * 6
  iwt2 = 35
  iwt3 = 36
  norm = 37480
  goto end

end:
  mpr1:a = randi:a(0.02 * mp1, 10, gseed)         // up to 2% wavetable amplitude variation
  gseed = frac(gseed * 105.947)
  mp1 = mp1 + mpr1
  mpr2:a = randi:a(0.02 * mp2, 10, gseed)         // up to 2% wavetable amplitude variation
  gseed = frac(gseed * 105.947)
  mp2 = mp2 + mpr2
  mpr3:a = randi:a(0.02 * mp3, 10, gseed)         // up to 2% wavetable amplitude variation
  gseed = frac(gseed * 105.947)
  mp3 = mp3 + mpr3

  awt1:a = oscili:a(mp1, kfreq, iwt1, phase)      // wavetable lookup
  awt2:a = oscili:a(mp2, kfreq, iwt2, phase)
  awt3:a = oscili:a(mp3, kfreq, iwt3, phase)

  sig:a = awt1 + awt2 + awt3
  sig = sig * (ampscale / norm)
  cut:k = linseg:k(0, attack, filtcut, sustain, filtcut, decay, 0) // lowpass filter for brightness control
  filt:a = tone(sig, cut)
  sig = balance(filt, sig)
  grev = grev + sig
  outall sig / 32768
endin

instr 194                                         // add reverb to global signal garev
  // parameters
  // p4 starting reverb time
  // p5 final reverb time
  // p6 % of reverb relative to source signal

  irevtime:i = p4                                 // set first duration of reverb time
  chngtime:i = p5                                 // set final duration of reverb time
  ring:i = 0
  ring = (irevtime > chngtime ? irevtime : ring)  // set iring to the starting or ending
  ring = (chngtime > irevtime ? chngtime : ring)  // reverbime, whichever is longer

  ireverb:i = p6                                  // percent for reverberated signal
  dur:i = p3                                      // set the duration at p3, and then
  p3 = p3 + ring                                  // lengthen p3 to include longer reverb time
  krevtime:k = linseg:k(irevtime, dur, irevtime, ring, chngtime) // change duration of reverb time
  rev:a = reverb(grev, krevtime)                  // add reverb to the global signal
  outall (ireverb * rev) / 32768                  // output reverberated signal
  grev = 0                                        // set garev to 0 to prevent feedback
endin
</CsInstruments>
<CsScore>
// sheng.sco from "Xingjie" (Witzleben example 3.6)

f 32 0 4097 -9 7 1 0 8 .83 0 9 .85 0 10 .16 0 11 .5 0 12 .38 0 13 .05 0 14 .26 0 15 .16 0 16 .13 0
    17 .12 0 18 .05 0 19 .11 0

t0 72

// p1 p2 p3 p4 p5  p6 p7 p8 p9
//  start dur amp Hertz  vibr att dec bright

// bar 1
i 11 1    1   10000 9.02  0 0.1  0.2  9
i 11 .    .   5000  9.09  0 0.1  0.2  9
i 11 .    .   3300  10.02 0 0.1  0.2  9
i 11 2    .5  8100  9.02  0 0.1  0.1  9
i 11 .    .   4000  9.09  0 0.1  0.1  9
i 11 .    .   2700  10.02 0 0.1  0.1  9
i 11 2.5  .25 7200  9.04  0 0.05 0.05 9
i 11 .    .   3600  9.11  0 0.05 0.05 9
i 11 2.75 .25 6500  9.06  0 0.05 0.05 9
i 11 .    .   3200  9.09  0 0.05 0.05 9
i 11 3    .5  9000  8.11  0 0.1  0.1  9
i 11 .    .   4500  9.06  0 0.1  0.1  9
i 11 .    .   3000  9.11  0 0.1  0.1  9
i 11 3.5  .25 7200  8.11  0 0.05 0.05 9
i 11 .    .   3600  9.06  0 0.05 0.05 9
i 11 .    .   2400  9.11  0 0.05 0.05 9
i 11 3.75 .25 6500  9.02  0 0.05 0.05 9
i 11 .    .   3200  9.09  0 0.05 0.05 9
i 11 .    .   2200  10.02 0 0.05 0.05 9
i 11 4    .5  9000  8.09  0 0.1  0.1  9
i 11 .    .   4500  9.04  0 0.1  0.1  9
i 11 .    .   3000  9.09  0 0.1  0.1  9
i 11 4.5  .5  9000  9.06  0 0.1  0.1  9
i 11 .    .   4500  10.01 0 0.1  0.1  9
// bar 2
i 11 5     .25 10000 8.11  0 0.05 0.05 9
i 11 .     .   5000  9.06  0 0.05 0.05 9
i 11 .     .   3300  9.11  0 0.05 0.05 9
i 11 5.25  .25 6500  9.02  0 0.05 0.05 9
i 11 .     .   3200  9.09  0 0.05 0.05 9
i 11 .     .   2200  10.02 0 0.05 0.05 9
i 11 5.5   .25 7200  9.04  0 0.05 0.05 9
i 11 .     .   3600  9.11  0 0.05 0.05 9
i 11 5.75  .25 6500  9.06  0 0.05 0.05 9
i 11 .     .   2400  10.01 0 0.05 0.05 9
i 11 6     .25 8100  9.02  0 0.05 0.05 9
i 11 .     .   4000  9.09  0 0.05 0.05 9
i 11 .     .   2700  10.02 0 0.05 0.05 9
i 11 6.25  .25 6500  8.11  0 0.05 0.05 9
i 11 .     .   3200  9.06  0 0.05 0.05 9
i 11 .     .   2200  9.11  0 0.05 0.05 9
i 11 6.5   .25 7200  8.09  0 0.05 0.05 9
i 11 .     .   3600  9.04  0 0.05 0.05 9
i 11 .     .   2400  9.09  0 0.05 0.05 9
i 11 6.75  .2  6500  9.06  0 0.05 0.05 9
i 11 .     .   3200  10.01 0 0.05 0.05 9
i 11 6.875 .2  5900  8.09  0 0.05 0.05 9
i 11 .     .   3000  9.04  0 0.05 0.05 9
i 11 .     .   2000  9.09  0 0.05 0.05 9
i 11 7     1   9000  8.11  0 0.1  0.2  9
i 11 .     .   6000  9.06  0 0.1  0.2  9
i 11 .     .   3000  9.11  0 0.1  0.2  9
i 11 8     .5  8100  8.11  0 0.1  0.1  9
i 11 .     .   4000  9.06  0 0.1  0.1  9
i 11 .     .   2700  9.11  0 0.1  0.1  9
i 11 8.5   .25 7200  8.09  0 0.05 0.05 9
i 11 .     .   3600  9.04  0 0.05 0.05 9
i 11 .     .   2400  9.09  0 0.05 0.05 9
i 11 8.75  .25 6500  9.06  0 0.05 0.05 9
i 11 .     .   3200  10.01 0 0.05 0.05 9
// bar 3
i 11 9      .25 10000 8.11  0 0.05 0.05 9
i 11 .      .   5000  9.06  0 0.05 0.05 9
i 11 .      .   3300  9.11  0 0.05 0.05 9
i 11 9.25   .25 6500  9.02  0 0.05 0.05 9
i 11 .      .   3200  9.09  0 0.05 0.05 9
i 11 .      .   2200  10.02 0 0.05 0.05 9
i 11 9.5    .25 7200  9.04  0 0.05 0.05 9
i 11 .      .   3600  9.11  0 0.05 0.05 9
i 11 9.75   .25 6500  9.06  0 0.05 0.05 9
i 11 .      .   3300  10.01 0 0.05 0.05 9
i 11 10     .25 8100  9.02  0 0.05 0.05 9
i 11 .      .   4000  9.09  0 0.05 0.05 9
i 11 .      .   2700  10.02 0 0.05 0.05 9
i 11 10.25  .25 6500  8.11  0 0.05 0.05 9
i 11 .      .   3200  9.06  0 0.05 0.05 9
i 11 .      .   2200  9.11  0 0.05 0.05 9
i 11 10.5   .25 7200  8.09  0 0.05 0.05 9
i 11 .      .   3600  9.04  0 0.05 0.05 9
i 11 .      .   2400  9.09  0 0.05 0.05 9
i 11 10.75  .2  6500  9.06  0 0.05 0.05 9
i 11 .      .   3200  10.01 0 0.05 0.05 9
i 11 10.875 .2  5900  8.09  0 0.05 0.05 9
i 11 .      .   3000  9.04  0 0.05 0.05 9
i 11 .      .   2000  9.09  0 0.05 0.05 9
i 11 11     .75 9000  8.11  0 0.1  0.2  9
i 11 .      .   4500  9.06  0 0.1  0.2  9
i 11 .      .   3000  9.11  0 0.1  0.2  9
i 11 11.75  .25 6500  9.02  0 0.05 0.05 9
i 11 .      .   3200  9.09  0 0.05 0.05 9
i 11 .      .   2200  10.02 0 0.05 0.05 9
i 11 12     .25 8100  8.11  0 0.05 0.05 9
i 11 .      .   4000  9.06  0 0.05 0.05 9
i 11 .      .   2700  9.11  0 0.05 0.05 9
i 11 12.25  .25 6500  9.02  0 0.05 0.05 9
i 11 .      .   3200  9.09  0 0.05 0.05 9
i 11 .      .   2200  10.02 0 0.05 0.05 9
i 11 12.5   .25 7200  8.11  0 0.05 0.05 9
i 11 .      .   3600  9.06  0 0.05 0.05 9
i 11 .      .   2400  9.11  0 0.05 0.05 9
i 11 12.75  .25 6500  8.09  0 0.05 0.05 9
i 11 .      .   3200  9.04  0 0.05 0.05 9
i 11 .      .   2200  9.09  0 0.05 0.05 9
// bar 4
i 11 13 1 10000 9.06  0 0.1 0.2 9
i 11 .  . 5000  10.01 0 0.1 0.2 9

// reverb
// p1 p2 p3 p4 p5 p6
// start final percent
//    start dur  revtime revtime reverb
i 194 0     15.1 1.1     1.0     .08

end
</CsScore>
</CsoundSynthesizer>
