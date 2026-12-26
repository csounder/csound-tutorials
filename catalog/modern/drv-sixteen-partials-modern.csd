<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-sixteen-partials-modern.csd: Sixteen Partials to Set
// Fernandez Ortega. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.
// FernÃÂ¡ndez Ortega PC 04
// instrument will be triggered by keyboard widget
instr 04

  // ;;;;;;;generador de audio
  k1:k init 1          // Switch
  if k1 == 0 then

  else

  endif
  pr1:i = 1            // Partials 1 to 8: Partial 1, 0 to 20
  pr2:i = 0            // Partials 1 to 8: Partial 2, 0 to 20
  pr3:i = 0            // Partials 1 to 8: Partial 3, 0 to 20
  pr4:i = 0            // Partials 1 to 8: Partial 4, 0 to 20
  pr5:i = 0            // Partials 1 to 8: Partial 5, 0 to 20
  pr6:i = 0            // Partials 1 to 8: Partial 6, 0 to 20
  pr7:i = 0            // Partials 1 to 8: Partial 7, 0 to 20
  pr8:i = 0            // Partials 1 to 8: Partial 8, 0 to 20
  pr9:i = 0            // Partials 9 to 16: Partial 9, 0 to 20
  pr10:i = 0           // Partials 9 to 16: Partial 10, 0 to 20
  pr11:i = 0           // Partials 9 to 16: Partial 11, 0 to 20
  pr12:i = 0           // Partials 9 to 16: Partial 12, 0 to 20
  pr13:i = 0           // Partials 9 to 16: Partial 13, 0 to 20
  pr14:i = 0           // Partials 9 to 16: Partial 14, 0 to 20
  pr15:i = 0           // Partials 9 to 16: Partial 15, 0 to 20
  pr16:i = 0           // Partials 9 to 16: Partial 16, 0 to 20
  amp1:i = 1           // Partials 1 to 8: Volume 1, 0 to 1
  amp2:i = 0           // Partials 1 to 8: Volume 2, 0 to 1
  amp3:i = 0           // Partials 1 to 8: Volume 3, 0 to 1
  amp4:i = 0           // Partials 1 to 8: Volume 4, 0 to 1
  amp5:i = 0           // Partials 1 to 8: Volume 5, 0 to 1
  amp6:i = 0           // Partials 1 to 8: Volume 6, 0 to 1
  amp7:i = 0           // Partials 1 to 8: Volume 7, 0 to 1
  amp8:i = 0           // Partials 1 to 8: Volume 8, 0 to 1
  amp9:i = 0           // Partials 9 to 16: Volume 9, 0 to 1
  amp10:i = 0          // Partials 9 to 16: Volume 10, 0 to 1
  amp11:i = 0          // Partials 9 to 16: Volume 11, 0 to 1
  amp12:i = 0          // Partials 9 to 16: Volume 12, 0 to 1
  amp13:i = 0          // Partials 9 to 16: Volume 13, 0 to 1
  amp14:i = 0          // Partials 9 to 16: Volume 14, 0 to 1
  amp15:i = 0          // Partials 9 to 16: Volume 15, 0 to 1
  amp16:i = 0          // Partials 9 to 16: Volume 16, 0 to 1

  TablaS:i = ftgen(1, 0, 16384, 10, 1) // seno
  TablaP:i = ftgen(2, 0, 16, -2, pr1, pr2, pr3, pr4, pr5, pr6, pr7, pr8, pr9, pr10, pr11, pr12, pr13, pr14, pr15, pr16) // lista de parciales
  TablaA:i = ftgen(3, 0, 16, -2, amp1, amp2, amp3, amp4, amp5, amp6, amp7, amp8, amp9, amp10, amp11, amp12, amp13, amp14, amp15, amp16) // lista de amplitudes
  // ;;;;; main
  master:k init 0.8    // Amplifier: Master, 0 to 1
  kpan:k init 0.5      // Amplifier: Pan, 0 to 1
  // ;;;;;afinador
  kfi:k init 0         // Tuner and pitch envelope: Fine, -1 to 1
  kco:k init 0         // Tuner and pitch envelope: Coarse, -12 to 12
  kra:k init 0         // Tuner and pitch envelope: Range, -2 to 2

  fine:k = pow:k(2, kfi / 12)
  coarse:k = pow:k(2, kco / 12)
  range:k = pow:k(2, kra)
  // ;;;;;;aeg
  SwEG1:k init 1       // Filter envelope: On
  iA1:i = 0.001        // Filter envelope: Attack, 0.001 to 10
  iD1:i = 0.001        // Filter envelope: Decay, 0.001 to 10
  iS1:i = 0.8          // Filter envelope: Sustain, 0 to 1
  iR1:i = 0.001        // Filter envelope: Release, 0.001 to 10
  AEG:k = madsr:k(iA1, iD1, iS1, iR1)

  if SwEG1 == 0 then
  AEG = 1
  endif

  // ;;;;;;;;;filtro

  RES:k init 0.5       // Filter: Resonance, 0 to 1
  CUTOFF:k init 20000  // Filter: Cutoff, 0 to 20000
  Fsw:k init 0         // Filter: On
  iA3:i = 0.001        // Amplitude envelope: Attack, 0.001 to 10
  iD3:i = 0.001        // Amplitude envelope: Decay, 0.001 to 10
  iS3:i = 0.8          // Amplitude envelope: Sustain, 0 to 1
  iR3:i = 0.001        // Amplitude envelope: Release, 0.001 to 10
  SwEG3:k init 0       // Amplitude envelope: On
  Lsw3:k = chnget:k("Lsw3")
  Lrate3:k init 0.2    // LFO to filter: Rate, 0 to 20
  Lamount3:k init 0.5  // LFO to filter: Amount, 0 to 1
  LWF3:i = 1           // LFO to filter: Off, 0 to 1: off | on

  if Fsw == 0 then
  CUTOFF = 20000
  RES = 0
  endif

  FilterEG:k = madsr:k(iA3, iD3, iS3, iR3)

  if SwEG3 == 0 then
  FilterEG = 1
  endif

  LFOFilter:k = lfo:k(Lamount3, Lrate3, LWF3 - 1) // -1
  LFOFilter = (LFOFilter + 1) * 0.5 // interpolo -1..1 = 0

  if LWF3 == 0 then
  LFOFilter = 1
  endif

  // ;;;;;; LFO ==> Ampli. TREMOLOS
  Lsw1:k init 0        // LFO to amplitude: On
  LWF1:i = 1           // LFO to amplitude: Wave, 1 to 6: Sine | Tri | Sqr 1 | Sqr 2 | Saw Up | Saw Dwn
  Lrate1:k init 0.2    // LFO to amplitude: Rate, 0 to 20
  Lamount1:k init 0.5  // LFO to amplitude: Amount, 0 to 1
  if LWF1 == 3 then
  LWF1 = 4
  endif
  LFOA:k = lfo:k(Lamount1, Lrate1, LWF1 - 1)
  if Lsw1 == 0 then
  LFOA = 1
  endif

  // ;;;;;; Pitch EG
  SwEG2:k init 0       // Tuner and pitch envelope: On
  iA2:i = 0.001        // Tuner and pitch envelope: Attack, 0.001 to 10
  iD2:i = 0.001        // Tuner and pitch envelope: Decay, 0.001 to 10
  iS2:i = 0.8          // Tuner and pitch envelope: Sustain, 0 to 1
  iR2:i = 0.001        // Tuner and pitch envelope: Release, 0.001 to 10
  max2:k init 2        // Tuner and pitch envelope: Maximum, 0 to 100
  min2:k init 1        // Tuner and pitch envelope: Minimum, 0 to 1
  max2 = 4
  min2 = 1

  PEG:k = madsr:k(iA2, iD2, iS2, iR2) // va de 0 a 1
  PEG = max2 - (max2 - min2) * (1 - PEG) // interpolo
  if SwEG2 == 0 then
  PEG = 1
  endif
  // ;;;LFO ==> Pitch  "SIRENAS"
  Lsw2:k init 0        // LFO to pitch: On
  LWF2:i = 1           // LFO to pitch: Wave, 1 to 6: Sine | Tri | Sqr Bi | Sqr Uni | Saw Up | Saw Dwn
  Lrate2:k init 2.04   // LFO to pitch: Rate, 0 to 20
  Lamount2:k init 1    // LFO to pitch: Amount, 0 to 1

  LFOP:k = lfo:k(Lamount2, Lrate2, LWF2 - 1) // sale bipolar
  LFOP = 4 - 1.5 * (1 - LFOP) // Interpolacion lineal
  if Lsw2 == 0 then
  LFOP = 1
  endif
  // ;;;;;;;;;;; Boton Conmutable
  k1 init 0            // AFI
  if k1 == 0 then

  else

  endif

  a1:a = adsynt2((p5 / 127 * 0dbfs) * AEG * LFOA, cpsmidinn(p4) * fine * coarse * range * PEG * LFOP, 1, 2, 3, 16)
  sig:a = moogladder(a1, CUTOFF * FilterEG * LFOFilter, RES)
  outs sig * master * (1 - kpan), sig * master * kpan
endin
</CsInstruments>
<CsScore>
// causes Csound to run for about 7000 years...

// f 1 0 16384 10 1;seno
// f 2 0 4     -2  1 2 3 4 ; lista de parciales
// f 3 0 4     -2  1 .5 .3 .25 ; lista de amplitudes
i 4 0 14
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
</CsScore>
</CsoundSynthesizer>
