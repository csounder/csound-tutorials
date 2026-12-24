<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-fof-twist-modern.csd: From a Rhythm to a Voice and Back
// Per Byrne Villez. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 1, "eisenberg phrazett.aif", 0, 0, 0)
Tab2@global:i = ftgen(2, 0, 65536, 1, "eisenberg phrazett.aif", 0, 0, 0)
Tab19@global:i = ftgen(19, 0, 1024, 19, .5, .5, 270, .5)

// 1504.orc
// created  by per byrne villez 1997

instr 1504
  twist:k = expseg:k(36, p3 * 0.1, 1.1, p3 * 0.3, 1.3, p3 * 0.6, 36.3) // formant freq slide
  twist2:k = expseg:k(36.1, p3 * 0.1, 1, p3 * 0.3, 1, p3 * 0.6, 36.2) // formant freq slide

  a1:a = fof(0.534, p4, twist, 0, 0, 0.001, 0.02, 0.001, 50, 1, 19, p3, 0, 1)
  a2:a = fof(0.534, p4 * 1.02, twist2, 0, 0, 0.001, 0.02, 0.001, 5, 2, 19, p3, 0, 1)

  outs a1, a2                                             // output signals a1 left, a2 right

endin
</CsInstruments>
<CsScore>
// 1504.SCO

// CREATED  BY PER BYRNE VILLEZ  1997

// SCORE INITIALIZATION

// SCORE

//     START P3   P4

i 1504 0 20 75.5
</CsScore>
</CsoundSynthesizer>
