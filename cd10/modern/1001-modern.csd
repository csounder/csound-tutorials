<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1001-modern.csd: Vectorial Synthesis with Four Sounds
// Gabriel Maldonado. From The Csound Book, CD-ROM chapter 10. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i   = ftgen(1, 0, 8192, 10, 1)  // A: sine wave
Saw@global:i    = ftgen(2, 0, 8192, 10, 1, .5, .33, .25, .2, .17, .14, .125, .11, .1)  // B: sawtooth
Square@global:i = ftgen(3, 0, 8192, 10, 1, 0, .33, 0, .2, 0, .14, 0, .11)  // C: square
Bell@global:i   = ftgen(4, 0, 8192, 10, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, .7, 0, .5)  // D: high partials

instr 1001                               // the joystick moves between four sounds
  kx:k = oscili:k(0.5, p5, 1)            // the path of the joystick
  ky:k = oscili:k(0.5, p6, 1, 0.25)
  kx = kx + 0.5                          // from 0 (left) to 1 (right)
  ky = ky + 0.5                          // from 0 (bottom) to 1 (top)
  env:k = linseg:k(0, 0.3, 0.2, p3 - 0.8, 0.2, 0.5, 0)
  freq:i = cpspch(p4)
  a1:a = oscili:a(env, freq, 1)          // a: lower left
  a2:a = oscili:a(env, freq * 1.002, 2)  // b: lower right
  a3:a = oscili:a(env, freq * 0.998, 3)  // c: upper left
  a4:a = oscili:a(env, freq * 1.001, 4)  // d: upper right
  aout:a = a1 * (1 - kx) * (1 - ky) + a2 * kx * (1 - ky) + a3 * (1 - kx) * ky + a4 * kx * ky
  outall aout
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  pch   xspeed  yspeed
i 1001  0     12   7.00  .2      .13
i 1001  0     12   7.07  .2      .13
i 1001  0     12   8.03  .2      .13
</CsScore>
</CsoundSynthesizer>
