<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-waveclar-modern.csd: Wave Clarinet
// Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// ; Wave Clarinet
// ; by Colman O'Reilly
// ; www.csoundforlive.com
gatt@global:k init 0.001    // Envelope: Attack, 0.001 to 6
gdec@global:k init 1        // Envelope: Decay, 0 to 1
gsus@global:k init 1        // Envelope: Sustain, 0 to 1
grel@global:k init 1        // Envelope: Release, 0.001 to 6
glfotype@global:k init 1    // LFO: Shape, 0 to 5
gspread@global:k init 0.5   // Spread, 0 to 1
gdetune@global:k init 0     // Detune, -0.05 to 0.05
glfoamp@global:k init 0     // LFO: Amplitude, 0 to 2
glforate@global:k init 4.7  // LFO: Rate, 0 to 20
gkq@global:k init 0         // Resonance, 0 to 1
gcenttmp@global:k init 0    // Cents
gsemi@global:k init 0       // Semitones
gvoices@global:k init 12    // Number of voices, 1 to 24
gvibamp@global:k init 0.06  // Vibrato: Amount, 0 to 0.5
gtime@global:k init 0       // Time
gvibf@global:k init 0       // Vibrato: Rate, 0 to 10
gnoise@global:k init 0.3    // Breath, 0 to 1.5
gdet@global:k init 0        // Detune 2
gdelfo@global:k init 0.5    // LFO: Onset delay, 0 to 30
gfco@global:k init 20000    // Filter: Cutoff frequency, 20 to 20000
gfiltatt@global:k init 1    // Filter: Attack, 0.001 to 6
gfiltdec@global:k init 1    // Filter: Decay, 0 to 1
gfiltsus@global:k init 1    // Filter: Sustain, 0 to 1
gfiltrel@global:k init 0.5  // Filter: Release, 0.001 to 6
gfiltadsrbypass@global:k init 0 // Filter: ADSR bypass, 0 to 1

turnon 2

// ; Voice "Stealing" Instrument
instr 1999                  // the end
  event_i "e", 0, 9
endin

instr 2
  kinstr:k init 3
  kactive:k = active:k(kinstr)
  if kactive > gvoices then
  turnoff2 kinstr, 1, 0
  endif
endin

instr 3
  lfoamp:k = tonek(glfoamp, 10)
  lforate:k = tonek(glforate, 10)
  delfo:k = madsr:k(i(gdelfo), 0.001, 1, 1) // lfo onset delay

  ampfix:i = 2.5
  amp:i = 1 * p5 / 127
  env:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  klfo:k = lfo:k(lfoamp * delfo, lforate, i(glfotype))

  // ; Thanks to Iain McCurdy for creating this pitch section I adapted for this instrument.

  oct:i = octmidinn(p4)
  SemitoneBendRange:i = 2
  imin:i = 0
  imax:i = SemitoneBendRange * 0.0833333
  bend:k init 0
  frq1:k = cpsoct(oct + bend + (klfo / 12))
  frq2:k = cpsoct(oct + bend + gdetune + (klfo / 12))

  out1:a = wgclar(amp, frq1, -0.33, i(gatt), 0.05, gnoise, gvibf, gvibamp, 1)
  out2:a = wgclar(amp, frq2, -0.33, i(gatt), 0.05, gnoise, gvibf, gvibamp, 1)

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

  outL = dcblock2(outL)
  outR = dcblock2(outR)
  outs (outL * ampfix * env) * 0.82, (outR * ampfix * env) * 0.82
endin
</CsInstruments>
<CsScore>
i 1999 0 9  // stops after 9 seconds

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 0   0.57 48 100
i 3 0.6 0.57 55 80
i 3 1.2 0.57 60 90
i 3 1.8 0.57 63 85
i 3 2.4 0.57 67 95
i 3 3   0.57 72 110
i 3 3.6 0.57 70 90
i 3 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
