<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ppl-perpetuum-modern.csd: Perpetuum
// Joachim Heintz. From The Csound Catalog: Dr.B's Models: Friends and Colleagues. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

instr 1999  // the end
  event_i "e", 0, 36
endin

instr Perpetuum_Sinus_1

  schedule "Perpetuum_Sinus_1", 3, 2

  Sinus:a = poscil:a(0.2, 400)
  outs Sinus, Sinus

endin

// schedule "Perpetuum_Sinus_1", 0, 2

instr Perpetuum_Sinus_2

  iStart:i = random:i(1, 5)
  Dur:i = random:i(1, 5)
  schedule "Perpetuum_Sinus_2", iStart, Dur

  Sinus:a = poscil:a(0.2, 400)
  outs Sinus, Sinus

endin

// schedule "Perpetuum_Sinus_2", 0, 3

instr Perpetuum_Sinus_3

  iStart:i = random:i(1 / 3, 3)
  Dur:i = random:i(1, 7)
  schedule "Perpetuum_Sinus_3", iStart, Dur

  iDb:i = random:i(-30, -6)
  Amp:i = ampdb(iDb)
  Env:a = transeg:a(Amp, p3, -3, 0)
  Sinus:a = poscil:a(Env, random:i(400, 800))
  outs Sinus, Sinus

endin

// schedule "Perpetuum_Sinus_3", 0, 2

instr Perpetuum_Sinus_4

  iStart:i = random:i(1 / 3, 2)
  Dur:i = random:i(1, 7)
  schedule "Perpetuum_Sinus_4", iStart, Dur

  iDb:i = random:i(-30, -6)
  Amp:i = ampdb(iDb)
  Env:a = transeg:a(Amp, p3, -3, 0)
  MidiNote:i = random:i(55, 77)
  Sinus:a = poscil:a(Env, mtof(MidiNote))
  outs Sinus, Sinus

endin

// schedule "Perpetuum_Sinus_4", 0, 3

instr Perpetuum_Sinus_5

  PreviousNote:i = p4
  Deviation:i = random:i(-3, 3)
  ThisNote:i = PreviousNote + Deviation

  iDb:i = random:i(-30, -6)
  Amp:i = ampdb(iDb)
  Env:a = transeg:a(Amp, p3, -3, 0)
  Sinus:a = poscil:a(Env, mtof(ThisNote))
  outs Sinus, Sinus

  iStart:i = random:i(1 / 3, 2)
  Dur:i = random:i(1, 7)
  schedule "Perpetuum_Sinus_5", iStart, Dur, ThisNote

endin

// schedule "Perpetuum_Sinus_5", 0, 3, 70

instr Perpetuum_Sinus_6
  // wie vorige version aber mit funktionaler schreibweise

  ThisNote:i = p4 + random:i(-3, 3)

  Env:a = transeg:a(ampdb(random:i(-30, -6)), p3, -3, 0)
  Sinus:a = poscil:a(Env, cpsmidinn(ThisNote))
  outs Sinus, Sinus

  schedule("Perpetuum_Sinus_6", random:i(1 / 3, 2), random:i(1, 7), ThisNote)

endin

schedule("Perpetuum_Sinus_6", 0, 3, 70)
</CsInstruments>
<CsScore>
i 1999 0 36  // stops after 36 seconds
</CsScore>
</CsoundSynthesizer>
