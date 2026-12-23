<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-20_70_1-modern.csd: Schottstaedt Strings, ACCCI Version
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)

// accci:     20_70_1.orc
// synthesis: FM(20),
// single-carrier, complex wave FM (70)
// string-like(1)
// source:    Schottstaedt(1977), adapted from string.orc: MIT(1993)
// coded:     jpg 10/93

instr 1                                           // *****************************************************************
  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)                              // S = fc +- ifm1 +- kfm2 +- lfm3
  fm1:i = fqc
  fm2:i = fqc * 3
  fm3:i = fqc * 4
  ndx1:i = 7.5 / log(fqc)                         // range from ca 2 to 1
  ndx2:i = 15 / sqrt(fqc)                         // range from ca 2.6 to .5
  ndx3:i = 1.25 / sqrt(fqc)                       // range from ca .2 to .038

  rise:i = p6
  dec:i = p7
  noisdur:i = 0.1
  vibdel:i = 1
  vibwth:i = p9
  vibrte:i = p10

  vib:k init 0
  timout 0, vibdel, transient                     // delay vibrato ivibdel sec
  vbctl:k = linen:k(1, 0.5, dur - vibdel, 0.1)    // vibrato control envelope
  krnd:k = randi:k(0.0075, 2)                     // random deviation vib width
  vib = oscili:k(vbctl * vibwth + krnd, vibrte * vbctl, 1) // generator

transient:
  timout noisdur, p3, resume                      // execute for .2 secs only
  trans:k = linseg:k(1, noisdur, 0, 1, 0)         // transient envelope
  anoise:a = randi:a(trans * amp / 4, 0.2 * fqc)  // attack noise...
  ttack:a = oscili:a(anoise, 2000, 1)             // ...centered around 2kHz

resume:
  mod1:a = oscili:a(fm1 * (ndx1 + trans), fm1, 1)
  mod2:a = oscili:a(fm2 * (ndx2 + trans), fm2, 1)
  mod3:a = oscili:a(fm3 * (ndx3 + trans), fm3, 1)
  sig:a = oscili:a(amp, (fqc + mod1 + mod2 + mod3) * (1 + vib), 1)
  sig = linen:a(sig + ttack, rise, dur, dec)
  outall sig

endin
</CsInstruments>
<CsScore>
// ACCCI: 20_70_1.SCO
// notes: melody taken from "Kennedy's Children" by E. Reitz
// coded: jpg 10/93

// GEN functions

// carrier

// score
t 0 40

//  start idur iamp ipch irise idec ivibdel ivibwth ivibrte
i 1 0     .5   .244 7.01 .2    .2   .75     .03     5.5
i 1 .8    .5   .214 6.09 .2    .2   .75     .03     5.5
i 1 1.2   2.5  .183 7.01 .2    .2   .75     .03     5.5
e
ji1 1.2 1.5 12000 6.08 .2 .2 .75 .03 5.5
i 1 3.0 .5  .244 6.07 .2 .2 .75 .03 5.5
i 1 3.4 1.5 .488 7.06 .2 .2 .75 .03 5.5
i 1 4.8 .5  .427 7.07 .2 .2 .75 .03 5.5
i 1 5.2 .5  .305 7.03 .2 .2 .75 .03 5.5
i 1 5.6 .5  .244 6.11 .2 .2 .75 .03 5.5
i 1 6.0 1.5 .244 7.02 .2 .2 .75 .03 5.5
i 1 7.4 .5  .366 6.10 .2 .2 .75 .03 5.5
i 1 7.8 2   .366 7.01 .2 .2 .75 .03 5.5
e
</CsScore>
</CsoundSynthesizer>
