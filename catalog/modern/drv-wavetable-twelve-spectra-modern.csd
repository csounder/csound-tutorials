<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-wavetable-twelve-spectra-modern.csd: Twelve Spectra
// Kerin Aranzamendi. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Initialize the global variables.
// Kerin Aranzamendi
// instrument will be triggered by keyboard widget

// ;;;;;;;;;;;;;;;wavetable

gif1@global:i = ftgen(1, 0, 16384, 10, 1)                 // Onda Seno
gif2@global:i = ftgen(2, 0, 16384, 10, 1, 0.5, 0.33, 0.25, 0.2) // Onda Saw 5x
gif3@global:i = ftgen(3, 0, 16384, 10, 1, 0, 0.33, 0, 0.2, 0, 0.14) // Onda Sqr 4x
gif4@global:i = ftgen(4, 0, 16384, 10, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0.2) // ep1defuria
gif5@global:i = ftgen(5, 0, 16384, 9, 1, 1, 0, 13, 0.2, 0) // ep1.2furia
gif6@global:i = ftgen(6, 0, 16384, 9, 1, 1, 0, 6.25, 0.2, 0, 17.4, 0.1, 0) // ep2defuria
gif7@global:i = ftgen(7, 0, 16384, 9, 1, 1, 0, 2.7, 0.5, 0, 6.75, 0.2, 0) // Vibrafono
gif8@global:i = ftgen(8, 0, 16384, 9, 1, 1, 0, 1.42, 0.8, 0, 1.53, 0.4, 0, 1.77, 0.2, 0, 1.94, 0.1, 0) // timbal
gif9@global:i = ftgen(9, 0, 16384, 9, 1, 1, 0, 2.02, 0.5, 0, 2.35, 1, 0, 3.35, 0.6, 0, 4.27, 0.5, 0) // tingsha bell
gf11@global:i = ftgen(11, 0, 16384, 9, 1, 0.2, 0, 1.51, 0.9, 0, 1.6, 0.9, 0, 3.01, 1, 0, 3.75, 0.5, 0, 5.67, 0.5, 0) // piedra caÃÂ±on chaco
gf12@global:i = ftgen(12, 0, 16384, 9, 0.92, 0.51, 0, 1.19, 0.37, 0, 1.71, 0.65, 0, 2.74, 0.33, 0, 3.76, 0.68, 0, 4.07, 0.34, 0) // Bell Tone. JC Risset. 1969-#430
gf13@global:i = ftgen(13, 0, 16384, 7, -1, 16384, 1)      // rampaasc
gf14@global:i = ftgen(14, 0, 16384, 7, 1, 16384, -1)      // rampadsc
gf15@global:i = ftgen(15, 0, 16384, 7, -1, 8192, 1, 8192, -1) // tri
gf16@global:i = ftgen(16, 0, 16384, 7, 0, 4096, 1, 8192, -1, 4096, 0) // tri2
gf17@global:i = ftgen(17, 0, 16384, 7, 1, 8492, 1, 0, -1, 8492, -1) // square
gf18@global:i = ftgen(18, 0, 16384, 7, 1, 4096, 1, 0, -1, 12288, -1) // pulse1/4

instr 07
  // ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;modulo del generador de audio,

  // ;;;;;;;;;;;;;;;afinador

  fine:k init 0                                           // Tuner: Fine, -1 to 1
  range:k init 0                                          // Tuner: Range, -3 to 3
  coarse:k init 0                                         // Tuner: Coarse, -12 to 12
  fine = pow:k(2, (fine / 12))
  coarse = pow:k(2, (coarse / 12))
  range = pow:k(2, range)

  // ;;;;;;;;;;;;;;;;;pitchEG

  iA2:i = 0.001                                           // Pitch envelope: Attack, 0.001 to 10
  iD2:i = 0.001                                           // Pitch envelope: Decay, 0.001 to 10
  iS2:i = 0.8                                             // Pitch envelope: Sustain, 0 to 1
  iR2:i = 0.001                                           // Pitch envelope: Release, 0.001 to 10
  BPiEG:k init 0                                          // Pitch envelope: On

  PiEG:k = madsr:k(iA2, iD2, iS2, iR2)

  // boton

  if BPiEG == 0 then
  PiEG = 1
  endif

  // ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;modulo de filtros

  // ;;;;;;;;;;;;;;;;;;;;filtros
  cutoff:k init 20000                                     // Filters: Cutoff, 20 to 20000
  kreson:k init 0.004                                     // Filters: Resonance, 0 to 1

  // ;;;;;;;;;;;;;;;;;AEGfiltros

  iA3:i = 0.0001                                          // Amplitude envelope filter: Attack, 0.001 to 10
  iD3:i = 0.001                                           // Amplitude envelope filter: Decay, 0.001 to 10
  iS3:i = 1                                               // Amplitude envelope filter: Sustain, 0 to 1
  iR3:i = 0.001                                           // Amplitude envelope filter: Release, 0.001 to 10
  BFilEG:k init 0                                         // Amplitude envelope filter: On

  FilEG:k = madsr:k(iA3, iD3, iS3, iR3)

  // boton

  if BFilEG == 0 then
  FilEG = 1
  endif

  // ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;modulo del amplificador

  // ;;;;;;;;;;;;;;;;amplitud

  vol:k init 0.8                                          // Amplitude: Volume, 0 to 1
  kpan:k init 0.8                                         // Amplitude: Pan, 0 to 1

  // ;;;;;;;;;;;;;;;;;AEGampli

  iA1:i = 0.001                                           // Amplitude envelope: Attack, 0.001 to 10
  iD1:i = 0.001                                           // Amplitude envelope: Decay, 0.001 to 10
  iS1:i = 0.8                                             // Amplitude envelope: Sustain, 0 to 1
  iR1:i = 0.001                                           // Amplitude envelope: Release, 0.001 to 10
  BAEG:k init 0                                           // Amplitude envelope: On

  AEG:k = madsr:k(iA1, iD1, iS1, iR1)

  // boton

  if BAEG == 0 then
  AEG = 1
  endif

  // ;;;;;;;;;;;;;;;;;LFOampli

  Lsw1:k init 0                                           // LFO to amplitude: On
  LWF1:i = 1                                              // LFO to amplitude: Wave, 1 to 6: Sine | Tri | Sqr bi | Sqr uni | saw up | saw down
  Lrate1:k init 2                                         // LFO to amplitude: Rate, 0 to 20
  Lamount1:k init 0.25                                    // LFO to amplitude: Amount, 0 to 1
  LWF1 = LWF1 - 1                                         // cabbage envia 1 cs necesita 0

  LFO1:k = lfo:k(Lamount1, Lrate1, LWF1)
  LFO1 = 4 - (4 - 1) * (1 - LFO1) * 0.5

  if Lsw1 == 0 then
  LFO1 = 1
  endif

  iWF:i = 1                                               // owf
  a1:a = oscili:a((p5 / 127 * 0dbfs) * AEG * LFO1, cpsmidinn(p4) * fine * range * coarse * PiEG, iWF)
  a2:a = moogladder(a1, cutoff * FilEG, kreson)
  outs (a1 * vol * (1 - kpan)) * 0.47, (a1 * vol * kpan) * 0.47

endin
</CsInstruments>
<CsScore>
// causes Csound to run for about 7000 years...

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 7 0   0.66 48 100
i 7 0.6 0.66 55 80
i 7 1.2 0.66 60 90
i 7 1.8 0.66 63 85
i 7 2.4 0.66 67 95
i 7 3   0.66 72 110
i 7 3.6 0.66 70 90
i 7 4.2 1.32 67 80
i 7 5.4 3    48 85
i 7 5.4 3    60 85
i 7 5.4 3    63 85
i 7 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
