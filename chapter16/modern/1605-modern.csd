<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1605-modern.csd: A Cubic Oscillator
// John ffitch. From The Csound Book, chapter 16. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

step@global:i = init(10)                     // samples in one step. The CD-ROM used ksmps = 10

instr 1605                                   // cubic oscillator using the Duffing equation
  setksmps(1)
  h:i = p5
  e:i = p6
  a:i = p7
  env:k = linseg(0, 0.01, p4, p3 - 0.02, p4, 0.01, 0)

  // the values of the last step; the first one starts from x = 1 and y = 0
  oldx:a delayr step / sr
  oldy:a delayr step / sr
  if timeinstk() <= step then
    oldx = 1
    oldy = 0
  endif
  x:a = oldy
  y:a = oldy + h * (e * oldx * oldx * oldx - a * oldx)
  delayw(x)
  delayw(y)
  outch(1, env * x, 2, env * y)
endin
</CsInstruments>
<CsScore>
t 0 400
//ins   strt  dur  amp  h    e   a
i 1605  0     10   .9   .01  .1  100
i 1605  +     10   .9   .01  .3  100
i 1605  +     10   .9   .01  .6  100
</CsScore>
</CsoundSynthesizer>
