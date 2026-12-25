<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rcb-riff-vocoder-modern.csd: Riffs from Backward Speech
// Unknown author. From The Csound Catalog: Processing Studies. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

gcmb@global:a init 0
grvb@global:a init 0

instr 1

  dur:i = p3
  timpct:i = p4
  ipan:i = p5

  timpnt:k = line:k(0, dur, timpct * 50.01)
  timpntr:k = line:k(timpct * 50.01, dur, 0.01)

  pvbufread timpntr, "hamlet.pvc"
  ap:a = pvcross(timpnt, 1, "hamlet.pvc", 1, 0)

  ampenv:k = linseg:k(0, dur * 0.1, 1, dur * 0.8, 1, dur * 0.1, 0)

  outs ((ap * ampenv) * ipan) / 36, ((ap * ampenv) * (1 - ipan)) / 36
  gcmb = gcmb + ap * 0.6
endin

instr 11
  binp:i = p4
  igain:i = p5

  timpnt:k = line:k(4, p3, 5.32)
  lin:k = expseg:k(5, p3 * 0.2, 18, p3 * 0.4, 8, p3 * 0.2, 12, p3 * 0.2, 2)

start:
  krnd:k = rand:k(0.2)
  irnd:i = 0.2 + i(krnd)
  gap:i = irnd

  // ibin     = irnd*10 - ibinp
  bin:i = i(lin) + irnd * 10
  timout 0, gap, contin
  reinit start

contin:

  freq:k, amp:k pvread timpnt, "hamlet.pvc", bin

  sig:a = oscil:a(amp * 1500, freq, 1)
  env:k = linseg:k(0, 0.002, 1, gap - 0.004, 1, 0.002, 0)

  outs (sig * env * igain) / 36, (sig * env * igain) / 36
endin

instr 198
  dur:i = p3
  time:i = p4
  loop:i = p5

  env:k = linen:k(1, 0.01, dur, 0.01)
  acomb:a = comb(gcmb, time, loop, 0)
  outs ((acomb * env) * 0.2) / 36, ((acomb * env) * 0.8) / 36
  gcmb = 0
endin

instr 199
  dur:i = p3
  time:i = p4

  env:k = linseg:k(0, 2.5, 1, dur, 0.01)
  rev:a = nreverb(grvb, time, 0.2)
  outs ((rev * env) * 0.4) / 36, ((rev * env) * 0.6) / 36
  grvb = 0
endin
</CsInstruments>
<CsScore>
i 198 0 40 5 5
//instr start dur timpct ipan
i 1     0     25  1      .9
i .     +     15  .      .

//instr start dur  bin gain
i 11    0     25   2   .1
i .     12.5  12.5 1   .2
i .     25    15   0   .2
i .     37.5  2.5  1   .1
</CsScore>
</CsoundSynthesizer>
