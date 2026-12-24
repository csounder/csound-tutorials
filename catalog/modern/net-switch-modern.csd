<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-switch-modern.csd: Random Switch
// Steven Grosmark. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 9, 1, 1, 0)
Tab2@global:i = ftgen(2, 0, 512, 9, .5, 1, 0)

// Steven Grosmark
// NYU Computer Music Studio
// rand-switch.orc

// p4  =  pitch
// p5  =  max amp
// p6  =  rand seed

instr 1
  i1:i = 1.5                  // upper limit for on/off
  i2:i = 1.7 / i1             // constant for log
  i3:i = p4                   // pitch
  i4:i = p6                   // rand # seed
  i5:i = 1 / p3               // freq for sine
  i6:i = i3 * 0.1             // deviation

  k1:k = randi:k(10, 5, i4)   // freq of on/off switch
  k2:k = abs(k1)              // only positive #'s allowed
  k3:k = randh:k(i1, k2, i4)  // on/off switch
  k4:k = abs(k3)              // only positive #'s
  k5:k = int(k4)              // on from 1 -=> i1
  k6:k = k5 * ((k4 - 1) * i2) // on/off now from 0 to 1.7
  k7:k = oscili:k(1, k2, 2)   // envelope - f2 = 1/2 sine
  k8:k = k5 * k7 * p5 * (log(k6 + 1))

  // or k9 linseg 1,p3,i6
  // or k11 =  i3

  k9:k = linseg:k(0.1, p3 / 2, 0.4, p3 / 2, 0.1)

  k11:k = i3 - (k9 * i3)

  a1:a = oscili:a(k8, k11, 1)
  outall a1
endin
</CsInstruments>
<CsScore>
// Steven Grosmark
// Switch.sco

i 1 .5 30 1319 1.05 .2
i . .  .  1760 .    .3
i . .  .  2349 .    .4
i . .  .  3136 .    .7
e
</CsScore>
</CsoundSynthesizer>
