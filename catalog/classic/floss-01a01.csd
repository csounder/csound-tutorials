<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-01a01.csd: What Happens Above Half the Sample Rate
; Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; example by Joachim Heintz

          instr     1
asig      oscils    .2, p4, 0
          outs      asig*4.3, asig*4.3
          endin
</CsInstruments>
<CsScore>
i 1 0 2 1000  ; 1000 Hz tone
i 1 3 2 43100  ; 43100 Hz tone sounds like 1000 Hz because of aliasing
</CsScore>
</CsoundSynthesizer>
