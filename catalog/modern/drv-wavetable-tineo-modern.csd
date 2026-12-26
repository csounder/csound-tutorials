<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-wavetable-tineo-modern.csd: Wavetable Synthesizer, Final Project
// Jose Tineo. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)  // Seno
Tab2@global:i = ftgen(2, 0, 16384, 10, 1, .5, .33, .25, .2, .17)  // Sawtooth Rampa 5x
Tab3@global:i = ftgen(3, 0, 16384, 10, 1, 0, .33, 0, .2, 0, .14, 0, .11)  // sqr 5x
Tab4@global:i = ftgen(4, 0, 16384, 10, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, .2)  // EP 1 Steve Da Furia
Tab5@global:i = ftgen(5, 0, 16384, 9, 1, 1, 0, 13, .2, 0)  // EP1 Da Furia2
Tab6@global:i = ftgen(6, 0, 16384, 9, 1, 1, 0, 6.25, .2, 0, 17.4, .1, 0)  // EP2 Da Furia
Tab7@global:i = ftgen(7, 0, 16384, 9, 1, 1, 0, 2.7, .5, 0, 6.75, .2, 0)  // Vibrafono Da Furia
Tab8@global:i = ftgen(8, 0, 16384, 9, 1, 1, 0, 1.42, 0.8, 0, 1.53, 0.4, 0, 1.77, 0.2, 0, 1.94, 0.1, 0)  // Timpani_DeFuria
Tab9@global:i = ftgen(9, 0, 16384, 9, 1, 1, 0, 2.02, 0.5, 0, 2.35, 1, 0, 3.35, 0.6, 0, 4.27, 0.5, 0)  // TingShaw_Sethares
Tab10@global:i = ftgen(10, 0, 16384, 9, 1, 0.2, 0, 1.51, 0.9, 0, 1.6, 0.9, 0, 3.01, 1, 0, 3.75, 0.5, 0, 5.67, 0.5, 0)  // ChacoRock_Sethares
Tab11@global:i = ftgen(11, 0, 16384, 9, 0.92, 0.51, 0, 1.19, 0.37, 0, 1.71, 0.65, 0, 2.74, 0.33, 0, 3.76, 0.68, 0, 4.07, 0.34, 0)  // BellTone_Risset
Tab12@global:i = ftgen(12, 0, 16384, 7, -1, 16384, 1)  // Saw_Asc
Tab13@global:i = ftgen(13, 0, 16384, 7, 1, 16384, -1)  // Saw_Dsc
Tab16@global:i = ftgen(16, 0, 16384, 7, 1, 8192, 1, 0, -1, 8192, -1)  // Square_Line
Tab17@global:i = ftgen(17, 0, 16384, 7, 1, 4096, 1, 0, -1, 12288, -1)  // Pulse_25

// Initialize the global variables.
// Jose Tineo
// instrument will be triggered by keyboard widget

instr 4

  // Filter
  RES:k init 0.74    // Filter: Resonance, 0 to 1
  CUTOFF:k init 20000 // Filter: Cutoff, 0 to 20000
  Fsw3:k init 0      // Fsw 3
  if Fsw3 == 0 then
  CUTOFF = 20000
  RES = 0
  endif

  // panel aeg
  Att1:i = 0.001     // Envelope: Attack 1, 0.001 to 3
  Decay1:i = 0.001   // Envelope: Decay 1, 0.001 to 3
  Sus1:i = 0.8       // Envelope: Sustain 1, 0.001 to 3
  Rel1:i = 0.001     // Envelope: Release 1, 0.001 to 3
  SwEG1:k init 0     // EG 1 on
  AEG:k = madsr:k(Att1, Decay1, Sus1, Rel1)
  if SwEG1 == 0 then
  AEG = madsr:k(0.001, 0.001, 1, 0.001)
  endif
  // Panel Pitch Eg

  Att2:i = 0.001     // Envelope: Attack 2, 0.001 to 3
  Decay2:i = 0.001   // Envelope: Decay 2, 0.001 to 3
  Sus2:i = 0.8       // Envelope: Sustain 2, 0.001 to 3
  Rel2:i = 0.001     // Envelope: Release 2, 0.001 to 3
  SwEG2:k init 0     // EG 2 on
  PEG:k = madsr:k(Att2, Decay2, Sus2, Rel2)
  PEG = 1 + 3 * PEG
  if SwEG2 == 0 then
  PAEG:k = madsr:k(0.001, 0.001, 1, 0.001)
  endif

  // filter aeg    (EG3)
  Att3:i = 0.001     // Envelope: Attack 3, 0.001 to 3
  Decay3:i = 0.001   // Envelope: Decay 3, 0.001 to 3
  Sus3:i = 0.8       // Envelope: Sustain 3, 0.001 to 3
  Rel3:i = 0.001     // Envelope: Release 3, 0.001 to 3
  SwEG3:k init 0     // EG 3 on
  FILTEREG:k = madsr:k(Att3, Decay3, Sus3, Rel3)
  if SwEG3 == 0 then
  FILTEREG = madsr:k(0.001, 0.001, 1, 0.001)
  endif

  // master
  Vol:k init 0.8     // Volume, 0 to 1
  kPan:k init 0.5    // Pan, 0 to 1

  // afinadores
  kWF:k init 1       // Oscillator wave
  FINE:k init 0      // Fine, -1 to 1
  FINE = pow:k(2, FINE / 12)
  COARSE:k init 0    // Coarse, -12 to 12
  COARSE = pow:k(2, COARSE / 12)
  RANGE:k init 0     // Range, -2 to 3
  RANGE = pow:k(2, RANGE)

  // lfoa
  Lsw1:k init 0      // LFO: LFO 1 on
  LWF1:i = 1         // LWF1
  Lrate1:k init 0.2  // LFO: Rate, 0 to 20
  Lamount1:k init 0.452 // LFO: Amount, 0 to 1
  LFOA:k = lfo:k(Lamount1, Lrate1, LWF1 - 1)
  LFOA = 0 + (1) * (LFOA - -1) / (2)
  if Lsw1 == 0 then
  LFOA = 1
  endif

  // lfop
  Lsw2:k init 0      // LFO: LFO 2 on
  LWF2:i = 1         // LWF2
  Lrate2:k init 0.2  // LFO: Rate 2, 0 to 20
  Lamount2:k init 0.452 // LFO: Amount 2, 0 to 1
  LFOP:k = lfo:k(Lamount2, Lrate2, LWF2 - 1)
  LFOP = 1 + (3) * (LFOP - -1) / (2)
  if Lsw2 == 0 then
  LFOP = 1
  endif

  // lfofilter
  Lsw3:k = chnget:k("Lsw3 ")
  LWF3:i = 1         // LWF3
  Lrate3:k init 0.2  // LFO: Rate 3, 0 to 20
  Lamount3:k init 0.452 // LFO: Amount 3, 0 to 1
  LFOFILTER:k = lfo:k(Lamount3, Lrate3, LWF3 - 1)
  LFOFILTER = 0 + (1) * (LFOFILTER - -1) / (2)
  if Lsw3 == 0 then
  LFOFILTER = 1
  endif

  a1:a = oscilikt:a((p5 / 127 * 0dbfs) * LFOA * AEG * Vol, cpsmidinn(p4) * LFOP * PEG * FINE * COARSE * RANGE, kWF)

  aout:a = moogvcf2(a1, CUTOFF * FILTEREG * LFOFILTER, RES)

  outs (aout * (1 - kPan)) * 0.83, (aout * kPan) * 0.83
endin
</CsInstruments>
<CsScore>
// causes Csound to run for about 7000 years...

f 14 0 16384 7 -1 8192 1 8192 - 1  // Tri_1
f 15 0 16384 7 0 4096 1 8192 - 1 4096 0  // Tri_2
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 4 0   0.66 48 100
i 4 0.6 0.66 55 80
i 4 1.2 0.66 60 90
i 4 1.8 0.66 63 85
i 4 2.4 0.66 67 95
i 4 3   0.66 72 110
i 4 3.6 0.66 70 90
i 4 4.2 1.32 67 80
i 4 5.4 3    48 85
i 4 5.4 3    60 85
i 4 5.4 3    63 85
i 4 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
