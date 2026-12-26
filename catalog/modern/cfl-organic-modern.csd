<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-organic-modern.csd: ORGANic
// Matthew Hines, Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // sine
Tab2@global:i = ftgen(2, 0, 256, 7, 0, 128, 1, 0, -1, 128, 0)  // saw
Tab3@global:i = ftgen(3, 0, 16384, 9, 1, 3, 0, 3, 1, 0, 9, 0.3333, 180)  // square-ish

// ;  ORGANic
// ; by Matthew Hines
// ; Adapted by Matthew Hines and Colman O'Reilly
// ; www.matthewhines.com
// ; www.csoundforlive.com

gos1@global:k init 0      // Oscillators: 1, 0 to 1
gos2@global:k init 0.75   // Oscillators: 2, 0 to 1
gos3@global:k init 0      // Oscillator 3 fundamental, 0 to 1
gos4@global:k init 0.25   // Oscillators: 4, 0 to 1
gos5@global:k init 0.48   // Oscillators: 5, 0 to 1
gos6@global:k init 0.13   // Oscillators: 6, 0 to 1
gos7@global:k init 0.54   // Oscillators: 7, 0 to 1
gos8@global:k init 0.02   // Oscillators: 8, 0 to 1
gos9@global:k init 0      // Oscillators: 9, 0 to 1
gwave@global:k init 1     // Waveshape, 1 to 3
gfco@global:k init 18000  // Filter: Cut off, 20 to 18000
gkQ@global:k init 0       // Filter: Resonance, 0 to 0.1
glforate@global:k init 0.06 // Phaser: Rate, 0 to 1
gfeed@global:k init 0.16  // Phaser: Amount, 0 to 0.95
gatt@global:k init 0.005  // Envelope: Attack, 0.001 to 6
gdec@global:k init 1      // Envelope: Decay, 0.001 to 6
gsus@global:k init 1      // Envelope: Sustain, 0.001 to 6
grel@global:k init 0.28   // Envelope: Release, 0.031 to 6.03
gspread@global:k init 0.53 // Spread, 0 to 1
gdetune@global:k init 0.02 // Detune, -0.5 to 0.5
gvoices@global:k init 12  // Number of voices, 1 to 16
gcenttmp@global:k init 0  // Cents, -100 to 100
gsemi@global:k init 0     // Semitones, -12 to 12
seed 0

turnon 1
turnon 2
instr 1999                // the end
  event_i "e", 0, 8
endin

instr 1

  // ;Phaser LFO here to keep it in sync over multiple instances
  glfo@global:k = oscili:k(0.9, glforate, 1)

endin

// ; Voice "Stealing" Instrument
instr 2
  kinstr:k init 3
  kactive:k = active:k(kinstr)
  if kactive > gvoices then
  turnoff2 kinstr, 1, 0
  endif
endin

instr 3
  ampfix:i = 2.5
  // ;Tuning Block:
  midinn:i = p4
  gbend@global:k init 0   // pitch bend

  kcent:k = gcenttmp * 0.01
  // ; Oscillators
  frq11:k = cpsmidinn(midinn + gsemi + kcent - 12 + gbend)
  frq12:k = cpsmidinn(midinn + gsemi + kcent - 5 + gbend)
  frq13:k = cpsmidinn(midinn + gsemi + kcent + gbend)
  frq14:k = cpsmidinn(midinn + gsemi + kcent + 12 + gbend)
  frq15:k = cpsmidinn(midinn + gsemi + kcent + 19 + gbend)
  frq16:k = cpsmidinn(midinn + gsemi + kcent + 24 + gbend)
  frq17:k = cpsmidinn(midinn + gsemi + kcent + 28 + gbend)
  frq18:k = cpsmidinn(midinn + gsemi + kcent + 31 + gbend)
  frq19:k = cpsmidinn(midinn + gsemi + kcent + 36 + gbend)
  // ; Detuned Oscillators
  frq21:k = cpsmidinn(midinn + gsemi + kcent - 12 + gdetune + gbend)
  frq22:k = cpsmidinn(midinn + gsemi + kcent - 5 + gdetune + gbend)
  frq23:k = cpsmidinn(midinn + gsemi + kcent + gdetune + gbend)
  frq24:k = cpsmidinn(midinn + gsemi + kcent + 12 + gdetune + gbend)
  frq25:k = cpsmidinn(midinn + gsemi + kcent + 19 + gdetune + gbend)
  frq26:k = cpsmidinn(midinn + gsemi + kcent + 24 + gdetune + gbend)
  frq27:k = cpsmidinn(midinn + gsemi + kcent + 28 + gdetune + gbend)
  frq28:k = cpsmidinn(midinn + gsemi + kcent + 31 + gdetune + gbend)
  frq29:k = cpsmidinn(midinn + gsemi + kcent + 36 + gdetune + gbend)

  amp:i = 1 * p5 / 127

  env:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))

  // ;Oscillators:
  o11:a = oscili:a(amp * env * gos1 * 0.99, frq11, i(gwave))
  o12:a = oscili:a(amp * env * gos2 * 0.98, frq12, i(gwave))
  o13:a = oscili:a(amp * env * gos3, frq13, i(gwave))
  o14:a = oscili:a(amp * env * gos4 * 0.97, frq14, i(gwave))
  o15:a = oscili:a(amp * env * gos5 * 0.96, frq15, i(gwave))
  o16:a = oscili:a(amp * env * gos6 * 0.95, frq16, i(gwave))
  o17:a = oscili:a(amp * env * gos7 * 0.94, frq17, i(gwave))
  o18:a = oscili:a(amp * env * gos8 * 0.93, frq18, i(gwave))
  o19:a = oscili:a(amp * env * gos9 * 0.92, frq19, i(gwave))

  o21:a = oscili:a(amp * env * gos1 * 0.99, frq21, i(gwave))
  o22:a = oscili:a(amp * env * gos2 * 0.98, frq22, i(gwave))
  o23:a = oscili:a(amp * env * gos3, frq23, i(gwave))
  o24:a = oscili:a(amp * env * gos4 * 0.97, frq24, i(gwave))
  o25:a = oscili:a(amp * env * gos5 * 0.96, frq25, i(gwave))
  o26:a = oscili:a(amp * env * gos6 * 0.95, frq26, i(gwave))
  o27:a = oscili:a(amp * env * gos7 * 0.94, frq27, i(gwave))
  o28:a = oscili:a(amp * env * gos8 * 0.93, frq28, i(gwave))
  o29:a = oscili:a(amp * env * gos9 * 0.92, frq29, i(gwave))

  out1:a = sum:a(o11, o12, o13, o14, o15, o16, o17, o18, o19)
  out2:a = sum:a(o21, o22, o23, o24, o25, o26, o27, o28, o29)

  outL:a = ((out1 * gspread) + (out2 * (1 - gspread))) * 0.5
  outR:a = ((out1 * (1 - gspread)) + (out2 * gspread)) * 0.5

  outLs:a = outL / 9
  outRs:a = outR / 9

  fco:k = tonek(gfco, 20)
  outLa:a = lpf18(outLs, fco, gkQ * 10, 0)
  outRa:a = lpf18(outRs, fco, gkQ * 10, 0)

  if glforate == 0 then
  outs outLa * 3, outRa * 3

  else

  outL = phaser1(outLa, glfo * 2000, 6, gfeed)
  outR = phaser1(outRa, glfo * 2000, 6, gfeed)
  outs (outL * ampfix) * 3, (outR * ampfix) * 3

  endif

endin
</CsInstruments>
<CsScore>
i 1999 0 8  // stops after 8 seconds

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
