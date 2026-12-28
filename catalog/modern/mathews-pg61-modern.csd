<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mathews-pg61-modern.csd: Page 61: From One Timbre to Another
// Max Mathews, in Csound by Jacob Joaquin. From The Csound Catalog: Mathews: The Technology of Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, -7, 0, 50, .999, 155, .999, 101, -.999, 155, -.999, 50, 0)  // GEN7
Tab2@global:i = ftgen(2, 0, 512, -7, 0, 128, .999, 256, -.999, 128, 0)  // GEN7
Tab3@global:i = ftgen(3, 0, 512, -7, .999, 512, 0)  // GEN7
Tab4@global:i = ftgen(4, 0, 512, -7, 0, 512, .999)
Tab5@global:i = ftgen(5, 0, 512, -10, .999)

instr 3

  if1:i = p4
  if2:i = p5
  pch:i = int(cpspch(p6))
  vib:i = p7
  vib2:i = p8
  amt:i = p9

  a2:a = oscil:a(if1, 1 / p3, 3)
  a3:a = oscil:a(if2, 1 / p3, 4)
  a2 = a2 + a3
  a3 = (a2 * -1) + 1
  a4:a = pch * amt
  a4 = oscil:a(a4, vib, 5)
  a4 = pch + a4
  a5:a = a4 + vib2
  a5 = oscil:a(a3, a5, 2, -1)
  a4 = oscil:a(a2, a4, 1, -1)
  a4 = (a4 + a5) * 0.5
  outall a4 * 0.212 * 8

endin
</CsInstruments>
<CsScore>
// NOTE
// No original note list exists for this example.
// I used a modified version of the one found in
// pg59.csd.
i 3 0 2 0 1 8.00 7.8277 4.109 .01
i 3 2 1 1 0 8.00 7.8277 4.109 .01
// e 3
</CsScore>
</CsoundSynthesizer>
