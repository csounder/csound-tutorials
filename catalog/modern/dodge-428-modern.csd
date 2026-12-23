<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-428-modern.csd: Waveshaped Drum
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 7, 1, 102, 0, 410, 0)
Tab3@global:i = ftgen(3, 0, 512, 9, 1, 1, 0)

instr 1
  // waveshaper drum (p145)
  i1:i = 1 / p3
  i2:i = cpspch(p4)
  // scaling factor code
  a1:a = oscili:a(p5, i1, 2)
  a2:a = oscili:a(a1, i2, 3)
  // audio code
  a3:a = linseg:a(1, 0.04, 0, p3 - 0.04, 0)
  a4:a = oscili:a(a3, i2 * 0.7071, 3)
  // inline code for transfer function:
  // f(x)=1+.841x-.707x**2-.595x**3+.5x**4+.42x**5-.354x**6-.279x**7+.25x**8+.21x**9
  a5:a = a4 * a4
  a6:a = a5 * a4
  a7:a = a5 * a5
  a8:a = a7 * a4
  a9:a = a6 * a6
  a10:a = a9 * a4
  a11:a = a10 * a4
  a12:a = a11 * a4
  a13:a = 1 + 0.841 * a4 - 0.707 * a5 - 0.595 * a6 + 0.5 * a7 + 0.42 * a8 - 0.354 * a9 - 0.297 * a10 + 0.25 * a11 + 0.21 * a12
  a14:a = a13 * a2
  outall a14
endin
</CsInstruments>
<CsScore>
f 2 0 512 7 0 16 .2 16 .38 16 .54 16 .68 16 .8 16 .9 16 .98 8 1 2 1 6 .96 64 .8313 32 .5704 80 .164
    48 .0521 44 .0159 20 .0092 64 .005 32 0

i 1 0.000 .2 6.00 .61
i 1 +     .  6.05 .61
i 1 .     .  7.00 .61
i 1 .     .  7.05 .61
i 1 .     .  8.00 .61
i 1 .     .  8.05 .61
i 1 .     .  9.00 .61
i 1 .     .  8.07 .61
i 1 .     .  8.00 .61
i 1 .     .  7.07 .61
i 1 .     .  7.00 .61
i 1 .     .  6.07 .61
i 1 .     .  6.00 .61

s
f 0 1
s

i 1 0.000 0.750 6.00 .61
i 1 0.750 0.250 6.05 .61
i 1 1.000 1.000 7.00 .61
i 1 2.000 0.200 7.05 .61
i 1 2.200 0.200 8.00 .61
i 1 2.400 0.200 8.05 .61
i 1 2.600 0.200 9.00 .61
i 1 2.800 0.200 8.07 .61
i 1 3.000 2.000 8.00 .61
i 1 5.000 0.250 7.07 .61
i 1 5.250 0.250 7.00 .61
i 1 5.500 0.250 6.07 .61
i 1 5.750 0.250 6.00 .61
</CsScore>
</CsoundSynthesizer>
