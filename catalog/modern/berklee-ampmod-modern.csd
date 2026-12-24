<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-ampmod-modern.csd: Amplitude Modulation, 0 to 200 Percent
// Joe Ciarcia. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

// amplitude modulation
// flow chart on page 81 of "computer music"
// figure 3.13 example a

instr 1

  // 100% modulation

  amp:i = p4

  mod:a = oscili:a(1 * amp, 440, 1)
  car:a = oscili:a(mod + amp, 440, 1)
  outall car
endin

instr 2

  // 0% to 100% modulation over 4 seconds
  // using a linear signal generator

  amp:i = p4

  env:k = line:k(0, p3, 1)
  mod:a = oscili:a(env * amp, 440, 1)
  car:a = oscili:a(mod + amp, 440, 1)
  outall car
endin

instr 3

  // 0% to 200% modulation over 4 seconds
  // using a linear signal generator

  amp:i = p4

  env:k = line:k(0, p3, 2)
  mod:a = oscili:a(env * amp, 440, 1)
  car:a = oscili:a(mod + amp, 440, 1)
  outall car
endin
</CsInstruments>
<CsScore>
// AMPLITUDE MODULATION
// Flow chart on page 81 of "computer music"
// FIGURE 3.13 EXAMPLE A

i 1 0   4 .305
i 2 4.5 4 .305
i 3 9   4 .305
e
</CsScore>
</CsoundSynthesizer>
