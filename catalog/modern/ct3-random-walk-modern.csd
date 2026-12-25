<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-random-walk-modern.csd: Random Walk
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode RandomWalkA(step:k, imin:i, imax:i, iseed:i):a
  setksmps 1
  k1:k init (imin + imax) * 0.5
  k2:k = rnd31:k(step, 0, iseed)
  k1 = mirror:k(k1 + k2, imin, imax)
  aout:a = upsamp(k1)
  xout aout
endop

opcode RandomWalkK(step:k, imin:i, imax:i, iseed:i):k
  k1:k init (imin + imax) * 0.5
  k2:k = rnd31:k(step, 0, iseed)
  k1 = mirror:k(k1 + k2, imin, imax)
  xout k1
endop

instr 1

  foo:a = RandomWalkA(200, -10000, 10000, 0)
  outall foo / 11703

endin
</CsInstruments>
<CsScore>
t 0 60
i 1 0 5
e
</CsScore>
</CsoundSynthesizer>
