<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-01d01-different-seed-modern.csd: The Same Dice, the Same Tune
// Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr generate
  // get seed: 0 = seeding from system clock
  // otherwise = fixed seed
  seed p4
  // generate four notes to be played from subinstrument
  NoteCount:i = 0
  until NoteCount == 4 do
  Freq:i = random:i(400, 800)
  event_i "i", "play", NoteCount, 2, Freq
  NoteCount += 1  // increase note count
  enduntil
endin

instr play
  Freq:i = p4
  Imp:a = mpulse(0.5, p3)
  aMode:a = mode(Imp, Freq, 1000)
  Env:a = linen:a(aMode, 0.01, p3, p3 - 0.01)
  outs Env * 3.1, Env * 3.1
endin
</CsInstruments>
<CsScore>
// repeat three times with fixed seed
r 3
i "generate" 0 2 1
// repeat three times with seed from the system clock
r 3
i "generate" 0 1 0
</CsScore>
</CsoundSynthesizer>
