<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1511-modern.csd: A Voice that Arrives by Octaves
// Per Byrne Villez. From The Csound Book, chapter 15. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Left@global:i    = ftgen(1, 0, 32768, 1, "orword2.aif", 0.04123, 0, 0)  // the same word, for a shorter table
Right@global:i   = ftgen(2, 0, 32768, 1, "orword2.aif", 0.04, 0, 0)  // the same sample from a different starting point
Sigmoid@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)  // the rise and decay of a grain

// three slow random signals make a pitch as unsteady as a player's
opcode jitter(depth:i, rate1:i, rate2:i, rate3:i):(k)
  xout(randi:k(depth, rate1, .8135) + randi:k(depth, rate2, .3111) + randi:k(depth, rate3, .6711))
endop

instr 1511                                 // the same glide by octaviation
  pitch:i = p4
  fund:k = pitch + jitter(0.01, 1/.05, 1/.111, 1/1.219) * pitch
  octaves:k = linseg(7, p3 * 0.04, 7, p3 * 0.3, 0, p3 * 0.66, 0)     // from 7 octaves down
  // the grains start 1 second long and shrink to half a second
  size:k = linseg(1, p3 * 0.02, 1, p3 * 0.02, 0.5, p3 * 0.96, 0.5)
  env:k = linseg(0.3, p3 * 0.02, 0.3, p3 * 0.02, 0.06, p3 * 0.96, 0.015)
  formant:k = linseg(1, p3, 2)
  left:a = fof(env, fund, formant, octaves, 0, 0.003, size, size, 150, Left, Sigmoid, p3, 0, 1)
  right:a = fof(env, fund, formant, octaves, 0, 0.003, size, size, 150, Right, Sigmoid, p3, 0, 1)
  outch(1, left, 2, right)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  freq
i 1511  0     10   149
</CsScore>
</CsoundSynthesizer>
