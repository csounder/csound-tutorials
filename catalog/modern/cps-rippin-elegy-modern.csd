<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-rippin-elegy-modern.csd: Elegy
// Greg Rippin. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // sinewave
Tab2@global:i = ftgen(2, 0, 4097, 20, 2, 1)  // grain window
Tab3@global:i = ftgen(3, 0, 513, 5, 1, 512, .00097)  // envelope from Risset's bell instrument
Tab4@global:i = ftgen(4, 0, 1024, 19, .5, .5, 270, .5)  // sigmoid for fof grain envelopes
Tab5@global:i = ftgen(5, 0, 128, 7, 0, 64, 1, 64, 0)  // scanned Initial condition
Tab6@global:i = ftgen(6, 0, 128, -7, 1, 128, 10)  // scanned Masses
Tab7@global:i = ftgen(7, 0, 16384, -23, "string-128")  // scanned Spring matrices
Tab8@global:i = ftgen(8, 0, 128, -7, 0, 128, 2)  // scanned Centering force
Tab9@global:i = ftgen(9, 0, 128, -7, 1, 128, 1)  // scanned Damping
Tab10@global:i = ftgen(10, 0, 128, -7, 0, 128, 0)  // scanned Initial velocity
Tab11@global:i = ftgen(11, 0, 128, -5, .001, 128, 128)  // scanned Trajectories

// Greg Rippin
// Elegy
// Premiered June 20, 2001
// Along with the freedom to control everything comes the
// obligation to control everything

// Header

grvbl@global:a init 0                                     // initialize global reverb sends
grvbr@global:a init 0
ga1@global:a init 0
ga2@global:a init 0
gscan@global:a init 0                                     // send to scanned instrument

// 1=bell
// 2=drone
// 3=wash
// 4=low bell
// 5=refried wash
// 6=angry drone
// 7=scanned pad
// 98=reverb for angry drone
// 99=reverb for bell instruments

// Bell Instrument based on Risset bell
instr 1
  // Input Section
  dur:i = p3
  amp:i = p4
  frq:i = cpspch(p5)
  ipan:i = p6

  // LFO Section
  lfoc:k = linseg:k(0, dur * 0.25, 0, dur * 0.25, amp * 0.002, dur * 0.5, amp * 0.001) // lfo delay control
  lfot:k = oscil:k(lfoc, 6, 1)                            // tremelo lfo
  lfov:k = oscil:k(lfoc * 0.1, frq * 0.01, 1)             // vibrato lfo

  // Sound Generation and Output
  env:k = oscil:k(amp, 1 / dur, 3)                        // envelope taken from the Risset bell
  sig:a = oscil:a(env + lfot, frq + lfov, 1)              // generates sinewave
  outl:a = sig * ipan                                     // output with panning (0=hard right)
  outr:a = sig * (1 - ipan)
  outs (outl / 32768)*0.851, (outr / 32768)*0.851
  grvbl = grvbl + (0.1 * outl)                            // global sends to dedicated reverb (instr 99)
  grvbr = grvbr + (0.1 * outr)
endin

// Drone Instrument
instr 2
  // Input Section
  dur:i = p3
  amp:i = p4
  ifrq:i = p5
  grndur:i = 0.1                                          // grain duration

  // Envelope and Frequency Modulation
  env:k = oscil:k(1, 1 / dur, 2)
  kfrq:k = linseg:k(ifrq, dur / 3, ifrq, dur / 6, 1.1 * ifrq, dur / 6, ifrq, dur / 3, ifrq)

  // Left Channel
  grainl:a = grain(amp * env, kfrq, 2000 * env, 1000, 40 * env, grndur, 1, 2, grndur * 2) // generates granular texture
  noisel:a = rand:a(2 * amp * env)                        // generates noise
  filtl:a = butterbp(noisel, kfrq, 200)                   // filters the noise
  ddl:a = (grainl + filtl) * (amp * 0.2)                  // adds the granular texture to the filtered noise

  // Right Channel
  grainr:a = grain(amp * env, kfrq * 1.01, 2000 * env, 1000, 40 * env, grndur, 1, 2, grndur * 2) // generates granular texture
  noiser:a = rand:a(amp * env)                            // generates noise
  filtr:a = butterbp(noiser, kfrq, 200)                   // filters the noise
  ddr:a = (grainr + filtr) * (amp * 0.2)                  // adds the granular texture to the filtered noise

  // Output
  outs (ddl / 32768)*0.851, (ddr / 32768)*0.851
  gscan = gscan + (ddl * 0.001)
endin

// Wash Instrument
instr 3
  // Input Section
  dur:i = p3
  amp:i = p4
  ifrq:i = cpspch(p5)

  // Control Section
  // control signals that create the shifting frequency, panning,
  // octavation, and envelope of the instrument
  env:k = expseg:k(0.001, 0.2 * dur, 1, 0.05 * dur, 1, 0.75 * dur, 0.001)
  oct:k = linseg:k(0, dur * 0.1, 0, dur * 0.8, 6, dur * 0.1, 6)
  kfrq:k = expseg:k(0.9 * ifrq, 0.1 * dur, ifrq, 0.8 * dur, ifrq, 0.1 * dur, 0.8 * ifrq)
  kpan:k = line:k(0, dur, 1)

  // Sound Generation and Output
  ain:a = fof(15000 * env, 100, kfrq, oct, 20, 0.01, 0.02, 0.007, 5, 1, 4, dur)
  filt:a = butterlp(ain, ifrq * 0.85)
  outs ((filt * kpan * amp) / 32768)*0.851, ((filt * (1 - kpan) * amp) / 32768)*0.851
endin

// Big bell--another variation on the original Risset bell
// Creates a bell sound with 11 non-harmonic overtones
instr 4

  // Input Section
  dur:i = p3
  amp:i = p4
  frq:i = cpspch(p5)

  // relative amplitudes
  iamp1:i = amp
  iamp3:i = amp
  iamp5:i = amp * 2.67
  iamp6:i = amp * 1.67
  iamp7:i = amp * 1.46
  iamp8:i = amp * 1.33
  iamp9:i = amp * 1.33
  iamp11:i = amp * 1.33

  // relative durations
  dur1:i = dur
  dur3:i = dur * 0.65
  dur5:i = dur * 0.325
  dur6:i = dur * 0.35
  dur7:i = dur * 0.25
  dur8:i = dur * 0.2
  dur9:i = dur * 0.15
  dur11:i = dur * 0.075

  // relative frequencies
  frq1:i = frq * 0.56
  frq3:i = frq * 0.92
  frq5:i = frq * 1.19
  frq6:i = frq * 1.7
  frq7:i = frq * 2
  frq8:i = frq * 2.74
  frq9:i = frq * 3
  frq11:i = frq * 4.07

  // envelopes
  kamp1:k = oscil1(0, iamp1, dur1, 3)
  kamp3:k = oscil1(0, iamp3, dur3, 3)
  kamp5:k = oscil1(0, iamp5, dur5, 3)
  kamp6:k = oscil1(0, iamp6, dur6, 3)
  kamp7:k = oscil1(0, iamp7, dur7, 3)
  kamp8:k = oscil1(0, iamp8, dur8, 3)
  kamp9:k = oscil1(0, iamp9, dur9, 3)
  kamp11:k = oscil1(0, iamp11, dur11, 3)

  // signal generation

  sig1:a = oscil:a(kamp1, frq1, 1)
  sig3:a = oscil:a(kamp3, frq3, 1)
  sig5:a = oscil:a(kamp5, frq5, 1)
  sig6:a = oscil:a(kamp6, frq6, 1)
  sig7:a = oscil:a(kamp7, frq7, 1)
  sig8:a = oscil:a(kamp8, frq8, 1)
  sig9:a = oscil:a(kamp9, frq9, 1)
  sig11:a = oscil:a(kamp11, frq11, 1)

  // Output
  dd1:a = sig1 + sig3 + sig5 + sig6
  dd2:a = sig7 + sig8 + sig9 + sig11
  add:a = dd1 + dd2
  aout:a = add
  outs (aout / 32768)*0.851, (aout / 32768)*0.851

  grvbl = grvbl + (0.1 * aout)                            // global sends to dedicated reverb (instr 99)
  grvbr = grvbr + (0.1 * aout)
endin

// Refried Wash Instrument
instr 5
  // Input Section
  dur:i = p3
  amp:i = p4
  ifrq:i = cpspch(p5)

  // Control Section
  // control signals that create the shifting frequency, panning,
  // octavation, and envelope of the instrument
  env:k = expseg:k(0.001, 0.2 * dur, 1, 0.05 * dur, 1, 0.75 * dur, 0.001)
  oct:k = linseg:k(0, dur * 0.1, 0, dur * 0.8, 6, dur * 0.1, 6)
  kfrq:k = expseg:k(0.9 * ifrq, 0.1 * dur, ifrq, 0.8 * dur, ifrq, 0.1 * dur, 0.8 * ifrq)
  kpan:k = line:k(0, dur, 1)

  // Sound Generation and Output
  ain:a = fof(15000 * env, 100, kfrq, oct, 20, 0.01, 0.02, 0.007, 5, 1, 4, dur)
  filt:a = butterlp(ain, ifrq * 0.85)
  outs ((filt * kpan * amp) / 32768)*0.851, ((filt * (1 - kpan) * amp) / 32768)*0.851
endin

// angry drone
instr 6
  // inputs
  dur:i = p3
  amp:i = p4
  ifrq:i = p5
  harmgain:i = p6
  env:k = oscil:k(1, 1 / dur, 2)
  ampenv:k = expseg:k(0.0001, 0.1 * dur, amp, 0.8 * dur, amp, 0.1 * dur, 0.0001)
  kfrq:k = linseg:k(0.9 * ifrq, dur / 3, 0.91 * ifrq, dur / 6, ifrq, dur / 6, ifrq, dur / 3, 0.9 * ifrq)
  agrain:a = grain(1, kfrq, 2000 * env, 1000, 40 * env, 0.1, 1, 2, 0.2)
  anoise:a = rand:a(2)
  filt:a = butterbp(anoise, kfrq, 200)
  add:a = (agrain + filt) * ampenv
  a2:a = reson(add * 1.25, 0, 3000, 1)
  a4l:a = harmon(a2, kfrq, 0.1, 1.2, 0.8, 0, 110, 0.1)
  a4r:a = harmon(a2, kfrq, 0.1, 1.1, 0.9, 0, 110, 0.1)
  mixl:a = add + (a4l * harmgain)
  mixr:a = add + (a4r * harmgain)
  outs (mixl / 32768)*0.851, (mixr / 32768)*0.851
  ga1 = mixl * 0.8
  ga2 = mixr * 0.8
endin

instr 7
  a0:a = gscan
  dur:i = p3
  frq:i = p5
  // a0  =       0
  // scanu   init, irate, ifnvel, ifnmass, ifnstif, ifncentr, ifndamp, kmass, kstif, kcentr, kdamp, ileft, iright, kpos, kstrngth, ain, idisp, id
  scanu 5, 0.01, 10, 6, 7, 8, 9, 2, 0.1, 0.1, -0.01, 0.1, 0.5, 0.6, 0, a0, 1, 2
  // ar  scans   kamp,      kfreq,      ifntraj, id
  scan:a = scans(ampdb(p4), frq, 11, 2)
  env:k = expseg:k(0.001, dur * 0.2, 1, dur * 0.5, 1, dur * 0.3, 0.001)
  aout:a = scan * env

  outs (aout / 32768)*0.851, (aout / 32768)*0.851
  gscan = 0
endin

instr 98                                                  // Brandt's "Stanford" reverb
  revfactor:i = p4
  lowpass:i = 9000
  outputscale:i = p5

  del1:i = 1237.000 / sr
  del2:i = 1381.000 / sr
  del3:i = 1607.000 / sr
  del4:i = 1777.000 / sr
  del5:i = 1949.000 / sr
  del6:i = 2063.000 / sr
  del7:i = 307.000 / sr
  del8:i = 97.000 / sr
  del9:i = 71.000 / sr
  del10:i = 53.000 / sr
  del11:i = 47.000 / sr
  del12:i = 37.000 / sr
  del13:i = 31.000 / sr

  csc1:i = 0.822 * revfactor
  csc2:i = 0.802 * revfactor
  csc3:i = 0.773 * revfactor
  csc4:i = 0.753 * revfactor
  csc5:i = 0.753 * revfactor
  csc6:i = 0.753 * revfactor

  csc7:i = 0.7 * revfactor

  comb1:a = comb(ga1, csc1, del1)
  comb2:a = comb(ga1, csc2, del2)
  comb3:a = comb(ga1, csc3, del3)
  comb4:a = comb(ga1, csc4, del4)
  comb5:a = comb(ga1, csc5, del5)
  comb6:a = comb(ga1, csc6, del6)

  comball:a = comb1 + comb2 + comb3 + comb4 + comb5 + comb6

  llp1:a = alpass(comball, csc7, del7)
  llp2:a = alpass(llp1, csc7, del8)
  llp3:a = alpass(llp2, csc7, del9)
  low:a = tone(llp3, lowpass)
  llp4:a = alpass(low, csc7, del10)
  llp5:a = alpass(llp4, csc7, del12)
  revout1:a = llp5 * outputscale

  comb1 = comb(ga2, csc1, del1)
  comb2 = comb(ga2, csc2, del2)
  comb3 = comb(ga2, csc3, del3)
  comb4 = comb(ga2, csc4, del4)
  comb5 = comb(ga2, csc5, del5)
  comb6 = comb(ga2, csc6, del6)

  comball = comb1 + comb2 + comb3 + comb4 + comb5 + comb6

  llp1 = alpass(comball, csc7, del7)
  llp2 = alpass(llp1, csc7, del8)
  llp3 = alpass(llp2, csc7, del9)
  low = tone(llp3, lowpass)
  llp4 = alpass(low, csc7, del10)
  llp6:a = alpass(llp4, csc7, del13)
  revout2:a = llp6 * outputscale

  outs (revout1 / 32768)*0.851, (revout2 / 32768)*0.851

  ga1 = 0
  ga2 = 0

endin

// Dedicated Reverb for Bell Instrument
instr 99
  // get input from global reverb sends, create reverb with
  // slightly different reverb time in each channel
  rvbl:a = reverb(grvbl, 3)
  rvbr:a = reverb(grvbr, 3.1)
  // output the reverb
  outs (rvbl / 32768)*0.851, (rvbr / 32768)*0.851
  // reset the global reverb sends
  grvbl = 0
  grvbr = 0
endin
</CsInstruments>
<CsScore>
// Greg Rippin
// Elegy
// Premiered June 20, 2001
// Along with the freedom to control everything comes the
// obligation to control everything

// ftables

// dedicated reverb for bell--runs throughout the piece
// start dur
i 99 0 240

// drone
//drone start dur amp frq
i 2     0     60  5   100
i 2     71    15  5   100
i .     73    13  5   200

// scanned pad
//scan start dur amp frq
i 7    6     13  .01 30
i 7    83    10  .01 30

// low bell
// l bell start  dur  amp  frq
i 4 15    20 250 7.11
i . 19    .  .   .
i . 23    .  .   .
i . 27    .  .   .
i . 31    .  .   .
i . 35    .  .   .
i . 39    .  .   .
i . 43    .  .   .
i . 47    .  .   .
i . 51    .  .   .
i . 82.25 .  .   .

// Wash
//wash start dur amp frq
i 3    24    8   1   7.08
i .    28.5  5   .   7.093
i .    29.5  5   .   7.06
i .    30    5   .   8.06
i .    37    8   .   7.08
i .    41    5   .   7.08
i .    42    5   .   7.093
i .    42.45 5   .   8.09
i .    43    5   .   7.06
i .    43.5  5   .   8.06
i 3    50    8   .   7.08
i .    54.5  5   .   7.093
i .    55.5  5   .   7.06
i .    56    5   .   8.06
i .    63    8   .   7.08
i .    67    5   .   7.08
i .    68    5   .   7.093
i .    68.45 5   .   8.09
i .    69    5   .   7.06
i .    69.5  5   .   8.06

i . 76    8  1 7.08
i . 76.25 8  . 7.12
i . 80    5  . 7.08
i . 81    5  . 7.093
i . 81.45 5  . 8.09
i . 82    5  . 7.06
i . 82.5  5  . 8.06
i . 82.55 5  . 9.064
i . 82.6  10 . 7.08
i . 82.75 10 . 8.09
i . 82.8  7  . 6.07

// Melodic Bell
// bell   start  dur  amp  frq pan beat voice
i 1 48    2.5  0    9.02 0  // 3 B
i . 48.03 2.5  160  9.05 .5  // C
i . 48.5  2.5  320  9.07 .5  // C
i . 48.06 2.5  480  8.02 1  // D
i . 49    2.5  640  8.12 0  // 4 B
i . 49.03 2.5  800  9.03 .5  // C
i . 49.5  2.5  960  9.07 .5
i . 49    3.06 1020 7.12 1  // D
i . 50    2.5  1180 9.02 0  // 5 B
i . 50.03 2.5  1340 9.05 .5  // C
i . 50.5  2.5  1500 9.07 .5  // C
i . 50.06 2.5  1660 8.07 1  // D
i . 51    2.5  1820 6.06 .25  // 6 A
i . 51.03 2.5  1980 7.06 .75  // A
i . 51.06 2.5  2140 9.03 0  // B
i . 51.09 2.5  2300 9.06 .5  // C
i . 51.12 2.5  2460 8.03 1  // D
i . 51.5  2.5  2620 9.08 .5  // C

i 1 52    5   2780 6.07 .25  // 1 A
i . 52.03 5   2940 7.07 .75  // A
i . 52.06 2.5 3100 8.07 1  // D
i . 52.09 2.5 3260 9.03 0  // B
i . 52.12 2.5 3420 9.07 .5  // C

i . 53    2.5  3580 8.11 0  // 2 B
i . 53.5  2.5  3740 9.07 .5  // C
i . 53.03 2.5  4000 7.11 1  // D
i . 54    2.5  .    9.02 0  // 3 B
i . 54.03 2.5  .    9.05 .5  // C
i . 54.5  2.5  .    9.07 .5  // C
i . 54.06 2.5  .    8.02 1  // D
i . 55    2.5  .    8.12 0  // 4 B
i . 55.03 2.5  .    9.03 .5  // C
i . 55.5  2.5  .    9.07 .5
i . 55    3.06 .    7.12 1  // D
i . 56    2.5  .    9.02 0  // 5 B
i . 56.03 2.5  .    9.05 .5  // C
i . 56.5  2.5  .    9.07 .5  // C
i . 56.06 2.5  .    8.07 1  // D
i . 57    2.5  .    6.06 .25  // 6 A
i . 57.03 2.5  .    7.06 .75  // A
i . 57.06 2.5  .    9.03 0  // B
i . 57.09 2.5  .    9.06 .5  // C
i . 57.12 2.5  .    8.03 1  // D
i . 57.5  2.5  .    9.08 .5  // C

i 1 58    5    5000 6.07 .25  // 1 A
i . 58.03 5    .    7.07 .75  // A
i . 58.06 2.5  .    8.07 1  // D
i . 58.09 2.5  .    9.03 0  // B
i . 58.12 2.5  .    9.07 .5  // C
i . 59    2.5  .    8.11 0  // 2 B
i . 59.5  2.5  .    9.07 .5  // C
i . 59.03 2.5  .    7.11 1  // D
i . 60    2.5  .    9.02 0  // 3 B
i . 60.03 2.5  .    9.05 .5  // C
i . 60.5  2.5  .    9.07 .5  // C
i . 60.06 2.5  .    8.02 1  // D
i . 61    2.5  .    8.12 0  // 4 B
i . 61.03 2.5  .    9.03 .5  // C
i . 61.5  2.5  .    9.07 .5
i . 61    3.06 .    7.12 1  // D
i . 62    2.5  .    9.02 0  // 5 B
i . 62.03 2.5  .    9.05 .5  // C
i . 62.5  2.5  .    9.07 .5  // C
i . 62.06 2.5  .    8.07 1  // D
i . 63    2.5  .    6.06 .25  // 6 A
i . 63.03 2.5  5000 7.06 .75  // A
i . 63.06 2.5  >    9.03 0  // B
i . 63.09 2.5  >    9.06 .5  // C
i . 63.12 2.5  >    8.03 1  // D
i . 63.5  2.5  >    9.08 .5  // C

i 1 64    2.5 > 6.07 .25  // 1 A
i . 64.03 2.5 > 7.07 .75  // A
i . 64.06 2.5 > 8.07 1  // D
i . 64.09 2.5 > 9.03 0  // B
i . 64.12 2.5 > 9.07 .5  // C

i . 65    2.5  >    8.11 0  // 2 B
i . 65.5  2.5  >    9.07 .5  // C
i . 65.03 2.5  >    7.11 1  // D
i . 66    2.5  >    9.02 0  // 3 B
i . 66.03 2.5  >    9.05 .5  // C
i . 66.5  2.5  >    9.07 .5  // C
i . 66.06 2.5  >    8.02 1  // D
i . 67    2.5  >    8.12 0  // 4 B
i . 67.03 2.5  >    9.03 .5  // C
i . 67.5  2.5  >    9.07 .5
i . 67    3.06 >    7.12 1  // D
i . 68    2.5  >    9.02 0  // 5 B
i . 68.03 2.5  >    9.05 .5  // C
i . 68.5  2.5  4000 9.07 .5  // C
i . 68.06 2.5  .    8.07 1  // D
i . 69    2.5  .    6.06 .25  // 6 A
i . 69.03 2.5  .    7.06 .75  // A
i . 69.06 2.5  .    9.03 0  // B
i . 69.09 2.5  .    9.06 .5  // C
i . 69.12 2.5  .    8.03 1  // D
i . 69.5  2.5  .    9.08 .5  // C

i 1 70    5    4000 6.07 .25  // 1 A
i . 70.03 5    .    7.07 .75  // A
i . 70.06 2.5  .    8.07 1  // D
i . 70.09 2.5  .    9.03 0  // B
i . 70.12 2.5  .    9.07 .5  // C
i . 71    2.5  .    8.11 0  // 2 B
i . 71.5  2.5  .    9.07 .5  // C
i . 71.03 2.5  .    7.11 1  // D
i . 72    2.5  .    9.02 0  // 3 B
i . 72.03 2.5  .    9.05 .5  // C
i . 72.5  2.5  .    9.07 .5  // C
i . 72.06 2.5  .    8.02 1  // D
i . 73    2.5  .    8.12 0  // 4 B
i . 73.03 2.5  .    9.03 .5  // C
i . 73.5  2.5  .    9.07 .5
i . 73    3.06 .    7.12 1  // D
i . 74    2.5  .    9.02 0  // 5 B
i . 74.03 2.5  .    9.05 .5  // C
i . 74.5  2.5  .    9.07 .5  // C
i . 74.06 2.5  .    8.07 1  // D
i . 75    2.5  .    6.06 .25  // 6 A
i . 75.03 2.5  .    7.06 .75  // A
i . 75.06 2.5  .    9.03 0  // B
i . 75.09 2.5  .    9.06 .5  // C
i . 75.12 2.5  .    8.03 1  // D
i . 75.5  2.5  .    9.08 .5  // C

i 1 76    2.5 . 6.07 .25  // 1 A
i . 76.03 2.5 . 7.07 .75  // A
i . 76.06 2.5 . 8.07 1  // D
i . 76.09 2.5 . 9.03 0  // B
i . 76.12 2.5 . 9.07 .5  // C

i . 77    2.5  . 8.11 0  // 2 B
i . 77.5  2.5  > 9.07 .5  // C
i . 77.03 2.5  . 7.11 1  // D
i . 78    2.5  . 9.02 0  // 3 B
i . 78.03 2.5  . 9.05 .5  // C
i . 78.5  2.5  . 9.07 .5  // C
i . 78.06 2.5  . 8.02 1  // D
i . 79    2.5  . 8.12 0  // 4 B
i . 79.03 2.5  . 9.03 .5  // C
i . 79.5  2.5  . 9.07 .5
i . 79    3.06 . 7.12 1  // D
i . 80    2.5  . 9.02 0  // 5 B
i . 80.03 2.5  . 9.05 .5  // C
i . 80.5  2.5  . 9.07 .5  // C
i . 80.06 2.5  . 8.07 1  // D
i . 81    2.5  . 6.06 .25  // 6 A
i . 81.03 2.5  . 7.06 .75  // A
i . 81.06 2.5  . 9.03 0  // B
i . 81.09 2.5  . 9.06 .5  // C
i . 81.12 2.5  . 8.03 1  // D
i . 81.5  2.5  . 9.08 .5  // C

i 1 82    2.5 500 6.07 .25  // 1 A
i . 82.03 2.5 .   7.07 .75  // A
i . 82.06 2.5 .   8.07 1  // D
i . 82.09 2.5 .   9.03 0  // B
i . 82.12 2.5 .   9.07 .5  // C

// Section 2

// drone
//drone start dur amp frq
i 2     85    40  3   100

// scanned pad
//scan start dur amp frq
i 7    115   15  5   15

b 95  // resets clock (makes math easier)

//  ins   strt    dur     rvbtime  rvbreturn reverb for angry drone
i 98 0 55 1.5 .3

// Wash
//wash start dur amp frq
i 3    0     8   .2  7.08
i .    .3    .   .   8.08
i .    .7    6   .   9.075

i . 5   16 .1 7.025
i . 5.4 .  .  8.03
i . 5.7 12 .  9.07

i . 16    8 .2 7.08
i . 16.05 . .  8.08
i . 16.06 . .  9.04

i . 17.5  8 .2 7.10
i . 17.54 . .  8.10
i . 17.56 . .  10.03

i . 19    8 .2 7.11
i . 19.05 . .  8.11
i . 19.07 . .  9.02

i . 34 8 .5 7.08

i . 36.5 5 . 7.093
i . 37.5 5 . 7.06
i . 38   5 . 8.06

b 96  // resets clock (minor adjustment)

i . 44    5 . 7.08
i . 45    5 . 7.093
i . 45.45 5 . 8.09
i . 46    5 . 7.06
i . 46.5  5 . 8.06

i . 48.5 5  . 7.093
i . 49.5 5  . 7.06
i . 50   5  . 8.06
i . 52   16 . 7.06

b 98  // resets clock (minor adjustment)

// low bell
// l bell start  dur  amp  frq
i 4 60 20 500 7.11
i . 65 20 500 7.11
i . 70 .  >   .
i . 75 .  .   .
i . 80 .  .   .
i . 85 20 200 .

b 95  // resets clock (minor adjustment)

// Melodic Bell
//bell start dur amp  frq  pan
i 1    4.9   5   3000 8.07 1
i .    4.95  .   .    7.07 0
i .    6     .   .    8.05 1
i .    6.01  .   .    7.08 0

i . 12.5  . . 8.09   0
i . 12.55 . . 7.09   1
i . 13.5  . . 8.08   0
i . 13.54 . . 7.10   1
i . 14.5  . . 8.077  0
i . 14.45 . . 7.102  1
i . 15.55 . . 8.075  0
i . 15.5  . . 7.105  1
i . 16.54 . . 8.0748 0
i . 16.5  . . 7.1053 1

i . 26    . 3000 8.09  0
i . 26.05 . >    7.09  1
i . 27    . .    8.08  0
i . 27.04 . .    7.10  1
i . 28.01 . .    8.077 0
i . 28.06 . .    7.102 1
i . 29    . .    8.075 0
i . 29.04 . .    7.105 1
i . 30    . .    8.07  0
i . 30.05 . .    7.11  1
i . 30.5  . 5000 9.07  0
i . 30.5  . .    9.11  1
i . 31    . >    8.065 0
i . 31.05 . .    7.115 1
i . 32    . .    8.08  0
i . 32.02 . 3000 7.10  1
i . 33    . .    8.09  0
i . 33.01 . .    7.09  1
i . 34    . .    8.10  0
i . 34.05 . .    7.08  1
i . 35    . .    8.11  0
i . 35    . .    7.07  1

b 96  // resets clock (minor adjustment)

i . 39    . .    8.07  0
i . 39.05 . .    7.11  1
i . 39.5  . 5000 9.07  0
i . 39.5  . .    9.11  1
i . 40    . 3000 8.065 0
i . 40.05 . .    7.115 1
i . 41    . .    8.08  0
i . 41.02 . .    7.10  1
i . 42    . .    8.09  0
i . 42.01 . .    7.09  1
i . 43    . .    8.07  0
i . 43.05 . .    7.11  1
i . 43.5  . 5000 9.07  0
i . 43.51 . .    9.11  1
i . 44    . 3000 8.07  0
i . 44.05 . .    7.11  1
i . 45    . .    8.08  0
i . 45.02 . .    7.10  1
i . 45.5  . 5000 9.07  0
i . 45.51 . .    9.11  1
i . 46    . 3000 8.065 0
i . 46.05 . .    7.115 1
i . 47    . .    8.08  0
i . 47.02 . .    7.10  1
i . 48    . .    8.09  0
i . 48.01 . .    7.09  1
i . 48.5  . 5000 9.069 0
i . 48.51 . .    9.109 1

i . 51    . 3000 8.08 0
i . 51.02 . .    7.10 1
i . 51.5  . 5000 9.07 0
i . 51.51 . .    9.11 1

i . 52     2.5 1000 8.07   1
i . 52.015 2.5 1000 8.072  0
i . 52.03  2.5 4000 9.05   .5
i . 52.99  2.5 1000 8.07   1
i . 53     2.5 1000 8.069  0
i . 53.02  2.5 4000 9.03   .5
i . 53.5   2.5 8000 9.07   .5
i . 53.98  2.5 1000 8.07   1
i . 53.99  2.5 1000 8.0699 0
i . 54     2.5 4000 9.05   .5
i . 55     2.5 1000 8.07   1
i . 49.99  2.5 1000 8.07   0
i . 55.01  2.5 4000 9.06   .5
i . 55.5   2.5 4000 9.08   .5
i . 56.12  4   4000 9.07   .5
i . 56.17  4   4000 9.03   1
i . 56.21  4   4000 8.07   0

b 95  // resets clock (minor adjustment)

// Angry Drone
//drone start dur amp frq harmgain
i 6     23    .25 .8  350 1
i 6     35    .5  .8  350 1
i .     35.5  .3  .7  300 1
i .     38    .4  .6  290 1
i .     38.2  .2  .6  240 1

b 96  // resets clock (minor adjustment)

i . 50 .4 .9 350 1

// Section 3

b 155.7  // resets clock

//  ins   strt    dur     rvbtime  rvbreturn reverb for angry drone
i 98 24 40 3 .3

// Angry Drone
//drone start dur amp frq  harmgain
i 6     27    5   .5  350  1  // 182.7
i .     28.1  5   .5  350  1
i .     29    5   .4  450  1
i .     29.9  5   .3  450  1
i .     30    5   .3  500  1
i .     31    5   .4  600  1
i 6     32    5   .4  350  1
i .     33.1  5   .   350  1
i .     34    5   .5  450  1
i .     34.9  5   .5  450  1
i .     35    5   .5  500  1
i .     36    5   .4  600  1
i 6     37    5   .4  350  1
i .     38.1  5   .4  350  1
i .     39    5   .5  450  1
i .     39.9  5   .5  450  1
i .     40    5   .4  500  1
i .     41    5   .35 600  1
i 6     42    5   .4  650  1
i .     43.1  5   .5  350  1
i .     44    5   .4  750  1
i .     44.9  5   .5  400  1
i .     45    5   .4  850  1
i .     46    5   .4  450  1
i 6     47    5   .5  950  1
i .     48.1  5   .5  450  1
i .     49    5   .4  1000 1
i .     49.9  5   .4  350  1
i .     50    5   .45 1200 1
i .     51    5   .4  250  1

// scanned pad
//scan start dur amp frq
i 7    32    29  87  30

// Wash
//wash start dur amp frq
i 3    52    15  .4  7.08

// low bell
// l bell start  dur  amp  frq
i 4 60 15 350 7.11
</CsScore>
</CsoundSynthesizer>
