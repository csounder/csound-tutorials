<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-loop-of-harmonics-modern.csd: A Loop of Bent Harmonics
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0
instr 1
  num:i = 1
loop:
  dur:i = random:i(5, 10)
  randdev:i = random:i(-num / 10, num / 10)
  event_i "i", 2, 0, dur, (num + randdev) * 55
  loop_lt num, 1, 11, loop
endin

instr 2
  asin:a = oscils(0dbfs / 10, p4, 0)
  aout:a = linen:a(asin, p3 / 2, p3, p3 / 2)
  outall aout
endin
</CsInstruments>
<CsScore>
i 1 0 .1
e
</CsScore>
</CsoundSynthesizer>
