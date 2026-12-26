<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-pluckedstringlead-modern.csd: Plucked String Lead
// Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ; Pluck Lead
// ; by Colman O'Reilly
// ; www.csoundforlive.com
gatt@global:k init 0.001    // Envelope: Attack, 0.001 to 6
gdec@global:k init 1        // Envelope: Decay, 0 to 1
gsus@global:k init 1        // Envelope: Sustain, 0 to 1
grel@global:k init 0        // Envelope: Release, 0 to 6
gatt1@global:k init 0       // Envelope: Attack 2
gdec1@global:k init 0       // Envelope: Decay 2
gsus1@global:k init 0       // Envelope: Sustain 2
grel1@global:k init 0       // Envelope: Release 2
gfqstart@global:k init 20000 // Filter: Start, 20 to 20000
gfqtime@global:k init 0.25  // Duration, 0.0001 to 3600
gfqend@global:k init 20000  // Filter: End, 20 to 20000
glfotype@global:k init 1    // LFO: Shape, 0 to 5
gmeth1@global:k init 1      // Method, 0 to 6
gkfn@global:k init 0        // Table number, 0 to 10
gspread@global:k init 0.5   // Spread, 0 to 1
gdetune@global:k init 0     // Detune, -0.5 to 0.5
glfoamp@global:k init 0     // LFO: Amplitude, 0 to 50
glforate@global:k init 4.7  // LFO: Rate, 0 to 20
gkq@global:k init 0.05      // Q, 0 to 0.99
gcenttmp@global:k init 0    // Cents, -100 to 100
gsemi@global:k init 0       // Semitones, -12 to 12
gvoices@global:k init 0     // Voices
gporttime@global:k init 0   // Glide, 0 to 0.5

gWin1@global:i = ftgen(1, 0, 16384, 10, 1)
gWin2@global:i = ftgen(2, 0, 16384, 20, 6, 1)
gWin3@global:i = ftgen(3, 0, 16384, 20, 3, 1)
gWin4@global:i = ftgen(4, 0, 16384, 11, 50, 1, 1)
gWin5@global:i = ftgen(5, 0, 16384, 9, 1, 3, 0, 3, 1, 0, 9, 0.3333, 180)

maxalloc 3, 1

gmeth@global:k init 1

instr 1

  trig:k = metro(100)
  if (trig == 1) then

  // ;conversions to make up for method 4 not working in this configuration
  if (gmeth1 == 1) then
  gmeth = 1
  elseif (gmeth1 == 2) then
  gmeth = 2
  elseif (gmeth1 == 3) then
  gmeth = 3
  elseif (gmeth1 == 4) then
  gmeth = 5
  elseif (gmeth1 == 5) then
  gmeth = 6
  endif

  endif

endin

instr 2
  // ;Tuning Block:

  gbend@global:k init 0     // pitch bend
  midinn:i = p4
  kcent:k = gcenttmp * 0.01
  gfrq1@global:k = cpsmidinn(midinn + gsemi + kcent + gbend)
  gfrq2@global:k = cpsmidinn(midinn + gsemi + kcent + gdetune + gbend)
  gPluckBase@global:i = cpsmidinn(midinn + i(gsemi) + 0.01 * i(gcenttmp))
  gamp@global:i = 1 * p5 / 127 // velocity

  genv@global:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  schedkwhen 1, 0, 1, 3, 0, 3600
endin

instr 3
  gainfix:i = 2

  porttime:k = linseg:k(0, (0.01), 1, (1), 1)
  porttime = porttime * gporttime
  frq1:k = portk(gfrq1, porttime)
  frq2:k = portk(gfrq2, porttime)

  // ;Monophonic Part:
  reltrig:k = release()
  ginstrcount@global:k = active:k(2)
  if ginstrcount != 0 || reltrig == 1 kgoto GO
  turnoff
GO:
  klfo:k = lfo:k(glfoamp, glforate, i(glfotype))
  filt:k = expseg:k(i(gfqstart), i(gfqtime), i(gfqend), 6000, i(gfqend))
  out1:a = pluck(genv * gamp, frq1 + klfo, max:i(gPluckBase, 1), i(gkfn), i(gmeth), 1, 0)
  out2:a = pluck(genv * gamp, frq2 + klfo, max:i(gPluckBase * powoftwo(i(gdetune) / 12), 1), i(gkfn), i(gmeth), 1, 0)

  outA:a = moogladder(out1, filt, gkq)
  outB:a = moogladder(out2, filt, gkq)

  out1 = balance(outA, out1)
  out2 = balance(outB, out2)

  // ;Spread Section:
  outL:a = ((out1 * gspread) + (out2 * (1 - gspread))) * 0.75
  outR:a = ((out1 * (1 - gspread)) + (out2 * gspread)) * 0.75

  outL = dcblock2(outL)
  outR = dcblock2(outR)
  outs (outL * gainfix) * 0.62, (outR * gainfix) * 0.62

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
