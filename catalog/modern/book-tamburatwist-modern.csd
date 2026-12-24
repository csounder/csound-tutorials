<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// book-tamburatwist-modern.csd: Tambura Twist
// Per Byrne Villez. From The Csound Catalog: Csound Book Authors. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 1, "santur1.aiff", 0, 0, 0)
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)

instr 1      // instrument number

  // control  envelope  which gradually  modifies  the formant frequency
  twist:k = linseg:k(1, p3 * 0.7, 1.2, p3 * 0.2, 1.1, p3 * 0.1, 1)

  // see csound manual for argument  list meaning and order
  a1:a = fof(1.05, p4, twist, 0, 0, 0.003, 0.02, 0.005, 20, 1, 19, p3, 0, 1)

  outall a1  // output signal a1

endin        // end of instrument
</CsInstruments>
<CsScore>
// CREATED BY:PER BYRNE VILLEZ
// SCORE INITIALIZATION
// See fof/sample a primer or csound manual

// score
//    start p3   p4

i 1 0 8 155
</CsScore>
</CsoundSynthesizer>
