<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rcb-speech-stutter-modern.csd: Stutter
// Unknown author. From The Csound Catalog: Processing Studies. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 256, 10, 1)

instr 1
  source:a = soundin("hamlet.aif")
  // ain,bps,subdiv,barlength,phrasebars,numrepeats,
  // stutterspeed,stutterchance,envelopingon
  sig:a = bbcutm(source, 2, 32, 1, 1, 2, 4, 0.6, 1)
  outall sig
endin
</CsInstruments>
<CsScore>
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
