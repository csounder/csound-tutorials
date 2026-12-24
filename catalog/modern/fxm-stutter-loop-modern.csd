<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-stutter-loop-modern.csd: Stutter
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// load a mono sound (~ 6 seconds)
gi1@global:i = ftgen(1, 0, 0, -1, "sp_hamlet.aif", 0, 0, 0)

instr 1

  // fixed loop duration (to generate rhythmic sequence)
  loopdur:i = 0.1

  // start at 0 for 1 second, then 1 for 1 second, then 3 ...
  // doesn't work
  istart:i = 0                                            // <- comment
  kstart:k = linseg:k(0, 1, 0, 0, 1, 1, 1, 0, 2, 1, 2, 0, 3, 1, 3) // <-

  // inversed
  // start at 5 for 1 second, then 4 for 1 second, then 3 ...
  // works
  // istart init 5                                              ; <- uncomment
  // kstart linseg 5, 1, 5, 0, 4, 1, 4, 0, 3, 1, 3, 0, 2, 1, 2  ; <

  end:k = kstart + loopdur

  sig:a = flooper2(1, 1, kstart, end, 0.005, 1, istart, 0)

  outall sig
endin
</CsInstruments>
<CsScore>
i 1 0 5
e
</CsScore>
</CsoundSynthesizer>
