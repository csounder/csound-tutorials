<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-breath-fm-modern.csd: Breath in an FM Tone
// René Nyffenegger. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)

instr 1
  len:i = p3
  envamp:i = p4
  freq:i = p5

  rnd_amp:k = linseg:k(0, len * 0.6, envamp * 2, len * 0.4, 0)
  rnd_frq:k = linen:k(envamp, 0.05 * len, len, len * 0.3)
  anoise:a = randi:a(rnd_amp, rnd_frq)
  osc:a = oscil:a(anoise, freq, 1)
  osc2:a = reson(osc, freq / 30, 100, 2)
  outs osc2 / 32768, osc2 / 32768
endin
</CsInstruments>
<CsScore>
t0 24

i 1 0 1 3500 500
i 1 1 1 3500 1500
i 1 2 1 3500 500
i 1 3 1 3500 1500

i 1 4 1 1700 200
i 1 5 1 1700 800
i 1 6 1 1700 200
i 1 7 1 1700 800

i 1 8  1 800 100
i 1 9  1 800 750
i 1 10 1 800 100
i 1 11 1 800 750
</CsScore>
</CsoundSynthesizer>
