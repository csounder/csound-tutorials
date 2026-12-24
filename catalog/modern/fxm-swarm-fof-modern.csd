<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-swarm-fof-modern.csd: Swarm
// Per Byrne Villez. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 1, "eisenberg phrazett.aif", 0.01, 0, 0)
Tab2@global:i = ftgen(2, 0, 65536, 1, "eisenberg phrazett.aif", 0, 0, 0)
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)

// orswarm.orc
// created  by per byrne villez   1997

instr 1509

  // fast JITTER1 signals
  k50:k = randi:k(0.01, 1100, 0.8135)                     // FAST JITTER FOR fof a1 OSC
  k60:k = randi:k(0.01, 1202, 0.5111)
  k70:k = randi:k(0.01, 1040, 0.6711)

  // sum the jitters and modulate the fundamental
  kjitter:k = (k50 + k60 + k70) * p4

  // sway secondary funds  to create thickner for a1

  fund1:k = linseg:k(50, p3 * 0.5, 44, p3 * 0.5, 50)
  fund2:k = linseg:k(51, p3 * 0.5, 60, p3 * 0.5, 51)      // ditto for a2

  // amplitude  envelopes
  dur:k = linseg:k(1, p3 * 0.02, 1, p3 * 0.02, 1, p3 * 0.96, 1) // CHANGES SIZE OF kdur
  dec:k = linseg:k(1, p3 * 1, 1, p3 * 1, 0.5, p3 * 0.96, 1) // CHANGES SIZES OF kdec

  env:k = linseg:k(0.107, p3 * 0.02, 0.107, p3 * 0.02, 0.107, p3 * 0.96, 0.107) // amplitude envelope

  kf1:k = fund1 + kjitter                                 // SUM a1 FUND WITH kjitter
  kf2:k = fund2 + (kjitter * 1.1)                         // ditto for a2

  twist:k = linseg:k(1, p3 * 0.4, 1.1, p3 * 0.6, 1)       // changes formant frequency
  twist2:k = linseg:k(1.05, p3 * 0.4, 1.14, p3 * 0.6, 1.05) // changes formant frequency

  oct:k = linseg:k(0, p3 * 0.9, 0, p3 * 0.01, 2, p3 * 0.09, 3) // octiviation envelope

  a1:a = fof(env, kf1, twist, oct, 0, 0.003, dur, dec, 75, 1, 19, p3, 0, 1)
  a2:a = fof(env, kf2, twist2, oct, 0, 0.003, dur, dec, 75, 2, 19, p3, 0, 1)

  outs a1, a2

endin
</CsInstruments>
<CsScore>
// 1509.SCO

// CREATED  BY PER BYRNE VILLEZ   1997

// SCORE

//     START IDUR   IFQ

i 1509 0 20 149
</CsScore>
</CsoundSynthesizer>
