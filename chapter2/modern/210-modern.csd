<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 210-modern.csd: Wave-Terrain Synthesis
// Jon Christopher Nelson. From The Csound Book, chapter 2. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i    = ftgen(2, 0, 8193, 10, 1)  // sine
Ramp@global:i    = ftgen(3, 0, 8193, 7, -1, 8192, 1)  // a line from -1 to 1, the x and y index
ThirdA@global:i  = ftgen(10, 0, 8193, 10, 0, 0, 1)  // terrain: the third harmonic
Third@global:i   = ftgen(61, 0, 8193, 10, 0, 0, 1)  // terrain: the third harmonic
Complex@global:i = ftgen(62, 0, 8193, 10, 1, .43, 0, .25, .33, .11, 0, .75)  // terrain: seven harmonics
Bent1@global:i   = ftgen(63, 0, 8193, 9, 1, 1, 0, 1.5, 1, 0)  // terrain: partials 1 and 1.5
Bent2@global:i   = ftgen(64, 0, 8193, 9, 3, 1, 0, 3.5, 1, 0)  // terrain: partials 3 and 3.5

// one side of the orbit: drift across the terrain plus an oscillation, wrapped into 0 to 1
opcode Orbit(from:i, to:i, amp1:i, amp2:i, freq1:i, freq2:i, table:i):(a)
  drift:a = line(from, p3, to)
  swing:a = poscil(line:k(amp1, p3, amp2) * 0.5, line:k(freq1, p3, freq2), table)
  xout(frac(swing + 1000.5 + drift))
endop

instr 210
  amp:i = p4
  xTable:i = p19
  yTable:i = p20

  env:k = linen(amp, 0.02, p3, 0.02)
  x:a = Orbit(p5, p6, p7, p8, p9, p10, p11)
  y:a = Orbit(p12, p13, p14, p15, p16, p17, p18)
  height:a = tablei:a(x, xTable, 1) * tablei:a(y, yTable, 1)
  outall(height * env)
endin
</CsInstruments>
<CsScore>
// sine x sine: slow drift, then rising orbits
//ins  strt  dur  amp  xt1  xt2   xa1  xa2  xf1  xf2  xfn  yt1  yt2  ya1  ya2  yf1  yf2  yfn  xtab  ytab
i 210  0     5    0.6  -.5  .5    .1   .1   440  440  3    0    0    1    1    440  440  3    2     2
i 210  6     5    0.6  0    0     1    1    440  440  3    -.5  .5   .1   .1   440  440  3    2     2
s
//ins  strt  dur  amp  xt1  xt2   xa1  xa2  xf1  xf2  xfn  yt1  yt2  ya1  ya2  yf1  yf2  yfn  xtab  ytab
i 210  0     5    0.6  -.5  .5    .1   10   110  110  3    0    3    3    1    110  110  3    2     2
i 210  6     5    0.6  .25  -.25  3    1    110  110  3    -.5  .5   .1   10   110  110  3    2     2
s
// third harmonic
//ins  strt  dur  amp  xt1  xt2   xa1  xa2  xf1  xf2  xfn  yt1  yt2  ya1  ya2  yf1  yf2  yfn  xtab  ytab
i 210  0     5    0.6  -.5  .5    .1   .1   440  440  3    0    0    1    1    440  440  3    2     61
i 210  6     5    0.6  0    0     1    1    440  440  3    -.5  .5   .1   .1   440  440  3    2     61
s
//ins  strt  dur  amp  xt1  xt2   xa1  xa2  xf1  xf2  xfn  yt1  yt2  ya1  ya2  yf1  yf2  yfn  xtab  ytab
i 210  0     5    0.6  -.5  .5    .1   10   110  110  3    0    3    3    1    110  110  3    2     61
i 210  6     5    0.6  .25  -.25  3    1    110  110  3    -.5  .5   .1   10   110  110  3    2     61
s
// complex terrain
//ins  strt  dur  amp  xt1  xt2   xa1  xa2  xf1  xf2  xfn  yt1  yt2  ya1  ya2  yf1  yf2  yfn  xtab  ytab
i 210  0     5    0.6  -.5  .5    .1   .1   440  440  3    0    0    1    1    440  440  3    62    10
i 210  6     5    0.6  0    0     1    1    440  440  3    -.5  .5   .1   .1   440  440  3    62    10
s
//ins  strt  dur  amp  xt1  xt2   xa1  xa2  xf1  xf2  xfn  yt1  yt2  ya1  ya2  yf1  yf2  yfn  xtab  ytab
i 210  0     5    0.6  -.5  .5    .1   10   110  110  3    0    3    3    1    110  110  3    62    10
i 210  6     5    0.6  .25  -.25  3    1    110  110  3    -.5  .5   .1   10   110  110  3    62    10
s
// bent terrain
//ins  strt  dur  amp  xt1  xt2   xa1  xa2  xf1  xf2  xfn  yt1  yt2  ya1  ya2  yf1  yf2  yfn  xtab  ytab
i 210  0     5    0.6  -.5  .5    .1   .1   440  440  3    0    0    1    1    440  440  3    63    64
i 210  6     5    0.6  0    0     1    1    440  440  3    -.5  .5   .1   .1   440  440  3    63    64
s
//ins  strt  dur  amp  xt1  xt2   xa1  xa2  xf1  xf2  xfn  yt1  yt2  ya1  ya2  yf1  yf2  yfn  xtab  ytab
i 210  0     5    0.6  -.5  .5    .1   10   110  110  3    0    3    3    1    110  110  3    63    64
i 210  6     5    0.6  .25  -.25  3    1    110  110  3    -.5  .5   .1   10   110  110  3    63    64
</CsScore>
</CsoundSynthesizer>
