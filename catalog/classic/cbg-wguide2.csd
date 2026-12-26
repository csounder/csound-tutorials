<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-wguide2.csd: Two Waveguides: Metal and Bars
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr is set by the host

; Author: Iain McCurdy (2012)

          instr     1
kporttime linseg    0, 0.001, 0.05
gkfreq1   =         160                        ; Frequency 1, 20 to 8000
gkfreq1   portk     gkfreq1, kporttime
afreq1    interp    gkfreq1
gkfreq2   =         160                        ; Frequency 2, 20 to 8000
gkfreq2   portk     gkfreq2, kporttime
afreq2    interp    gkfreq2
gkcutoff1 init      8000                       ; Cutoff 1, 20 to 20000
gkcutoff2 init      8000                       ; Cutoff 2, 20 to 20000
gkfeedback1 =         0.2                      ; F back 1, -0.999 to 0.999
gkfeedback2 =         0.2                      ; F back 2, -0.999 to 0.999
gkmix     init      0.7                        ; Mix, 0 to 1
gklevel   init      0.7                        ; Level, 0 to 1
; asigL, asigR    diskin2    "Seashore.wav",1,0,1            ;USE SOUND FILE FOR TESTING
asigL     diskin2   "fox.wav", 1, 0, 1         ; the live input
asigR     =         asigL

kFBtot    =         gkfeedback1 + gkfeedback2  ; protect against combined feedbacks greater than 0.5
          if kFBtot>0.5 then
gkfeedback1 =         gkfeedback1 / (kFBtot*2)
gkfeedback2 =         gkfeedback2 / (kFBtot*2)
          else
gkfeedback1 =         gkfeedback1
gkfeedback2 =         gkfeedback2
          endif

aplk      init      0
kpluck    init      0                          ; Pluck
          if changed(kpluck)==1 then
aplk      =         1
asigL     +=        aplk
asigR     +=        aplk
          endif

aresL     wguide2   asigL, afreq1, afreq2, gkcutoff1, gkcutoff2, gkfeedback1, gkfeedback2
aresR     wguide2   asigR, afreq1, afreq2, gkcutoff1, gkcutoff2, gkfeedback1, gkfeedback2
aresL     dcblock2  aresL                      ; BLOCK DC OFFSET
aresR     dcblock2  aresR                      ; BLOCK DC OFFSET
amixL     ntrpol    asigL, aresL, gkmix
amixR     ntrpol    asigR, aresR, gkmix
          outs      (amixL*gklevel)*.53, (amixR*gklevel)*.53 ; WGUIDE1 OUTPUTS ARE SENT OUT
          endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
