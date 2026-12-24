<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-ghost-bell-modern.csd: Ghost Bell
// Scott Daughtrey. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gDelL@global:a init 
gDelR@global:a init 

gRvbL@global:a init 
gRvbR@global:a init 

instr GhostBell, 2

  // iBaseHz = 284.76252 ; adjusted for sr 48000
  BaseHz:i = 261.625565  // middle C
  // p6 adjusts padsynth partial_bandwidth

  // p1 p2  p3      p4         p5       p6  p7  p8  p9  p10
  PadSyn:i = ftgenonce(0, 0, 2^18, "padsynth", BaseHz, p6, 2, 1, 1, 1, 0, 0.03, 0.0, 0.8, 0, 0.2, 0, 0.2, 0, 0.02, 0, 0.03, 0, 0.02, 0, 0.04)
  // R   R   5   R   3   5  b7   R   9   3  b5   5  #5   6  b7   R

  Env:a = madsr(0.002, 0.4, 0.3, 1)
  Freq:i = cpsmidinn(p4)
  Sig:a = poscil(p5 * Env, Freq * (sr / 2^18 / BaseHz), PadSyn)
  aL:a, aR:a pan2 Sig * 0.9, 0.5

  gDelL += aL * 0.35
  gDelR += aR * 0.35
  gRvbL += aL * 0.12
  gRvbR += aR * 0.12
  outs aL, aR
endin

instr Delay
  DelL:a = multitap(gDelL, p5, 0.95, p5 * 3, 0.70, p5 * 5, 0.43, p5 * 7, 0.15)
  DelR:a = multitap(gDelR, p5 * 2, 0.83, p5 * 4, 0.57, p5 * 6, 0.31, p5 * 8, 0.05)
  outs DelL * p4, DelR * p4
  clear gDelL, gDelR
endin

instr Reverb
  aL:a, aR:a reverbsc gRvbL, gRvbR, 0.94, 12000
  outs aL, aR
  clear gRvbL, gRvbR
endin
</CsInstruments>
<CsScore>
i "Delay" 0 36 1 .75
// b+200
// p6 adjusts padsynth partial_bandwidth
//              note amp  bw
i 2 0    .15 60 .7 1
i 2 0.5  .   64 .  3
i 2 0.75 .   60 .  3
i 2 1    .   61 .  3
i 2 1.5  .   65 .  5
// b+16
i 2 16    .15 60 . 1
i 2 16.5  .   64 . 3
i 2 16.75 .   60 . 3
i 2 17    .   61 . 3
i 2 17.5  .   65 . 5
// b+32
i 2 32    .15 60 .  1
i 2 32    .   72 .5 1
i 2 32.5  .   64 .7 3
i 2 32.75 .   60 .  3
i 2 33    .   61 .  3
i 2 33.5  .   65 .  5
// b+40
i 2 40    .15 65 .  1
i 2 40.5  .   61 .  3
i 2 40.75 .   65 .  3
i 2 41    .   64 .  3
i 2 41    .   72 .5 1
i 2 41.5  .   60 .7 5
// b+72
// b+80
// b+88
// b+96
// b+104
// b+112
// b+120
// b+128
// b+152
// b+160
// b+168
// b+176

i "Reverb" 0 36

e
</CsScore>
</CsoundSynthesizer>
