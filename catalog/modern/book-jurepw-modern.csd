<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-jurepw-modern.csd: Pulse Width, One Period at a Time
// Luis Jure. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 9, .5, 1, 0)

// pwm.orc
// luis jure
// 01/1998
instr 1                         // pw modulated by envelope

  freq:i = p5
  dur:i = 1 / freq
  samp:i = 1 / sr
  rel:k = line:k(0.9, p3, 0.5)  // mod envelope (change this to your taste)
  env:k = linseg:k(0, p3 * 0.1, p4, p3 * 0.7, p4, p3 * 0.2, 0) // AMP ENVELOPE (id.)
cicle:
  ir:i = i(rel)
  pos:i = dur * ir
  neg:i = dur - pos
  a1:a = linseg:a(1, pos, 1, samp, -1, neg, -1)
  timout 0, dur, label
  reinit cicle
label:
  outall a1 * env
endin

instr 2                         // pw modulated by LFO

  freq:i = p5                   // fundamental pitch
  dur:i = 1 / freq
  samp:i = 1 / sr
  dpth:i = p6                   // modulation depth - vary between 0 (no mod) and .5
  ifr:i = p7                    // modulation frequency

  klfo:k = oscil:k(dpth, ifr, 1)
  rel:k = 0.5 + klfo
  env:k = linseg:k(0, p3 * 0.1, p4, p3 * 0.7, p4, p3 * 0.2, 0)

cycle:
  ir:i = i(rel)
  pos:i = dur * ir
  neg:i = dur - pos
  a1:a = linseg:a(1, pos, 1, samp, -1, neg, -1)
  timout 0, dur, label
  reinit cycle

label:
  outall a1 * env
endin
</CsInstruments>
<CsScore>
// PWM.SCO

i 1 0 3 .854 150
i 2 4 4 .854 150 0  1
i 2 + . .    .   .2 3
i 2 . . .    .   .3 2
i 2 . . .    .   .4 1.5
</CsScore>
</CsoundSynthesizer>
