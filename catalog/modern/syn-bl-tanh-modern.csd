<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-bl-tanh-modern.csd: Two Smooth Steps Compared
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65537, -9, .5, -.59814453125, 90, 1.5, .11962890625, 90, 2.5, -.02392578125, 90, 3.5, .00244140625, 90)

instr 1
  if p5 == 2 then
  scal:i = 0.5
  else
  scal = 1
  endif
  cps:i = p4
  mainlobezero:i = 22050
  windowwidth:i = 4.5 / mainlobezero
  correct:i = 0.5 * windowwidth * cps
  ramp:a = phasor:a(-cps, correct)
  index:a = 1 / cps / windowwidth * ramp
  read:a = tablei:a(index, p5, 1)
  aout:a = read * scal - ramp + correct
  declick:a = linseg:a(0, 1 / cps, 1, p3 - 2 / cps, 1, 1 / cps, 0)
  outs declick * aout, declick * aout
endin
</CsInstruments>
<CsScore>
f 2 0 65537 "tanh" -3.14 +3.14
i 1 0 1 220  1
i 1 + 1 220  2
i 1 + 1 440  1
i 1 + 1 440  2
i 1 + 1 880  1
i 1 + 1 880  2
i 1 + 1 1760 1
i 1 + 1 1760 2
</CsScore>
</CsoundSynthesizer>
