<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-heintz-generative-8.csd: Generative Workshop, Step 8: A Master
; Joachim Heintz. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      (1)
          instr     1999    ; the end
          event_i   "e", 0, 180
          endin

          instr     Master  ; shapes the big movements of parameters

; apply complementary movement for duration and start
gkMeanStart =         loopseg:k(1/20, 0, 0, 2, 1, 0.2, 1)
; gkMeanSart = randomi:k(0.2,2,1/10,3) // uncomment this to try as alternative
gkMeanDur =         2.3 - gkMeanStart
; have the first schedule here to avoid zero start values
          schedule("SimpleSelf",1/kr,1)

          endin

          schedule("Master",0,-1)

          instr     SimpleSelf

; get a mean value for the duration as current state of gkMeanDur
iMeanDuration =         i(gkMeanDur)

; get a mean value for start as current state of gkMeanStart
iMeanStart =         i(gkMeanStart)

; minimum for random selection is mean/2, maximum is mean*2
p3        =         random:i(iMeanDuration/2, iMeanDuration*2)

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
</CsInstruments>
<CsScore>
i 1999 0 180  ; stops after 180 seconds
</CsScore>
</CsoundSynthesizer>
