<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-wolf-modern.csd: A Ghost Wails
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

gReverb@global:a init 0

// Wolf howling
instr 1
  // Very sparse wolf calls
  Rate:k = 0.15 + rnd(0.1)
  Trig:k = metro(Rate)

  if Trig == 1 then
  event "i", 2, rnd(1), 2 + rnd(2), rnd(1)
  endif
endin

// Wolf howl
instr 2
  iPan:i = p4

  // Rising and falling howl
  BaseFreq:i = 250 + rnd(100)
  Freq:k = linseg:k(BaseFreq, p3 * 0.3, BaseFreq * 1.6, p3 * 0.5, BaseFreq * 1.4, p3 * 0.2, BaseFreq * 0.9)

  // Vibrato
  Vib:k = lfo:k(8, 5 + rnd(2))
  FreqMod:k = Freq + Vib

  Env:k = linseg:k(0, 0.2, 0.12, p3 - 0.6, 0.15, 0.4, 0)

  Osc1:a = oscili:a(Env, FreqMod)
  Osc2:a = oscili:a(Env * 0.5, FreqMod * 2.01)
  aNoise:a = rand:a(0.02)

  Mix:a = Osc1 + Osc2 + aNoise
  Filt:a = butterbp(Mix, FreqMod, 300)

  gReverb = gReverb + Filt * 0.5

  aL:a, aR:a pan2 Filt, iPan
  outs aL * 2.6, aR * 2.6
endin

instr 99
  aL:a, aR:a reverbsc gReverb, gReverb, 0.92, 9000
  outs (aL * 0.65) * 2.6, (aR * 0.65) * 2.6
  clear gReverb
endin
</CsInstruments>
<CsScore>
i 1  0 15
i 99 0 16.5
e
</CsScore>
</CsoundSynthesizer>
