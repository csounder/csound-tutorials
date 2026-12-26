<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-classicfm-modern.csd: Classic FM
// Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// ;  CsoundForLive FM Synthesizer
// ; by Colman O'Reilly
// ; www.csoundforlive.com
// ; Inspired by the work of John Chowning
gatt@global:k init 0.005    // Envelope: Attack, 0.005 to 6
gdec@global:k init 0.8      // Envelope: Decay, 0 to 1
gsus@global:k init 0.8      // Envelope: Sustain, 0 to 1
grel@global:k init 0.5      // Envelope: Release, 0 to 6
gatt1@global:k init 0.001   // Modulation: Attack, 0.001 to 6
gdec1@global:k init 0.8     // Modulation: Decay, 0 to 1
gsus1@global:k init 0.8     // Modulation: Sustain, 0 to 1
grel1@global:k init 0.5     // Modulation: Release, 0 to 6
glfotype@global:k init 1    // LFO: Shape, 0 to 5
gindex@global:k init 11     // Modulation: Index, 0 to 40
gCarRatio@global:k init 1   // Carrier ratio master, 0 to 100
gModRatio@global:k init 1   // Modulation: Ratio master, 0 to 100
gspread@global:k init 0.5   // Spread, 0 to 1
gdetune@global:k init 0     // Detune, -0.5 to 0.5
glfoamp@global:k init 0     // LFO: Amplitude, 0 to 50
glforate@global:k init 4.7  // LFO: Rate, 0 to 20
gkq@global:k init 0         // Resonance, 0 to 1
gcenttmp@global:k init 0    // Cents, -100 to 100
gsemi@global:k init 0       // Semitones, -12 to 12
gvoices@global:k init 12    // Number of voices, 1 to 24
gdelfo@global:k init 0.5    // LFO: Onset delay, 0 to 30
gfco@global:k init 20000    // Filter: Cutoff frequency, 20 to 20000
gfiltatt@global:k init 1    // Filter: Attack, 0.001 to 6
gfiltdec@global:k init 1    // Filter: Decay, 0 to 1
gfiltsus@global:k init 1    // Filter: Sustain, 0 to 1
gfiltrel@global:k init 0.5  // Filter: Release, 0.001 to 6
gfqstart@global:k init 0    // Start frequency
gfiltadsrbypass@global:k init 0 // Filter: ADSR bypass, 0 to 1

turnon 3
instr 1999                  // the end
  event_i "e", 0, 9
endin

instr 2
  ampfix:i = 0.5
  // ;Tuning Block:
  gbend@global:k init 0     // pitch bend
  midinn:i = p4
  kcent:k = gcenttmp * 0.01
  basefreq1:k = cpsmidinn(midinn + gsemi + kcent + gbend)
  basefreq2:k = cpsmidinn(midinn + gsemi + kcent + gdetune + gbend)
  amp:i = 1 * p5 / 127

  // ; Control Smoothing
  lfoamp:k = tonek(glfoamp, 10)
  lforate:k = tonek(glforate, 10)
  spread:k = tonek(gspread, 10)
  kq:k = tonek(gkq, 10)

  env:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  env1:k = madsr:k(i(gatt1), i(gdec1), i(gsus1), i(grel1)) // mod envg
  delfo:k = madsr:k(i(gdelfo), 0.001, 1, 1) // lfo onset delay
  klfo:k = lfo:k(lfoamp * delfo, lforate, i(glfotype))

  index:k = tonek(gindex, 10)
  peakdeviation:k = basefreq1 * index
  Modulator:a = poscil:a(peakdeviation * env1, basefreq1 * gModRatio, 1)

  out1:a = poscil:a(env, ((basefreq1 * gCarRatio) + Modulator) + klfo, 1)
  out2:a = poscil:a(env, ((basefreq2 * gCarRatio) + Modulator) + klfo, 1)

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
  outL:a = ((out1 * spread) + (out2 * (1 - spread))) * 0.5
  outR:a = ((out1 * (1 - spread)) + (out2 * spread)) * 0.5
  outs outL * ampfix, outR * ampfix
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
