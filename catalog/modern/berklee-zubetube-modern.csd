<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// berklee-zubetube-modern.csd: A Recording in a Room
// Jennifer DeGruttola. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// TRAIN SOUND (USING soundin.4)

grvbsig@global:a init 0  // a global "a" variable

instr 9

  dur:i = p3
  iamp:i = p4
  fileno:i = p5
  skiptime:i = p6
  attack:i = p7
  irelease:i = p8
  ibalance:i = p9        // 1 = left, .5 = center, 0 = right
  rvbgain:i = p10

  kamp:k = linen:k(iamp, attack, dur, irelease)
  sig:a = soundin("drumloop.aif", skiptime)
  rampsig:a = kamp * sig

  outs rampsig * ibalance, rampsig * (1 - ibalance)

  grvbsig = rampsig * p10

endin

instr 99

  grvbsig init 0

  dur:i = p3
  rvbtime:i = p4

  sig:a = reverb(grvbsig, rvbtime)
  outs sig, sig
endin
</CsInstruments>
<CsScore>
// TRAIN SOUND
//ins strt dur rvbtime
i 99  0    6   2.0

//ins strt dur amp snd# skip atk rel blnce(0-1) rvbsend
i 9   0    5   .70 4    0    .02 .1  .5         .2

e
</CsScore>
</CsoundSynthesizer>
