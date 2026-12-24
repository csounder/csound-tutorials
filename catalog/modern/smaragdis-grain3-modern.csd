<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-grain3-modern.csd: Three Dense Grain Streams
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 20, 3)

instr 1
  a1:a = grain(4000, 1000, 10, 100, 100, 0.2, 1, 2, 0.2)
  a2:a = grain(4000, 600, 80, 100, 100, 0.2, 1, 2, 0.2)
  a3:a = grain(4000, 200, 130, 100, 100, 0.2, 1, 2, 0.2)
  outall (a1 + a2 + a3) / 53718
endin
</CsInstruments>
<CsScore>
i 1 0 2
// i1 0 1
// i1 0 1
</CsScore>
</CsoundSynthesizer>
