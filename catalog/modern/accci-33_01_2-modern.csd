<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-33_01_2-modern.csd: Ring Modulated Gong
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab11@global:i = ftgen(11, 0, 512, 9, 1, 1, 0)
Tab31@global:i = ftgen(31, 0, 512, 7, 0, 42, 1, 172, 1, 84, -1, 172, -1, 42, 0)
Tab51@global:i = ftgen(51, 0, 513, 5, .01, 512, 1)
Tab52@global:i = ftgen(52, 0, 513, 5, 512, 512, 1)  // post-normalized

// accci:     33_01_2.orc
// timbre:    gong
// synthesis: Amplitude Modulation(33)
// ring modulation, multiplier(01)
// sinus and block(2)
// source:    #550  Ring-modulation Chord with Gong-like Resonance
// Risset(1969)
// coded:     jpg 9/93

instr 1                       // *****************************************************************
  dur:i = p3                  // ring modulation chord
  amp:i = p4
  rise:i = p5
  dec:i = p6
  fqc:i = p7
  fqm:i = p8

  a1:a = envlpx:a(amp, rise, 1 / dur, dec, 51, 1, 0.01)
  a1 = oscili:a(a1, fqc, 11)  // sinus
  a2:a = oscili:a(1, fqm, 31) // block
  outall a1 * a2              // ring
endin

instr 2                       // *****************************************************************
  dur:i = p3                  // gong resonance
  amp:i = p4
  ifq:i = p5

  a1:a = oscili:a(amp, 1 / dur, 52)
  a1 = oscili:a(a1, ifq, 11)
  outall a1
endin
</CsInstruments>
<CsScore>
// ACCCI: 33_01_2.SCO
//  source:   550.sco  Ring-modulation Chord with Gong-like Resonance
// Risset(1969)
// coded: jpg 9/93

// GEN functions

// score
//                envlpx           osc1   osc2       difference
//  start idur iamp irise idec ifqc ifqm
i 1 .5    .6   .061 .01   .6   424  1000  // 576 +1424
i 1 .6    .6   .    .     .    727  .  // 273 +1727
i 1 .9    .6   .    .     .    1542 2000  // 458 +3542
i 1 1.1   .6   .    .     .    1136 .  // 864 +3136
i 1 1.4   .6   .    .     .    1342 .  // 658 +3342

i 1 .9  3.6 . 2.3 1.2 424  1000  // same frequencies,
i 1 1   3.5 . 3.2 .   727  .  // but longer durations
i 1 1.3 3.2 . 1.9 .   1542 2000  // and long, slow rise
i 1 1.5 3   . 1.6 .   1136 .
i 1 1.8 2.7 . 1.4 .   1342 .

//  start idur iamp  ifq
i 2 4     10   .122  273  // fundamental
i 2 4     7.5  .061  455  // 1.6667
i 2 4     4.5  .061  576  // 2.10989
i 2 4     6.5  .0458 648  // 2.37363
i 2 4     4    .0458 864  // 3.16484

e
</CsScore>
</CsoundSynthesizer>
