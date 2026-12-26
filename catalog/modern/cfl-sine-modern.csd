<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-sine-modern.csd: Sine
// Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// ; Sine
// ; by Colman O'Reilly
// ; www.csoundforlive.com

gcenttmp@global:k init 0   // Cents, -100 to 100
gsemi@global:k init 0      // Semitones, -12 to 12
gspread@global:k init 0.5  // Spread, 0 to 1
gdetune@global:k init 0    // Detune, -0.5 to 0.5
glfoamp@global:k init 0    // LFO: Amplitude, 0 to 20
glforate@global:k init 4.7 // LFO: Rate, 0 to 20
gdelfo@global:k init 0.5   // LFO: Onset delay, 0 to 30
glfotype@global:k init 1   // LFO: Shape, 0 to 5
gatt@global:k init 0.02    // Envelope: Attack, 0.001 to 6
gdec@global:k init 0       // Envelope: Decay, 0 to 1
gsus@global:k init 1       // Envelope: Sustain, 0 to 1
grel@global:k init 1       // Envelope: Release, 0.001 to 6
gvoices@global:k init 12   // Number of voices, 1 to 24
seed 0

turnon 22
instr 1999                 // the end
  event_i "e", 0, 9
endin

instr 2
  detune:k = tonek(gdetune, 10)
  // Tuning Block:
  gbend@global:k init 0    // pitch bend
  midinn:i = p4
  kcent:k = gcenttmp * 0.01
  frq1:k = cpsmidinn(midinn + gsemi + kcent + gbend)
  frq2:k = cpsmidinn(midinn + gsemi + kcent + detune + gbend)
  amp:i = 1 * p5 / 127

  spread:k = tonek(gspread, 10)
  lfoamp:k = tonek(glfoamp, 10)
  lforate:k = tonek(glforate, 10)
  delfo:k = madsr:k(i(gdelfo), 0.001, 1, 1) // lfo onset delay

  env:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  klfo:k = lfo:k(lfoamp * delfo, lforate, i(glfotype))

  out1:a = poscil:a(env * amp, (frq1 + klfo), 1)
  out2:a = poscil:a(env * amp, (frq2 + klfo), 1)

  // ;Spread Section:
  outL:a = ((out1 * gspread) + (out2 * (1 - gspread))) * 0.5
  outR:a = ((out1 * (1 - gspread)) + (out2 * gspread)) * 0.5

  outs outL, outR

endin

// ; Voice "Stealing" Instrument

instr 22
  kinstr:k init 2
  kactive:k = active:k(kinstr)
  if kactive > gvoices then
  turnoff2 kinstr, 1, 0
  endif
endin
</CsInstruments>
<CsScore>
i 1999 0 9  // stops after 9 seconds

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
