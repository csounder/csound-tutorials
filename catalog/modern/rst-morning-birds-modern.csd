<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-morning-birds-modern.csd: Birds in the Morning
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

gReverb@global:a init 0

// Sparse morning chorus with songbirds
instr 1
  // Complex songbird phrase
  Rate1:k = 0.5 + rnd(0.4)
  Trig1:k = metro(Rate1)
  if Trig1 == 1 then
  Notes:i = int(4 + rnd(6))
  event "i", 10, 0, Notes * 0.12, rnd(1), Notes
  endif

  // Distant simple calls
  Rate2:k = 1.2 + rnd(0.8)
  Trig2:k = metro(Rate2)
  if Trig2 == 1 then
  event "i", 11, 0, 0.2 + rnd(0.15), rnd(1), 2800 + rnd(1200)
  endif
endin

// Melodic phrase
instr 10
  iPan:i = p4
  NumNotes:i = p5

  NoteDur:i = 0.1
  GapDur:i = 0.02
  TotalCycle:i = NoteDur + GapDur

  Phase:k = phasor:k(1 / TotalCycle)
  Gate:k = (Phase < (NoteDur / TotalCycle) ? 1 : 0)

  BaseFreq:i = 2500 + rnd(1000)
  NoteNum:k = floor(timeinsts() / TotalCycle)
  Freq:k = BaseFreq * (1 + (NoteNum % 5) * 0.15)

  Env:k = linseg:k(0, 0.01, 0.15, p3 - 0.05, 0.12, 0.04, 0)

  Sig:a = oscili:a(Env * Gate, Freq)
  aNoise:a = rand:a(0.02)
  Filt:a = butterbp(Sig + aNoise, Freq, 500)

  gReverb = gReverb + Filt * 0.3

  aL:a, aR:a pan2 Filt, iPan
  outs aL * 3.2, aR * 3.2
endin

// Simple call
instr 11
  iPan:i = p4
  Freq:i = p5

  Env:k = expseg:k(0.0001, 0.02, 0.12, p3 - 0.06, 0.08, 0.04, 0.0001)
  Sig:a = oscili:a(Env, Freq)

  gReverb = gReverb + Sig * 0.25

  aL:a, aR:a pan2 Sig, iPan
  outs aL * 3.2, aR * 3.2
endin

instr 99
  aL:a, aR:a reverbsc gReverb, gReverb, 0.85, 8000
  outs (aL * 0.5) * 3.2, (aR * 0.5) * 3.2
  clear gReverb
endin
</CsInstruments>
<CsScore>
i 1  0 15
i 99 0 15.5
e
</CsScore>
</CsoundSynthesizer>
