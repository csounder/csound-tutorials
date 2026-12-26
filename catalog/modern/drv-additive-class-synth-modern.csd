<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-additive-class-synth-modern.csd: Additive Synthesizer with Filter
// Luis Rios. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.
// Luis RÃÂ­os
// instrument will be triggered by keyboard widget

gif1@global:i = ftgen(1, 0, 16384, 10, 1) // seno

instr 3

  // ;;;;;;;filtro

  RES:k init 0.8     // Filter: Resonance, 0 to 1
  CUTOFF:k init 20000 // Filter: Cutoff, 0 to 20000
  Fsw3:k init 0      // Fsw 3

  // ;;;;LFO -> a
  Lsw1:k init 0      // LFO: LFO 1 on
  LWF1:i = 1         // LWF1
  Lrate1:k init 0.2  // LFO: Rate, 0 to 20
  Lamount1:k init 0.5 // LFO: Amount, 0 to 1

  LFOA:k = lfo:k(Lamount1, Lrate1, LWF1 - 1)

  LFOA = 0 + (1) * (LFOA - -1) / (2)
  if Lsw1 == 0 then
  LFOA = 1
  endif

  Lsw2:k init 0      // LFO: LFO 2 on
  LWF2:i = 1         // LWF2
  Lrate2:k init 0.2  // LFO: Rate 2, 0 to 20
  Lamount2:k init 0.5 // LFO: Amount 2, 0 to 1

  LFOP:k = lfo:k(Lamount2, Lrate2, LWF2 - 1)

  LFOP = 1 + (3) * (LFOP - -1) / (2)
  if Lsw2 == 0 then
  LFOP = 1
  endif

  // ;;;;;;;;;; lfo filter
  Lsw3:k init 0      // LFO: LFO 3 on
  LWF3:i = 1         // LWF3
  Lrate3:k init 0.2  // LFO: Rate 3, 0 to 20
  Lamount3:k init 0.5 // LFO: Amount 3, 0 to 1

  LFOFilter:k = lfo:k(Lamount2, Lrate2, LWF2 - 1)

  LFOFilter = 0 + (1) * (LFOP - -1) / (2)
  if Lsw3 == 0 then
  LFOFilter = 1
  endif

  k1:k init 0        // Button

  if k1 == 0 then

  else

  endif

  // ;;;;;;;;;;;;tuner - afinadores
  FINE:k init 0      // Fine, -1 to 1
  FINE = pow:k(2, FINE / 12)

  COARSE:k init 0    // Coarse, -12 to 12
  COARSE = pow:k(2, COARSE / 12)

  RANGE:k init 0     // Range, -2 to 3
  RANGE = pow:k(2, RANGE)

  // ;;;;;;panel aeg
  Att1:i = 0.001     // Envelope: Attack 1, 0.001 to 3
  Decay1:i = 0.001   // Envelope: Decay 1, 0.001 to 3
  Sus1:i = 0.8       // Envelope: Sustain 1, 0 to 1
  Rel1:i = 0.001     // Envelope: Release 1, 0.001 to 3
  SwEG1:k init 0     // EG 1 on

  // ;;;;;PANEL Pitch EG
  Att2:i = 0.001     // Envelope: Attack 2, 0.001 to 3
  Decay2:i = 0.001   // Envelope: Decay 2, 0.001 to 3
  Sus2:i = 0.8       // Envelope: Sustain 2, 0 to 1
  Rel2:i = 0.001     // Envelope: Release 2, 0.001 to 3
  SwEG2:k init 1     // EG 2 on

  // ;;;;;; panel filter EG3
  Att3:i = 0.001     // Envelope: Attack 3, 0.001 to 3
  Decay3:i = 0.001   // Envelope: Decay 3, 0.001 to 3
  Sus3:i = 0.8       // Envelope: Sustain 3, 0 to 1
  Rel3:i = 0.001     // Envelope: Release 3, 0.001 to 3
  SwEG3:k init 0     // EG 3 on

  // ;;;;;;;;;;;aeg

  AEG:k = madsr:k(Att1, Decay1, Sus1, Rel1)

  if SwEG1 == 0 then
  AEG = madsr:k(0.001, 0.001, 1, 0.001)
  endif

  // ;;;;;;pitch eg

  PEG:k = madsr:k(Att2, Decay2, Sus2, Rel2)
  PEG = 1 + 3 * PEG
  if SwEG2 == 0 then
  PEG = madsr:k(0.001, 0.001, 1, 0.001)
  endif

  // ;;;;;;filter eg

  FilterEG:k = madsr:k(Att3, Decay3, Sus3, Rel3)

  if SwEG1 == 0 then
  FilterEG = madsr:k(0.001, 0.001, 1, 0.001)
  endif

  PAR1:i = 1         // Partial numbers: 1, 0 to 100
  iA1:i = 1          // Amplitudes: 1, 0 to 1
  PAR2:i = 0         // Partial numbers: 2, 0 to 100
  iA2:i = 0          // Amplitudes: 2, 0 to 1
  PAR3:i = 0         // Partial numbers: 3, 0 to 100
  iA3:i = 0          // Amplitudes: 3, 0 to 1
  PAR4:i = 0         // Partial numbers: 4, 0 to 100
  iA4:i = 0          // Amplitudes: 4, 0 to 1
  PAR5:i = 0         // Partial numbers: 5, 0 to 100
  iA5:i = 0          // Amplitudes: 5, 0 to 1
  PAR6:i = 0         // Partial numbers: 6, 0 to 100
  iA6:i = 0          // Amplitudes: 6, 0 to 1
  PAR7:i = 0         // Partial numbers: 7, 0 to 100
  iA7:i = 0          // Amplitudes: 7, 0 to 1
  PAR8:i = 0         // Partial numbers: 8, 0 to 100
  iA8:i = 0          // Amplitudes: 8, 0 to 1
  PAR9:i = 0         // Partial numbers: 9, 0 to 100
  iA9:i = 0          // Amplitudes: 9, 0 to 1
  PAR10:i = 0        // Partial numbers: 10, 0 to 100
  A10:i = 0          // Amplitudes: 10, 0 to 1
  PAR11:i = 0        // Partial numbers: 11, 0 to 100
  A11:i = 0          // Amplitudes: 11, 0 to 1
  PAR12:i = 0        // Partial numbers: 12, 0 to 100
  A12:i = 0          // Amplitudes: 12, 0 to 1
  PAR13:i = 0        // Partial numbers: 13, 0 to 100
  A13:i = 0          // Amplitudes: 13, 0 to 1
  PAR14:i = 0        // Partial numbers: 14, 0 to 100
  A14:i = 0          // Amplitudes: 14, 0 to 1
  PAR15:i = 0        // Partial numbers: 15, 0 to 100
  A15:i = 0          // Amplitudes: 15, 0 to 1
  PAR16:i = 0        // Partial numbers: 16, 0 to 100
  A16:i = 0          // Amplitudes: 16, 0 to 1
  Parc:i = ftgen(2, 0, 16, -2, PAR1, PAR2, PAR3, PAR4, PAR5, PAR6, PAR7, PAR8, PAR9, PAR10, PAR11, PAR12, PAR13, PAR14, PAR15, PAR16, 0) // Lista de Parciales
  Amp:i = ftgen(3, 0, 16, -2, iA1, iA2, iA3, iA4, iA5, iA6, iA7, iA8, iA9, A10, A11, A12, A13, A14, A15, A16, 0) // Lista de Amplitudes

  // ;;;;;;;;;;;;master
  Vol:k init 0.8     // Volume, 0 to 1
  kPan:k init 0.5    // Pan, 0 to 1

  a1:a = adsynt2((p5 / 127 * 0dbfs) * LFOA * AEG * Vol, cpsmidinn(p4) * FINE * COARSE * RANGE * LFOP * PEG, gif1, Parc, Amp, 16) // Aditiva c tabla

  // ;;;filtro

  if Fsw3 == 0 then
  CUTOFF = 20000
  RES = 0
  endif

  aOut:a = moogvcf2(a1, CUTOFF * FilterEG * LFOFilter, RES)

  outs (aOut * (1 - kPan)) * 0.76, (aOut * kPan) * 0.76
endin
</CsInstruments>
<CsScore>
// causes Csound to run for about 7000 years...

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 0   0.66 48 100
i 3 0.6 0.66 55 80
i 3 1.2 0.66 60 90
i 3 1.8 0.66 63 85
i 3 2.4 0.66 67 95
i 3 3   0.66 72 110
i 3 3.6 0.66 70 90
i 3 4.2 1.32 67 80
i 3 5.4 3    48 85
i 3 5.4 3    60 85
i 3 5.4 3    63 85
i 3 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
