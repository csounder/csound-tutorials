<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hrt-ten-sines-modern.csd: Ten Sines from One Event
// Unknown author. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0
gsine@global:i = ftgen(0, 0, 2^10, 10, 1)

instr 1                     // master instrument

  ninstr:i = 10             // number of called instances
  ndx:i = 0
loop:
  ipan:i = random:i(0, 1)
  freq:i = random:i(100, 1000)
  amp:i = 1 / ninstr
  event_i "i", 10, 0, p3, amp, freq, ipan
  loop_lt ndx, 1, ninstr, loop

endin

instr 10

  ipeak:i = random:i(0, 1)  // where is the envelope peak
  sig:a = poscil3:a(p4, p5, gsine)
  env:a = transeg:a(0, p3 * ipeak, 6, 1, p3 - p3 * ipeak, -6, 0)
  aL:a, aR:a pan2 sig * env, p6
  outs aL * 3.1, aR * 3.1

endin
</CsInstruments>
<CsScore>
i 1 0  10
i 1 8  10
i 1 16 15
e
</CsScore>
</CsoundSynthesizer>
