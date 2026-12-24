<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smaragdis-granproc-modern.csd: Drum Loop in Grains
// Paris Smaragdis. From The Csound Catalog: Smaragdis Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 1, "dl_break1.aif", .01, 1, 1)
Tab2@global:i = ftgen(2, 0, 1024, 20, 2)

instr 1
  dur:i = 1 / 1.45
  a1:a = grain(0.305, dur, 15, 0, dur / 2, 1, 1, 2, 1)
  outall a1
endin
</CsInstruments>
<CsScore>
f 0 .25
f 0 .5
f 0 1
f 0 1.5
f 0 2
f 0 2.5
f 0 3
f 0 3.5

i 1 0 4
</CsScore>
</CsoundSynthesizer>
