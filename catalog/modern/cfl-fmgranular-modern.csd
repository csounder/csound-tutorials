<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-fmgranular-modern.csd: FM Granular
// Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// ;  FMgranular
// ; by Colman O'Reilly
// ; www.csoundforlive.com

gatt@global:k init 0.005      // Envelope: Attack, 0.005 to 6
gdec@global:k init 0.8        // Envelope: Decay, 0 to 1
gsus@global:k init 0.8        // Envelope: Sustain, 0 to 1
grel@global:k init 0.5        // Envelope: Release, 0 to 6
gatt1@global:k init 3.75      // Modulator: Modulation attack, 0.001 to 6
gdec1@global:k init 0.35      // Modulator: Modulation decay, 0 to 1
gsus1@global:k init 0.2       // Modulator: Modulation sustain, 0 to 1
grel1@global:k init 0.5       // Modulator: Modulation release, 0 to 6
glfotype@global:k init 0      // LFO: Shape, 0 to 5
gindex@global:k init 5        // Modulator: Modulation index, 0 to 50
gCarRatio@global:k init 1     // Carrier: Ratio master, 0 to 100
gModRatio@global:k init 1     // Modulator: Modulation ratio master, 0 to 100
gspread@global:k init 0.5     // Spread, 0 to 1
gdetune@global:k init 0       // Detune, -0.5 to 0.5
glfoamp@global:k init 0       // LFO: Amplitude, 0 to 50
glforate@global:k init 4.7    // LFO: Rate, 0 to 20
gkq@global:k init 0           // Resonance, 0 to 1
gcenttmp@global:k init 0      // Cents, -100 to 100
gsemi@global:k init 0         // Semitones, -12 to 12
gvoices@global:k init 4       // Number of voices, 1 to 5
gmoddens@global:k init 30     // Modulator: Modulation grain rate, 1 to 100
gmodampdev@global:k init 0.1  // Modulator: Modulation amplitude deviation, 0 to 1
gmodpitchdev@global:k init 0  // Modulator: Modulation pitch deviation, -10 to 10
gmodsize@global:k init 0.01   // Modulator: Modulation grain size, 0.001 to 0.01
gcardens@global:k init 100    // Carrier: Grain rate, 1 to 100
gcarampdev@global:k init 0.1  // Carrier: Amplitude deviation, 0 to 1
gcarpitchdev@global:k init 0  // Carrier: Pitch deviation, -10 to 10
gcarsize@global:k init 0.09   // Carrier: Grain size, 0.001 to 0.1
gdelfo@global:k init 0.5      // LFO: Onset delay, 0 to 30
gfco@global:k init 20000      // Filter: Cutoff frequency, 20 to 20000
gfiltatt@global:k init 1      // Filter: Attack, 0.001 to 6
gfiltdec@global:k init 1      // Filter: Decay, 0 to 1
gfiltsus@global:k init 1      // Filter: Sustain, 0 to 1
gfiltrel@global:k init 0.5    // Filter: Release, 0.001 to 6
gfqstart@global:k init 0      // Start frequency
gfiltadsrbypass@global:k init 0 // Filter: ADSR bypass, 0 to 1
seed 0

turnon 3

gWin1@global:i = ftgen(1, 0, 4096, 20, 1, 1) // Hamming
gWave1@global:i = ftgen(10, 0, 16384, 10, 1) // Sine
instr 1999                    // the end
  event_i "e", 0, 10
endin

instr 1
  gCarAmp@global:k = 0.5

endin

instr 2

  // ;Tuning Block:
  gbend@global:k init 0       // pitch bend
  midinn:i = p4
  kcent:k = gcenttmp * 0.01
  basefreq1:k = cpsmidinn(midinn + gsemi + kcent + gbend)
  basefreq2:k = cpsmidinn(midinn + gsemi + kcent + gdetune + gbend)
  lfoamp:k = tonek(glfoamp, 10)
  lforate:k = tonek(glforate, 10)
  delfo:k = madsr:k(i(gdelfo), 0.001, 1, 1) // lfo onset delay

  env:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  env1:k = madsr:k(i(gatt1), i(gdec1), i(gsus1), i(grel1)) // mod envg
  klfo:k = lfo:k(lfoamp * delfo, lforate, i(glfotype))

  moddens:k = tonek(gmoddens, 20)
  modampdev:k = tonek(gmodampdev, 20)
  modpitchdev:k = tonek(gmodpitchdev, 20)
  modsize:k = tonek(gmodsize, 20)
  cardens:k = tonek(gcardens, 20)
  carampdev:k = tonek(gcarampdev, 20)
  carpitchdev:k = tonek(gcarpitchdev, 20)
  carsize:k = tonek(gcarsize, 20)
  ModRatio:k = tonek(gModRatio, 20)
  CarRatio:k = tonek(gCarRatio, 20)
  CarAmp:k = tonek(gCarAmp, 20)

  peakdeviation:k = basefreq1 * gindex

  // ; Modulator Section:
  Modulator:a = grain(peakdeviation * env1, basefreq1 * ModRatio, moddens, modampdev, modpitchdev, modsize, 10, 1, 0.5, 1)

  // ; Carrier Section:
  out1:a = grain(CarAmp, ((basefreq1 * CarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 1, 0.5)
  out2:a = grain(CarAmp, ((basefreq2 * CarRatio) + Modulator) + klfo, cardens, carampdev, carpitchdev, carsize, 10, 1, 0.5)

  if gfiltadsrbypass == 0 then
  outA:a = moogladder(out1, gfco, gkq * 0.99)
  outB:a = moogladder(out2, gfco, gkq * 0.99)
  out1 = balance(outA, out1)
  out2 = balance(outB, out2)
  else
  filt:k = madsr:k(i(gfiltatt), i(gfiltdec), i(gfiltsus), i(gfiltrel))
  out1 = moogladder(out1, filt * gfco, gkq)
  out2 = moogladder(out2, filt * gfco, gkq)
  out1 = clip(out1, 0, 0.99)
  out2 = clip(out2, 0, 0.99)
  endif

  // ;Spread Section:
  outL:a = ((out1 * gspread) + (out2 * (1 - gspread))) * 0.5
  outR:a = ((out1 * (1 - gspread)) + (out2 * gspread)) * 0.5

  ampfix:i = 0.7

  outs outL * ampfix * env, outR * ampfix * env

endin

// ; Voice "Stealing" Instrument
instr 3
  kinstr:k init 2
  kactive:k = active:k(kinstr)
  if kactive > gvoices then
  turnoff2 kinstr, 1, 0
  endif
endin
</CsInstruments>
<CsScore>
i 1999 0 10  // stops after 10 seconds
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
