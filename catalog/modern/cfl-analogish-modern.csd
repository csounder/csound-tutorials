<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-analogish-modern.csd: Analogish
// Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// ; Analogish
// ; by Colman O'Reilly
// ; www.csoundforlive.com
gatt@global:k init 0.03    // Envelope: Attack, 0.001 to 6
gdec@global:k init 1       // Envelope: Decay, 0 to 1
gsus@global:k init 1       // Envelope: Sustain, 0 to 1
grel@global:k init 0.5     // Envelope: Release, 0.001 to 6
gfqtime@global:k init 0    // Frequency time
gfqend@global:k init 0     // End frequency
glfotype@global:k init 1   // LFO: Shape, 0 to 5
gleak@global:k init 0.881  // Leak, 0.001 to 1.001
gnyx@global:k init 0.5     // Saturation, 0 to 1
gwave@global:k init 1      // Recall wave shape, 1 to 3
gkpw@global:k init 0.5     // Pulse width, 0.01 to 0.99
gspread@global:k init 0.5  // Spread, 0 to 1
gdetune@global:k init 0    // Detune, -0.5 to 0.5
glfoamp@global:k init 0    // LFO: Amplitude, 0 to 50
glforate@global:k init 4.7 // LFO: Rate, 0 to 20
gkq@global:k init 0        // Resonance, 0 to 1
gcenttmp@global:k init 0   // Cents, -100 to 100
gsemi@global:k init 0      // Semitones, -12 to 12
gvoices@global:k init 12   // Number of voices, 1 to 24
gdelfo@global:k init 0.5   // LFO: Onset delay, 0 to 30
gfco@global:k init 20000   // Filter: Cutoff frequency, 20 to 20000
gfiltatt@global:k init 1   // Filter: Attack, 0.001 to 6
gfiltdec@global:k init 1   // Filter: Decay, 0 to 1
gfiltsus@global:k init 1   // Filter: Sustain, 0 to 1
gfiltrel@global:k init 0.5 // Filter: Release, 0.001 to 6
gfqstart@global:k init 0   // Start frequency
gfiltadsrbypass@global:k init 0 // Filter: ADSR bypass, 0 to 1

// Original effective GUI defaults in native channel units.

seed 0

turnon 22
instr 1999                 // the end
  event_i "e", 0, 9
endin

instr 1
  lfoamp:k = tonek(glfoamp, 10)
  lforate:k = tonek(glforate, 10)
  delfo:k = madsr:k(i(gdelfo), 0.001, 1, 1) // lfo onset delay
  // ;Tuning Block:
  gbend@global:k init 0    // pitch bend
  midinn:i = p4
  kcent:k = gcenttmp * 0.01
  frq1:k = cpsmidinn(midinn + gsemi + kcent + gbend)
  frq2:k = cpsmidinn(midinn + gsemi + kcent + gdetune + gbend)
  amp:i = 1 * p5 / 127

  env:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  klfo:k = lfo:k(lfoamp * delfo, lforate, i(glfotype))

  kSwitch:k = changed(gwave)
  if kSwitch=1 then
  reinit START
  endif

START:
  SafeLeak:i = limit:i(i(gleak), 0.001, 0.999999)
  out1:a = vco(amp * env, frq1 + klfo, i(gwave), gkpw, 1, 1, SafeLeak, i(gnyx))
  out2:a = vco(amp * env, frq2 + klfo, i(gwave), gkpw, 1, 1, SafeLeak, i(gnyx))
  rireturn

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

  outL = clip(outL, 1, 0.99)
  outR = clip(outR, 1, 0.99)
  outs outL * 0.76, outR * 0.76

endin

// ; Voice "Stealing" Instrument

instr 22
  kinstr:k init 1
  kactive:k = active:k(kinstr)
  if kactive > gvoices then
  turnoff2 kinstr, 1, 0
  endif
endin
</CsInstruments>
<CsScore>
i 1999 0 9  // stops after 9 seconds

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
