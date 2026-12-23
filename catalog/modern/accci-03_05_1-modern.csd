<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-03_05_1-modern.csd: Metal Drums
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab11@global:i = ftgen(11, 0, 512, 9, 1, 1, 0)
Tab12@global:i = ftgen(12, 0, 512, 9, 10, 1, 0, 16, 1.5, 0, 22, 2., 0, 23, 1.5, 0)
Tab13@global:i = ftgen(13, 0, 512, 9, 25, 1, 0, 29, .5, 0, 32, .2, 0)
Tab14@global:i = ftgen(14, 0, 512, 9, 16, 1, 0, 20, 1., 0, 22, 1, 0, 34, 2, 0, 38, 1, 0, 47, 1, 0)
Tab15@global:i = ftgen(15, 0, 512, 9, 50, 2, 0, 53, 1, 0, 65, 1, 0, 70, 1, 0, 77, 1, 0, 100, 1, 0)
Tab51@global:i = ftgen(51, 0, 513, 5, 4096, 512, 1)  // equals '1 512 .00024' after normalization
Tab52@global:i = ftgen(52, 0, 513, 5, 128, 512, 1)  // equals '1 512 .0078'

// accci:     03_05_1.orc
// timbre:    drum, metallic
// synthesis: additive different units(03)
// units: noise/inharm/inharm(05)
// source:    #410 Percussive Drum-like Sounds, Risset(1969)
// coded:     jpg 9/93

instr 1  // *****************************************************************
  dur:i = p3
  amp:i = p4 / 3
  ifq:i = p5
  if1:i = p6
  if2:i = p7

  a3:a = oscili:a(amp, 1 / dur, 52)
  a3 = rand:a(a3, 400)
  a3 = oscili:a(a3, 500, 11)

  a2:a = oscili:a(amp, 1 / dur, 52)
  a2 = oscili:a(a2, ifq, if2)

  a1:a = oscili:a(amp, 1 / dur, 51)
  a1 = oscili:a(a1, ifq, if1)

  outall (a1 + a2 + a3) * 6

endin
</CsInstruments>
<CsScore>
// ACCCI: 03_05_1.SCO
// coded: jpg 9/93

// GEN functions
// waveforms

// envelopes

// score
//         idur    iamp   ifq  if1  if2
i 1 1 0.8 .0458 5 13 12
i 1 2 2.0
i 1 5 4

i 1 10   .8  .0458 5 15 14
i 1 11   2.0
i 1 14.5 4

s 2

i 1 1 0.8 .0458 15 13 12
i 1 2 2.0
i 1 5 4.0

e
</CsScore>
</CsoundSynthesizer>
