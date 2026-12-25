<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-random-sines-modern.csd: Eighty-Four Random Sines
// Joachim Heintz and Richard Boulanger. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0
gsine@global:i = ftgen(0, 0, 2^10, 10, 1)

instr 1                     // master instrument

  ninstr:i = 84             // number of called instances
  ndx:i = 0

loop:

  amp:i = 1 / ninstr

  strt1:i = 0
  dur1:i = random:i(1, 7)
  pan1:i = random:i(0, 1)
  freq1:i = random:i(400, 2500)

  strt2:i = random:i(2, 11)
  dur2:i = random:i(0.6, 6)
  ipan2:i = random:i(0, 1)
  freq2:i = random:i(350, 1760)

  strt3:i = random:i(1, 8)
  dur3:i = random:i(0.3, 0.93)
  pan3:i = random:i(0, 1)
  freq3:i = random:i(80, 4800)

  strt4:i = random:i(3, 8)
  dur4:i = random:i(0.1, 0.33)
  pan4:i = random:i(0, 1)
  freq4:i = random:i(400, 2800)

  strt5:i = random:i(2, 6)
  dur5:i = random:i(0.2, 6)
  pan5:i = random:i(0, 1)
  freq5:i = random:i(50, 200)

  event_i "i", 10, strt1, dur1, amp, freq1, pan1
  event_i "i", 10, strt2, dur2, amp, freq2, ipan2
  event_i "i", 10, strt3, dur3, amp * 4, freq3, pan3
  event_i "i", 10, strt4, dur4, amp * 3, freq4, pan4
  event_i "i", 10, strt5, dur5, amp * 2, freq5, pan5

  loop_lt ndx, 1, ninstr, loop

endin

instr 10
  val:i = 6.31              // ranges of .1 to 6 are nice
  transp:i = rnd(val)
  // print itransp
  // print p3, p4, p5, p6
  shape1:i = int(rnd(6))
  shape2:i = -1 * (int(rnd(6)))
  // print ishape1, ishape2
  ipeak:i = random:i(0, 1)  // where is the envelope peak
  sig:a = poscil3:a(p4, p5 * transp, gsine)
  env:a = transeg:a(0, p3 * ipeak, shape1, 1, p3 - p3 * ipeak, shape2, 0)
  aL:a, aR:a pan2 sig * env, p6
  outs aL * 3.1, aR * 3.1

endin
</CsInstruments>
<CsScore>
i 1 0 20
e
</CsScore>
</CsoundSynthesizer>
