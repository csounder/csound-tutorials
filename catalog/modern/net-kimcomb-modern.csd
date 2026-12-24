<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-kimcomb-modern.csd: Comb Trumpet
// Haeyon Kim. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 5, .0001, 256, 1, 256, .0001)
Tab6@global:i = ftgen(6, 0, 512, 10, 1, 0, .111, 0, .04, 0, .02, 0, .012)
Tab7@global:i = ftgen(7, 0, 512, 10, 1, .9, .8, .7, .6, .5, .4, .3, .2, .1)
Tab8@global:i = ftgen(8, 0, 512, 10, 1, 0, .3, 0, .2, 0, .14, 0, .111)
Tab9@global:i = ftgen(9, 0, 512, 10, 1, 1, 1, 1, .7, .5, .3, .1)

// haeyon kim 10:54AM  5/02/1989
// comb trumpet orchestra
// p4=amp p5=PCH p6=loop # per second p7=reverb time
// p8=loop data space

instr 5, 6, 7, 8

  lpt:i = 1 / p6
  rvt:i = p7
  stor:i = p8
  iamp:i = p4
  fc1:i = cpspch(p5)
  fc2:i = fc1 * 6
  ifm:i = fc1
  ndex1:i = 2.66 * ifm
  ratio:i = 1.8 / 2.6

  // vibrato and portamento

  vbct:k = linen:k(1, 0.02, 1, 0.01)      // vibrato
  vib:k = oscili:k(vbct * 0.007, 7, 1)    // vibrato generator
  vib = 1 + vib
  krand:k = randi:k(0.007, 125)           // random deviation in vib width
  krand = 1 + krand
  kport:k = linen:k(0.03, 0.01, 1, 0.01)  // portamento
  kport = 1 + kport
  result:k = vib * krand * kport
perform:
  kamp:k = linseg:k(0, 0.03, ndex1, p3 - 0.3 - 0.04, ndex1, 0.05, 0, 1, 0)
  mod:a = oscili:a(kamp, ifm * result, 6)
  kamp = linseg:k(0, 0.0003, iamp, p3 - 0.3 - 0.04, iamp, 0.05, 0, 1, 0)
  car1:a = oscili:a(kamp, mod + fc1 * result, 6)
  kamp = linseg:k(0, 0.0003, iamp * 0.2, p3 - 0.3 - 0.04, iamp * 0.2, 0.05, 0, 1, 0)
  car2:a = oscili:a(kamp, (mod * ratio) + (fc2 * result), 6)
  sig1:a = car1 + car2
resume:
  acomb:a = comb(sig1, rvt, lpt, stor)
  delsig:a = delay(sig1, lpt)
  bal:a = balance(acomb, delsig)
  // display  adelsig,.005
  // display  acomb,.005
  // display  abal,.005
  kamp = linen:k(1, 0.2, p3, 0.05)
  sig2:a = bal * kamp
  outs sig2, sig2
endin
</CsInstruments>
<CsScore>
// HAEYON KIM  10:57AM  5/02/1989
// COMB TRUMPET SCORE
// TEMPO = 60 BEATS/MIN
t00 60
// SIMPLE SINE FUNCTION
// EXPONENTIAL RISE AND DECAY
// TRIANGULAR WAVE
// SAWTOOTH WAVE
// SQUARE WAVE
// NARROW PULSE
// Comb Trumpet Instrument
// p4=amp, p5=pch, p6=loop # per second, p7=reverb time, p8=lds
// P1     p2      p3      p4      p5      p6      p7      p8

i 5 0   1.1 .0305 7.00 50   2 0
i 5 0.1 1.0 .061  7.01 .    . .
i 5 0.2 .8  .122  7.02 .    . .
i 5 0.3 1.0 .     7.03 .    . .
i 5 0.4 .8  .     7.04 200  . .
i 5 0.5 .   .     7.05 .    1 .
i 5 0.6 .   .     7.04 .    . .
i 5 0.7 .   .     7.03 .    . .
i 5 0.8 .   .     7.02 .    . .
i 5 0.9 .   .     7.01 1000 . .
i 5 1.0 .   .     7.00 .    . .
e
</CsScore>
</CsoundSynthesizer>
