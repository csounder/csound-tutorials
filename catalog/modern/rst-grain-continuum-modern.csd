<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-grain-continuum-modern.csd: From Rhythm to Pitch with Grains
// Aman Jagwani. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.

chn_a "mixer", 3

gife@global:i = ftgen(0, 0, 16384, 20, 6, 1)
gsine@global:i = -1
gsaw@global:i = ftgen(0, 0, 16384, 10, 1, 0.5, 0.3, 0.25, 0.2, 0.167, 0.14, 0.125, 0.111) // Sawtooth
gsquare@global:i = ftgen(0, 0, 16384, 10, 1, 0, 0.3, 0, 0.2, 0, 0.14, 0, 0.111) // Square
gpulse@global:i = ftgen(0, 0, 16384, 10, 1, 1, 1, 1, 0.7, 0.5, 0.3, 0.1) // pulse

instr 102
  gwave@global:k init 1                                   // Grain: Wave, 1 to 4: sine | saw | square | pulse

WAVE:
  if gwave == 1 then
  gkfw@global:k = gsine
  elseif gwave == 2 then
  gkfw = gsaw
  elseif gwave == 3 then
  gkfw = gsquare
  elseif gwave == 4 then
  gkfw = gpulse
  endif

endin

// instrument will be triggered by keyboard widget
instr 100
  ifn:i = i(gkfw)
  env:a = oscili:a(p4, 1 / p3, gife)
  sig:a = poscil:a(env, p5, ifn)
  chnmix sig, "mixer"
endin

instr 1

  krandom:k init 0                                        // Random modulation
  env:k = madsr:k(0.01, 0, 1, 0.001)
  gdur:k init 0.02                                        // Grain: Duration, 0.001 to 0.2
  grate:k init 100                                        // Grain: Rate, 0 to 5000
  gfreq:i = cpsmidinn(p4)

  // manually controlled amplitude of partials
  if krandom == 0 then
  gamp:k init 0.5                                         // Amplitude: 1, 0 to 1
  gamp2:k init 0                                          // Amplitude: 2, 0 to 1
  gamp3:k init 0                                          // Amplitude: 3, 0 to 1
  gamp4:k init 0                                          // Amplitude: 4, 0 to 1
  gamp5:k init 0                                          // Amplitude: 5, 0 to 1
  gamp6:k init 0                                          // Amplitude: 6, 0 to 1
  gamp7:k init 0                                          // Amplitude: 7, 0 to 1

  // random modulation of amplitude of partial
  elseif krandom == 1 then
  gamp = rspline:k(0.01, 0.6, 0.1, 10)
  gamp2 = rspline:k(0.01, 0.6, 0.1, 10)
  gamp3 = rspline:k(0.01, 0.6, 0.1, 10)
  gamp4 = rspline:k(0.01, 0.6, 0.1, 10)
  gamp5 = rspline:k(0.01, 0.6, 0.1, 10)
  gamp6 = rspline:k(0.01, 0.6, 0.1, 10)
  gamp7 = rspline:k(0.01, 0.6, 0.1, 10)
  endif

  ign:i = 1000

  stat:k, chan:k, data1:k, data2:k midiin

  // metros to create grain rates at various rhythmic-harmonic ratios
  trig:k = metro(grate)
  trig2:k = metro(grate * 2)
  trig3:k = metro(grate * 3 / 2)
  trig4:k = metro(grate * 4 / 3)
  trig5:k = metro(grate * 5 / 3)
  trig6:k = metro(grate * 7 / 3)
  trig7:k = metro(grate * 8 / 3)

  // trigger granular synthesis at rhythmic ratios
  schedkwhen trig, 0, 4, 100, 0, gdur, gamp * 0.1, gfreq
  schedkwhen trig2, 0, 4, 100, 0, gdur, gamp2 * 0.1, gfreq
  schedkwhen trig3, 0, 4, 100, 0, gdur, gamp3 * 0.1, gfreq
  schedkwhen trig4, 0, 4, 100, 0, gdur, gamp4 * 0.1, gfreq
  schedkwhen trig5, 0, 4, 100, 0, gdur, gamp5 * 0.1, gfreq
  schedkwhen trig6, 0, 4, 100, 0, gdur, gamp6 * 0.1, gfreq
  schedkwhen trig7, 0, 4, 100, 0, gdur, gamp7 * 0.1, gfreq
endin

instr 101

  ain:a = chnget:a("mixer")
  aout:a = clip(ain, 0, 0.3)
  outs ain * 7.8, ain * 7.8
  chnclear "mixer"
endin
</CsInstruments>
<CsScore>
// causes Csound to run for about 7000 years...

i 101 0 14
i 102 0 14
//i 1 0 -1
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
