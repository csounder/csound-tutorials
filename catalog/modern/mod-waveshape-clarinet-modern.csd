<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-waveshape-clarinet-modern.csd: Risset's Serial Clarinet with Echoes
// John-Philipp Gather. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1)  // sinus
Tab31@global:i = ftgen(31, 0, 512, 7, -1, 200, -.5, 112, .5, 200, 1)  // transfer function waveshaper

// accci:      40_02_1.orc
// timbre:     clarinet-like
// synthesis:  waveshaping(40)
// basic instrument with duration dependent envelope(02)
// source:     Risset(1969)
// #150 Serial Excerpt with Clarinet-like Sounds by Nonlinearity
// coded:      jpg 8/93

gDelL@global:a init 
gDelR@global:a init 

gRvbL@global:a init 
gRvbR@global:a init 

alwayson "Reverb"
alwayson "Delay"
instr 1999                      // the end
  event_i "e", 0, 13
endin

instr 1                         // *****************************************************************
  dur:i = p3
  amp:i = p4
  fqc:i = cpspch(p5)
  dec:i = 0.64                  // idec for idur > .75
  if dur > 0.75 igoto start
  dec = dur - 0.085             // idec for idur <= .75
start:
  env:a = linen:a(255, 0.085, dur, dec) // envelope
  a1:a = oscili:a(env, fqc, 1)  // sinus
  a1 = tablei:a(a1 + 256, 31)   // transfer function

  Sig:a = a1 * amp

  aL:a, aR:a pan2 Sig * 0.9, 0.5

  gDelL += aL * 0.35
  gDelR += aR * 0.35
  gRvbL += aL * 0.12
  gRvbR += aR * 0.12
  outs aL / 9930, aR / 9930
endin

instr Delay
  denorm gDelL, gDelR
  DelL:a = multitap(gDelL, 0.75, 0.95, 0.75 * 3, 0.70, 0.75 * 5, 0.43, 0.75 * 7, 0.15)
  DelR:a = multitap(gDelR, 0.75 * 2, 0.83, 0.75 * 4, 0.57, 0.75 * 6, 0.31, 0.75 * 8, 0.05)
  outs DelL / 9930, DelR / 9930
  clear gDelL, gDelR
endin

instr Reverb
  denorm gRvbL, gRvbR
  aL:a, aR:a reverbsc gRvbL, gRvbR, 0.94, 12000
  outs aL / 9930, aR / 9930
  clear gRvbL, gRvbR
endin
</CsInstruments>
<CsScore>
i 1999 0 13  // stops after 13 seconds
// ACCCI: 40_02_1.SCO
// source: Risset (1969)
// #150 Serial Excerpt with Clarinet-like Sounds by Nonlinearity
// coded: jpg 8/93
// GEN functions
// score
//            idur   iamp   ipch
i 1 0.000 0.750 8000 7.04
i 1 0.750 0.250 .    7.07
i 1 1.000 1.000 .    8.00
i 1 2.000 0.200 .    8.02
i 1 2.200 0.200 .    8.04
i 1 2.400 0.200 .    8.05
i 1 2.600 0.200 .    9.00
i 1 2.800 0.200 .    9.04
i 1 3.000 0.250 .    9.05
i 1 3.250 0.250 .    9.00
i 1 3.500 0.250 .    8.05
i 1 3.750 0.250 .    8.00
i 1 4.000 1.000 .    7.04
i 1 5.000 0.125 .    7.07
i 1 5.125 0.125 .    8.00
i 1 5.250 0.125 .    8.02
i 1 5.375 0.125 .    8.04
i 1 5.500 0.125 .    8.05
i 1 5.625 0.125 .    9.00
i 1 5.750 0.125 .    9.04
i 1 5.875 0.125 .    9.05
</CsScore>
</CsoundSynthesizer>
