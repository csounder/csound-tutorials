<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// hist-mit-gbuzz-modern.csd: A Tone from gbuzz
// MIT, examples from the class. From The Csound Catalog: Catalog 3.0: Historical. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 9, 1, 1, 90)

instr 1
  a1:a = gbuzz(0.854, 200, 2, 1, 1, 1)
  display a1, 0.005
  outall a1
endin
</CsInstruments>
<CsScore>
i 1 0 3
e
</CsScore>
</CsoundSynthesizer>
