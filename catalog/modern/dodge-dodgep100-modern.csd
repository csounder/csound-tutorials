<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-dodgep100-modern.csd: Risset: Noise Bands from Inharmonique
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab5@global:i = ftgen(5, 0, 512, 7, 0, 46, .166, 31, 1.0, 46, .22, 46, 1.0, 23, .38, 10, 1.0, 10, .5, 31, 1.0, 62, .5, 118, .25, 89, 0)
Tab7@global:i = ftgen(7, 0, 512, 7, 1.0, 139, 1.0, 46, .55, 93, .55, 46, .5, 46, .5, 15, .27, 127, .27)
Tab8@global:i = ftgen(8, 0, 512, 7, 1.0, 201, 1.0, 311, .25)

// this is the instrument from dodge&jerse p.100, risset's inharmonique

instr 1
  a1:a = oscil:a(1, 1 / p3, 5)

  // p3 duration

  a2:a = ampdbfs(p4) * a1

  // p4 peak amplitude

  a3:a = oscil:a(100, 1 / p3, 7)
  a4:a = randh:a(1, a3)
  a5:a = 0.2 * a1
  a6:a = a5 * a4
  a7:a = 1 + a6
  a8:a = a7 * p5

  // p5 bandwidth

  a9:a = randi:a(a2, a8)

  a10:a = a4 * 0.2
  a11:a = 1 + a10
  a12:a = oscil:a(p6, 1 / p3, 8)

  // p6 center freq

  a13:a = a12 * a11
  a14:a = oscil:a(a9, a13, 1)
  outall a14
endin
</CsInstruments>
<CsScore>
Score for inharmonique (Dodge & Jerse p.100)

i 1 0 3 -10 10 500
i 1 3 3 0   50 1000

e
</CsScore>
</CsoundSynthesizer>
