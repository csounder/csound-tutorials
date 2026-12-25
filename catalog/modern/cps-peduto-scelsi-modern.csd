<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-peduto-scelsi-modern.csd: csScelsi
// Alfonso Peduto. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr   =   44100
// ksmps   =   32

wave:i = ftgen(1, 0, 4096, 10, 1, 0.5, 0.33, 0.25, 0.0, 0.1, 0.1, 0.1)

gsendL@global:a init 0
gsendR@global:a init 0

alwayson "reverber"
alwayson "generate1"
alwayson "generate2"
alwayson "generate3"
alwayson "generate4"

seed 0

// 3-notes, medium-low velocity, low to medium frequencies
instr 1999  // the end
  event_i "e", 0, 180
endin

instr generate1

  ninstr:i = 3
  ndx:i = 0

loop:
  vel:i = random:i(30, 50)
  freq:i = random:i(48, 80)
  dur:i = random:i(30, 40)

  event_i "i", "strings", 0 + rnd(6), dur, freq, vel
  event_i "i", "strings", 60 + rnd(10), dur, freq, vel
  loop_lt ndx, 1, ninstr, loop

endin

// 6-note cluster background, low velocity, low frequencies
instr generate2

  ninstr:i = 6
  ndx:i = 0

loop:
  vel:i = random:i(0, 30)
  freq:i = random:i(30, 60)
  dur:i = random:i(60, 100)

  event_i "i", "strings", 20 + rnd(12), dur, freq, vel
  event_i "i", "strings", 90 + rnd(12), dur, freq, vel
  event_i "i", "strings", 225 + rnd(12), dur, freq, vel
  loop_lt ndx, 1, ninstr, loop

endin

// sharp attacks, high velocity, short durations
instr generate3

  ninstr:i = 15
  ndx:i = 0

loop:
  vel:i = random:i(90, 110)
  freq:i = random:i(48, 80)
  dur:i = random:i(0.07, 0.6)

  event_i "i", "strings", 120 + rnd(50), dur, freq, vel
  loop_lt ndx, 1, ninstr, loop

endin

// 7-notes cluster background, high frequency, low velocity
instr generate4

  ninstr:i = 7
  ndx:i = 0

loop:
  vel:i = random:i(0, 35)
  freq:i = random:i(60, 90)
  dur:i = random:i(40, 80)

  event_i "i", "strings", 180 + rnd(8), dur, freq, vel
  loop_lt ndx, 1, ninstr, loop

endin

instr strings
  // Main
  dtn:k = jspline:k(0.05, 0.4, 0.8)
  note:i = cpsmidinn(p4)
  cps:k = transeg:k(note, p3 * 0.3, 2, note - rnd(8), p3 * 0.3, 2, note + rnd(9), p3 * 0.4, 2, note - rnd(2))
  amp:i = (p5 / 127) / 4
  ctrl:k = linseg:k(0, p3 * 0.80, amp, p3 * 0.20, 0)
  main:a = oscil:a(ctrl, cps * semitone(dtn), 1)
  flat:a = oscil:a(ctrl, cps - 0.25, 1)
  sharp:a = oscil:a(ctrl, cps + 0.25, 1)
  sig:a = main + sharp + flat

  // LPF
  sig = butterlp(sig, (p5) * 10)

  // Panning
  kpan:k = rspline:k(0, 1, 0.01, 2)
  a1:a, a2:a pan2 sig, kpan
  outs a1 * 1.5, a2 * 1.5

  gsendL = gsendL + a1
  gsendR = gsendR + a2
endin

instr reverber
  aL:a, aR:a reverbsc gsendL, gsendR, 0.85, 10000
  outs aL * 1.5, aR * 1.5
  clear gsendL, gsendR
endin
</CsInstruments>
<CsScore>
i 1999 0 180  // stops after 180 seconds
</CsScore>
</CsoundSynthesizer>
