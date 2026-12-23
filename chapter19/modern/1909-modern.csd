<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1909-modern.csd: The Rossler Attractor
// Hans Mikelson. From The Csound Book, chapter 19. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine

instr 1909                                   // the Rossler attractor
  setksmps(1)
  h:i = p5
  b:i = p6
  c:i = p7
  x:a = init(0)
  y:a = init(0)
  z:a = init(0)

  drift:a = 0.3 + oscil:a(1/7, .5, Sine)        // one of the constants moves slowly
  // one step every ten samples, as on the CD-ROM (ksmps = 10)
  if (timeinstk() - 1) % 10 == 0 then
    dx:a = -y - z
    dy:a = x + drift * y
    dz:a = b + x * z - c * z
    x = x + h * dx
    y = y + h * dy
    z = z + h * dz
  endif

  env:k = linseg(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)
  outch(1, x * env * p8, 2, y * env * (1 - p8))
endin
</CsInstruments>
<CsScore>
t 0 400
//ins   strt  dur  amp    h    b    c    pan
i 1909  0     1    0.06   .04  4    4    1
i 1909  +     1    <      .06  4    4    <
i 1909  .     1    <      .08  4    4    <
i 1909  .     1    <      .10  4    4    <
i 1909  .     1    <      .12  4    4    <
i 1909  .     1    <      .14  4    4    <
i 1909  .     1    <      .16  4    4    <
i 1909  .     1    0.165  .18  4    4    0
i 1909  .     1    0.06   .14  4    4    1
i 1909  .     1    0.075  .16  4    4    <
i 1909  .     1    0.09   .18  4    4    <
i 1909  .     1    0.105  .20  4    4    <
i 1909  .     1    0.12   .22  4    4    <
i 1909  .     1    0.135  .24  4    4    <
i 1909  .     1    0.15   .26  4    4    <
i 1909  .     1    0.165  .28  4    4    0
i 1909  .     1    0.09   .26  4.0  4    .8
i 1909  .     1    0.084  .30  4.0  4    .1
i 1909  .     1    0.078  .26  3.8  4    .9
i 1909  .     1    0.072  .32  4.0  4    .6
i 1909  .     1    0.066  .26  3.6  4    .2
i 1909  .     1    0.06   .30  4.0  3.8  .8
i 1909  .     1    0.054  .26  3.4  4    .3
i 1909  .     1    0.048  .32  4.0  4    .4
i 1909  .     1    0.042  .26  3.2  4    .9
i 1909  .     1    0.036  .30  4.0  4    .1
i 1909  .     1    0.102  .26  3.8  4    1
i 1909  .     1    0.096  .20  3.7  4    <
i 1909  .     1    0.09   .26  3.6  4    <
i 1909  .     1    0.084  .20  3.5  4    <
i 1909  .     1    0.078  .26  3.4  4    0
i 1909  .     1    0.072  .20  3.2  3.8  <
i 1909  .     1    0.06   .26  3.1  3.6  <
i 1909  .     1    0.048  .20  3.0  4    <
i 1909  .     1    0.036  .26  2.9  4    1
i 1909  .     1    0.024  .20  3.0  3.9  <
i 1909  .     1    0.018  .20  3.0  3.8  <
i 1909  .     1    0.012  .20  3.0  3.7  <
i 1909  .     1    0.006  .20  3.0  3.6  <
i 1909  .     1    0.003  .20  3.0  3.5  .5
</CsScore>
</CsoundSynthesizer>
