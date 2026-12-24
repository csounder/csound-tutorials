<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-sub-synth-rcb-modern.csd: A First Synth with Three Knobs
// Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr midiSynth1

  amp:i = 0.23 * p5 / 127
  cps:k = cpsmidinn(p4)

  pwR:k = 0.106457  // controller 22, .01 to .5
  pwR = port(pwR, 0.01)

  Cut:k = 2827.09   // controller 23, 80 to 4000
  Cut = port(Cut, 0.01)

  Res:k = 0.18126   // controller 24, .01 to .88
  Res = port(Res, 0.01)

  vol:k = 0.944882  // controller 21, 0 to 1
  vol = port(vol, 0.01)

  klfo:k = oscil:k(0.43, pwR)
  klfo = klfo + 0.43

  sigL:a = vco2(amp, (cps + rnd(0.3)) * 1.01, 2, klfo, 1, 0.25)
  sigR:a = vco2(amp, cps + rnd(0.3), 2, klfo, 1, 0.25)

  filtL:a = moogvcf2(sigL, (Cut + rnd(10)), Res + rnd(0.1))
  filtR:a = moogvcf2(sigR, (Cut + rnd(20)), Res + rnd(0.1))

  mixL:a = filtL + sigL
  mixR:a = filtR + sigR

  gate:k = madsr:k(0.01, 0.1, 0.7, 0.65)

  outs (mixL * gate * vol) * 0.82, (mixR * gate * vol) * 0.82

endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i "midiSynth1" 0   0.66 48 100
i "midiSynth1" 0.6 0.66 55 80
i "midiSynth1" 1.2 0.66 60 90
i "midiSynth1" 1.8 0.66 63 85
i "midiSynth1" 2.4 0.66 67 95
i "midiSynth1" 3   0.66 72 110
i "midiSynth1" 3.6 0.66 70 90
i "midiSynth1" 4.2 1.32 67 80
i "midiSynth1" 5.4 3    48 85
i "midiSynth1" 5.4 3    60 85
i "midiSynth1" 5.4 3    63 85
i "midiSynth1" 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
