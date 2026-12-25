<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rcb-speech-rolls.csd: Every Half Beat, Maybe Twice
; Unknown author. From The Csound Catalog: Processing Studies. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
asource   diskin    "hamlet.aif", 1, 0, 1

; 16th note cuts- but cut size 2 over half a beat.
; each half beat will eiather survive intact or be turned into
; the first sixteenth played twice in succession

asig      bbcutm    asource, 2.6937, 2, 0.5, 1, 2, 2, 1.0, 0
          outall    asig
          endin
</CsInstruments>
<CsScore>
i 1 0 30
e
</CsScore>
</CsoundSynthesizer>
