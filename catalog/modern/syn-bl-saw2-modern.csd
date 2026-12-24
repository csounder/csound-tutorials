<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-bl-saw2-modern.csd: Sawtooth from a Smooth Step
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65537, -9, .5, -.59814453125, 90, 1.5, .11962890625, 90, 2.5, -.02392578125, 90, 3.5, .00244140625, 90)

instr 1

  cps:i = p4
  mainlobezero:i = 22050
  windowwidth:i = 4.5 / mainlobezero
  correct:i = 0.5 * windowwidth * cps
  ramp:a = phasor:a(cps, correct)
  index:a = 1 / cps / windowwidth * ramp
  read:a = tablei:a(index, 1, 1)
  aout:a = read - ramp + correct
  declick:a = linseg:a(0, 1 / cps, 1, p3 - 2 / cps, 1, 1 / cps, 0)
  outall declick * aout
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
