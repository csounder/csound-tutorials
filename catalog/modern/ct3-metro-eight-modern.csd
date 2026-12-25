<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-metro-eight-modern.csd: Three Metronomes and a Table
// Rory Walsh. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1, 0, 1)
Tab2@global:i = ftgen(2, 0, 8, 2, 1, 0.5, 1, 0.5, 2, 0.1, 1, 0.3)
Tab3@global:i = ftgen(3, 0, 4, 2, 0.5, 2, 1, 0.25, 1, 1, 1, 1)
Tab4@global:i = ftgen(4, 0, 4, 2, 3, 2, 10, 0.25, 1, 4, 1, 4)

instr 1
  setksmps 1
  ndx:k init 1
  time:k init 1
  k1:k = metro(abs(time * 2) + 2)
  if (k1 == 1) then
  time = tab:k(ndx % 8, p4)
  event "i", 2, 0, 5, p5
  ndx = ndx + 1
  endif
endin

instr 2
  setksmps 1
  env:k = expon:k(10000, p3, 0.01)
  a1:a = oscil:a(env, p4, 1)
  outall a1 / 32768
endin
</CsInstruments>
<CsScore>
i 1 0 36 2 160
i 1 4 36 3 240
i 1 8 36 4 100
</CsScore>
</CsoundSynthesizer>
