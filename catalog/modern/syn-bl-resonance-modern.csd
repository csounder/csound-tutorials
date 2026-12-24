<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-bl-resonance-modern.csd: Resonance Sweep Without a Filter
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65537, -9, .5, -.59814453125, 90, 1.5, .11962890625, 90, 2.5, -.02392578125, 90, 3.5, .00244140625, 90)

instr 1
  setksmps 1

  feedback:a init 0

  cps:i = p4
  sweep:a = expsega(1, 2, 0.5)
  mainlobezero:a = 4.5 * cps + sweep * (22050 - 4.5 * cps)
  windowwidth:a = 4.5 / mainlobezero
  icorrect:i = 0.5 * 4.5 / 22050
  acorrect:a = 0.5 * windowwidth * cps
  ramp:a = phasor:a(cps, icorrect)
  index:a = 1 / cps / windowwidth * ramp
  read:a = tablei:a(index, 1, 1)
  declick:a = linseg:a(0, 1 / cps, 1, p3 - 2 / cps, 1, 1 / cps, 0)
  aout:a = declick * (read - ramp + acorrect - 0.875 * feedback)
  feedback = vdelay(aout, 1000 / mainlobezero, 1000 / cps)
  outall declick * aout
endin
</CsInstruments>
<CsScore>
i 1 0 16 55
e
</CsScore>
</CsoundSynthesizer>
