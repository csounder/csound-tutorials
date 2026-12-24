<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-flyby-modern.csd: Fly By
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 11, 30, 1)
Tab20@global:i = ftgen(20, 0, 65536, 10, 0, 1)
Tab30@global:i = ftgen(30, 0, 128, 7, 0, 64, .02, 64, 0.01)

// space0'3.orc

instr 80
  setksmps 1

  dur:i = p3

  delT:i = 1 / 2205                 // seconds.
  maxHP:i = 22050

  kX:k = oscil1(0, 1, dur, 20)      // x signal
  kY:k = oscil1(0, 1, dur, 30)      // y signal
  // kY=kY*(1-iminD)+iminD; make iminD<=kY<=1
  realD:k = sqrt((kX^2) + (kY^2))   // calculate distance object_listener (pitagoras)

  kXb:k = oscil1(delT, 1, dur, 20)  // x signal
  kYb:k = oscil1(delT, 1, dur, 30)  // y signal
  // kYb=kYb*(1-iminD)+iminD; make iminD<=kY<=imaxD
  realDb:k = sqrt((kXb^2) + (kYb^2)) // calculate distance object_listener (pitagoras)

  // this double calling of the control signals i find necesary because of a limitation in types
  // available for certain opcodes. i had initially wanted to use a delay line, but that forces me to
  // use a-rate signal for the doppler ecuation. since opcodes like _loscil_ and _diskin_ only
  // accept frequency change at k-rate, there is no way of using the output of the delay as parameters
  // for those opcodes.

  vel:k = (realDb - realD) / delT   // calculate velocity object_listener

  doppF:k = 1 * (30 / (30 - vel))   // calculate doppler

  // ain rand 30000
  ain:a = oscil:a(0.174, 500 * doppF, 1)

  ain = ain / (realD + 0.1)         // adjust amp to distance. +0.1 to avoid division by 0

  panL:a = ain * ((1 + kX) / 2)
  panR:a = ain * ((1 - kX) / 2)

  outs panL, panR

endin
</CsInstruments>
<CsScore>
// space0'3.sco

// sonido

// pan

// f20 0 65536 1 "c:/sounds/control/cont_caos.aif" 0 4 2

// dist

// f30 0 65536 1 "c:/sounds/control/cont_caos.aif" 0 4 1

// score

i 80 0 5

// i97 0 10

e
</CsScore>
</CsoundSynthesizer>
