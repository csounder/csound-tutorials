<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-logistic-modern.csd: From Chaos to a Tone
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)
Tab2@global:i = ftgen(2, 0, 2048, 10, 1)

instr 1
  // logistic curve applied to sound generation
  p3 = 2 * p3
  ipitch:i = cpspch(p4)
  att:i = 0.08                              // attack as percentage (%1) of table with chaotic behaviour
  size:i = ftlen(1)
  ndx:k init 0
  kx2:k init 0.01
  dur:i = size / sr
  chaos:i = 3.5699456                       // limit between periodic and chaotic behaviour
  ku:k = linseg:k(4, att * dur, chaos, dur * (1 - att), 3)

fill:
  if ndx > size kgoto contin

  kx:k = kx2
  kx2 = ku * kx * (1 - kx)                  // simple logistic (may) curve
  tablew (kx2 - 0.65), ndx, 1
  ndx = ndx + 1

contin:
  if ndx < size kgoto done
  phase:a = line:a(0, 1000 / ipitch, size)  // not tuned yet!...
  sig:a = tablei:a(phase, 1)                // <- you«ll get triangle waves at the end
  outall 0.61 * (sig)

done:
endin
</CsInstruments>
<CsScore>
i 1 0 1 6.08
i 1 3 2 6.08
i 1 7 5 6.08
</CsScore>
</CsoundSynthesizer>
