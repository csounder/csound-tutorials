<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-additive-modern.csd: Additive
// Iain McCurdy, Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ;  Additive
// ;  based on the QuteCsound Example:
// ;  "Harmonic Additive Synthesis 2"
// ;  by Iain McCurdy
// ; Adapted and expanded for CsoundForLive
// ;  by Colman O'Reilly
// ; www.csoundforlive.com
gampatt@global:k init 0            // Envelope: Attack
gampattlev@global:k init 0         // Envelope: Attack level
gampdec@global:k init 0            // Envelope: Decay 1
gampdeclev@global:k init 0         // Envelope: Decay level
gampdec2@global:k init 0           // Envelope: Decay 2
gampslev@global:k init 0           // Envelope: Sustain
gamprel@global:k init 0            // Envelope: Release
gmoddel@global:k init 1            // Delay time, 0 to 3
gmodrise@global:k init 1           // Rise time, 0 to 5
gPartAmp1@global:k init 1          // Partials: 1, 0 to 1
gPartAmp2@global:k init 0.5        // Partials: 2, 0 to 1
gPartAmp3@global:k init 0.33333    // Partials: 3, 0 to 1
gPartAmp4@global:k init 0.25       // Partials: 4, 0 to 1
gPartAmp5@global:k init 0.2        // Partials: 5, 0 to 1
gPartAmp6@global:k init 0.166667   // Partials: 6, 0 to 1
gPartAmp7@global:k init 0.14       // Partials: 7, 0 to 1
gPartAmp8@global:k init 0.125      // Partials: 8, 0 to 1
gPartAmp9@global:k init 0.11       // Partials: 9, 0 to 1
gPartAmp10@global:k init 0         // Partials: 10, 0 to 1
gPartAmp11@global:k init 0.090909  // Partials: 11, 0 to 1
gPartAmp12@global:k init 0.083333  // Partials: 12, 0 to 1
gPartAmp13@global:k init 0.076923  // Partials: 13, 0 to 1
gPartAmp14@global:k init 0.071429  // Partials: 14, 0 to 1
gPartAmp15@global:k init 0.066667  // Partials: 15, 0 to 1
gPartAmp16@global:k init 0.0625    // Partials: 16, 0 to 1
gPartAmp17@global:k init 0.058824  // Partials: 17, 0 to 1
gPartAmp18@global:k init 0.055556  // Partials: 18, 0 to 1
gPartAmp19@global:k init 0.052632  // Partials: 19, 0 to 1
gPartAmp20@global:k init 0.05      // Partials: 20, 0 to 1
gPartAmp21@global:k init 0.0605    // Partials: 21, 0 to 1
gPartAmp22@global:k init 0.045455  // Partials: 22, 0 to 1
gPartAmp23@global:k init 0.055909  // Partials: 23, 0 to 1
gPartAmp24@global:k init 0.041667  // Partials: 24, 0 to 1
gPartAmp25@global:k init 0.04      // Partials: 25, 0 to 1
gPartAmp26@global:k init 0.038462  // Partials: 26, 0 to 1
gPartAmp27@global:k init 0.037037  // Partials: 27, 0 to 1
gPartAmp28@global:k init 0.035714  // Partials: 28, 0 to 1
gPartAmp29@global:k init 0.034483  // Partials: 29, 0 to 1
gPartAmp30@global:k init 0.033333  // Partials: 30, 0 to 1
gmodrate@global:k init 1.001       // Modulation rate, 0.001 to 20.001
gvibdep@global:k init 0            // Vibrato depth, 0 to 0.1
gtremdep@global:k init 0.1         // Tremolo depth, 0 to 0.5
glfotype@global:k init 1           // LFO: Shape, 0 to 5
gspread@global:k init 0.5          // Spread, 0 to 1
gdetune@global:k init 0            // Detune, -0.5 to 0.5
glfoamp@global:k init 0            // LFO: Amplitude, 0 to 50
glforate@global:k init 4.7         // LFO: Rate, 0 to 20
gkq@global:k init 0                // Resonance, 0 to 1
gcenttmp@global:k init 0           // Cents, -100 to 100
gsemi@global:k init 0              // Semitones, -12 to 12
gatt@global:k init 0.03            // Envelope 2: Attack, 0.001 to 6
gdec@global:k init 1               // Envelope 2: Decay, 0 to 1
gsus@global:k init 1               // Envelope 2: Sustain, 0 to 1
grel@global:k init 0.5             // Envelope 2: Release, 0 to 6
gvoices@global:k init 12           // Number of voices, 1 to 16
gfco@global:k init 20000           // Filter: Cutoff frequency, 20 to 20000
gfiltatt@global:k init 1           // Filter: Attack, 0.001 to 6
gfiltdec@global:k init 1           // Filter: Decay, 0 to 1
gfiltsus@global:k init 1           // Filter: Sustain, 0 to 1
gfiltrel@global:k init 0.5         // Filter: Release, 0.001 to 6
gfiltadsrbypass@global:k init 0    // Filter: ADSR bypass, 0 to 1

// Original effective GUI defaults in native channel units.

seed 0

turnon 22

gsine@global:i = ftgen(0, 0, 4096, 10, 1)
instr 1999                         // the end
  event_i "e", 0, 10
endin

instr 10

  gsine = ftgen(0, 0, 4096, 10, 1)

endin

instr 1
  PartAmp1:k = gPartAmp1
  PartAmp2:k = gPartAmp2
  PartAmp3:k = gPartAmp3
  PartAmp4:k = gPartAmp4
  PartAmp5:k = gPartAmp5
  PartAmp6:k = gPartAmp6
  PartAmp7:k = gPartAmp7
  PartAmp8:k = gPartAmp8
  PartAmp9:k = gPartAmp9
  PartAmp10:k = gPartAmp10
  PartAmp11:k = gPartAmp11
  PartAmp12:k = gPartAmp12
  PartAmp13:k = gPartAmp13
  PartAmp14:k = gPartAmp14
  PartAmp15:k = gPartAmp15
  PartAmp16:k = gPartAmp16
  PartAmp17:k = gPartAmp17
  PartAmp18:k = gPartAmp18
  PartAmp19:k = gPartAmp19
  PartAmp20:k = gPartAmp20
  PartAmp21:k = gPartAmp21
  PartAmp22:k = gPartAmp22
  PartAmp23:k = gPartAmp23
  PartAmp24:k = gPartAmp24
  PartAmp25:k = gPartAmp25
  PartAmp26:k = gPartAmp26
  PartAmp27:k = gPartAmp27
  PartAmp28:k = gPartAmp28
  PartAmp29:k = gPartAmp29
  PartAmp30:k = gPartAmp30

  // ;Tuning Block:
  gbend@global:k init 0            // pitch bend
  centtmp:k = gcenttmp
  semi:k = gsemi
  midinn:i = p4
  kcent:k = centtmp * 0.01
  fund1:k = cpsmidinn(midinn + semi + kcent + gbend)
  fund2:k = cpsmidinn(midinn + semi + kcent + gdetune + gbend)
  iamp:i = 1 * p5 / 127

  iamp = 0.5 * p5 / 127
  gainscale:i = 0.5

  modrate:k = gmodrate
  vibdep:k = gvibdep
  tremdep:k = gtremdep

  env:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  klfo:k = lfo:k(glfoamp, glforate, i(glfotype))

  TremPhase:k = 0.5
  modenv:k = linseg:k(0, i(gmoddel), 0, i(gmodrise), 1, 1, 1)
  vib:k = oscili:k(vibdep * modenv, modrate, gsine)
  vib = vib + 1
  trem:k = oscili:k(tremdep * modenv, modrate, gsine, i(TremPhase))
  trem = 1 - (trem + tremdep)
  fund1 = fund1 * vib
  fund2 = fund2 * vib
  kamp:k = iamp * trem

  // Partials
  part1:a = oscili:a(kamp * PartAmp1, fund1 + klfo, gsine)
  part2:a = oscili:a(kamp * PartAmp2, fund1 + (fund1) + klfo, gsine)
  part3:a = oscili:a(kamp * PartAmp3, fund1 + (fund1 * 2) + klfo, gsine)
  part4:a = oscili:a(kamp * PartAmp4, fund1 + (fund1 * 3) + klfo, gsine)
  part5:a = oscili:a(kamp * PartAmp5, fund1 + (fund1 * 4) + klfo, gsine)
  part6:a = oscili:a(kamp * PartAmp6, fund1 + (fund1 * 5) + klfo, gsine)
  part7:a = oscili:a(kamp * PartAmp7, fund1 + (fund1 * 6) + klfo, gsine)
  part8:a = oscili:a(kamp * PartAmp8, fund1 + (fund1 * 7) + klfo, gsine)
  part9:a = oscili:a(kamp * PartAmp9, fund1 + (fund1 * 8) + klfo, gsine)
  part10:a = oscili:a(kamp * PartAmp10, fund1 + (fund1 * 9) + klfo, gsine)
  part11:a = oscili:a(kamp * PartAmp11, fund1 + (fund1 * 10) + klfo, gsine)
  part12:a = oscili:a(kamp * PartAmp12, fund1 + (fund1 * 11) + klfo, gsine)
  part13:a = oscili:a(kamp * PartAmp13, fund1 + (fund1 * 12) + klfo, gsine)
  part14:a = oscili:a(kamp * PartAmp14, fund1 + (fund1 * 13) + klfo, gsine)
  part15:a = oscili:a(kamp * PartAmp15, fund1 + (fund1 * 14) + klfo, gsine)
  part16:a = oscili:a(kamp * PartAmp16, fund2 + (fund2 * 15) + klfo, gsine)
  part17:a = oscili:a(kamp * PartAmp17, fund2 + (fund2 * 16) + klfo, gsine)
  part18:a = oscili:a(kamp * PartAmp18, fund2 + (fund2 * 17) + klfo, gsine)
  part19:a = oscili:a(kamp * PartAmp19, fund2 + (fund2 * 18) + klfo, gsine)
  part20:a = oscili:a(kamp * PartAmp20, fund2 + (fund2 * 19) + klfo, gsine)
  part21:a = oscili:a(kamp * PartAmp21, fund2 + (fund2 * 20) + klfo, gsine)
  part22:a = oscili:a(kamp * PartAmp22, fund2 + (fund2 * 21) + klfo, gsine)
  part23:a = oscili:a(kamp * PartAmp23, fund2 + (fund2 * 22) + klfo, gsine)
  part24:a = oscili:a(kamp * PartAmp24, fund2 + (fund2 * 23) + klfo, gsine)
  part25:a = oscili:a(kamp * PartAmp25, fund2 + (fund2 * 24) + klfo, gsine)
  part26:a = oscili:a(kamp * PartAmp26, fund2 + (fund2 * 25) + klfo, gsine)
  part27:a = oscili:a(kamp * PartAmp27, fund2 + (fund2 * 26) + klfo, gsine)
  part28:a = oscili:a(kamp * PartAmp28, fund2 + (fund2 * 27) + klfo, gsine)
  part29:a = oscili:a(kamp * PartAmp29, fund2 + (fund2 * 28) + klfo, gsine)
  part30:a = oscili:a(kamp * PartAmp30, fund2 + (fund2 * 29) + klfo, gsine)

  // Mix the Partials:
  out1:a = part1 + part2 + part3 + part4 + part5 + part6 + part7 + part8 + part9 + part10 + part11 + part12 + part13 + part14 + part15
  out2:a = part16 + part17 + part18 + part19 + part20 + part21 + part22 + part23 + part24 + part25 + part26 + part27 + part28 + part29 + part30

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
  outs (outL * env * gainscale) * 5.9, (outR * env * gainscale) * 5.9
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
i 1999 0 10  // stops after 10 seconds
i 10   0 7.5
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
