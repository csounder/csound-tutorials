<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rcb-speech-stutter.csd: Stutter
; Unknown author. From The Csound Catalog: Processing Studies. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
asource   soundin   "hamlet.aif"
; ain,bps,subdiv,barlength,phrasebars,numrepeats,
; stutterspeed,stutterchance,envelopingon
asig      bbcutm    asource, 2, 32, 1, 1, 2, 4, 0.6, 1
          outall    asig
          endin
</CsInstruments>
<CsScore>
f 1 0 256 10 1
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
