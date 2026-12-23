<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1506-modern.csd: A Bottle that Has Lost Its Pitch
// Per Byrne Villez. From The Csound Book, chapter 15. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Left@global:i    = ftgen(1, 0, 65536, 1, "bottle.aif", 0, 0, 0)  // air blown across a juice bottle
Right@global:i   = ftgen(2, 0, 65536, 1, "bottle.aif", .01, 0, 0)  // the same sample from a different starting point
Sigmoid@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)  // the rise and decay of a grain

// three slow random signals make a pitch as unsteady as a player's
opcode jitter(depth:i, rate1:i, rate2:i, rate3:i):(k)
  xout(randi:k(depth, rate1, .8135) + randi:k(depth, rate2, .3111) + randi:k(depth, rate3, .6711))
endop

instr 1506                                 // ten times more jitter
  pitch:i = p4
  // one puff at 1 Hz, then the fundamental
  blow:k = linseg(1, p3 * 0.02, 1, p3 * 0.02, pitch, p3 * 0.96, pitch) + jitter(0.1, 6, 5, 9) * pitch
  // the grains start 1 second long and shrink to half a second
  size:k = linseg(1, p3 * 0.02, 1, p3 * 0.02, 0.5, p3 * 0.96, 0.5)
  env:k = linseg(0.3, p3 * 0.02, 0.3, p3 * 0.02, 0.06, p3 * 0.96, 0.015)
  twist1:k = linseg(1, p3, 1.2)
  twist2:k = linseg(1, p3, 1.1)
  left:a = fof(env, blow, twist1, 0, 0, 0.003, size, size, 150, Left, Sigmoid, p3, 0, 1)
  right:a = fof(env, blow, twist2, 0, 0, 0.003, size, size, 150, Right, Sigmoid, p3, 0, 1)
  outch(1, left, 2, right)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  freq
i 1506  0     5    123.47
</CsScore>
</CsoundSynthesizer>
