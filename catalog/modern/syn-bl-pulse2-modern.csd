<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-bl-pulse2-modern.csd: Pulse Wave from a Smooth Step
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
  dutycycle:i = 0.25
  ramp1:a = phasor:a(cps)
  ramp2:a = phasor:a(cps, dutycycle)
  factor:i = 1 / cps / windowwidth
  index1:a = factor * ramp1
  index2:a = factor * ramp2
  read1:a = tablei:a(index1, 1, 1)
  read2:a = tablei:a(index2, 1, 1)
  aout:a = read1 - ramp1 - read2 + ramp2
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
