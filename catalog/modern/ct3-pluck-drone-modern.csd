<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-pluck-drone-modern.csd: A Drone of Plucks
// White. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// pluck.orc

// p6           =         amp

instr 1
  i1:i = cpspch(p5)
  k1:k = i1

reset:
  timout 0, 0.1, contin
  reinit reset
contin:
  k2:k = linen:k(p6, 0.05, p3, p3 - 0.05)  // p6 is amp and filter freq.
  rireturn

  k3:k = linen:k(p6, 0.05, p3, p3 - 0.05)  // p6 is amp and filter freq.

  a1:a = pluck(k2, k1, i1, 0, 1)
  a2:a = tone(a1, k3)

  outs a1, a1
endin
</CsInstruments>
<CsScore>
i 1 0 2 0 5.00 .879

e
</CsScore>
</CsoundSynthesizer>
