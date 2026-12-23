<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// comajuncosas-iteratedsine-modern.csd: Synthesis by Iterated Functions
// Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1

  // synthesis by functional iterations
  // instrument based on an article by di scipio & prignano
  // journal of new music research, vol.25 (1996), pp. 31-46
  // coded to csound by josep m comajuncosas / 1998

  kcount:k = 0                                        // counter for iterations. Keep inb small to reduce processing time!
  freq:i = cpspch(p4)
  inb:i = p5
  ir1:i = p6
  irf:i = p7
  ix1:i = p8
  ixf:i = p9
  maxvol:i = 10000                                    // you´d better normalize it for r>3.14

  renv:a = linseg:a(0, 0.01, 1, p3 - 0.11, 0.6, 0.1, 0)
  osc:a = oscili:a(1, freq, 1)
  osc = (1 + osc) / 2
  ar:a = ir1 + (irf - ir1) * renv * osc               // cyclic ar to get an arbitrary pitched wave

  vibosc:a = oscili:a(1, 5, 1)
  vibosc = (1 + vibosc) / 2
  xenvibr:a = linseg:a(0, 0.5, 0, 0.5, 1, p3 - 1, 1)  // timbral modulation by changing initial conditions
  ax:a = ix1 + (ixf - ix1) * xenvibr * vibosc

iter:
  ax = sin(ar * ax)                                   // doesn´t really matter the function used... try others as well!
  kcount = kcount + 1
  if kcount < inb goto iter
out:
  outall 0.61 * ax * renv - 0.305
endin
</CsInstruments>
<CsScore>
t 0 250
//           freq    niter  r0   rf    x0     xf
i 1 0 1  7.00 1  .1  1   .1  .2
i 1 + .  7.07 2  <   <   <   <
i 1 + .  7.10 3  <   <   <   <
i 1 + .  8.02 4  <   <   <   <
i 1 + .  8.06 5  <   <   <   <
i 1 + .  8.09 6  <   <   <   <
i 1 + .  9.01 7  <   <   <   <
i 1 + .  8.06 8  1   3.2 .2  .8
i 1 + .  8.03 7  <   <   <   <
i 1 + .  7.11 6  <   <   <   <
i 1 + .  7.07 5  <   <   <   <
i 1 + .  7.04 4  <   <   <   <
i 1 + .  7.00 3  <   <   <   <
i 1 + .  6.00 2  2.5 3.5 .01 1
i 1 + .  7.00 4  .1  1   .1  .2
i 1 + .  7.07 5  <   <   <   <
i 1 + .  7.10 6  <   <   <   <
i 1 + .  8.02 7  <   <   <   <
i 1 + .  8.06 8  <   <   <   <
i 1 + .  8.09 9  <   <   <   <
i 1 + .  9.01 10 <   <   <   <
i 1 + .  8.06 11 1   3.2 .2  .8
i 1 + .  8.03 10 <   <   <   <
i 1 + .  7.11 9  <   <   <   <
i 1 + .  7.07 8  <   <   <   <
i 1 + .  7.04 7  <   <   <   <
i 1 + .  7.00 6  <   <   <   <
i 1 + 10 8.00 5  2.5 3.5 .01 1
e
</CsScore>
</CsoundSynthesizer>
