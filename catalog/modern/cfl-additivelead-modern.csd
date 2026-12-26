<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-additivelead-modern.csd: Additive Lead
// Iain McCurdy, Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ;  Additive 30 Lead
// ;  based on the QuteCsound Example:
// ;  "Harmonic Additive Synthesis 1"
// ;  by Iain McCurdy
// ; Adaptation for CsoundForLive by Colman O'Reilly
// ; www.csoundforlive.com
gampatt@global:k init 0            // Envelope: Attack
gampattlev@global:k init 0         // Envelope: Attack level
gampdec@global:k init 0            // Envelope: Decay 1
gampdeclev@global:k init 0         // Envelope: Decay level
gampdec2@global:k init 0           // Envelope: Decay 2
gampslev@global:k init 0           // Envelope: Sustain
gamprel@global:k init 0            // Envelope: Release
gmoddel@global:k init 0            // Delay time, 0 to 3
gmodrise@global:k init 0           // Rise time, 0 to 5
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
gfqstart@global:k init 20000       // Filter: Start, 20 to 20000
gfqtime@global:k init 1            // Filter: Duration, 0.01 to 5
gfqend@global:k init 20000         // Filter: End, 20 to 20000
glfotype@global:k init 1           // LFO: Shape, 0 to 5
gspread@global:k init 0.5          // Spread, 0 to 1
gdetune@global:k init 0            // Detune, -0.5 to 0.5
glfoamp@global:k init 2.86         // LFO: Amplitude, 0 to 50
glforate@global:k init 5.22        // LFO: Rate, 0 to 20
gkq@global:k init 0                // Q, 0 to 0.99
gcenttmp@global:k init 0           // Cents, -100 to 100
gsemi@global:k init 0              // Semitones, -12 to 12
gatt@global:k init 0.01            // Envelope 2: Attack, 0.01 to 1
gdec@global:k init 1               // Envelope 2: Decay, 0 to 1
gsus@global:k init 0.4             // Envelope 2: Sustain, 0 to 1
grel@global:k init 0.01            // Envelope 2: Release, 0 to 3
gporttime@global:k init 0.01       // Glide, 0 to 0.5

// Original effective GUI defaults in native channel units.

seed 0

// schedkwhen max-count alone races when several MIDI notes arrive in one k-cycle.
maxalloc 3, 1

gsine@global:i = ftgen(0, 0, 4096, 10, 1)

instr 1

  gsine = ftgen(0, 0, 4096, 10, 1) // a sine wave

endin

instr 2
  // ;Tuning Block:

  gbend@global:k init 0            // pitch bend
  midinn:i = p4
  kcent:k = gcenttmp * 0.01
  gfund1@global:k = cpsmidinn(midinn + gsemi + kcent + gbend)
  gfund2@global:k = cpsmidinn(midinn + gsemi + kcent + gdetune + gbend)
  gamp@global:i = 1 * p5 / 127     // velocity
  genv@global:k = madsr:k(i(gatt), i(gdec), i(gsus), i(grel))
  schedkwhen 1, 0, 1, 3, 0, 3600
endin

instr 3
  porttime:k = linseg:k(0, (0.01), 1, (1), 1)
  porttime = porttime * gporttime
  frq1:k = portk(gfund1, porttime)
  frq2:k = portk(gfund2, porttime)

  // ;Monophonic Part:
  reltrig:k = release()
  ginstrcount@global:k = active:k(2)
  if ginstrcount != 0 || reltrig == 1 kgoto GO
  turnoff
GO:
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

  gainscale:i = 1

  modrate:k = gmodrate
  vibdep:k = gvibdep
  tremdep:k = gtremdep

  klfo:k = lfo:k(glfoamp, glforate, i(glfotype))
  filt:k = expseg:k(i(gfqstart), i(gfqtime), i(gfqend), 6000, i(gfqend))

  TremPhase:k = 0.5
  modenv:k = linseg:k(0, i(gmoddel), 0, i(gmodrise), 1, 1, 1)
  vib:k = oscili:k(vibdep * modenv, modrate, gsine)
  vib = vib + 1
  trem:k = oscili:k(tremdep * modenv, modrate, gsine, i(TremPhase))
  trem = 1 - (trem + tremdep)
  fund1:k = frq1 * vib
  fund2:k = frq2 * vib
  amp:k = gamp * trem * genv

  part1:a = oscili:a(amp * PartAmp1, fund1 + klfo, gsine, -1)
  part2:a = oscili:a(amp * PartAmp2, fund1 + (fund1) + klfo, gsine, -1)
  part3:a = oscili:a(amp * PartAmp3, fund1 + (fund1 * 2) + klfo, gsine, -1)
  part4:a = oscili:a(amp * PartAmp4, fund1 + (fund1 * 3) + klfo, gsine, -1)
  part5:a = oscili:a(amp * PartAmp5, fund1 + (fund1 * 4) + klfo, gsine, -1)
  part6:a = oscili:a(amp * PartAmp6, fund1 + (fund1 * 5) + klfo, gsine, -1)
  part7:a = oscili:a(amp * PartAmp7, fund1 + (fund1 * 6) + klfo, gsine, -1)
  part8:a = oscili:a(amp * PartAmp8, fund1 + (fund1 * 7) + klfo, gsine, -1)
  part9:a = oscili:a(amp * PartAmp9, fund1 + (fund1 * 8) + klfo, gsine, -1)
  part10:a = oscili:a(amp * PartAmp10, fund1 + (fund1 * 9) + klfo, gsine, -1)
  part11:a = oscili:a(amp * PartAmp11, fund1 + (fund1 * 10) + klfo, gsine, -1)
  part12:a = oscili:a(amp * PartAmp12, fund1 + (fund1 * 11) + klfo, gsine, -1)
  part13:a = oscili:a(amp * PartAmp13, fund1 + (fund1 * 12) + klfo, gsine, -1)
  part14:a = oscili:a(amp * PartAmp14, fund1 + (fund1 * 13) + klfo, gsine, -1)
  part15:a = oscili:a(amp * PartAmp15, fund1 + (fund1 * 14) + klfo, gsine, -1)
  part16:a = oscili:a(amp * PartAmp16, fund2 + (fund2 * 15) + klfo, gsine, -1)
  part17:a = oscili:a(amp * PartAmp17, fund2 + (fund2 * 16) + klfo, gsine, -1)
  part18:a = oscili:a(amp * PartAmp18, fund2 + (fund2 * 17) + klfo, gsine, -1)
  part19:a = oscili:a(amp * PartAmp19, fund2 + (fund2 * 18) + klfo, gsine, -1)
  part20:a = oscili:a(amp * PartAmp20, fund2 + (fund2 * 19) + klfo, gsine, -1)
  part21:a = oscili:a(amp * PartAmp21, fund2 + (fund2 * 20) + klfo, gsine, -1)
  part22:a = oscili:a(amp * PartAmp22, fund2 + (fund2 * 21) + klfo, gsine, -1)
  part23:a = oscili:a(amp * PartAmp23, fund2 + (fund2 * 22) + klfo, gsine, -1)
  part24:a = oscili:a(amp * PartAmp24, fund2 + (fund2 * 23) + klfo, gsine, -1)
  part25:a = oscili:a(amp * PartAmp25, fund2 + (fund2 * 24) + klfo, gsine, -1)
  part26:a = oscili:a(amp * PartAmp26, fund2 + (fund2 * 25) + klfo, gsine, -1)
  part27:a = oscili:a(amp * PartAmp27, fund2 + (fund2 * 26) + klfo, gsine, -1)
  part28:a = oscili:a(amp * PartAmp28, fund2 + (fund2 * 27) + klfo, gsine, -1)
  part29:a = oscili:a(amp * PartAmp29, fund2 + (fund2 * 28) + klfo, gsine, -1)
  part30:a = oscili:a(amp * PartAmp30, fund2 + (fund2 * 29) + klfo, gsine, -1)

  out1:a = part1 + part2 + part3 + part4 + part5 + part6 + part7 + part8 + part9 + part10 + part11 + part12 + part13 + part14 + part15
  out2:a = part16 + part17 + part18 + part19 + part20 + part21 + part22 + part23 + part24 + part25 + part26 + part27 + part28 + part29 + part30

  outA:a = moogladder(out1, filt, gkq)
  outB:a = moogladder(out2, filt, gkq)

  out1 = balance(outA, out1)
  out2 = balance(outB, out2)

  // ;Spread Section:
  outL:a = ((out1 * gspread) + (out2 * (1 - gspread))) * 0.5
  outR:a = ((out1 * (1 - gspread)) + (out2 * gspread)) * 0.5
  outs outL * gainscale, outR * gainscale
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
