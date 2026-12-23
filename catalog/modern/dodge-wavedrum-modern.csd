<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// dodge-wavedrum-modern.csd: Waveshaped Drum, Another Score
// Charles Dodge and Thomas Jerse. From The Csound Catalog: Dodge and Jerse: Computer Music. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 9, 1, 1, 0)

// figure 4.30
// waveshaper drum

instr 1
  i2:i = cpspch(p4)
  // scaling factor code
  a1:a = linseg:a(0, 0.01, 0.5, 0.03, 0.5, 0.02, 0.7, p3 - 0.21, 0.7, 0.15, 1)
  // audio code
  a2:a = linseg:a(0, 0.04, 1, 0.02, 0.7, p3 - 0.23, 0.6, 0.15, 0)
  a4:a = oscili:a(a2, p4, 1)
  // in line code for transfer function:
  // f(x)         =         .03667*x^12+.02791*x^11-.09983*x^10-.07557*x^9+.11342*x^8+.08414*x^7
  // .06547*x^6-.02972*x^5+.06308*x^4+.02060*x^3-.00508*x^2+.03052*x
  a5:a = a4 * a4
  a6:a = a5 * a4
  a7:a = a5 * a5
  a8:a = a7 * a4
  a9:a = a6 * a6
  a10:a = a9 * a4
  a11:a = a10 * a4
  a12:a = a11 * a4
  a14:a = a12 * a5  // x^11
  a13:a = 20.48 * a14 - 43.52 * a12 + 12.8 * a11 + 40.32 * a10 - 16 * a9 - 17.44 * a8 + 7.2 * a7 + 3.6 * a6
  a13 = -1.8 * a5 - 1.27 * a4 - 0.3 + a13
  a1 = a13 * a1 * p5
  outall a1 / 32768
endin
</CsInstruments>
<CsScore>
i 1 0.000 0.500 6.05 15000
i 1 0.500 0.250 6.02 15000
i 1 0.750 1.000 6.04 15000
i 1 1.750 0.250 7.01 15000
i 1 2.000 0.250 7.09 15000
i 1 2.250 0.250 7.01 15000
i 1 2.500 0.250 7.04 15000
i 1 2.750 2.000 8.03 15000
i 1 4.750 0.500 9.08 15000
i 1 5.250 0.500 9.05 15000
i 1 5.750 0.500 9.05 15000
i 1 6.250 0.500 6.11 15000
i 1 6.750 0.250 6.07 15000
i 1 7.000 1.000 6.04 15000
</CsScore>
</CsoundSynthesizer>
