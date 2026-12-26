<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-analogishlead-modern.csd: Analogish Lead
// Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// ; AnalogishLead
// ; by Colman O'Reilly
// ; www.csoundforlive.com
gatt@global:k init 0.001    // Envelope: Attack, 0.001 to 6
gdec@global:k init 1        // Envelope: Decay, 0 to 1
gsus@global:k init 1        // Envelope: Sustain, 0 to 1
grel@global:k init 0.001    // Envelope: Release, 0.001 to 6
gatt1@global:k init 0       // Envelope: Attack 2
gdec1@global:k init 0       // Envelope: Decay 2
gsus1@global:k init 0       // Envelope: Sustain 2
grel1@global:k init 0       // Envelope: Release 2
gfqstart@global:k init 100  // Filter: Start, 20 to 20000
gfqtime@global:k init 0.015625 // Duration, 0.0001 to 3600
gfqend@global:k init 20000  // Filter: End, 20 to 20000
glfotype@global:k init 1    // LFO: Shape, 0 to 5
gleak@global:k init 1.001   // Leak, 0.001 to 1.001
gnyx@global:k init 0.5      // Saturation, 0 to 1
gwave@global:k init 1       // Recall wave shape, 1 to 3
gkpw@global:k init 0.5      // Pulse width, 0.01 to 0.99
gspread@global:k init 0.5   // Spread, 0 to 1
gdetune@global:k init 0     // Detune, -0.5 to 0.5
glfoamp@global:k init 0     // LFO: Amplitude, 0 to 50
glforate@global:k init 4.7  // LFO: Rate, 0 to 20
gkq@global:k init 0.05      // Q, 0 to 0.99
gcenttmp@global:k init 0    // Cents, -100 to 100
gsemi@global:k init 0       // Semitones, -12 to 12
gporttime@global:k init 0   // Glide, 0 to 0.5

// Original effective GUI defaults in native channel units.

seed 0

// schedkwhen max-count alone races when several MIDI notes arrive in one k-cycle.
maxalloc 3, 1
instr 1999                  // the end
  event_i "e", 0, 8
endin

instr 2
  // ;Tuning Block:

  gbend@global:k init 0     // pitch bend
  midinn:i = p4
  kcent:k = gcenttmp * 0.01
  gfrq1@global:k = cpsmidinn(midinn + gsemi + kcent + gbend)
  gfrq2@global:k = cpsmidinn(midinn + gsemi + kcent + gdetune + gbend)
  gamp@global:i = 1 * p5 / 127 // velocity

  genv@global:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  schedkwhen 1, 0, 1, 3, 0, 3600
endin

instr 3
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

  kSwitch:k = changed(gwave)
  if kSwitch=1 then
  reinit START
  endif

START:
  SafeLeak:i = limit:i(i(gleak), 0.001, 0.999999)
  out1:a = vco(gamp * genv, frq1 + klfo, i(gwave), gkpw, 1, 1, SafeLeak, i(gnyx))
  out2:a = vco(gamp * genv, frq2 + klfo, i(gwave), gkpw, 1, 1, SafeLeak, i(gnyx))
  rireturn

  outA:a = moogladder(out1, filt, gkq)
  outB:a = moogladder(out2, filt, gkq)

  out1 = balance(outA, out1)
  out2 = balance(outB, out2)

  // ;Spread Section:
  outL:a = ((out1 * gspread) + (out2 * (1 - gspread))) * 0.5
  outR:a = ((out1 * (1 - gspread)) + (out2 * gspread)) * 0.5

  outL = clip(outL, 1, 0.99)
  outR = clip(outR, 1, 0.99)
  outs outL * 0.86, outR * 0.86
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
