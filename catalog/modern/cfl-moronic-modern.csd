<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-moronic-modern.csd: MORONic
// Matthew Hines, Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// ;  MORONic
// ; by Matthew Hines
// ; Adapted by Matthew Hines and Colman O'Reilly
// ; www.matthewhines.com
// ; www.csoundforlive.com
gatt@global:k init 0.01       // Envelope: Attack, 0.005 to 6
gdec@global:k init 1          // Envelope: Decay, 0 to 1
gsus@global:k init 1          // Envelope: Sustain, 0 to 1
grel@global:k init 0.045      // Envelope: Release, 0.045 to 6.045
gspread@global:k init 0.5     // Spread, 0 to 1
gwave1@global:k init 1        // Waveshape 1, 1 to 3
gwave2@global:k init 1        // Waveshape 2, 1 to 3
gamp1@global:k init 1         // Filter: LFO depth, 0.001 to 1
gamp2@global:k init 1         // Pitch: LFO depth, 0.001 to 10
glforate1@global:k init 0.03  // Filter: LFO rate, 0 to 10
glforate2@global:k init 0     // Pitch: LFO rate, 0 to 10
gfco@global:k init 11516      // Filter: Cut off, 100 to 20000
gkQ@global:k init 0           // Filter: Resonance, 0 to 0.1
gcenttmp@global:k init 0      // Cents, -12 to 12
gsemi@global:k init 0         // Semitones, -12 to 12
gporttime@global:k init 0     // Pitch: Glide, 0 to 1

maxalloc 3, 1
instr 1999                    // the end
  event_i "e", 0, 8
endin

instr 2
  // ;Tuning Block:

  gbend@global:k init 0       // pitch bend
  midinn:i = p4
  kcent:k = gcenttmp * 0.01
  gfrq1@global:k = cpsmidinn(midinn + gsemi + gbend) // VCO1 will only get semitone adjustments
  gfrq2@global:k = cpsmidinn(midinn + kcent + gbend) // VCO2 will only get cents adjustments

  genv@global:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  schedkwhen 1, 0, 1, 3, 0, 3600
endin

instr 3
  glfo2@global:k = lfo:k(gamp2, glforate2)
  genv = tonek(genv, 20)
  amp:i = 1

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

  // ;Oscillators Part:

  if gwave1 == 1 then
  wave1:k = 12
  elseif gwave1 == 2 then
  wave1 = 2
  elseif gwave1 == 3 then
  wave1 = 0
  endif

  if gwave2 == 1 then
  wave2:k = 12
  elseif gwave2 == 2 then
  wave2 = 2
  elseif gwave2 == 3 then
  wave2 = 0
  endif

  change:k = changed(wave1, wave2)
  if change == 1 then
  reinit WAVE
  endif
WAVE:
  out1:a = vco2(amp, frq1 + glfo2, i(wave1), 0.5)
  out2:a = vco2(amp, frq2 + glfo2, i(wave2), 0.5)
  rireturn

  outL:a = ((out1 * gspread) + (out2 * (1 - gspread))) * 0.5
  outR:a = ((out1 * (1 - gspread)) + (out2 * gspread)) * 0.5

  klfo:k = lfo:k(0.5 * gamp1, glforate1)
  klfo = klfo + 0.5
  // ;Resonant LPF Part:
  fco:k = tonek(gfco, 10)
  klfo = tonek(klfo, 10)
  out1 = clfilt(outL, fco * klfo, 0, 24)
  out2 = clfilt(outR, fco * klfo, 0, 24)

  out1r:a = reson(out1, gfco, 10)
  out2r:a = reson(out2, gfco, 10)
  out1r = balance(out1r, out1)
  out2r = balance(out2r, out2)
  outL = (out1 + out1r * gkQ * 10) * 0.5
  outR = (out2 + out2r * gkQ * 10) * 0.5
  outs (outL * genv) * 3.4, (outR * genv) * 3.4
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
