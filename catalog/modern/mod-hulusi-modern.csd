<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-hulusi-modern.csd: Hulusi: A Gourd Flute
// After Andrew Horner and Lydia Ayers. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.
// After the book Cooking with Csound by Horner and Ayers (A-R Editions): https://www.areditions.com/horner-cooking-with-csound-das018.html

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 16, -2, 40, 40, 80, 160, 320, 640, 1280, 2560, 5120, 10240, 10240)
Tab11@global:i = ftgen(11, 0, 1025, -10, 1)
Tab12@global:i = ftgen(12, 0, 1025, -9, 2, 1, 0)
Tab13@global:i = ftgen(13, 0, 1025, -9, 3, 1, 0)
Tab31@global:i = ftgen(31, 0, 4097, -9, 2, .46, 0, 3, 1, 0, 5, .31, 0, 6, .17, 0, 9, .12, 0)
Tab32@global:i = ftgen(32, 0, 4097, -9, 4, 1, 0, 7, .34, 0, 8, .25, 0, 10, .19, 0, 11, .25, 0)
Tab33@global:i = ftgen(33, 0, 4097, -9, 2, 1, 0, 7, .33, 0, 10, .23, 0, 11, .07, 0)
Tab34@global:i = ftgen(34, 0, 4097, -9, 3, .77, 0, 4, .29, 0, 5, 1, 0, 6, .5, 0, 8, .2, 0, 9, .07, 0)
Tab35@global:i = ftgen(35, 0, 4097, -9, 1, 1, 0, 2, .36, 0, 3, 1.1, 0, 4, .3, 0)
Tab36@global:i = ftgen(36, 0, 4097, -9, 5, 1, 0, 6, .22, 0)
Tab37@global:i = ftgen(37, 0, 4097, -9, 7, 1, 0, 8, .42, 0, 9, .17, 0, 10, .35, 0, 11, .2, 0)

// hulusi.orc

// instr 11 - hulusi
// instr 194 - reverb

gseed@global:i = 0.5
gwtsin@global:i = 11
grev@global:a init 0

instr 11                                          // hulusi

  // parameters
  // p4 overall amplitude scaling factor
  // p5 pitch in Hertz (normal pitch range: A3 - C6)
  // p6 percent vibrato depth, recommended values in range [-1., +1.]
  // 0.0 -> no vibrato
  // +1. -> 1% vibrato depth, where vibrato rate increases slightly
  // 1. -> 1% vibrato depth, where vibrato rate decreases slightly
  // p7 attack time in seconds
  // recommended value:  .03
  // p8 decay time in seconds
  // recommended value: .1 (.04 for short notes)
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
  kvibdepth:k = linseg:k(0.1, 0.8 * 20, 1, 0.2 * 20, 0.7)
  kvibdepth = kvibdepth * ivibdepth               // vibrato depth
  vibdepthr:k = randi:k(0.1 * kvibdepth, 5, gseed) // up to 10% vibrato depth variation
  gseed = frac(gseed * 105.947)
  kvibdepth = kvibdepth + vibdepthr
  vibr1:i = gseed                                 // vibrato rate
  gseed = frac(gseed * 105.947)
  vibr2:i = gseed
  gseed = frac(gseed * 105.947)

  if p6 < 0 goto vibrato1
  vibrate:k = linseg:k(2.5 + vibr1, 20, 4.5 + vibr2, 1, 4.5 + vibr2) // if p6 positive vibrato gets faster
  goto vibrato2
vibrato1:
  vibr3:i = gseed
  gseed = frac(gseed * 105.947)
  vibrate = linseg:k(3.5 + vibr1, 0.1, 4.5 + vibr2, 20 - 0.1, 2.5 + vibr3, 1, 2.5 + vibr3) // if p6 negative vibrato gets slower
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

  if ifreq < 320 goto range0                      // A3 - Eb4
  if ifreq < 427 goto range1                      // E4 - Ab4
  if ifreq < 680 goto range2                      // A4 - E5
  goto range3                                     // F5 - C6

  // wavetable amplitude envelopes
range0:                                           // for low range tones
  mp1:a = linseg:a(0, 0.33 * attack, 750, 0.17 * attack, 2000, 0.17 * attack, 5000, 0.16 * attack, 13000, 0.17 * attack, 15000, 0.03 * sustain, 16000, 0.47 * sustain, 15000, 0.5 * sustain, 13500, 0.2 * decay, 13000, 0.2 * decay, 11000, 0.2 * decay, 6000, 0.2 * decay, 150, 0.2 * decay, 0)
  mp2:a = linseg:a(0, 0.67 * attack, 30, 0.33 * attack, 9000, 0.05 * sustain, 11000, 0.05 * sustain, 12000, 0.4 * sustain, 9500, 0.5 * sustain, 7200, 0.2 * decay, 5600, 0.2 * decay, 3200, 0.2 * decay, 1000, 0.2 * decay, 50, 0.1 * decay, 0, 0.1 * decay, 0)
  mp3:a = linseg:a(0, 0.33 * attack, 0, 0.4 * attack, 30, 0.27 * attack, 3600, 0.07 * sustain, 2000, 0.43 * sustain, 2800, 0.5 * sustain, 3000, 0.2 * decay, 2700, 0.2 * decay, 1500, 0.2 * decay, 150, 0.2 * decay, 50, 0.08 * decay, 0, 0.12 * decay, 0)
  iwt1:i = 11
  iwt2:i = 31
  iwt3:i = 32
  norm:i = 26985
  goto end

range1:                                           // for low middle range tones
  mp1 = linseg:a(0, 0.43 * attack, 1600, 0.27 * attack, 9000, 0.3 * attack, 5400, 0.5 * sustain, 5500, 0.5 * sustain, 5300, 0.2 * decay, 4200, 0.2 * decay, 3000, 0.2 * decay, 1000, 0.2 * decay, 100, 0.2 * decay, 0)
  mp2 = linseg:a(0, 0.43 * attack, 20, 0.13 * attack, 700, 0.30 * attack, 6300, 0.14 * attack, 7500, 0.03 * sustain, 9000, 0.14 * sustain, 9200, 0.65 * sustain, 7000, 0.14 * sustain, 6000, 0.04 * sustain, 5000, 0.2 * decay, 4600, 0.2 * decay, 3600, 0.2 * decay, 2400, 0.2 * decay, 600, 0.15 * decay, 0, 0.05 * decay, 0)
  mp3 = linseg:a(0, 0.52 * attack, 10, 0.26 * attack, 1500, 0.22 * attack, 7000, 0.03 * sustain, 9000, 0.02 * sustain, 10500, 0.15 * sustain, 9700, 0.65 * sustain, 8000, 0.15 * sustain, 6400, 0.2 * decay, 4600, 0.2 * decay, 2600, 0.2 * decay, 800, 0.2 * decay, 10, 0.1 * decay, 0, 0.1 * decay, 0)
  iwt1 = 11
  iwt2 = 33
  iwt3 = 34
  norm = 36133
  goto end

range2:                                           // for high middle range tones
  mp1 = linseg:a(0, 0.27 * attack, 1500, 0.22 * attack, 8000, 0.51 * attack, 9000, 0.02 * sustain, 11000, 0.04 * sustain, 10600, 0.81 * sustain, 10000, 0.09 * sustain, 9000, 0.04 * sustain, 7000, 0.2 * decay, 6000, 0.2 * decay, 4000, 0.2 * decay, 2000, 0.2 * decay, 600, 0.2 * decay, 0)
  mp2 = linseg:a(0, 0.38 * attack, 20, 0.17 * attack, 3800, 0.45 * attack, 5500, 0.02 * sustain, 6000, 0.5 * sustain, 3800, 0.35 * sustain, 3300, 0.09 * sustain, 1000, 0.04 * sustain, 750, 0.2 * decay, 600, 0.2 * decay, 350, 0.2 * decay, 150, 0.2 * decay, 40, 0.2 * decay, 0)
  mp3 = linseg:a(0, 0.44 * attack, 20, 0.1 * attack, 1300, 0.08 * attack, 750, 0.38 * attack, 600, 0.5 * sustain, 800, 0.35 * sustain, 750, 0.1 * sustain, 550, 0.05 * sustain, 50, 0.2 * decay, 30, 0.2 * decay, 15, 0.2 * decay, 7, 0.2 * decay, 0, 0.2 * decay, 0)
  iwt1 = 35
  iwt2 = 36
  iwt3 = 37
  norm = 27905
  goto end

range3:                                           // for high range tones
  mp1 = linseg:a(0, 0.15 * attack, 300, 0.15 * attack, 1100, 0.15 * attack, 4000, 0.15 * attack, 9000, 0.15 * attack, 20000, 0.15 * attack, 27000, 0.10 * attack, 29000, 0.12 * sustain, 26000, 0.56 * sustain, 27000, 0.32 * sustain, 24000, 0.33 * decay, 23000, 0.33 * decay, 6000, 0.17 * decay, 1000, 0.16 * decay, 0)
  mp2 = linseg:a(0, 0.45 * attack, 15, 0.15 * attack, 250, 0.15 * attack, 850, 0.15 * attack, 1800, 0.1 * attack, 2100, 0.03 * sustain, 2250, 0.07 * sustain, 2000, 0.25 * sustain, 2100, 0.4 * sustain, 2000, 0.15 * sustain, 1400, 0.1 * sustain, 800, 0.45 * decay, 170, 0.22 * decay, 120, 0.11 * decay, 40, 0.11 * decay, 15, 0.11 * decay, 0)
  mp3 = linseg:a(0, 0.52 * attack, 15, 0.15 * attack, 400, 0.22 * attack, 2050, 0.11 * attack, 2200, 0.06 * sustain, 1000, 0.15 * sustain, 1500, 0.13 * sustain, 1250, 0.5 * sustain, 2500, 0.04 * sustain, 2300, 0.12 * sustain, 2000, 0.2 * decay, 1600, 0.2 * decay, 900, 0.2 * decay, 150, 0.2 * decay, 20, 0.1 * decay, 0, 0.1 * decay, 0)
  iwt1 = 11
  iwt2 = 12
  iwt3 = 13
  norm = 27507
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
// hulusi.sco

t0 84

// p1 p2 p3 p4 p5  p6 p7 p8 p9
//  start dur amp Hertz  vibr att dec bright
// bar1
i 11 0   28   3300  8.05 1 .03 .1 9
i 11 0   28   3300  9.00 1 .03 .1 9
i 11 0   .55  10000 9.00 1 .03 .1 9
i 11 .5  .55  7200  9.00 1 .03 .1 9
i 11 1   .55  9000  9.05 1 .03 .1 9
i 11 1.5 1.55 7200  9.00 1 .03 .1 9
// bar2
i 11 3    .3  10000 9.04 1 .03 .1 9
i 11 3.25 .3  6500  9.02 1 .03 .1 9
i 11 3.5  .55 7200  9.04 1 .03 .1 9
i 11 4    .3  9000  9.00 1 .03 .1 9
i 11 4.25 .3  6500  9.02 1 .03 .1 9
i 11 4.5  .3  7200  9.00 1 .03 .1 9
i 11 4.75 .3  6500  9.02 1 .03 .1 9
i 11 5    .55 9000  9.05 1 .03 .1 9
i 11 5.5  .3  7200  9.04 1 .03 .1 9
i 11 5.75 .3  6500  9.02 1 .03 .1 9
// bar3
i 11 6    .3   10000 9.00 1 .03 .1  9
i 11 6.25 .3   6500  9.02 1 .03 .1  9
i 11 6.5  2.45 7200  9.00 1 .03 .1  9
i 11 8.9  .15  6500  9.02 1 .03 .03 9
// bar4
i 11 9     .55 10000 9.00 1 .03 .1  9
i 11 9.5   .15 6500  8.10 1 .03 .03 9
i 11 9.6   .45 7200  9.00 1 .03 .1  9
i 11 10    .38 9000  8.07 1 .03 .1  9
i 11 10.38 .33 6500  8.10 1 .03 .1  9
i 11 10.66 .38 7200  9.02 1 .03 .1  9
i 11 11    .55 8100  8.05 1 .03 .1  9
i 11 11.5  .3  7200  8.05 1 .03 .1  9
i 11 11.75 .3  6500  8.07 1 .03 .1  9
// bar5
i 11 12    .3  10000 8.05 1 .03 .1 9
i 11 12.25 .3  6500  8.07 1 .03 .1 9
i 11 12.5  .3  7200  8.10 1 .03 .1 9
i 11 12.75 .3  6500  8.07 1 .03 .1 9
i 11 13    .3  8100  8.10 1 .03 .1 9
i 11 13.25 .3  6500  9.00 1 .03 .1 9
i 11 13.5  .3  7200  9.02 1 .03 .1 9
i 11 13.75 .3  8100  9.05 1 .03 .1 9
i 11 14    .55 9000  9.00 1 .03 .1 9
i 11 14.5  .55 7200  9.00 1 .03 .1 9
i 11 15    .55 8100  8.07 1 .03 .1 9
i 11 15.5  .55 7200  8.10 1 .03 .1 9
// bar6
i 11 16   .55  10000 8.10 1 .03 .1  9
i 11 16.5 .55  7200  8.07 1 .03 .1  9
i 11 17   .55  8100  9.00 1 .03 .1  9
i 11 17.5 1.55 7200  9.00 1 .03 .1  9
i 11 19   .95  8100  9.00 1 .03 .1  9
i 11 19.9 .15  6500  9.02 1 .03 .03 9
// bar7
i 11 20     .38  10000 9.04 1 .03 .1  9
i 11 20.33  .38  6500  9.02 1 .03 .1  9
i 11 20.66  .38  7200  9.04 1 .03 .1  9
i 11 21     .3   8100  9.00 1 .03 .1  9
i 11 21.25  .3   6500  9.02 1 .03 .1  9
i 11 21.5   .3   7200  9.00 1 .03 .1  9
i 11 21.75  .3   6500  9.02 1 .03 .1  9
i 11 22     .55  10000 9.05 1 .03 .1  9
i 11 22.5   .55  6500  8.10 1 .03 .1  9
i 11 23     .425 8100  9.04 1 .03 .1  9
i 11 23.375 .175 6500  9.02 1 .03 .04 9
i 11 23.5   .3   7200  9.00 1 .03 .1  9
i 11 23.75  .3   6500  9.02 1 .03 .1  9
// bar8
i 11 24     .3   10000 9.00 1 .03 .1  9
i 11 24.25  .3   6500  9.02 1 .03 .1  9
i 11 24.5   .55  8500  9.05 1 .03 .1  9
i 11 25     .425 8100  9.03 1 .03 .1  9
i 11 25.375 .175 6500  9.02 1 .03 .04 9
i 11 25.5   .3   7200  9.00 1 .03 .1  9
i 11 25.75  .3   6500  9.02 1 .03 .1  9
i 11 26     2    9000  9.00 1 .03 .1  9

// reverb
// p1 p2 p3 p4 p5 p6
// start final percent
//    start dur revtime revtime reverb
i 194 0     30  1.1     .5      .05
end
</CsScore>
</CsoundSynthesizer>
