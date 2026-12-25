<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-russell-loading-zone-modern.csd: Loading Zone
// Collin Russell. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, .5, .333, .25, .2, .166, .142, .125, .111, .1, .09, .083, .076, .071, .066, .06)
Tab3@global:i = ftgen(3, 0, 513, 5, .001, 128, .6, 128, .8, 256, 1)
Tab5@global:i = ftgen(5, 0, 513, 5, .01, 64, 1, 64, .5, 64, .99, 64, .6, 64, .98, 64, .7, 64, .97, 32, .8, 32, 1)

// sr = 44100
// kr = 441
// ksmps = 100

// global effects rack

gcmb@global:a init 0                                    // Comb
grvb@global:a init 0                                    // Reverb

// orchestra

instr 201                                               // Plucked/LFOBuzz/FM Instrument
  dur:i = p3
  amp:i = ampdb(p4)
  freq:i = cpspch(p5)
  car:i = p6
  mod:i = p7
  ndx:i = p8
  ifn:i = p9
  atk:i = p10
  rel:i = p11
  atkfn:i = p12
  cut1:i = p13
  cut2:i = p14
  cut3:i = p15
  aline:i = p16
  bline:i = p17
  pandpth:i = p18
  panfreq:i = p19
  rvbsnd:i = p20

  cut:k = expseg:k(cut1, dur / 2, cut2, dur / 2, cut3)  // Cut-off Frequency Envelope
  env4:k = envlpx:k(amp * 0.5, atk, dur / 3, rel, atkfn, 0.7, 0.01) // Pluck Attack Envelope: Computed from Function 3/GEN5
  env3:k = line:k(1000, dur, 0)                         // Buzz Frequency/Pitch Envelope
  env2:k = line:k(aline, dur, bline)                    // Oscil LFO Frequency/Rate Envelope
  env1:k = linen:k(amp * 0.6, 5, dur, 3)                // Foscil Amplitude Envelope
  buzzmod:k = oscil:k(20, env2, 1)                      // Oscil LFO
  kpan:k = oscil:k(pandpth, panfreq, 1)                 // Pan LFO
  sig4:a = pluck(env4 * 0.5, freq, freq, 2, 1)          // Pluck Attack High Pitch
  sig3:a = pluck(env4, freq * 0.5, freq, 2, 1)          // Pluck Attack Low Pitch
  sig2:a = buzz(amp, env3, buzzmod, ifn)                // Buzz w/ LFO and Pitch Envelope
  sig1:a = foscil(env1, freq, car, mod, ndx, ifn)       // Foscil Fade-In
  mix:a = sig1 + sig2 + sig3 + sig4                     // Mixer
  filt1:a = butterlp(mix, cut)                          // 4-Pole Lowpass Filter
  panlfo:k = kpan + 0.5
  outs (filt1 * panlfo) / 32768, (filt1 * (1 - panlfo)) / 32768
  grvb = grvb + filt1 + rvbsnd
endin

instr 202                                               // Grain Instrument 1
  dur:i = p3
  amp:i = ampdb(p4)
  ptch:i = cpspch(p5)
  dens:i = p6
  ampoff:i = p7
  ptchoff:i = p8
  gdur:i = p9
  gfn:i = p10
  wfn:i = p11
  mgdur:i = p12
  rvbsnd:i = p13
  lfodpth:i = p14
  lfofrq:i = p15
  lfofn:i = p16
  rvbsnd = p17
  pandpth:i = p18
  panfreq:i = p19

  env1:k = adsr:k(1, 0.5, 1, 50)                        // Amplitude Envelope
  klfo:k = oscil:k(lfodpth, lfofrq, lfofn)              // LFO
  kpan:k = oscil:k(pandpth, panfreq, 1)                 // Panning LFO
  sig1:a = grain(amp, ptch * klfo, dens, ampoff, ptchoff, gdur, gfn, wfn, mgdur) // Grain Instrument
  filt1:a = butterlp(sig1, 6000)                        // LPF
  mix:a = filt1 * env1                                  // Mixer
  panlfo:k = kpan + 0.5                                 // Pan
  outs (mix * panlfo) / 32768, (mix * (1 - panlfo)) / 32768 // Output
  grvb = grvb + mix + rvbsnd                            // Reverb
endin

instr 203                                               // Grain Instrument 2
  dur:i = p3
  amp:i = ampdb(p4)
  ptch:i = cpspch(p5)
  dens:i = p6
  ampoff:i = p7
  ptchoff:i = p8
  gdur:i = p9
  gfn:i = p10
  wfn:i = p11
  mgdur:i = p12
  rvbsnd:i = p13
  lfodpth:i = p14
  lfofrq:i = p15
  lfofn:i = p16
  rvbsnd = p17
  pandpth:i = p18
  panfreq:i = p19

  env1:k = adsr:k(1, 0.5, 1, 50)                        // Amplitude Envelope
  klfo:k = oscil:k(lfodpth, lfofrq, lfofn)              // LFO
  kpan:k = oscil:k(pandpth, panfreq, 1)                 // Panning LFO
  sig1:a = grain(amp, klfo, dens, ampoff, ptchoff, gdur, gfn, wfn, mgdur) // Grain Instrument
  filt1:a = butterlp(sig1, 6000)                        // LPF
  mix:a = filt1 * env1                                  // Mixer
  panlfo:k = kpan + 0.5                                 // Pan
  outs (mix * panlfo) / 32768, (mix * (1 - panlfo)) / 32768 // Output
  grvb = grvb + mix + rvbsnd                            // Reverb
endin

instr 124                                               // Mod from Etude 4
  dur:i = p3
  amp:i = ampdb(p4)
  frq:i = cpspch(p5)
  fun:i = p6
  atk:i = p7
  rel:i = p8
  atkfun:i = p9
  modp1:i = p10
  modp2:i = p11
  modfr1:i = p12
  modfr2:i = p13
  modfun:i = p14
  vibdel:i = p15
  moddpt:i = p16
  imodfrq:i = p17
  rvbsnd:i = p18

  env:k = envlpx:k(amp, atk, dur, rel, atkfun, 0.7, 0.01) // Amplitude Envelope
  vibenv:k = linseg:k(0, vibdel, 1, dur - vibdel, 0.3)  // Delayed Vibrato Envelope
  klfo:k = oscil:k(vibenv * moddpt, imodfrq, 1)         // Delayed Vibrato Clock
  modpth:k = expon:k(modp1, dur, modp2)                 // Modulation Depth Envelope
  kmodfrq:k = line:k(cpspch(modfr1), dur * 1.5, cpspch(modfr2)) // Modulation Frequency Envelope
  alfo:a = oscil:a(modpth, kmodfrq, modfun)             // Modulation Clock
  sig3:a = oscil:a(alfo, (frq * 0.99) * klfo, fun)      // Simple Oscillator: Frequency*.99
  sig2:a = oscil:a(alfo, (frq * 1.01) * klfo, fun)      // Simple Oscillator: Frequency*1.01
  sig1:a = oscil:a(alfo, frq * klfo, fun)               // Simple Oscillator
  mix:a = sig1 + sig2 + sig3                            // Mixer
  outs (mix * env) / 32768, (mix * env) / 32768
  grvb = grvb + mix + rvbsnd
endin

// Not Being Used in Score
instr 133                                               // Mod from Etude 5
  dur:i = p3
  amp:i = ampdb(p4)
  frq:i = cpspch(p5)
  cut1:i = p6
  cut2:i = p7
  resgn:i = p8
  rvbsnd:i = p9
  cut:k = expon:k(cut1, dur, cut2)                      // Frequency Cut-Off Envelope
  plk:a = pluck(amp, frq, frq, 0, 1)                    // Pluck Sound Source
  abpf:a = butterbp(plk, cut, cut * 0.2)                // 4-Pole Bandpass Filter
  hpf:a = butterhp(plk, cut)                            // 4-Pole Highpass Filter
  mix:a = hpf + (abpf * resgn)                          // Mixer
  outs mix / 32768, mix / 32768                         // Output
  grvb = grvb + mix + rvbsnd
endin

// global effects rack

instr 198                                               // Comb Instrument
  gcmb init 0
  denorm gcmb
  dur:i = p3
  time:i = p4
  loop:i = p5
  env:k = linen:k(1, 0.01, dur, 0.01)
  acomb:a = comb(gcmb, time, loop, 0)
  outs (acomb * env) / 32768, (acomb * env) / 32768
  gcmb = 0
endin

instr 199                                               // Reverb Instrument
  grvb init 0
  denorm grvb
  dur:i = p3
  rvbtim:i = p4
  hiatn:i = p5
  rvbL:a = nreverb(grvb, rvbtim, hiatn)
  rvbR:a = nreverb(grvb, rvbtim * 1.01, hiatn * 0.9)
  outs rvbL / 32768, rvbR / 32768
  grvb = 0
endin
</CsInstruments>
<CsScore>
// Function 1 computes a sine wave
// Function 2 computes the first 16 partials o a saw tooth wave
// Function 3 computes the attack of the pluck opcode
// Function 4 will compute the sample, "hellorcb.aif"
// Function 5 will compute an attack for the envlpx opcode

// f4   0  0     1    "hellorcb.aif"  0 4 0

// Running Start Point
a 0 0 0

//ins strt dur rvbtim hfroll
i 199 0    85  1.3    .6

// inst strt dur amp freq car mod ndx fn atk rel atkfn cut1 cut2 cut3  aline bline pandpth panfreq rvbsnd ;=================================================================================================== 
i 201 5  30 70 8.1 1 12 60 1 .001 5 3 20 18000 20 2  10 2.5 .1 .2
i .   35 40 65 8.3 1 14 70 1 .001 5 3 20 18000 20 10 1  1   9  .2
i .   55 30 60 7.6 1 15 90 1 .001 5 3 20 18000 20 10 2  5   .1 .2

//instr strt dur amp ptch dens ampoff ptchoff gdur gfn wfn mgdur rvbsnd lfodpth lfofrq lfofn irvbsnd pandpth panfreq
i 202   0    15  35  40   60   100    1000    .8   1   3   1     4      800     .2     1     .6
    2.5     1
i 203   25   15  35  40   80   100    1000    .8   1   3   1     4      200     .5     1     .6
    2.5     .5
i 202   49   7   50  40   90   400    1000    .1   1   3   1     4      3000    .8     2     .6
    2.5     1
i 203   70   10  40  40   70   400    1000    .1   1   3   1     4      3000    .8     2     .6
    2.5     1

//ins strt dur amp frq  fn atk rel atkfun modp1 modp2 modfr1 modfr2 modfun lfodly lfodpth lfofrq rvbsnd
i 124 35   2   50  6.00 1  .03 .3  5      5     10    4.00   10.00  1      .7     1.5     7      .3
i 124 37   2   50  6.00 1  .03 .3  5      5     10    10.00  4.00   1      .7     1.5     7      .3
i 124 40   2.3 50  6.00 1  .03 .3  5      5     10    3.00   11.00  1      .7     1.5     7      .3

i 124 42 5 50 8.05 1 .01 3 5 10 8 7.05 7.04 1 .7 1 50 .3

i 124 45 2.3 50 6.00 1 .03 .3 5 5 10 4.00 10.00 1 .7 1.5 7 .3

i 124 47 5 50 7.05 1 .01 3 5 10 8 7.05 7.04 1 .7 1 50 .3

i 124 49 3 50 6.00 1 .03 .3 5 5 10 10.00 4.00 1 .7 1.5 7 .3

i 124 52 5 50 8.05 1 .01 3 5 10 8 7.05 7.04 1 .7 1 50 .3
i 124 57 5 50 7.05 1 .01 3 5 10 8 7.05 7.04 1 .7 1 50 .3

// ins  st  dur  ampdb  frq  fc1  fc2 resgn rvbsnd
</CsScore>
</CsoundSynthesizer>
