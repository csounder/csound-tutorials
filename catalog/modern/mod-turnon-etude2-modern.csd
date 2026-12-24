<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-turnon-etude2-modern.csd: Turnon Etude 2
// Richard Boulanger, after Stefano Cucchi. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsend1@global:a init 0
gsend2@global:a init 0

turnon 100
turnon 101

instr 1
  bar:a = barmodel(2, 2, p4, 0.000001, 0.0103, 20, p5, p6, p7)
  envelope:k = expseg:k(1, p3, 0.01)
  bar = bar * envelope * p8
  // NO local output
  gsend1 = gsend1 + bar * p8
  gsend2 = gsend2 + bar * p8
endin

instr 2
  denStart:i = p4
  density:k = expseg:k(p4, p3, 0.001)
  pulse:a = mpulse(1, density)
  envelope:k = expseg:k(1, p3, 0.001)
  pulse = pulse * envelope
  // NO local output
  gsend1 = gsend1 + pulse
  gsend2 = gsend2 + pulse
endin

instr dry
  dryLeft:i = p4
  dryRight:i = p5
  outs (gsend1 * p4) * 0.53, (gsend2 * p5) * 0.53
endin

instr 100
  phaser:a = phaser1(gsend1, 4700, 1000, -0.8)
  revphaser:a = reverb(phaser, 1.8)
  outs (revphaser * 0.2) * 0.53, (revphaser * 0.2) * 0.53
  clear gsend1
endin

instr 101
  afold:a = fold(gsend2, 9)
  delfoldL:a = multitap(afold, 0.62, 0.52, 1.19, 0.44)
  delfoldR:a = multitap(afold, 0.94, 0.64, 1.426, 0.54)
  outs (delfoldL * 0.5) * 0.53, (delfoldR * 0.5) * 0.53
  clear gsend2
endin
</CsInstruments>
<CsScore>
i 1 0 1 10  0.13 300 0.3 0.8
i 2 0 3 .07
i 2 0 3 .02

i 1 2 2 14  0.02 500 0.2 0.7
i 2 2 4 .06

i 2 4   5 .05
i 2 4   6 .01
i 1 4.2 3 9   0.13 145 0.1 0.6
i 1 4.3 3 11  0.10 245 0.2 0.5

i 1 9    7  8   0.11 125 0.1 0.6
i 1 9.01 6  28  0.13 280 0.3 0.8
i 1 9.02 5  39  0.02 600 0.2 0.7
i 1 9.03 4  39  0.02 600 0.2 0.7
i 2 9.04 18 .09
i 2 9.05 11 .05
i 2 9.06 4  .01

i 1 18    5 8.1 0.12 105 0.12 0.56
i 1 18.01 6 8.8 0.13 205 0.52 0.46
i 1 18.02 5 8.2 0.15 745 0.42 0.26
i 1 18.03 7 8.3 0.14 905 0.62 0.36

i 2 26 3 .05

i "dry" 0 25 .8 .8

e 35  // score extended to allow for reverb and multitap tails to ring out by keeping instr 100 and 101 "turned on" for 26 seconds (until end of score)
</CsScore>
</CsoundSynthesizer>
