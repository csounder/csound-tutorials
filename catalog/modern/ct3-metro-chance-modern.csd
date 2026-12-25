<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-metro-chance-modern.csd: A Metronome that Throws Dice
// Rory Walsh. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1, 0, 1)

instr 1
  setksmps 1
  time:k init 0.5
  k1:k = metro(abs(time) + 2)
  if (k1 == 1) then
  time = rand:k(8)     // generate random freq for metro
  dur:k = rand:k(5)    // random duration for instr 1
  freq:k = rand:k(12)  // random freq for instr 2

  event "i", 2, 0, abs(dur) + 3, freq
  endif
endin

instr 2
  setksmps 1
  env:k = expon:k(10000, p3, 0.01)
  a1:a = oscil:a(env, cpspch(7 + (abs(p4) / 100)), 1)
  outall a1 / 32768
endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
