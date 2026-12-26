<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-delay-modes.csd: Simple, Ping-Pong or Reversed
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Author: Iain McCurdy (2012)

          instr     1
ktime     =         0.4                      ; Time: Time, 0.001 to 10
kcutoff   init      20000                    ; Cutoff, 20 to 20000
kfeedback init      0.5                      ; Time: Feedback, 0 to 1
kmix      init      0.5                      ; Mix: Mix, 0 to 1
klevel    init      0.7                      ; Mix: Level, 0 to 1
asigL     diskin2   "fox.wav", 1, 0, 1       ; the live input
asigR     =         asigL
kporttime linseg    0, 0.01, 0.03            ; CREATE A VARIABLE THAT WILL BE USED FOR PORTAMENTO TIME
ktime     portk     ktime, kporttime         ; PORTAMENTO SMOOTHING OF DELAT TIME
atime     interp    ktime                    ; INTERPOLATED A-RATE VERSION OF DELAY TIME
ktype     init      1                        ; Time: Type, 1 to 2: Ping Pong | Stereo
          if ktype==1 then
aL_OS     vdelay    asigL, (atime*1000)/2, (10*1000)/2 ; DELAYED OFFSET OF LEFT CHANNEL (FIRST 'PING')
; LEFT CHANNEL
abuf      delayr    10                       ; ESTABLISH DELAY BUFFER
aDelL     deltapi   atime                    ; TAP BUFFER
aDelL     tone      aDelL, kcutoff           ; LOWPASS FILTER DELAY TAP
          delayw    aL_OS+(aDelL*kfeedback)  ; WRITE INPUT AUDIO INTO BUFFER
; RIGHT CHANNEL
abuf      delayr    10                       ; ESTABLISH DELAY BUFFER
aDelR     deltapi   atime                    ; TAP BUFFER
aDelR     tone      aDelR, kcutoff           ; LOWPASS FILTER DELAY TAP
          delayw    asigR+(aDelR*kfeedback)  ; WRITE INPUT AUDIO INTO BUFFER
amixL     ntrpol    asigL, aDelL+aL_OS, kmix ; MIX DRY AND WET SIGNALS (LEFT CHANNEL)
amixR     ntrpol    asigR, aDelR, kmix       ; MIX DRY AND WET SIGNALS (RIGHT CHANNEL)
          elseif ktype==2 then
; LEFT CHANNEL
abuf      delayr    10                       ; ESTABLISH DELAY BUFFER
aDelL     deltapi   atime                    ; TAP BUFFER
aDelL     tone      aDelL, kcutoff           ; LOWPASS FILTER DELAY TAP
          delayw    asigL+(aDelL*kfeedback)  ; WRITE INPUT AUDIO INTO BUFFER
; RIGHT CHANNEL
abuf      delayr    10                       ; ESTABLISH DELAY BUFFER
aDelR     deltapi   atime                    ; TAP BUFFER
aDelR     tone      aDelR, kcutoff           ; LOWPASS FILTER DELAY TAP
          delayw    asigR+(aDelR*kfeedback)  ; WRITE INPUT AUDIO INTO BUFFER
amixL     ntrpol    asigL, aDelL, kmix       ; MIX DRY AND WET SIGNALS (LEFT CHANNEL)
amixR     ntrpol    asigR, aDelR, kmix       ; MIX DRY AND WET SIGNALS (RIGHT CHANNEL)
          endif
          outs      amixL*klevel, amixR*klevel ; PING PONG DELAY OUTPUTS ARE SENT OUT
          endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
