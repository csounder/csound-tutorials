<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 128-modern.csd - Bandpass-Filtered Noise
// from Introduction to Sound Design in Csound by Dr. Richard Boulanger
// The Csound Book, Chapter 1 - MODERN STYLE (Csound 7)

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 128
  amp:i     = p4
  noise:i   = p5
  attack:i  = p6
  release:i = p7

  env:k = expseg(.001, attack, amp, p3/6, amp * .4, p3 - (attack + release + p3/6), amp * .6, release, .01)
  center:k    = expon(p8, p3, p9)
  bandwidth:k = line(p10, p3, p11)

  sig:a = reson(rand:a(noise), center, bandwidth, 2)
  outall(sig * env)
  display(env, p3)
endin

</CsInstruments>
<CsScore>
//ins  strt  dur  amp  noise  atk  rel  cf1   cf2    bw1   bw2
i 128  0     5    .5   0.6    .5   2    8000  200    800   30
i 128  4     5    .5   0.6    .25  1    200   12000  10    200
i 128  8     3    .5   0.6    .15  .1   800   300    300   40
i 128  10    11   .5   0.6    1    1    40    90     10    40
i 128  13    7    .4   0.6    .05  2    8000  150    100   50
i 128  15    5    .3   0.6    2    1    800   2000   200   500
i 128  16    4    .2   0.6    .03  .1   5000  200    1000  70
i 128  17    3    .1   0.6    1    .1   30    6000   10    400

</CsScore>
</CsoundSynthesizer>
