<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-wavetable-class-synth-modern.csd: Wavetable Synthesizer of a Class
// Vargas. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 16384, 10, 1, .5, .33, .25, .24)  // Saw 5x
Tab3@global:i = ftgen(3, 0, 16384, 10, 1, 0, .33, 0, .24, 0, .14, 0, .11)  // Square 5x
Tab4@global:i = ftgen(4, 0, 16384, 10, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, .2)  // EP1 DeFuria
Tab5@global:i = ftgen(5, 0, 16384, 9, 1, 1, 0, 13, .2, 0)  // EP1 GEN9
Tab6@global:i = ftgen(6, 0, 16384, 9, 1, 1, 0, 6.25, .2, 0, 17.4, .1, 0)  // EP2 DeFuria
Tab7@global:i = ftgen(7, 0, 16384, 9, 1, 1, 0, 2.7, .5, 0, 6.75, .2, 0)  // Vib DeFuria
Tab8@global:i = ftgen(8, 0, 16384, 9, 1, 1, 0, 1.42, .8, 0, 1.53, .4, 0, 1.77, .2, 0, 1.94, .1, 0)  // Timpani DeFuria
Tab9@global:i = ftgen(9, 0, 16384, 9, 1, 1, 0, 2.02, .5, 0, 2.35, 1, 0, 3.35, 0.6, 0, 4.27, .5, 0)  // TingShaw Sethares
Tab10@global:i = ftgen(10, 0, 16384, 9, 1, .2, 0, 1.51, .9, 0, 1.6, .9, 0, 3.01, 1, 0, 3.75, .5, 0, 5.67, .5, 0)  // ChacoRock Sethares
Tab11@global:i = ftgen(11, 0, 16384, 9, .92, .51, 0, 1.19, .37, 0, 1.71, .65, 0, 2.74, .33, 0, 3.76, 0.68, 0, 4.07, 0.34, 0)  // BellTone Risset
Tab12@global:i = ftgen(12, 0, 16384, 7, -1, 16384, 1)  // Saw Asc
Tab13@global:i = ftgen(13, 0, 16384, 7, 1, 16384, -1)  // Saw Dsc
Tab14@global:i = ftgen(14, 0, 16384, 7, -1, 8192, 1, 8192, -1)  // Tri1
Tab15@global:i = ftgen(15, 0, 16384, 7, 0, 4096, 1, 8192, -1, 4096, 0)  // Tri2
Tab16@global:i = ftgen(16, 0, 16384, 7, 1, 8192, 1, 0, -1, 8192, -1)  // Square Line
Tab17@global:i = ftgen(17, 0, 16384, 7, 1, 4096, 1, 0, -1, 12288, -1)  // Pulse 25

// Initialize the global variables.

// instrument will be triggered by keyboard widget
instr 15

  iwf:i = 1            // owf

  // ;;;;;;;;;;;; main

  kPan:k init 0.5      // Amplitude: Pan, 0 to 1
  Mas:k init 0.8       // Amplitude: Master, 0 to 1

  // ;;;;;;;;;;;; afinador

  FINE:k init 0        // Tuner: Fine, -1 to 1
  COARSE:k init 0      // Tuner: Coarse, -12 to 12
  RANGE:k init 0       // Tuner: Range, -2 to 2
  COARSE1:k = pow:k(2, COARSE / 12)
  FINE1:k = pow:k(2, FINE / 12)
  RANGE1:k = pow:k(2, RANGE)

  // ;;;;;;;;;;;;; aeg

  SwEG1:k init 0       // EG 1 on
  iA1:i = 0.001        // Amplitude envelope: Attack, 0.001 to 10
  iD1:i = 0.001        // Amplitude envelope: Decay, 0.001 to 10
  iS1:i = 0.8          // Amplitude envelope: Sustain, 0 to 1
  iR1:i = 0.001        // Amplitude envelope: Release, 0.001 to 10
  AEG:k = madsr:k(iA1, iD1, iS1, iR1)

  if SwEG1 == 0 then
  AEG = 1
  endif

  // ;;;;;;;;;;;; LFO to filtro

  RES:k init 0.5       // Filter: Resonance, 0 to 1
  CUTOFF:k init 20000  // Filter: Cutoff, 0 to 20000
  Fsw:k init 0         // Filter on
  iA3:i = 0            // Filter envelope: Attack, 0.001 to 10
  iD3:i = 0.001        // Filter envelope: Decay, 0.001 to 10
  iS3:i = 0.8          // Filter envelope: Sustain, 0 to 1
  iR3:i = 0.001        // Filter envelope: Release, 0.001 to 10
  SwEG3:k init 0       // EG 3 on
  Lsw3:k init 0        // LFO 3 on
  Lrate3:k init 0.2    // LFO to filter: Rate, 0 to 20
  Lamount3:k init 0.5  // LFO to filter: Amount, 0 to 1
  LWF3:i = 1           // LFO to filter: Wave, 1 to 6: Sine | Tri | Sqr Bi | Sqr Uni | Saw Up | Saw Down

  if Fsw == 0 then
  CUTOFF = 20000
  RES = 0
  endif

  FilterEG:k = madsr:k(iA3, iD3, iS3, iR3)

  if SwEG3 == 0 then
  FilterEG = 1
  endif

  LFOFilter:k = lfo:k(Lamount3, Lrate3, LWF3 - 1)
  LFOFilter = (LFOFilter + 1) * 0.5 // interpolo

  if Lsw3 == 0 then
  LFOFilter = 1
  endif

  // ;;;;;;;;; LFO => Amplificador - TREMOLOS

  Lsw1:k init 0        // LFO to amplitude: On
  LWF1:i = 1           // LFO to amplitude: Wave, 1 to 6: Sine | Tri | Sqr 1 | Sqr 2 | Saw Up | Saw Down
  Lrate1:k init 0.2    // LFO to amplitude: Rate, 0 to 20
  Lamount1:k init 0.5  // LFO to amplitude: Amount, 0 to 1

  if LWF1 == 3 then
  LWF1 = 4
  endif

  LFOA:k = lfo:k(Lamount1, Lrate1, LWF1 - 1)

  if Lsw1 == 0 then
  LFOA = 1
  endif

  // ;;;;;;;;;; Pitch EG

  SWEG2:k init 0       // Pitch envelope: On
  iA2:i = 0.001        // Pitch envelope: Attack, 0.001 to 10
  iD2:i = 0.001        // Pitch envelope: Decay, 0.001 to 10
  iS2:i = 1            // Pitch envelope: Sustain, 0 to 1
  iR2:i = 0.001        // Pitch envelope: Release, 0.001 to 10

  max2:k = chnget:k("max2")
  min2:k = chnget:k("min2")
  max2 = 8
  min2 = 1

  PEG:k = madsr:k(iA2, iD2, iS2, iR2) // va de 0 a 1
  PEG = max2 - (max2 - min2) * (1 - PEG) // interpolo a min max

  if SWEG2 == 0 then
  PEG = 1

  endif

  // ;;;;;;;LFO ==> Pitch "SIRENAS"

  Lsw2:k init 0        // LFO to pitch: On
  LWF2:i = 1           // LFO to pitch: Wave, 1 to 6: Sine | Tri | Sqr Bi | Sqr Uni | Saw Up | Saw Down
  Lrate2:k init 0.2    // LFO to pitch: Rate, 0 to 20
  Lamount2:k init 0.5  // LFO to pitch: Amount, 0 to 1

  LFOP:k = lfo:k(Lamount2, Lrate2, LWF2 - 1) // sale bipolar
  LFOP = 4 - 1.5 * (1 - LFOP) // interpolacion lineal

  if Lsw2 == 0 then
  LFOP = 1
  endif

  a1:a = oscili:a((p5 / 127 * 0dbfs) * AEG * LFOA, cpsmidinn(p4) * COARSE1 * FINE1 * RANGE1 * PEG * LFOP, iwf)

  sig:a = moogladder(a1, CUTOFF * FilterEG * LFOFilter, RES)
  outs (sig * Mas * (1 - kPan)) * 0.85, (sig * Mas * kPan) * 0.85
endin
</CsInstruments>
<CsScore>
// causes Csound to run for about 7000 years...

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 15 0   0.66 48 100
i 15 0.6 0.66 55 80
i 15 1.2 0.66 60 90
i 15 1.8 0.66 63 85
i 15 2.4 0.66 67 95
i 15 3   0.66 72 110
i 15 3.6 0.66 70 90
i 15 4.2 1.32 67 80
i 15 5.4 3    48 85
i 15 5.4 3    60 85
i 15 5.4 3    63 85
i 15 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
