<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-01_41_1-modern.csd: Gliding Noise Band
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab11@global:i = ftgen(11, 0, 512, 9, 1, 1, 0)  // sine
Tab31@global:i = ftgen(31, 0, 512, 7, 0, 128, 10, 256, -10, 128, 0)  // sawtooth
Tab32@global:i = ftgen(32, 0, 512, 7, .999, 50, .999, 412, .85, 50, .85)  // third down
Tab33@global:i = ftgen(33, 0, 512, 7, .999, 20, .999, 472, .235, 20, .235)  // ~two octs down
Tab34@global:i = ftgen(34, 0, 512, 7, .999, 25, .999, 462, .06, 25, .06)  // sixth down
Tab35@global:i = ftgen(35, 0, 512, 7, .25, 30, .25, 110, .5, 60, .25, 10, .25, 60, .5, 20, .75, 222, .5)

// accci:        01_41_1.orc
// synthesis:    simple(01)
// basic instrument with continuous pitch control function
// (LFO) and RANDI instead of envelope(41)
// source:       #511  Glissandi with constant frequency differences
// between voices, Risset(1969)
// coded:        jpg 9/93

instr 1                            // *****************************************************************
  ampr:i = p4
  fqr:i = p5
  amp1:i = p6                      // f33 and iamp1 point to instantaneous frequency
  rate:i = p7

  a1:a = randi:a(ampr, fqr)
  a2:a = oscili:a(amp1, rate, 33)  // two octs down
  a2 = oscili:a(a1, a2, 11)        // sinus
  outall (a2 * 10) / 32768
endin
</CsInstruments>
<CsScore>
// ACCCI: 01_41_1.SCO
//  source:     511.sco  Glissandi with constant frequency differences
// between voices, Risset(1969)
// coded: jpg 9/93

// GEN functions
// waveforms
// continuous pitch control functions

// score
//                    randi             lfo
//                  amp control     pitch control
//instr 1 idur iampr ifqr iamp1 irate
i 1     1 6.5  800   80   1000  3
i 1     3 .    800   150  750   .

e
</CsScore>
</CsoundSynthesizer>
