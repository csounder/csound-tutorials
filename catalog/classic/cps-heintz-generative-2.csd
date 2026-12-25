<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-heintz-generative-2.csd: Generative Workshop, Step 2: With Sound
; Joachim Heintz. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1999  ; the end
          event_i   "e", 0, 180
          endin

          instr     SimpleSelf

; say hello
aEnv      =         transeg:a(0.2, p3, -3, 0)
aSine     =         poscil:a(aEnv, 500)
          outall    (aSine)

; call another instance of this instrument
          schedule("SimpleSelf",1,1)

          endin

          schedule("SimpleSelf",0,1)
</CsInstruments>
<CsScore>
i 1999 0 180  ; stops after 180 seconds
</CsScore>
</CsoundSynthesizer>
