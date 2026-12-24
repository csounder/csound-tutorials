<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-bl-sawsimple-modern.csd: Sawtooth from a Smooth Step, Shorter
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65537, -9, .5, -1.1962890625, 90, 1.5, .2392578125, 90, 2.5, -.0478515625, 90, 3.5, .0048828125, 90)

instr 1
  cps:i = p4
  mainlobezero:i = 22050
  ramp:a = phasor:a(cps)
  scaledramp:a = 2 * ramp - 1
  index:a = 0.5 * mainlobezero / 4.5 / cps * scaledramp
  read:a = tablei:a(index, 1, 1, 0.5)
  aout:a = read - scaledramp
  declick:a = linseg:a(0, 1 / cps, 1, p3 - 2 / cps, 1, 1 / cps, 0)
  outall (declick * aout) * 0.88
endin
</CsInstruments>
<CsScore>
i 1 0 1 220
i 1 1 1 440
i 1 2 1 880
i 1 3 1 1760
e
</CsScore>
</CsoundSynthesizer>
