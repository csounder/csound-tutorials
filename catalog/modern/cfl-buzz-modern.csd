<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-buzz-modern.csd: Buzz
// Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// ; Buzz
// ; by Colman O'Reilly
// ; www.csoundforlive.com
gatt@global:k init 0.07     // Envelope: Attack, 0.001 to 6
gdec@global:k init 1        // Envelope: Decay, 0 to 1
gsus@global:k init 1        // Envelope: Sustain, 0 to 1
grel@global:k init 0.61     // Envelope: Release, 0 to 6
gatt1@global:k init 0       // Envelope: Attack 2
gdec1@global:k init 0       // Envelope: Decay 2
gsus1@global:k init 0       // Envelope: Sustain 2
grel1@global:k init 0       // Envelope: Release 2
gfqstart@global:k init 0    // Start frequency
gfqtime@global:k init 0     // Frequency time
gfqend@global:k init 0      // End frequency
glfotype@global:k init 1    // LFO: Shape, 0 to 5
gstart@global:k init 1      // Harm Start, 1 to 50
gend@global:k init 32       // Harmonic end, 1 to 50
gtime@global:k init 0.25    // Duration, 0.0001 to 3600
gspread@global:k init 0.5   // Spread, 0 to 1
gdetune@global:k init 0     // Detune, -0.5 to 0.5
glfoamp@global:k init 0     // LFO: Amplitude, 0 to 50
glforate@global:k init 4.7  // LFO: Rate, 0 to 20
gcenttmp@global:k init 0    // Cents, -100 to 100
gsemi@global:k init 0       // Semitones, -12 to 12
gkq@global:k init 0         // Resonance, 0 to 1
gvoices@global:k init 12    // Number of voices, 1 to 24
gdelfo@global:k init 0.5    // LFO: Onset delay, 0 to 30
gfco@global:k init 20000    // Filter: Cutoff frequency, 20 to 20000
gfiltatt@global:k init 1    // Filter: Attack, 0.001 to 6
gfiltdec@global:k init 1    // Filter: Decay, 0 to 1
gfiltsus@global:k init 1    // Filter: Sustain, 0 to 1
gfiltrel@global:k init 0.5  // Filter: Release, 0 to 1
gfiltadsrbypass@global:k init 1 // Filter: End, 0 to 1

seed 0

turnon 22
instr 1999                  // the end
  event_i "e", 0, 9
endin

instr 2
  amp:i = 1 * p5 / 127
  lfoamp:k = tonek(glfoamp, 10)
  lforate:k = tonek(glforate, 10)
  delfo:k = madsr:k(i(gdelfo), 0.001, 1, 1) // lfo onset delay

  // Tuning Block:
  gbend@global:k init 0     // pitch bend
  midinn:i = p4
  kcent:k = gcenttmp * 0.01
  frq1:k = cpsmidinn(midinn + gsemi + kcent)
  frq2:k = cpsmidinn(midinn + gsemi + kcent + gdetune + gbend)
  amp = 1 * p5 / 127

  env:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  klfo:k = lfo:k(lfoamp * delfo, lforate, i(glfotype))

  harm:k = linseg:k(i(gstart), i(gtime), i(gend), 6000, i(gend))

  harm = tonek(harm, 20)

  out1:a = buzz(env * amp, frq1 + klfo, harm, 1)
  out2:a = buzz(env * amp, frq2 + klfo, harm, 1)

  out1 = out1 * (harm / 75 + 1) // RMS adjust
  out2 = out2 * (harm / 75 + 1) // RMS adjust

  if gfiltadsrbypass == 0 then
  outA:a = moogladder(out1, gfco, gkq * 0.99)
  outB:a = moogladder(out2, gfco, gkq * 0.99)
  out1 = balance(outA, out1)
  out2 = balance(outB, out2)
  else
  filt:k = madsr:k(i(gfiltatt), i(gfiltdec), i(gfiltsus), i(gfiltrel))
  out1 = moogladder(out1, filt * gfco, gkq * 0.99)
  out2 = moogladder(out2, filt * gfco, gkq * 0.99)
  out1 = clip(out1, 0, 0.99)
  out2 = clip(out2, 0, 0.99)
  endif

  // ;Spread Section:
  outL:a = ((out1 * gspread) + (out2 * (1 - gspread))) * 0.5
  outR:a = ((out1 * (1 - gspread)) + (out2 * gspread)) * 0.5

  igain:i = 1.3
  outs outL * igain, outR * igain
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
