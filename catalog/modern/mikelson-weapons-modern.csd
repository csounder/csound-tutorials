<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mikelson-weapons-modern.csd: Alien Weaponry
// Hans Mikelson. From The Csound Catalog: Mikelson Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // SINE
Tab2@global:i = ftgen(2, 0, 8192, 7, -1, 8192, 1)  // RAMP
Tab3@global:i = ftgen(3, 0, 8192, 7, 1, 4096, 1, 0, -1, 4096, -1)  // SQUARE
Tab4@global:i = ftgen(4, 0, 8192, 7, 0, 7992, 1, 200, 0)  // RAMP
Tab5@global:i = ftgen(5, 0, 8192, 7, 0, 1024, 1, 6968, 1, 200, 0)  // ENVELOPE
Tab60@global:i = ftgen(60, 0, 1024, 7, 1, 256, 0, 256, .5, 256, .1, 256, 1)  // Pan

// alien weaponry 1

instr 1

  dur:i = p3
  iamp:i = p4
  ifqc:i = p5
  fqc2:i = p6
  ax:a init p7
  ay:a init p8
  az:a init p9
  is:i = p10
  ir:i = p11
  ib:i = p12
  ih:i = p13
  ilfo:i = p14
  pantab:i = p15

  clkold:k init -1
  kpan:k = oscil:k(1, 1 / dur, pantab)
  clknew:k = oscil:k(1, ilfo / p3 / 2, 3)
  if (clkold == clknew) goto next
  ax = p7
  ay = p8
  az = p9
next:
  clkold = clknew

  // kamp          linseg     0, .2, iamp, idur-.21, iamp, .01, 0
  kamp:k = oscil:k(1, ilfo / p3, 4)
  kamp = kamp * iamp
  rez:k = oscil:k(1, ilfo / p3, 2)
  rez = 1000  // (krez+1)*4000+1000
  kfqc:k = oscil:k(1, ilfo / p3, 2)
  kfqc = (kfqc + 1) * (ifqc - fqc2) + ifqc

  xnew:a = ax + ih * is * (ay - ax)
  ynew:a = ay + ih * (-ax * az + ir * ax - ay)
  znew:a = az + ih * (ax * ay - ib * az)

  ax = xnew
  ay = ynew
  az = znew

  outx:a = oscil:a(1, kfqc * (1 + ax), 1)
  outy:a = oscil:a(1, kfqc * (1 + ay), 1)

  // arezx         reson     asigx, krez, krez/8
  // aoutx         balance   arezx, asigx
  // arezy         reson     asigy, krez, krez/8
  // aouty         balance   arezy, asigy

  outs (outx * kamp * sqrt(kpan)) / 32768, (outy * kamp * sqrt(1 - kpan)) / 32768

endin
</CsInstruments>
<CsScore>
//  Sta Dur Amp   Freq1 Freq2 X  Y  Z  s  r  b     h    LFO PanTab
i 1 0   4   12000 110   520   .6 .6 .6 16 28 2.667 .002 8   60
i 1 0   4   10000 240   120   .6 .6 .7 10 27 2.657 .004 32  60
</CsScore>
</CsoundSynthesizer>
