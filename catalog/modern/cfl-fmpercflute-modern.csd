<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-fmpercflute-modern.csd: FM Percussive Flute
// Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)
Tab3@global:i = ftgen(3, 0, 128, 10, 1)
Tab2@global:i = ftgen(2, 0, 256, 1, "fwavblnk.aiff", 0, 0, 0)

// ;  FM PercFlute
// ; by Colman O'Reilly
// ; www.csoundforlive.com
gcenttmp@global:k init 0   // Cents, -100 to 100
gsemi@global:k init -7     // Semitones, -19 to 5
gatt@global:k init 0.01    // Envelope: Attack, 0.001 to 6
gdec@global:k init 0.8     // Envelope: Decay, 0 to 1
gsus@global:k init 0.8     // Envelope: Sustain, 0 to 1
grel@global:k init 0.08    // Envelope: Release, 0.001 to 6
gkc1@global:k init 10      // Modulation index, 0.001 to 20
gvdepth@global:k init 0    // Vibrato: Depth
gvrate@global:k init 0     // Vibrato: Rate
gspread@global:k init 0.5  // Spread, 0 to 1
gdetune@global:k init 0    // Detune, -0.5 to 0.5
glfoamp@global:k init 0    // LFO: Amplitude, 0 to 50
glforate@global:k init 4.7 // LFO: Rate, 0 to 20
gkq@global:k init 0        // Resonance, 0 to 1
glfotype@global:k init 1   // LFO: Shape, 0 to 5
gvoices@global:k init 12   // Number of voices, 1 to 24
gdelfo@global:k init 0.5   // LFO: Onset delay, 0 to 30
gfco@global:k init 20000   // Filter: Cutoff frequency, 20 to 20000
gfiltatt@global:k init 1   // Filter: Attack, 0.01 to 5
gfiltdec@global:k init 1   // Filter: Decay, 0 to 1
gfiltsus@global:k init 1   // Filter: Sustain, 0 to 1
gfiltrel@global:k init 0.5 // Filter: Release, 0.001 to 6
gfqstart@global:k init 0   // Start frequency
gfiltadsrbypass@global:k init 0 // Filter: ADSR bypass, 0 to 1

turnon 2

// ; Voice "Stealing" Instrument
instr 1999                 // the end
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
  // Tuning Block:
  gbend@global:k init 0    // pitch bend
  midinn:i = p4
  kcent:k = gcenttmp * 0.01
  frq1:k = cpsmidinn(midinn + gsemi + kcent + gbend)
  frq2:k = cpsmidinn(midinn + gsemi + kcent + gdetune + gbend)
  amp:i = 0.5 * p5 / 127

  kc1:k = tonek(gkc1, 10)
  delfo:k = tonek(gdelfo, 10)
  lfoamp:k = tonek(glfoamp, 10)
  lforate:k = tonek(glforate, 10)

  igain:i = 1.2

  env:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  delfo = madsr:k(i(gdelfo), 0.001, 1, 1) // lfo onset delay
  klfo:k = lfo:k(lfoamp * delfo, lforate, i(glfotype))

  out1:a = fmpercfl(amp * env, frq1 + klfo, kc1, 1, 1, 1, 1, 1, 1, 1, 2)
  out2:a = fmpercfl(amp * env, frq2 + klfo, kc1, 1, 1, 1, 1, 1, 1, 1, 2)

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
  outs (outL * igain) * 2.6, (outR * igain) * 2.6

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
