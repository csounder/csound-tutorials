<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-random-vowels-keys-modern.csd: A Synth That Talks at Random
// Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)  // GEN10/Sine
Tab2@global:i = ftgen(2, 0, 1024, 19, .5, .5, 270, .5)  // GEN19/Rising sigmoid
Tab11@global:i = ftgen(11, 0, 1024, -7, 600, 256, 400, 256, 250, 256, 400, 256, 350)  // GEN7
Tab12@global:i = ftgen(12, 0, 1024, -7, 1040, 256, 1620, 256, 1750, 256, 750, 256, 600)  // GEN7
Tab13@global:i = ftgen(13, 0, 1024, -7, 2250, 256, 2400, 256, 2600, 256, 2400, 256, 2400)  // GEN7
Tab14@global:i = ftgen(14, 0, 1024, -7, 2450, 256, 2800, 256, 3050, 256, 2600, 256, 2675)  // GEN7
Tab15@global:i = ftgen(15, 0, 1024, -7, 2750, 256, 3100, 256, 3340, 256, 2900, 256, 2950)  // GEN7
Tab21@global:i = ftgen(21, 0, 1024, -7, 60, 256, 40, 256, 60, 256, 40, 256, 40)  // GEN7
Tab22@global:i = ftgen(22, 0, 1024, -7, 70, 256, 80, 256, 90, 256, 80, 256, 80)  // GEN7
Tab23@global:i = ftgen(23, 0, 1024, -7, 110, 256, 100, 256, 100, 256, 100, 256, 100)  // GEN7
Tab24@global:i = ftgen(24, 0, 1024, -7, 120, 256, 120, 256, 120, 256, 120, 256, 120)  // GEN7
Tab25@global:i = ftgen(25, 0, 1024, -7, 130, 256, 120, 256, 120, 256, 120, 256, 120)  // GEN7

grvb@global:a init 0

maxalloc 1, 3

instr 1                     // Random vowel FOF instrument

  levl:i = 0.0769 * p5 / 127 // Output level
  ipitch:i = cpsmidinn(p4)  // Pitch

  ivibr:i = 4               // Vibrato rate
  vibd:i = 10               // Vibrato depth
  rate:i = 0.5              // Random vowel rate
  det:i = 0.5               // Detune
  leng:i = 10

  vol:k init 0.787402       // controller 7, 0 to 1
  verb:k init 0.177717      // controller 73, 0 to .61

  midienv:k = madsr:k(0.02, 0.2, 0.9, 0.2)
  env:k = linseg:k(0, 0.1, 1, leng, 1, 0.1, 0)
  iseed:i = rnd(1)
  k1:k = randi:k(0.5, rate, iseed)
  k1 = k1 + 0.5
  k2:k = linseg:k(0, 10, vibd)
  k3:k = oscil:k(k2, ivibr, 1)

  k1f:k = table:k(k1, 11, 1)
  k2f:k = table:k(k1, 12, 1)
  k3f:k = table:k(k1, 13, 1)
  k4f:k = table:k(k1, 14, 1)
  k5f:k = table:k(k1, 15, 1)
  k1b:k = table:k(k1, 21, 1)
  k2b:k = table:k(k1, 22, 1)
  k3b:k = table:k(k1, 23, 1)
  k4b:k = table:k(k1, 24, 1)
  k5b:k = table:k(k1, 25, 1)
  kpitch:k = ipitch + k3 + det

  a1:a = fof(1.0, kpitch, k1f, 0, k1b, 0.003, 0.02, 0.007, 1000, 1, 2, leng)
  a2:a = fof(0.7, kpitch, k2f, 0, k2b, 0.003, 0.02, 0.007, 1000, 1, 2, leng)
  a3:a = fof(0.5, kpitch, k3f, 0, k3b, 0.003, 0.02, 0.007, 1000, 1, 2, leng)
  a4:a = fof(0.4, kpitch, k4f, 0, k4b, 0.003, 0.02, 0.007, 1000, 1, 2, leng)
  a5:a = fof(0.3, kpitch, k5f, 0, k5b, 0.003, 0.02, 0.007, 1000, 1, 2, leng)
  mix:a = (a1 + a2 + a3 + a4 + a5) * levl * env * midienv * vol
  outs mix, mix
  grvb = grvb + mix

endin

instr 2                     // Reverb

  rev:a = nreverb(grvb, 2.1, 0.1)
  outs rev, rev
  grvb = 0

endin
</CsInstruments>
<CsScore>
i 2 0.00 40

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
