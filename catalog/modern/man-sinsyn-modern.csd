<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-sinsyn-modern.csd: Resynthesis with Phases
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1

  mxtr:k init p4
  ain:a = diskin2:a("fox.wav", 1)
  fs1:f, fsi2:f pvsifd ain, 2048, 512, 1        // ifd analysis
  fst:f = partials(fs1, fsi2, 0.03, 1, 3, 500)  // partial tracking
  aout:a = sinsyn(fst, 0.5, mxtr, 1)            // scale amplitude down
  outs aout * 3.4, aout * 3.4

endin
</CsInstruments>
<CsScore>
i 1 0 2.7 15  // filtering effect by using low number of tracks
i 1 + 2.7 500  // maximum number of tracks
e
</CsScore>
</CsoundSynthesizer>
