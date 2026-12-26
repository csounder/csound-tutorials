<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-waveterrain-modern.csd: Wave Terrain
// Iain McCurdy, Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ;  WaveTerrain
// ; by Iain McCurdy
// ; Expanded for CsoundForLive by Colman O'Reilly
// ; www.csoundforlive.com
gkcx@global:k init 0.2    // X: Center, 0 to 1
gkcy@global:k init 0.7    // Y: Center, 0 to 1
gkrx@global:k init 2.3    // X: Radius, 0 to 5
gkry@global:k init 0.3    // Y: Radius, 0 to 5
gAtt@global:k init 1.3    // Envelope: Attack, 0.001 to 6
gRel@global:k init 2      // Envelope: Release, 0.001 to 6
gsus@global:k init 1      // Envelope: Sustain, 0 to 1
gdec@global:k init 1      // Envelope: Decay, 0 to 1
gRvbSnd@global:k init 0   // Reverb
gJitX@global:k init 0.1   // X: Jitter, 0 to 5
gJitY@global:k init 0.1   // Y: Jitter, 0 to 5
g1_1@global:k init 1      // X partials: Partial, 0 to 1
g1_2@global:k init 0      // X partials: Partial 2, 0 to 1
g1_3@global:k init 0.33   // X partials: Partial 3, 0 to 1
g1_4@global:k init 0      // X partials: Partial 4, 0 to 1
g1_5@global:k init 0.2    // X partials: Partial 5, 0 to 1
g1_6@global:k init 0      // X partials: Partial 6, 0 to 1
g1_7@global:k init 0.14   // X partials: Partial 7, 0 to 1
g1_8@global:k init 0      // X partials: Partial 8, 0 to 1
g1_9@global:k init 0.11   // X partials: Partial 9, 0 to 1
g1_10@global:k init 0     // X partials: Partial 10, 0 to 1
g1_11@global:k init 0     // X partials: Partial 11, 0 to 1
g1_12@global:k init 0     // X partials: Partial 12, 0 to 1
g2_1@global:k init 1      // Y partials: Partial, 0 to 1
g2_2@global:k init 0      // Y partials: Partial 2, 0 to 1
g2_3@global:k init 0      // Y partials: Partial 3, 0 to 1
g2_4@global:k init 0      // Y partials: Partial 4, 0 to 1
g2_5@global:k init 0      // Y partials: Partial 5, 0 to 1
g2_6@global:k init 0      // Y partials: Partial 6, 0 to 1
g2_7@global:k init 0      // Y partials: Partial 7, 0 to 1
g2_8@global:k init 0      // Y partials: Partial 8, 0 to 1
g2_9@global:k init 0      // Y partials: Partial 9, 0 to 1
g2_10@global:k init 0     // Y partials: Partial 10, 0 to 1
g2_11@global:k init 0     // Y partials: Partial 11, 0 to 1
g2_12@global:k init 0     // Y partials: Partial 12, 0 to 1
glfotype@global:k init 1  // LFO: Shape, 0 to 5
gcenttmp@global:k init 0  // Cents, -100 to 100
gsemi@global:k init 0     // Semitones, -12 to 12
gdetune@global:k init 0   // Detune, -0.5 to 0.5
gspread@global:k init 0.5 // Spread, 0 to 1
glfoamp@global:k init 0   // LFO: Amplitude, 0 to 50
glforate@global:k init 4.7 // LFO: Rate, 0 to 20
gkq@global:k init 0       // Resonance, 0 to 1
gvoices@global:k init 10  // Number of voices, 1 to 12
gdelfo@global:k init 0.5  // LFO: Onset delay, 0 to 30
gfco@global:k init 20000  // Filter: Cutoff frequency, 20 to 20000
gfiltatt@global:k init 1  // Filter: Attack, 0.001 to 6
gfiltdec@global:k init 1  // Filter: Decay, 0 to 1
gfiltsus@global:k init 1  // Filter: Sustain, 0 to 1
gfiltrel@global:k init 0.5 // Filter: Release, 0.001 to 6
gfqstart@global:k init 0  // Start frequency
gfiltadsrbypass@global:k init 0 // Filter: ADSR bypass, 0 to 1

turnon 22

gKybdScaling@global:i = ftgen(0, 0, 128, 5, 1, 32, 1, 96, 0.4)
gExp1@global:i = ftgen(0, 0, 129, -25, 0, 1.0, 128, 8000.0)

gwave1@global:i = ftgen(1, 0, 8192, 10, i(g1_1), i(g1_2), i(g1_3), i(g1_4), i(g1_5), i(g1_6), i(g1_7), i(g1_8), i(g1_9), i(g1_10), i(g1_11), i(g1_12))
gwave2@global:i = ftgen(2, 0, 8192, 10, i(g2_1), i(g2_2), i(g2_3), i(g2_4), i(g2_5), i(g2_6), i(g2_7), i(g2_8), i(g2_9), i(g2_10), i(g2_11), i(g2_12))
instr 1999                // the end
  event_i "e", 0, 10
endin

instr 10

  trig:k = metro(10)
  if (trig == 1) then

  gamp@global:k = 2
  // X Wave
  // Y Wave

  endif
endin

instr 2
  trig:k = changed(g1_1, g1_2, g1_3, g1_4, g1_5, g1_6, g1_7, g1_8, g1_9, g1_10, g1_11, g1_12, g2_1, g2_2, g2_3, g2_4, g2_5, g2_6, g2_7, g2_8, g2_9, g2_10, g2_11, g2_12)
  if trig=1 then
  reinit UPDATE
  endif
UPDATE:

  gwave1 = ftgen(1, 0, 8192, 10, i(g1_1), i(g1_2), i(g1_3), i(g1_4), i(g1_5), i(g1_6), i(g1_7), i(g1_8), i(g1_9), i(g1_10), i(g1_11), i(g1_12))
  gwave2 = ftgen(2, 0, 8192, 10, i(g2_1), i(g2_2), i(g2_3), i(g2_4), i(g2_5), i(g2_6), i(g2_7), i(g2_8), i(g2_9), i(g2_10), i(g2_11), i(g2_12))
  rireturn                // return from reinitialization pass
endin

instr 1
  lfoamp:k = tonek(glfoamp, 10)
  lforate:k = tonek(glforate, 10)
  delfo:k = madsr:k(i(gdelfo), 0.001, 1, 1) // lfo onset delay

  outfix:i = 0.15
  iporttime:i = 0.05
  kporttime:k = linseg:k(0, 0.01, iporttime)
  MIDIActiveValue:i = 1
  MIDIflag:i = 0

  // ;Tuning Block:
  gbend@global:k init 0   // pitch bend
  midinn:i = p4
  kcent:k = gcenttmp * 0.01
  frq1:k = cpsmidinn(midinn + gsemi + kcent + gbend)
  frq2:k = cpsmidinn(midinn + gsemi + kcent + gdetune + gbend)
  amp:i = 1 * p5 / 127

  RadEnv:k = madsr:k(i(gAtt), i(gdec), i(gsus), i(gRel))

  klfo:k = lfo:k(lfoamp * delfo, lforate, i(glfotype))

  kcx:k = portk(gkcx, kporttime)
  kcy:k = portk(gkcy, kporttime)
  krx:k = portk(gkrx, kporttime)
  kry:k = portk(gkry, kporttime)

  rxJit:k = jspline:k(gJitX, 1, 10)
  ryJit:k = jspline:k(gJitY, 1, 10)

  sigL:a = wterrain(gamp, frq1 + klfo, kcx, kcy, krx * RadEnv * (1 + rxJit), kry * RadEnv * (1 + ryJit), gwave1, gwave2)
  sigR:a = wterrain(gamp, frq2 + klfo, kcx, kcy, krx * RadEnv * (1 + rxJit), kry * RadEnv * (1 + ryJit), gwave1, gwave2)
  sigL = dcblock(sigL)
  sigR = dcblock(sigR)

  env:a = expseg:a(0.001, 0.01, 1, 1, 1)
  out1:a = sigL * env
  out2:a = sigR * env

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
  outs outL * outfix, outR * outfix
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
i 1999 0   10  // stops after 10 seconds
i 10   0   7.5
i 2    .01 7.49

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
