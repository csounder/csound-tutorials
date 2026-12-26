<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-fmlead-modern.csd: FM Lead
// Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

// ;  CsoundForLive FM Synthesizer
// ; by Colman O'Reilly
// ; www.csoundforlive.com
// ; Inspired by the work of John Chowning
gatt@global:k init 0.001001  // Envelope: Attack, 1e-06 to 6
gdec@global:k init 0.8       // Envelope: Decay, 0 to 1
gsus@global:k init 0.8       // Envelope: Sustain, 0 to 1
grel@global:k init 0         // Envelope: Release, 0 to 6
gatt1@global:k init 0.001001 // Modulation: Attack, 1e-06 to 6
gdec1@global:k init 0.8      // Modulation: Decay, 0 to 1
gsus1@global:k init 0.8      // Modulation: Sustain, 0 to 1
grel1@global:k init 0        // Modulation: Release, 0 to 6
gfqstart@global:k init 20000 // Filter: Start, 20 to 20000
gfqtime@global:k init 1      // Filter: Duration, 0.01 to 5
gfqend@global:k init 20000   // Filter: End, 20 to 20000
glfotype@global:k init 1     // LFO: Shape, 0 to 5
gindex@global:k init 13      // Modulation: Index, 0 to 40
gCarRatio@global:k init 1    // Carrier: Ratio master, 0 to 100
gModRatio@global:k init 1    // Modulation: Ratio master, 0 to 100
gCarAmp@global:k init 0.5    // Carrier: Volume number of box, 0 to 1
gspread@global:k init 0.5    // Spread, 0 to 1
gdetune@global:k init 0      // Detune, -0.5 to 0.5
glfoamp@global:k init 0      // LFO: Amplitude, 0 to 50
glforate@global:k init 4.7   // LFO: Rate, 0 to 50
gkq@global:k init 0.05       // Q, 0 to 0.99
gcenttmp@global:k init 0     // Cents, -100 to 100
gsemi@global:k init 0        // Semitones, -12 to 12
gporttime@global:k init 0    // Glide time, 0 to 0.5

maxalloc 3, 1
instr 1999                   // the end
  event_i "e", 0, 8
endin

instr 2
  // ;Tuning Block:

  gbend@global:k init 0      // pitch bend
  midinn:i = p4
  kcent:k = gcenttmp * 0.01
  gfrq1@global:k = cpsmidinn(midinn + gsemi + kcent + gbend)
  gfrq2@global:k = cpsmidinn(midinn + gsemi + kcent + gdetune + gbend)
  gamp@global:i = 1 * p5 / 127 // velocity

  genv@global:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  schedkwhen 1, 0, 1, 3, 0, 3600
endin

instr 3
  gainfix:i = 1              // original 5 clipped the default carrier

  // ;Monophonic Part:
  porttime:k = linseg:k(0, (0.01), 1, (1), 1)
  porttime = porttime * gporttime
  frq1:k = portk(gfrq1, porttime)
  frq2:k = portk(gfrq2, porttime)

  reltrig:k = release()
  ginstrcount@global:k = active:k(2)
  if ginstrcount != 0 || reltrig == 1 kgoto GO
  turnoff
GO:

  amp:i = gamp
  env1:k = adsr:k(i(gatt1), i(gdec1), i(gsus1), i(grel1)) // mod envg
  klfo:k = lfo:k(glfoamp, glforate, i(glfotype))
  filt:k = expseg:k(i(gfqstart), i(gfqtime), i(gfqend), 6000, i(gfqend))

  peakdeviation:k = frq1 * gindex
  Modulator:a = oscili:a(peakdeviation * env1, frq1 * gModRatio, 1)

  Carrier1:a = oscili:a(gCarAmp * genv, ((frq1 * gCarRatio) + Modulator) + klfo, 1)
  Carrier2:a = oscili:a(gCarAmp * genv, ((frq2 * gCarRatio) + Modulator) + klfo, 1)
  // rireturn

  outA:a = moogladder(Carrier1, filt, gkq)
  outB:a = moogladder(Carrier2, filt, gkq)

  out1:a = balance(outA, Carrier1)
  out2:a = balance(outB, Carrier2)

  // ;Spread Section:
  outL:a = ((out1 * gspread) + (out2 * (1 - gspread))) * 0.5
  outR:a = ((out1 * (1 - gspread)) + (out2 * gspread)) * 0.5
  outs (outL * gainfix) * 3.3, (outR * gainfix) * 3.3
endin
</CsInstruments>
<CsScore>
i 1999 0 8  // stops after 8 seconds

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
