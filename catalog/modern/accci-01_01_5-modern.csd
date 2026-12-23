<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-01_01_5-modern.csd: One Oscillator with envlpx
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab51@global:i = ftgen(51, 0, 513, 5, .00195, 512, 1)  // exponential increase over 512 points

// accci:      01_01_5.orc
// synthesis:  simple(01)
// basic instrument(01),
// envelope through ENVLPX unit generator(5)
// coded:      jpg 10/93

instr 1  // *****************************************************************
  dur:i = p3
  amp:i = p4
  ifq:i = p5
  if1:i = p6
  rise:i = p7
  dec:i = p8
  if2:i = p9
  atss:i = p10
  atdec:i = p11

  a2:a = envlpx:a(amp, rise, dur, dec, if2, atss, atdec)
  a1:a = oscili:a(a2, ifq, if1)
  outall a1
endin
</CsInstruments>
<CsScore>
// ACCCI: 01_01_5.SCO
// coded: jpg 10/93

// GEN functions
// carrier

// envelope for rise shape

// score

//  start idur iamp ifq if1 irise idec if2 iatss iatdec
i 1 0     1    .244 440 1   .2    .3   51  1     .01
i 1 2     4    .    .   .   .     .    .   1     .1
i 1 7     .    .    .   .   .     .    .   1     .2  // noisy cut
i 1 12    .    .    .   .   .     .    .   1     1.5  // noisy cut
i 1 17    .    .    .   .   .     .    .   2     .01  // good effect
i 1 22    .    .    .   .   .     .    .   .9    .01

s
// section 2: idur = 2 sec
i 1 5  1 .244 330 1 .2 .3 51 1  .01
i 1 7  2 .    .   . .  .  .  1  .1
i 1 10 . .    .   . .  .  .  1  .2  // noisy cut
i 1 13 . .    .   . .  .  .  1  1.5  // noisy cut
i 1 16 . .    .   . .  .  .  2  .01  // stress
i 1 19 . .    .   . .  .  .  .9 .01

e
</CsScore>
</CsoundSynthesizer>
