<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1509b-modern.csd: An Analog Choir
// Per Byrne Villez. From The Csound Book, chapter 15. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Left@global:i    = ftgen(1, 0, 32768, 1, "analog.aif", 0, 0, 0)  // one cycle of an analog synthesizer
Right@global:i   = ftgen(2, 0, 32768, 1, "analog.aif", .001, 0, 0)  // the same sample from a different starting point
Sigmoid@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)  // the rise and decay of a grain

// three random signals make a pitch as unsteady as a player's
opcode jitter(depth:i, rate1:i, rate2:i, rate3:i):(k)
  xout(randi:k(depth, rate1, .8135) + randi:k(depth, rate2, .5111) + randi:k(depth, rate3, .6711))
endop

instr 1509                                 // the same swarm with an analog wave
  wobble:k = jitter(0.03, 110, 122, 104) * p4
  low:k = linseg(50, p3 * 0.5, 49, p3 * 0.5, 50) + wobble
  high:k = linseg(51, p3 * 0.5, 53, p3 * 0.5, 51) + wobble * 1.1
  size:k = linseg(1, p3 * 0.02, 1, p3 * 0.02, 0.5, p3 * 0.96, 1)
  twist1:k = linseg(1, p3 * 0.4, 1.1, p3 * 0.6, 1)
  twist2:k = linseg(1.05, p3 * 0.4, 1.14, p3 * 0.6, 1.05)
  octaves:k = linseg(0, p3 * 0.9, 0, p3 * 0.01, 2, p3 * 0.09, 3)     // fall apart at the end
  left:a = fof(0.5, low, twist1, octaves, 0, 0.003, size, size, 75, Left, Sigmoid, p3, 0, 1)
  right:a = fof(0.5, high, twist2, octaves, 0, 0.003, size, size, 75, Right, Sigmoid, p3, 0, 1)
  outch(1, left, 2, right)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  freq
i 1509  0     20   149
</CsScore>
</CsoundSynthesizer>
