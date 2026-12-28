<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-crowd-mumble-modern.csd: Voices in the Next Room
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

gReverb@global:a init 0

// Distant mumbling - indistinct background voices
instr 1
  // Continuous low-level voice texture
  aNoise:a = rand:a(0.12)

  // Slow evolving formants
  FormMod1:k = lfo:k(1, 0.5)
  FormMod2:k = lfo:k(1, 0.9)

  Form1:a = butterbp(aNoise, 400 + FormMod1 * 100, 180)
  Form2:a = butterbp(aNoise, 900 + FormMod2 * 200, 350)
  Low:a = tone(aNoise, 300)

  Base:a = (Form1 + Form2 * 0.6 + Low * 0.5) * 0.25

  // Occasional mumbled syllables
  SyllableRate:k = 2 + rnd(1.5)
  Trig:k = metro(SyllableRate)
  if Trig == 1 then
  event "i", 2, 0, 0.15 + rnd(0.25), rnd(1)
  endif

  gReverb = gReverb + Base * 0.3

  outs Base * 16, Base * 16
endin

// Mumbled syllable
instr 2
  iPan:i = p4

  // Low unclear pitch
  iPitch:i = 100 + rnd(120)
  PitchMod:k = lfo:k(15, 8)

  Env:k = expseg:k(0.0001, 0.03, 0.1, p3 - 0.08, 0.06, 0.05, 0.0001)

  Osc:a = oscili:a(Env, iPitch + PitchMod)
  aNoise:a = rand:a(0.06)

  Mix:a = Osc + aNoise

  // Muffled formants
  Form1:a = butterbp(Mix, 500 + rnd(150), 200)
  Form2:a = butterbp(Mix, 1100 + rnd(300), 400)
  Low:a = tone(Mix, 350)

  Mumble:a = (Form1 + Form2 * 0.5 + Low * 0.7) * 0.6

  gReverb = gReverb + Mumble * 0.35

  aL:a, aR:a pan2 Mumble, iPan
  outs aL * 16, aR * 16
endin

instr 99
  aL:a, aR:a reverbsc gReverb, gReverb, 0.8, 5000
  outs (aL * 0.5) * 16, (aR * 0.5) * 16
  clear gReverb
endin
</CsInstruments>
<CsScore>
i 1  0 15
i 99 0 15.5
e
</CsScore>
</CsoundSynthesizer>
