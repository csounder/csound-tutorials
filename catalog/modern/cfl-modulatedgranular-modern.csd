<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-modulatedgranular-modern.csd: Modulated Granular
// Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// ;  ModulatedGranular
// ; by Colman O'Reilly
// ; www.csoundforlive.com
gatt@global:k init 0.03                       // Envelope: Attack, 0.005 to 6
gdec@global:k init 0.8                        // Envelope: Decay, 0 to 1
gsus@global:k init 0.8                        // Envelope: Sustain, 0 to 1
grel@global:k init 0.01                       // Envelope: Release, 0.01 to 6
gatt1@global:k init 0.5                       // Modulator: Modulation attack, 0.001 to 6
gdec1@global:k init 0.35                      // Modulator: Modulation decay, 0 to 1
gsus1@global:k init 0.2                       // Modulator: Modulation sustain, 0 to 1
grel1@global:k init 0                         // Modulator: Modulation release, 0 to 6
gfqstart@global:k init 20000                  // Filter: Start, 20 to 20000
gfqtime@global:k init 0.015625                // Duration 1, 0.0001 to 3600
gfqend@global:k init 20000                    // Filter: End, 20 to 20000
glfotype@global:k init 1                      // LFO: Shape, 0 to 5
gindex@global:k init 5                        // Modulator: Modulation index, 0 to 50
gCarRatio@global:k init 1                     // Carrier: Ratio master, 0 to 100
gModRatio@global:k init 1                     // Modulator: Modulation ratio master, 0 to 100
gspread@global:k init 0.5                     // Spread, 0 to 1
gdetune@global:k init 0                       // Detune, -0.5 to 0.5
glfoamp@global:k init 0                       // LFO: Amplitude, 0 to 50
glforate@global:k init 4.7                    // LFO: Rate, 0 to 20
gkq@global:k init 0.05                        // Filter: Resonance, 0 to 0.99
gcenttmp@global:k init 0                      // Cents, -100 to 100
gsemi@global:k init 0                         // Semitones, -12 to 12
gvoices@global:k init 0                       // Voices
gmoddens@global:k init 30                     // Modulator: Modulation grain rate, 1 to 100
gmodampdev@global:k init 0.1                  // Modulator: Modulation amplitude deviation, 0 to 1
gmodpitchdev@global:k init 0                  // Modulator: Modulation pitch deviation, -10 to 10
gmodsize@global:k init 0.01                   // Modulator: Modulation grain size, 0.001 to 0.01
gmodwave@global:k init 0                      // Modulator: Wave shape, 0 to 4
gmodwin@global:k init 0                       // Modulator: Window shape, 0 to 8
gcardens@global:k init 100                    // Carrier: Grain rate, 1 to 100
gcarampdev@global:k init 0.1                  // Carrier: Amplitude deviation, 0 to 1
gcarpitchdev@global:k init 0                  // Carrier: Pitch deviation, -10 to 10
gcarsize@global:k init 0.09                   // Carrier: Grain size, 0.001 to 0.1
gcarwave@global:k init 2                      // Carrier: Waveshape, 0 to 4
gcarwin@global:k init 0                       // Carrier: Window shape, 0 to 8
gdelfo@global:k init 0.5                      // LFO: Onset delay, 0 to 30
gporttime@global:k init 0.01                  // Glide, 0 to 1

seed 0
maxalloc 3, 1

gWin1@global:i = ftgen(1, 0, 4096, 20, 1, 1)  // Hamming
gWin2@global:i = ftgen(2, 0, 4096, 20, 2, 1)  // von Hann
gWin3@global:i = ftgen(3, 0, 4096, 20, 3, 1)  // Triangle (Bartlett)
gWin4@global:i = ftgen(4, 0, 4096, 20, 4, 1)  // Blackman (3-term)
gWin5@global:i = ftgen(5, 0, 4096, 20, 5, 1)  // Blackman-Harris (4-term)
gWin6@global:i = ftgen(6, 0, 4096, 20, 6, 1)  // Gauss
gWin7@global:i = ftgen(7, 0, 4096, 20, 7, 1, 6) // Kaiser
gWin8@global:i = ftgen(8, 0, 4096, 20, 8, 1)  // Rectangle
gWin9@global:i = ftgen(9, 0, 4096, 20, 9, 1)  // Sync
gWave1@global:i = ftgen(10, 0, 16384, 10, 1)  // Sine
gWave2@global:i = ftgen(11, 0, 16384, 7, 1, 16384, -1) // Sawtooth
gWave3@global:i = ftgen(12, 0, 16384, 9, 1, 3, 0, 3, 1, 0, 9, 0, 0.3333, 180) // square-ish
gWave4@global:i = ftgen(13, 0, 4096, 20, 3, 1) // Triangle (Bartlett)
gWave5@global:i = ftgen(14, 0, 4096, 20, 6, 1) // Gauss

instr 1

  trig:k = metro(100)
  if (trig == 1) then
  gCarAmp@global:k = 0.5
  endif
endin

instr 2
  // ;Tuning Block:

  gbend@global:k init 0                       // pitch bend
  midinn:i = p4
  kcent:k = gcenttmp * 0.01
  gfrq1@global:k = cpsmidinn(midinn + gsemi + kcent + gbend)
  gfrq2@global:k = cpsmidinn(midinn + gsemi + kcent + gdetune + gbend)
  gamp@global:i = 1 * p5 / 127                // velocity

  schedkwhen 1, 0, 1, 3, 0, 3600
endin

instr 3
  genv@global:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))

  porttime:k = linseg:k(0, (0.01), 1, (1), 1)
  porttime = porttime * gporttime

  basefreq1:k = portk(gfrq1, porttime)
  basefreq2:k = portk(gfrq2, porttime)
  delfo:k = tonek(gdelfo, 10)
  lfoamp:k = tonek(glfoamp, 10)
  lforate:k = tonek(glforate, 10)

  // ;Monophonic Part:
  reltrig:k = release()
  ginstrcount@global:k = active:k(2)
  if ginstrcount != 0 || reltrig == 1 kgoto GO
  turnoff
GO:
  rel1:k = grel1 + 0.0001
  env1:k = adsr:k(i(gatt1), i(gdec1), i(gsus1), i(rel1))
  delfo = adsr:k(i(gdelfo), 0.001, 1, 1)
  klfo:k = lfo:k(lfoamp * delfo, lforate, i(glfotype))
  filt:k = expseg:k(i(gfqstart), i(gfqtime), i(gfqend), 6000, i(gfqend))

  moddens:k = tonek(gmoddens, 10)
  modampdev:k = tonek(gmodampdev, 10)
  modpitchdev:k = tonek(gmodpitchdev, 10)
  modsize:k = tonek(gmodsize, 10)
  cardens:k = tonek(gcardens, 10)
  carampdev:k = tonek(gcarampdev, 10)
  carpitchdev:k = tonek(gcarpitchdev, 10)
  carsize:k = tonek(gcarsize, 10)
  index:k = tonek(gindex, 10)

  peakdeviation:k = basefreq1 * index

  env1 = gamp * env1

  // ; Modulator Section:
  // ; (extended workaround due to i(k) erroring
  if (gmodwin == 0 && gmodwave == 0) then
  Modulator:a = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 10, 1, 0.5, 1)
  elseif (gmodwin == 1 && gmodwave == 0) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 10, 2, 0.5, 1)
  elseif (gmodwin == 2 && gmodwave == 0) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 10, 3, 0.5, 1)
  elseif (gmodwin == 3 && gmodwave == 0) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 10, 4, 0.5, 1)
  elseif (gmodwin == 4 && gmodwave == 0) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 10, 5, 0.5, 1)
  elseif (gmodwin == 5 && gmodwave == 0) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 10, 6, 0.5, 1)
  elseif (gmodwin == 6 && gmodwave == 0) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 10, 7, 0.5, 1)
  elseif (gmodwin == 7 && gmodwave == 0) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 10, 8, 0.5, 1)
  elseif (gmodwin == 8 && gmodwave == 0) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 10, 9, 0.5, 1)
  elseif (gmodwin == 9 && gmodwave == 0) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 10, 10, 0.5, 1)

  elseif (gmodwin == 0 && gmodwave == 1) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 11, 1, 0.5, 1)
  elseif (gmodwin == 1 && gmodwave == 1) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 11, 2, 0.5, 1)
  elseif (gmodwin == 2 && gmodwave == 1) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 11, 3, 0.5, 1)
  elseif (gmodwin == 3 && gmodwave == 1) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 11, 4, 0.5, 1)
  elseif (gmodwin == 4 && gmodwave == 1) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 11, 5, 0.5, 1)
  elseif (gmodwin == 5 && gmodwave == 1) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 11, 6, 0.5, 1)
  elseif (gmodwin == 6 && gmodwave == 1) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 11, 7, 0.5, 1)
  elseif (gmodwin == 7 && gmodwave == 1) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 11, 8, 0.5, 1)
  elseif (gmodwin == 8 && gmodwave == 1) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 11, 9, 0.5, 1)
  elseif (gmodwin == 9 && gmodwave == 1) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 11, 10, 0.5, 1)

  elseif (gmodwin == 0 && gmodwave == 2) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 12, 1, 0.5, 1)
  elseif (gmodwin == 1 && gmodwave == 2) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 12, 2, 0.5, 1)
  elseif (gmodwin == 2 && gmodwave == 2) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 12, 3, 0.5, 1)
  elseif (gmodwin == 3 && gmodwave == 2) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 12, 4, 0.5, 1)
  elseif (gmodwin == 4 && gmodwave == 2) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 12, 5, 0.5, 1)
  elseif (gmodwin == 5 && gmodwave == 2) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 12, 6, 0.5, 1)
  elseif (gmodwin == 6 && gmodwave == 2) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 12, 7, 0.5, 1)
  elseif (gmodwin == 7 && gmodwave == 2) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 12, 8, 0.5, 1)
  elseif (gmodwin == 8 && gmodwave == 2) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 12, 9, 0.5, 1)
  elseif (gmodwin == 9 && gmodwave == 2) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 12, 10, 0.5, 1)

  elseif (gmodwin == 0 && gmodwave == 3) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 13, 1, 0.5, 1)
  elseif (gmodwin == 1 && gmodwave == 3) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 13, 2, 0.5, 1)
  elseif (gmodwin == 2 && gmodwave == 3) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 13, 3, 0.5, 1)
  elseif (gmodwin == 3 && gmodwave == 3) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 13, 4, 0.5, 1)
  elseif (gmodwin == 4 && gmodwave == 3) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 13, 5, 0.5, 1)
  elseif (gmodwin == 5 && gmodwave == 3) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 13, 6, 0.5, 1)
  elseif (gmodwin == 6 && gmodwave == 3) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 13, 7, 0.5, 1)
  elseif (gmodwin == 7 && gmodwave == 3) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 13, 8, 0.5, 1)
  elseif (gmodwin == 8 && gmodwave == 3) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 13, 9, 0.5, 1)
  elseif (gmodwin == 9 && gmodwave == 3) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 13, 10, 0.5, 1)

  elseif (gmodwin == 0 && gmodwave == 4) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 14, 1, 0.5, 1)
  elseif (gmodwin == 1 && gmodwave == 4) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 14, 2, 0.5, 1)
  elseif (gmodwin == 2 && gmodwave == 4) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 14, 3, 0.5, 1)
  elseif (gmodwin == 3 && gmodwave == 4) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 14, 4, 0.5, 1)
  elseif (gmodwin == 4 && gmodwave == 4) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 14, 5, 0.5, 1)
  elseif (gmodwin == 5 && gmodwave == 4) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 14, 6, 0.5, 1)
  elseif (gmodwin == 6 && gmodwave == 4) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 14, 7, 0.5, 1)
  elseif (gmodwin == 7 && gmodwave == 4) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 14, 8, 0.5, 1)
  elseif (gmodwin == 8 && gmodwave == 4) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 14, 9, 0.5, 1)
  elseif (gmodwin == 9 && gmodwave == 4) then
  Modulator = grain(peakdeviation * env1, basefreq1 * gModRatio, moddens, modampdev, modpitchdev, modsize, 14, 10, 0.5, 1)
  endif

  // ; Carrier Section:
  if (gcarwave == 0 && gcarwin == 0) then
  Carrier1:a = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 1, 0.5)
  Carrier2:a = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 1, 0.5)
  elseif (gcarwave == 1 && gcarwin == 0) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 11, 1, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 11, 1, 0.5)
  elseif (gcarwave == 2 && gcarwin == 0) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 12, 1, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 12, 1, 0.5)
  elseif (gcarwave == 3 && gcarwin == 0) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 1, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 1, 0.5)
  elseif (gcarwave == 4 && gcarwin == 0) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 14, 1, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 14, 1, 0.5)
  elseif (gcarwave == 0 && gcarwin == 1) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 2, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 2, 0.5)
  elseif (gcarwave == 1 && gcarwin == 1) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 11, 2, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 11, 2, 0.5)
  elseif (gcarwave == 2 && gcarwin == 1) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 12, 2, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 12, 2, 0.5)
  elseif (gcarwave == 3 && gcarwin == 1) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 2, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 2, 0.5)
  elseif (gcarwave == 4 && gcarwin == 1) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 14, 2, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 14, 2, 0.5)

  elseif (gcarwave == 0 && gcarwin == 2) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 3, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 3, 0.5)
  elseif (gcarwave == 1 && gcarwin == 2) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 11, 3, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 11, 3, 0.5)
  elseif (gcarwave == 2 && gcarwin == 2) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 12, 3, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 12, 3, 0.5)
  elseif (gcarwave == 3 && gcarwin == 2) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 3, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 3, 0.5)
  elseif (gcarwave == 4 && gcarwin == 2) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 14, 3, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 14, 3, 0.5)

  elseif (gcarwave == 0 && gcarwin == 3) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 4, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 4, 0.5)
  elseif (gcarwave == 1 && gcarwin == 3) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 11, 4, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 11, 4, 0.5)
  elseif (gcarwave == 2 && gcarwin == 3) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 12, 4, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 12, 4, 0.5)
  elseif (gcarwave == 3 && gcarwin == 3) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 4, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 4, 0.5)
  elseif (gcarwave == 4 && gcarwin == 3) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 14, 4, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 14, 4, 0.5)

  elseif (gcarwave == 0 && gcarwin == 4) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 5, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 5, 0.5)
  elseif (gcarwave == 1 && gcarwin == 4) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 11, 5, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 11, 5, 0.5)
  elseif (gcarwave == 2 && gcarwin == 4) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 12, 5, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 12, 5, 0.5)
  elseif (gcarwave == 3 && gcarwin == 4) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 5, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 5, 0.5)
  elseif (gcarwave == 4 && gcarwin == 4) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 14, 5, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 14, 5, 0.5)

  elseif (gcarwave == 0 && gcarwin == 5) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 6, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 6, 0.5)
  elseif (gcarwave == 1 && gcarwin == 5) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 11, 6, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 11, 6, 0.5)
  elseif (gcarwave == 2 && gcarwin == 5) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 12, 6, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 12, 6, 0.5)
  elseif (gcarwave == 3 && gcarwin == 5) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 6, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 6, 0.5)
  elseif (gcarwave == 4 && gcarwin == 5) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 14, 6, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 14, 6, 0.5)

  elseif (gcarwave == 0 && gcarwin == 6) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 7, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 7, 0.5)
  elseif (gcarwave == 1 && gcarwin == 6) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 11, 7, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 11, 7, 0.5)
  elseif (gcarwave == 2 && gcarwin == 6) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 12, 7, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 12, 7, 0.5)
  elseif (gcarwave == 3 && gcarwin == 6) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 7, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 7, 0.5)
  elseif (gcarwave == 4 && gcarwin == 6) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 14, 7, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 14, 7, 0.5)

  elseif (gcarwave == 0 && gcarwin == 7) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 8, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 8, 0.5)
  elseif (gcarwave == 1 && gcarwin == 7) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 11, 8, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 11, 8, 0.5)
  elseif (gcarwave == 2 && gcarwin == 7) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 12, 8, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 12, 8, 0.5)
  elseif (gcarwave == 3 && gcarwin == 7) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 8, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 8, 0.5)
  elseif (gcarwave == 4 && gcarwin == 7) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 14, 8, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 14, 8, 0.5)

  elseif (gcarwave == 0 && gcarwin == 8) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 9, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 9, 0.5)
  elseif (gcarwave == 1 && gcarwin == 8) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 11, 9, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 11, 9, 0.5)
  elseif (gcarwave == 2 && gcarwin == 8) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 12, 9, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 12, 9, 0.5)
  elseif (gcarwave == 3 && gcarwin == 8) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 9, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 9, 0.5)
  elseif (gcarwave == 4 && gcarwin == 8) then
  Carrier1 = grain(gCarAmp, ((basefreq1 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 14, 9, 0.5)
  Carrier2 = grain(gCarAmp, ((basefreq2 * gCarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 14, 9, 0.5)
  endif

  outA:a = moogladder(Carrier1 * genv, filt, gkq)
  outB:a = moogladder(Carrier2 * genv, filt, gkq)

  out1:a = balance(outA, Carrier1 * genv)
  out2:a = balance(outB, Carrier2 * genv)

  // ;Spread Section:
  spread:k = tonek(gspread, 10)
  outL:a = ((out1 * spread) + (out2 * (1 - spread))) * 0.5
  outR:a = ((out1 * (1 - spread)) + (out2 * spread)) * 0.5

  ampfix:i = 0.4
  outs (outL * ampfix) * 2.1, (outR * ampfix) * 2.1
endin
</CsInstruments>
<CsScore>
i 1 0 7.5

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.57 48 100
i 2 0.6 0.57 55 80
i 2 1.2 0.57 60 90
i 2 1.8 0.57 63 85
i 2 2.4 0.57 67 95
i 2 3   0.57 72 110
i 2 3.6 0.57 70 90
i 2 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
