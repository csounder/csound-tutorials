<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-heintz-generative-7.csd: Generative Workshop, Step 7: Mean Values
; Joachim Heintz. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      (0)
          instr     1999  ; the end
          event_i   "e", 0, 180
          endin

          instr     SimpleSelf

; set a mean value for the duration
iMeanDuration =         2

; minimum for random selection is mean/2, maximum is mean*2
p3        =         random:i(iMeanDuration/2, iMeanDuration*2)

; set a mean value for start
iMeanStart =         1    ; compare to 3

; again random selection based on this mean value
iStart    =         random:i(iMeanStart/2, iMeanStart*2)

; create random pitch (in MIDI notes) and convert
iFreq     =         mtof:i(random:i(70, 80))

; create random volume in decibel
iDb       =         random:i(-20, -10)

; convert to amplitude
iAmp      =         ampdb:i(iDb)

aEnv      =         transeg:a(iAmp, p3, -3, 0)
aSine     =         poscil:a(aEnv, iFreq)
          outall    (aSine)

; call another instance after this instances has finished
          schedule("SimpleSelf",iStart,1)

          endin

          schedule("SimpleSelf",0,1)
</CsInstruments>
<CsScore>
i 1999 0 180  ; stops after 180 seconds
</CsScore>
</CsoundSynthesizer>
