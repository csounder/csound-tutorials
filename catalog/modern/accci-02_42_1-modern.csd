<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-02_42_1-modern.csd: Drums on a Stretched Chord
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab11@global:i = ftgen(11, 0, 512, 9, 1, 1, 0)
Tab12@global:i = ftgen(12, 0, 512, 9, 3, 1, 0, 4, 1, 0, 5, 1, 0, 5, 1, 0)
Tab13@global:i = ftgen(13, 0, 512, 9, 8, 1, 0, 9, 1, 0, 10, 1, 0, 11, 1, 0, 12, 1, 0, 15, 1, 0, 17, 1, 0, 18, 1, 0)
Tab31@global:i = ftgen(31, 0, 512, 7, 1, 512, 1)  // steady state
Tab32@global:i = ftgen(32, 0, 512, 7, .85, 512, 1)  // increasing freq -3rd
Tab33@global:i = ftgen(33, 0, 512, 7, 1, 512, .85)  // decreasing freq. -3rd
Tab1@global:i = ftgen(1, 0, 512, 10, .1)  // orc. + .9 !! up & down -3rd

// accci:      02_42_1.orc
// timbre:     stretched chord
// synthesis:  additive same units(02)
// basic instrument with continuous pitch control(42)
// source:     #440  Variable Pitched Drums, Risset(1969)
// coded:      jpg 9/93

instr 1                                                   // *****************************************************************
  dur:i = p3
  amp1:i = p4
  fq1:i = p5
  amp2:i = p6                                             // amplitudes and frequencies
  fq2:i = p7                                              // of three parallel waveforms
  amp3:i = p8
  fq3:i = p9
  pcf:i = p10                                             // pitch control function parameter
  att1:i = p11
  dec1:i = p12
  att2:i = p13                                            // envelope
  dec2:i = p14                                            // parameters
  att3:i = p15
  dec3:i = p16

  // init time calculation of an extra input parameter for expseg
  seg1:i = dur - (att1 + dec1)
  seg2:i = dur - (att2 + dec2)
  seg3:i = dur - (att3 + dec3)
  // getting the correct start value for the pitch control function
  if pcf > 1 igoto nopitchoscil
  startval:i = 0.9
  goto start
nopitchoscil:
  startval = 0
  goto start
start:
  apc:a = oscili:a(1, 1 / dur, pcf)
  apc = startval + apc                                    // pitch control signal

  ae1:a = expseg:a(0.00097, att1, 0.99, seg1, 0.9, dec1, 0.00097) // unit 1
  ae1 = ae1 * amp1
  a1:a = oscili:a(ae1, fq1 * apc, 11)

  ae2:a = expseg:a(0.0039, att2, 0.99, seg2, 0.99, dec2, 0.0000000059) // unit 2
  ae2 = ae2 * amp2
  a2:a = oscili:a(ae2, fq2 * apc, 12)

  ae3:a = expseg:a(0.0039, att3, 0.99, seg3, 0.99, dec3, 0.00000000000009) // unit 3
  ae3 = ae3 * amp3
  a3:a = oscili:a(ae3, fq3 * apc, 13)
  outs (a1 + a2 + a3) / 32768, (a1 + a2 + a3) / 32768
endin
</CsInstruments>
<CsScore>
// ACCCI: 02_42_1.SCO
// coded: jpg 9/93

// GEN functions
// waveforms

// envelopes

// score
f 0 1
s

// constant pitch
//      dur  amp1  fq1  amp2 fq2  amp3 fq3 pcf att1 dec1 att2 dec2 att3 dec3
i 1 0 1.63 10000 160 6000 75 3000 61 31 .01 1.6 .01 1.61 .01 1.61
i 1 2 1.7  10000 160 6000 75 3000 61 31 .03 1.6 .01 1.65 .01 1.65
// rising a third
i 1 4 1.63 10000 160 6000 75 3000 61 32 .01 1.6 .01 1.61 .01 1.61
i 1 6 1.7  10000 160 6000 75 3000 61 32 .03 1.6 .01 1.65 .01 1.65
// oscil pitch between .9 and 1.1 times ifq's
i 1 8  1.63 10000 160 6000 75 3000 61 1 .01 1.6 .01 1.61 .01 1.61
i 1 10 1.7  10000 160 6000 75 3000 61 1 .03 1.6 .01 1.65 .01 1.65
// going down a third
i 1 12 1.63 10000 160 6000 75 3000 61 33 .01 1.6 .01 1.61 .01 1.61
i 1 14 1.7  10000 160 6000 75 3000 61 33 .03 1.6 .01 1.65 .01 1.65
// non-realistic parameters
i 1 16 2 10000 160 6000 75 8000 61 33 .01 1.95 1.9 .1 .9 .8

e
</CsScore>
</CsoundSynthesizer>
