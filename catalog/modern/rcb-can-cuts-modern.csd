<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rcb-can-cuts-modern.csd: Cut Up a Tin Can
// Unknown author. From The Csound Catalog: Processing Studies. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  source:a = diskin:a("can5.aif", 1, 0, 1)
  sig:a = bbcutm(source, 120, 4, 4, 1, 2, 2, 1.0, 1)
  outall sig * 2.2
endin
</CsInstruments>
<CsScore>
i 1 0 12
</CsScore>
</CsoundSynthesizer>
