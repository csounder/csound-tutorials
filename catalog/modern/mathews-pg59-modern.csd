<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mathews-pg59-modern.csd: Page 59: Swells
// Max Mathews, in Csound by Jacob Joaquin. From The Csound Catalog: Mathews: The Technology of Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 512, -7, 0, 50, .999, 155, .999, 101, -.999, 155, -.999, 50, 0)  // GEN7
Tab3@global:i = ftgen(3, 0, 512, -7, .999, 512, 0)  // GEN7
Tab4@global:i = ftgen(4, 0, 512, -7, 0, 512, .999)  // GEN7

instr 3

  if1:i = p4
  if2:i = p5
  pch:i = int(cpspch(p6))

  a2:a = oscil:a(if1, 1 / p3, 3)
  a3:a = oscil:a(if2, 1 / p3, 4)
  a2 = a2 + a3
  a2 = oscil:a(a2, pch, 2, -1)
  outall a2 * 8

endin
</CsInstruments>
<CsScore>
i 3 0 2 0    .061 8.00
i 3 2 1 .061 0    8.00
e 3
</CsScore>
</CsoundSynthesizer>
