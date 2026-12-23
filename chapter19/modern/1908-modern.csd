<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1908-modern.csd: The Lorenz Attractor
// Hans Mikelson. From The Csound Book, chapter 19. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1908                                   // the Lorenz attractor
  setksmps(1)
  h:i = p11
  s:i = p8
  r:i = p9
  b:i = p10
  x:a = init(p5)
  y:a = init(p6)
  z:a = init(p7)

  // one step every ten samples, as on the CD-ROM (ksmps = 10)
  if (timeinstk() - 1) % 10 == 0 then
    dx:a = s * (y - x)
    dy:a = -x * z + r * x - y
    dz:a = x * y - b * z
    x = x + h * dx
    y = y + h * dy
    z = z + h * dz
  endif

  env:k = linseg(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)
  outch(1, x * env * p12, 2, y * env * (1 - p12))
endin
</CsInstruments>
<CsScore>
t 0 400
//ins   strt  dur  amp      x   y   z   s   r   b     h     pan
i 1908  0     1    0.01125  .6  .6  .6  30  21  2.52  .002  0
i 1908  +     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    0.027    .6  .6  .6  30  21  2.30  .012  1
i 1908  14    1    0.018    .6  .6  .6  30  21  2.00  .012  1
i 1908  +     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    <        .6  .6  .6  30  21  <     <     <
i 1908  .     .    0.045    .6  .6  .6  30  21  2.30  .002  0
</CsScore>
</CsoundSynthesizer>
