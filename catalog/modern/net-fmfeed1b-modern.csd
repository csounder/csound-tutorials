<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-fmfeed1b-modern.csd: FM Pair with Feedback
// Unknown author. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

// Dx7 FMPair with Feedback on Op2

instr 1

  dur:i = p3
  amp:i = p4
  carfreq:i = p5
  modfreq:i = p6
  feed:i = p7 / (2 * 3.14159)                         // dev in radians

  k1gatec:k = linseg:k(0, p3 * 0.1, 1, p3 * 0.9, 0)
  k2gatem:k = linseg:k(0, p3 * 0.1, 1, p3 * 0.7, 1, p3 * 0.2, 0)

  a2sig:a init 0                                      // initialize for feedback
  a2phs:a = phasor:a(modfreq)                         // ops to be modulated must use phase...
  a2sig = tablei:a(a2phs + a2sig * feed, 1, 1, 0, 1)  // ...modulation, not FM!
  a2sig = a2sig * k2gatem

  a1phs:a = phasor:a(carfreq)
  a1sig:a = tablei:a(a1phs + a2sig, 1, 1, 0, 1)
  a1sig = a1sig * k1gatec

  outall a1sig * amp
endin
</CsInstruments>
<CsScore>
// Dx7Feed.sco SimpleFM Pair with Feedback

i 1 0 5 .458 440 440 7
s
i 1 0 5 .458 440 440 5
s
i 1 0 5 .458 440 440 3
s
i 1 0 5 .458 440 440 1
s
i 1 0 5 .458 440 440 0
s
i 1 0 5 .458 440 440 .7
s
i 1 0 5 .458 440 440 .5
s
i 1 0 5 .458 440 440 .3
s
i 1 0 5 .458 440 440 .1
s
i 1 0 5 .458 440 440 .05
e
</CsScore>
</CsoundSynthesizer>
