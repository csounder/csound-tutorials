<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// risset-song-modern.csd: Gong-like Chord
// after Jean-Claude Risset. From The Csound Catalog: Risset Catalog. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 513, 5, 1, 512, .0078)
Tab2@global:i = ftgen(2, 0, 512, 9, 1, 1, 0)

// risset "song" #420

instr 1

  i1:i = 1 / p3

  i2:i = p4
  i3:i = p4 * 1.146
  i4:i = p4 * 1.6
  i5:i = p4 * 2.52  // spectrum points
  i6:i = p4 * 1.42
  i7:i = p4 * 2.79
  i8:i = p4 * 3.385

  k1:k = oscil:k(p5, i1, 1)
  k2:k = oscil:k(p6, i1, 1)
  k3:k = oscil:k(p7, i1, 1)
  k4:k = oscil:k(p8, i1, 1)
  k5:k = oscil:k(p9, i1, 1)
  k6:k = oscil:k(p10, i1, 1)
  k7:k = oscil:k(p11, i1, 1)

  a1:a = oscili:a(k1, i2, 2)
  a2:a = oscili:a(k2, i3, 2)
  a3:a = oscili:a(k3, i4, 2)
  a4:a = oscili:a(k4, i4, 2)
  a5:a = oscili:a(k5, i6, 2)
  a6:a = oscili:a(k6, i7, 2)
  a7:a = oscili:a(k7, i8, 2)

  outall a1 + a2 + a3 + a4 + a5 + a6 + a7
endin
</CsInstruments>
<CsScore>
// Risset "song" #420

f 0 1
s
i 1 0 2.5 125 .0778 .0648 .0519 .0778 .0259 .0389 .0259
i 1 . .   50
i 1 . .   210
i 1 . .   290
end
</CsScore>
</CsoundSynthesizer>
