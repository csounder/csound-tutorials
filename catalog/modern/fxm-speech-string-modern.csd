<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-speech-string-modern.csd: Speech Plucks a String
// Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// repluck.orc
// Initialize the global variables.

// Instrument #1.
instr 1
  plk:i = 0.75
  amp:k = 30000
  cps:i = 220
  pick:k = 0.75
  refl:k = 0.5
  xcite:a = diskin:a("sp_hamlet.aif", 1)
  xcite = xcite * 32768

  apluck:a = repluck(plk, amp, cps, pick, refl, xcite)

  outall apluck / 32768
endin

// repluck.orc
</CsInstruments>
<CsScore>
// repluck.sco
// Table #1, a sine wave.

// Play Instrument #1 for two seconds.
i 1 0 20
e
// repluck.sco
</CsScore>
</CsoundSynthesizer>
