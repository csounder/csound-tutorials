<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1602-modern.csd: Chorusing with a Gaussian Blur
// John ffitch. From The Csound Book, chapter 16. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine

instr 1602                                   // additive with Gaussian frequency deviation
  setksmps(8)                                // new random values 5512 times a second
  center:a = oscili(p4 / 2, 333, Sine)
  left:a = oscili(p4 / 2, 333 + gauss:k(p5), Sine)
  right:a = oscili(p4 / 2, 333 + gauss:k(p6), Sine)
  outch(1, center + left, 2, center + right)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  amp   blurL  blurR
i 1602  0     2    0.3   33     33
i 1602  +     .    0.45  33     33
i 1602  +     .    0.6   33     33
</CsScore>
</CsoundSynthesizer>
