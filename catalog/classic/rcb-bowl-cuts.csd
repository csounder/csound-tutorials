<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rcb-bowl-cuts.csd: Cut Up a Bowl Groove
; Unknown author. From The Csound Catalog: Processing Studies. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
asource   diskin    "bowlGroove1.aif", 1, 0, 1  ; a source breakbeat sample, wraparound lest it stop!

; cuts in eighth notes per 4/4 bar, up to 4 bar phrases, up to 1
; repeat in total (standard use) rare stuttering at 16 note speed,
; no enveloping
asig      bbcutm    asource, 2.6937, 8, 4, 4, 1, 2, 0.1, 0

          outs      asig*.85, asig*.85
          endin
</CsInstruments>
<CsScore>
i 1 0 10

e
</CsScore>
</CsoundSynthesizer>
