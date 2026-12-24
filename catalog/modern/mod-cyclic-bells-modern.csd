<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-cyclic-bells-modern.csd: Cyclic Bells
// Steven Yi. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)
Tab10@global:i = ftgen(10, 0, 8, -2, 10.00, 10.01, 10.02, 10.04, 10.07, 0, 0, 0)
Tab11@global:i = ftgen(11, 0, 8, -2, 10.07, 10.00, 10.01, 10.02, 10.04, 0, 0, 0)
Tab12@global:i = ftgen(12, 0, 8, -2, 10.01, 10.02, 10.04, 10.07, 10.00, 0, 0, 0)

// cyclic bells
// author: steven yi
// released: 2004.02.03
// I had gone to East-West books in New York and while there had heard some lovely bell sounds.
// The sounds were coming from a thing in the back that had water flowing into a small basin.
// Inside the basin were a ring of fixed, different sized bells, as well as a couple of floating bells.
// As the floating bells floated around the circle they would occasionally hit the ring of bells.
// This version is based on score generation functions I had written in python, and was written
// with Csound facilities alone.
// This is meant to be performed in realtime.  The commandline I used to operate this is:
// csound -d -o dac cyclicBells.csd

g_hit_probability@global:i = 0.20

instr 1                                              // fmbell
  pch:i = p4
  pch2:i = p5
  pch = (pch < 15 ? cpspch(pch) : pch)
  pch2 = (pch2 < 15 ? cpspch(pch2) : pch2)
  pchline:k = line:k(pch, p3, pch2)
  amp:i = ampdb(p6)
  iSpace:i = p7
  envType:i = p8
  itable:i = 4
  env:k init 0
  // print ipch, ipch2
  if envType == 0 kgoto env0                         // adsr
  if envType == 1 kgoto env1                         // pyramid
  if envType == 2 kgoto env2                         // ramp
env0:
  env = adsr:k(0.3, 0.2, 0.9, 0.5)
  kgoto endEnvelope
env1:
  env = linseg:k(0, p3 * 0.5, 1, p3 * 0.5, 0)
  kgoto endEnvelope
env2:
  env = linseg:k(0, p3 - 0.1, 1, 0.1, 0)
  kgoto endEnvelope
endEnvelope:
  // insert sound generating code here
  kc1:k = 5
  kc2:k = 5
  vdepth:k = 0.005
  vrate:k = 6
  fn1:i = 1
  fn2:i = 1
  fn3:i = 1
  fn4:i = 1
  vfn:i = 1
  aout:a = fmbell(amp, pchline, kc1, kc2, vdepth, vrate, fn1, fn2, fn3, fn4, vfn)
  // panning code
  iSpace = (iSpace - 0.5) * 3.14159265359
  rtl:k = sqrt(2) / 2 * (cos(iSpace) + sin(iSpace))  // constant power panning
  rtr:k = sqrt(2) / 2 * (cos(iSpace) - sin(iSpace))  // FROM C.ROADS "CM TUTORIAL" pp460
  Left:a = aout * rtl
  Right:a = aout * rtr
  outs Left / 32768, Right / 32768
  // ga1 = ga1 + aLeft
  // ga2 = ga2 + aRight
endin

instr 2                                              // event generator
  TableNum:i = p4
  BaseAmp:i = p5
  iPan:i = p6
  kcount:k init 5 * kr
  dur:k init 4 * kr
  Hit:k init 0
  Index:k init 0
  if (kcount < dur) kgoto counterup
  Hit = rnd31:k(0.5, 0)
  Hit = Hit + 0.5
  if (Hit > g_hit_probability) kgoto nohit
  pch1:k = table:k(0, TableNum)
  pch2:k = table:k(Index, TableNum)
  amp:k = BaseAmp - (Hit * 5)
  event "i", 1, 0, 10, pch1, pch1, amp, iPan, 0
  event "i", 1, 0, 10, pch2, pch2, amp, iPan, 0
  dur = (Hit * 3) + 3
  dur = dur * kr
nohit:
  Index = Index + 1
  if (Index < 5) kgoto noZeroing
  Index = 0
noZeroing:
  kcount = 0
counterup:
  kcount = kcount + 1
endin
</CsInstruments>
<CsScore>
// center pitches = [10.00, 10.01, 10.02, 10.04, 10.07]
// left pitches = [10.07, 10.00, 10.01, 10.02, 10.04]
// right pitches = [10.01, 10.02, 10.04, 10.07, 10.00]
i 2 0   36  10    62    0
i 2 .33 36  11    64    -.2
i 2 .49 36  12    64    .2
i 1 0.0 6.0 10.00 10.00 70  0 0
e
</CsScore>
</CsoundSynthesizer>
