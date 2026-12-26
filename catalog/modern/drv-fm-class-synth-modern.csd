<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-fm-class-synth-modern.csd: FM Synthesizer of a Class
// Felipe Guevara Laura. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.
// Felipe Guevara Laura
// instrument will be triggered by keyboard widget
instr 1

  // ;;;;;;;; aeg

  kC:k init 1     // Simple FM: Carrier, 0 to 10
  kM:k init 1     // Simple FM: Modulator, 0 to 10
  kI:k init 1     // Simple FM: Index, 0 to 50
  iA1:i = 0.001   // Amplitude envelope: Attack, 0.001 to 10
  iD1:i = 0.001   // Amplitude envelope: Decay, 0.001 to 10
  iS1:i = 0.8     // Amplitude envelope: Sustain, 0 to 1
  iR1:i = 0.001   // Amplitude envelope: Release, 0.001 to 10
  AEG:k = madsr:k(iA1, iD1, iS1, iR1)

  // ;;;;;;;; LFO to a

  amount1:k init 0 // LFO to amplitude envelope: Amount, 0 to 1
  rate1:k init 0  // LFO to amplitude envelope: Rate, 0 to 20
  wf1:i = 1       // LFO to amplitude envelope: Wave, 1 to 6: Sine | Triangle | Square Bi | Square Uni | Saw Up | Saw Down
  sw1:k init 0    // LFO to amplitude envelope: On
  if sw1 == 0 then
  LFOA:k = 1
  else
  LFOA = lfo:k(1, rate1, wf1 - 1)
  LFOA = 1 - (amount1 - LFOA) * 0.5 * amount1
  endif

  // ;;;;;;; Master

  vol:k init 0.8  // Master: Master, 0 to 1
  kpan:k init 0.5 // Master: Pan, 0 to 1

  // ;;;;;;; Tuner

  fine:k init 0   // Tuner: Fine, -1 to 1
  coarse:k init 0 // Tuner: Coarse, -12 to 12
  range:k init 0  // Tuner: Range, -2 to 3
  fine = pow:k(2, fine / 12)
  coarse = pow:k(2, coarse / 12)
  range = pow:k(2, range)

  // ;;;;;;; Pitch EG

  iA2:i = 0.001   // Pitch envelope: Attack, 0.001 to 10
  iD2:i = 0.001   // Pitch envelope: Decay, 0.001 to 10
  iS2:i = 0.8     // Pitch envelope: Sustain, 0 to 1
  iR2:i = 0.001   // Pitch envelope: Release, 0.001 to 10
  max2:k init 2   // Pitch envelope: Maximum, 0.5 to 4
  min2:k init 1   // Pitch envelope: Minimum, 0.5 to 4
  SwEG2:k init 0  // Pitch envelope: On

  PEG:k = madsr:k(iA2, iD2, iS2, iR2)
  PEG = max2 - (max2 - min2) * (1 - PEG) * 0.5
  if SwEG2 == 0 then
  PEG = 1
  endif

  // ;;;;;;;;; LFO To Pitch EG

  amount2:k init 0 // LFO to pitch: Amount, 0 to 1
  rate2:k init 0  // LFO to pitch: Rate, 0 to 20
  min2 init 0     // LFO to pitch: Minimum, 0 to 4
  max2 init 2     // LFO to pitch: Maximum, 0 to 4
  wf2:i = 1       // LFO to pitch: Wave, 1 to 6: Sine | Triangle | Square Bi | Square Uni | Saw Up | Saw Down
  sw2:k init 0    // LFO to pitch: On
  if sw2 == 0 then
  LFOP:k = 1
  else
  LFOP = lfo:k(1, rate2, wf2 - 1)
  LFOP = max2 - (max2 - min2) * (amount2 - LFOP) * 0.5 * amount2
  endif

  // ;;;;;;;; Filter EG

  cuto:k init 20000 // Filter: Cutoff, 20 to 20000
  res:k init 1    // Filter: Resonance, 0 to 1
  Fsw:k init 0    // Filter: On

  iA3:i = 0.001   // Filter amplitude envelope: Attack, 0.001 to 1
  iD3:i = 0.001   // Filter amplitude envelope: Decay, 0.001 to 1
  iS3:i = 0.8     // Filter amplitude envelope: Sustain, 0 to 1
  iR3:i = 0.001   // Filter amplitude envelope: Release, 0.001 to 1
  SwEG3:k init 0  // Filter amplitude envelope: On
  FilterEG:k = madsr:k(iA3, iD3, iS3, iR3)
  if SwEG3 == 0 then
  FilterEG = 1
  endif

  // ;;;;;;;;; LFO To Filter

  amount3:k init 0 // LFO to filter: Amount, 0 to 1
  rate3:k init 0  // LFO to filter: Rate, 0 to 20
  wf3:i = 1       // LFO to filter: Wave, 1 to 6: Sine | Triangle | Square Bi | Square Uni | Saw Up | Saw Down
  sw3:k init 0    // LFO to filter: On
  if sw3 == 0 then
  LFOFilter:k = 1
  else
  LFOFilter = lfo:k(1, rate3, wf3 - 1)
  LFOFilter = 1 - (amount3 - LFOFilter) * 0.5 * amount3
  endif

  a1:a = foscili((p5 / 127 * 0dbfs) * AEG * LFOA, cpsmidinn(p4) * fine * coarse * range * PEG * LFOP, kC, kM, kI)

  // ;; mÃÂ³dulo de filtro

  if Fsw == 0 then
  a2:a = a1
  else
  a2 = moogladder(a1, cuto * FilterEG * LFOFilter, res)
  endif

  outs a2 * vol * (1 - kpan), a2 * vol * kpan
endin
</CsInstruments>
<CsScore>
// causes Csound to run for about 7000 years...

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
