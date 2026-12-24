<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-webfin-modern.csd: After Webern
// Howard Fredrics. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 513, 10, 1)
Tab2@global:i = ftgen(2, 0, 129, 6, 0, 64, .5, 128, 1)
Tab3@global:i = ftgen(3, 0, 129, 9, .4, 1, 0)
Tab4@global:i = ftgen(4, 0, 512, 10, 1, .8, .4, 1, 0, .1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 1)
Tab5@global:i = ftgen(5, 0, 512, 10, 1, .1, .4, .1, .2, .3, .4, .3, .2, .1)
Tab6@global:i = ftgen(6, 0, 128, 7, 0, 59, 0, 4, 1, 59, 1, 4, 0)
Tab7@global:i = ftgen(7, 0, 512, 10, 0, 0, .4, 0, 0, .2, 0, .1, .2, .3, .4, .5, .6, .7, .8, .9)
Tab8@global:i = ftgen(8, 0, 129, 9, .5, 1, 0)
Tab9@global:i = ftgen(9, 0, 512, 10, 0, .2, 1, .2, 0, .5, 0, .1, .2, .3, .4, .5)

// cello insrument

instr 1
  amp:i = p5
  freq:i = cpspch(p4)
  arand:i = 0.009
  frand:i = 3
  fvib:i = 3
  lfac:i = sqrt(p9)
  rfac:i = sqrt(1 - p9)
  iat:i = p6 * 2.1
  dec:i = p7 * 2.1
  resig:a = a(0)

  krand:k = randi:k(arand, frand, -1)
  vib:k = oscil:k(krand, fvib, 1)
  celsig:a = foscili(amp, freq * (1 + vib), p10, p11, p12, 1)
  sig1:a = envlpx:a(celsig, iat, p3 - p13 - 0.1, dec, 2, p8, 0.01)
  if (p13 == 0) goto resume
  resig = reverb(sig1, p13)
resume:
  outs (sig1 * lfac) + (resig * 0.5), (sig1 * rfac) + (resig * 0.5)

endin

// cello trill insrument

instr 2
  amp:i = p5
  freq:i = cpspch(p4)
  lfac:i = sqrt(p9)
  rfac:i = sqrt(1 - p9)
  iat:i = p6 * 2.1
  dec:i = p7 * 2.1
  hnote:i = cpspch(p4 + 0.02)
  trate:i = 6
  trill:k init 0

  timout 0, 0.2, notrill
  trill = oscil:k(hnote - freq, trate, 6)
notrill:
  cetsig:a = foscili(amp, freq + trill, p10, p11, p12, 1)
  tsig1:a = envlpx:a(cetsig, iat, p3, dec, 2, p8, 0.01)
  outs tsig1 * lfac, tsig1 * rfac

endin

// piano instrument (treble)

instr 3
  famp:i = 0.3
  vibamp:i = 0.3
  amp:i = (1 - vibamp) - famp
  freq:i = cpspch(p4)
  func:i = 4
  arand:i = 0.0075
  freqrand:i = 15
  freqvib:i = p8
  frise:i = 0.02
  iat:i = 0.01
  dec:i = p6 * 2.1

  fgate:k = oscil1i(0, famp, frise, 8)
  gate:k = envlpx:k(p5, iat, p3, dec, 3, p7, 0.01)
  krand:k = randi:k(arand, freqrand, -1)
  vib:k = oscil:k(krand + 1, freqvib + krand, 1)
  form:a = oscili:a(fgate, freq * 2, 9)
  vibpt:a = oscili:a(vibamp * vib, freq, func)
  piano1:a = oscili:a(amp, freq, func)
  outs (vibpt + piano1) * gate + (form * p5), (piano1 * gate) * 0.1
endin

// piano instrument (bass)

instr 4
  famp:i = 0.3
  vibamp:i = 0.2
  amp:i = (1 - vibamp) - famp
  freq:i = cpspch(p4)
  func:i = 5
  arand:i = 0.01
  freqrand:i = 15
  freqvib:i = p8
  frise:i = 0.02
  iat:i = 0.01
  dec:i = p6 * 2.1

  fgate:k = oscil1i(0, famp, frise, 8)
  gate:k = envlpx:k(p5, iat, p3, dec, 3, p7, 0.01)
  krand:k = randi:k(arand, freqrand, -1)
  vib:k = oscil:k(krand + 0.2, freqvib + krand, 1)
  form:a = oscili:a(fgate, freq, 7)
  vibpb:a = oscili:a(vibamp * vib, freq, func)
  piano2:a = oscili:a(amp, freq, func)

  outs (piano2 * gate) * 0.1, (vibpb + piano2) * gate + (form * p5)

endin
</CsInstruments>
<CsScore>
t0 25

f 0 0 1

i 2 1     2.01  6.03  .0305 .1  .01 7  .1 2 3      1 0
i 1 2.95  2.043 8.00  .214  .05 .03 .2 .2 3 5      7 .6
i 1 4.283 1.018 6.11  .122  .05 .03 .5 .3 2 3      2 .2
i 1 4.95  1.75  6.10  .061  .05 1   1  .4 1 2      1 .1
i 1 10    3     8.05  .0916 1.4 1.4 1  .5 4 5      3 0
i 1 16    1.8   8.09  .061  .45 .02 1  .6 3 4.0001 3 1
i 1 17.5  2.1   9.02  .0458 .9  .02 1  .7 2 3.001  2 2
i 1 19    8.1   10.01 .0305 .3  4   1  .8 1 2.01   1 3

i 3 3.5    2.5   7.02 .244 .5 .6 4
i 3 6.666  1.667 7.06 .    .  .  4.5
i 3 8.333  .667  6.08 .305 .  .  3
i 3 9      4     7.07 .366 .  .  5
i 3 9.666  3.334 7.03 .366 .  .  4.3
i 3 14.333 3.667 6.11 .244 .  .  3
i 3 14.333 3.667 6.06 .244 .  .  2.7

i 4 3.5    2.5   6.01 .244 .5 .7 3
i 4 3.5    2.5   5.05 .    .  .  2.9
i 4 9.666  3.334 5.04 .366 .  .  2.7
i 4 14.333 3.667 6.00 .244 .  .  2.9
i 4 14.333 3.667 5.10 .    .  .  2.8

e
</CsScore>
</CsoundSynthesizer>
