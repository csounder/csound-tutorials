<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-jitter2-modern.csd: Three Jitters in One
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  totamp:k init p4
  amp1:k init 0.5
  cps1:k init 10
  amp2:k init 0.5
  cps2:k init 2
  amp3:k init 0.5
  cps3:k init 3

  kj2:k = jitter2(totamp, amp1, cps1, amp2, cps2, amp3, cps3)
  aout:a = pluck(1, 200 + kj2, 1000, 0, 1)
  aout = dcblock(aout)
  outs aout * 0.86, aout * 0.86

endin
</CsInstruments>
<CsScore>
i 1 0  15 2  // a bit jitter
i 1 8  15 10  // some more
i 1 16 15 20  // lots more
e
</CsScore>
</CsoundSynthesizer>
