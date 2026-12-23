<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// accci-33_10_2-modern.csd: Ring Modulated Santur
// John-Philipp Gather. From The Csound Catalog: Amsterdam Catalog (ACCCI). Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)  // one sinus
Tab2@global:i = ftgen(2, 0, 512, 10, 5, 4, 3, 2, 1)  // five harmonics

// accci:      33_10_2.orc
// synthesis:  Amplitude Modulation(33)
// ring modulation, exterior soundfile (10)
// santur1.aiff(2)
// coded:      jpg 2/94

instr 1                             // *****************************************************************
  dur:i = p3
  amp:i = p4
  fqm:i = p5
  ifm:i = p6
  stsec:i = p7

  a1:a = soundin("santur1.aiff", stsec) // carrier is santur
  a1 = a1 * 32768
  a2:a = line:a(0.171, dur, 0.171)  // control signal
  a1 = balance(a1, a2)              // normalize a1

  mod:a = oscili:a(amp, fqm, ifm)   // modulator
  env:a = linen:a(1, 0.1, dur, 1)   // envelope
  outall (a1 * mod * env) / 32768   // ring modulation
endin
</CsInstruments>
<CsScore>
// ACCCI: 33_10_2.SCO
// coded: jpg 2/94

// GEN functions
// for both oscillators

// score

//     idur iamp  ifqm  ifm istsec
i 1 0 5 8000 200 1 0  // audio range: split frequencies
i 1 + 2 .    100 . 3  // "
i 1 . 2 .    50  . 2  // "
i 1 . 2 .    10  . 1  // sub audio: vibrato effect
i 1 . 2 .    5   . 0  // "

s
// section 2: five harmonics modulator

i 1 2 2 8000 200 2 3  // more inharmonics; noise
i 1 + . .    100 . 3
i 1 . 3 .    50  . 2
i 1 . 4 .    10  . 1  // vibrato effect
i 1 . 5 .    5   . 0
e
</CsScore>
</CsoundSynthesizer>
