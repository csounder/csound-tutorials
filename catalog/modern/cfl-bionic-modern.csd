<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-bionic-modern.csd: BIONic
// Matthew Hines. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1, 0)

// ;  CrossFM
// ; by Matthew Hines
// ; www.matthewhines.com
// ; Adapted for CsoundForLive by Matthew Hines and Colman O'Reilly
// ; www.csoundforlive.com
gatt@global:k init 0.001     // Envelope: Attack, 0.001 to 6
gdec@global:k init 1         // Envelope: Decay, 0 to 1
gsus@global:k init 1         // Envelope: Sustain, 0 to 1
grel@global:k init 0.5       // Envelope: Release, 0 to 6
gfqstart@global:k init 20000 // Filter: Start, 20 to 20000
gfqtime@global:k init 0.015625 // Duration 1, 0.0001 to 3600
gfqend@global:k init 20000   // Filter: End, 20 to 20000
glfotype@global:k init 0     // LFO: Shape, 0 to 5
gspread@global:k init 0.5    // Spread, 0 to 1
gdetune@global:k init 0      // Detune, -0.5 to 0.5
glfoamp@global:k init 0      // LFO: Amplitude, 0 to 50
glforate@global:k init 0     // LFO: Rate, 0 to 50
gkq@global:k init 0.05       // Filter: Resonance, 0 to 0.99
gcenttmp@global:k init 0     // Cents, -100 to 100
gsemi@global:k init 0        // Semitones, -12 to 12
gvoices@global:k init 12     // Number of voices, 1 to 24
gcpsfac1@global:k init 1     // Modulation ratio master, 0 to 100
gcpsfac2@global:k init 1     // Carrier ratio master, 0 to 100
gjitter1@global:k init 0.01  // Jitter 1, 0 to 0.1
gjitter2@global:k init 0.01  // Jitter 2, 0 to 0.1
gindex1@global:k init 6      // Index 2, 0 to 10
gindex2@global:k init 0      // Index 1, 0 to 10

seed 0

turnon 3
instr 1999                   // the end
  event_i "e", 0, 8
endin

instr 2
  ampfix:i = 0.5
  // ;Tuning Block:
  gbend@global:k init 0      // pitch bend
  midinn:i = p4
  kcent:k = gcenttmp * 0.01
  frq1:k = cpsmidinn(midinn + gsemi + kcent + gbend)
  frq2:k = cpsmidinn(midinn + gsemi + kcent + gdetune + gbend)
  amp:i = 1 * p5 / 127

  env:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  klfo:k = lfo:k(glfoamp, glforate, i(glfotype))
  filt:k = expseg:k(i(gfqstart), i(gfqtime), i(gfqend), 6000, i(gfqend))

  jitter1:k = jspline:k(gjitter1, 1, 15)
  kjitter2:k = jspline:k(gjitter2, 1, 15)
  outL1:a, outR1:a crossfm gcpsfac1 + jitter1, gcpsfac2 + kjitter2, gindex1, gindex2, (frq1 + klfo), 1, 1
  outL2:a, outR2:a crossfm gcpsfac1 + jitter1, gcpsfac2 + kjitter2, gindex1, gindex2, (frq2 + klfo), 1, 1

  outL:a = (outL1 + outL2) * 0.5 * env
  outR:a = (outR1 + outR2) * 0.5 * env

  outA:a = moogladder(outL, filt, gkq)
  outB:a = moogladder(outR, filt, gkq)

  out1:a = balance(outA, outL)
  out2:a = balance(outB, outR)

  spread:k = tonek(gspread, 20)
  outL = ((out1 * spread) + (out2 * (1 - spread))) * 0.5
  outR = ((out1 * (1 - spread)) + (out2 * spread)) * 0.5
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
