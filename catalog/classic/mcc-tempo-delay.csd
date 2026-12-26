<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-tempo-delay.csd: Echoes in Tempo
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Author: Iain McCurdy (2012)

          instr     1
kfback    init      0.8                ; Feedback, 0 to 1
kdamp     init      20000              ; Damping, 20 to 20000
kmix      init      0.5                ; Mix, 0 to 1
klevel    init      1                  ; Level, 0 to 1
kbpm      chnget    "HOST_BPM"         ;
kRhyMlt   init      4                  ; Rhy mult, 1 to 16
kClockSource init      0               ; Internal
kDelType  init      1                  ; Simple
kwidth    init      1                  ; Width, 0 to 1
          if kClockSource==0 then      ; if internal clock source has been chosen...
ktempo    =         90                 ; Tempo, 40 to 500
          else
ktempo    chnget    "bpm"              ; tempo taken from host BPM
ktempo    limit     ktempo, 40, 500    ; limit range of possible tempo values. i.e. a tempo of zero would result in a delay time of infinity.
          endif

ktime     =         (60*kRhyMlt)/(ktempo*8) ; derive delay time. 8 in the denominator indicates that kRhyMult will be in demisemiquaver divisions
atime     interp    ktime              ; interpolate k-rate delay time to create an a-rate version which will give smoother results when tempo is modulated

ainL      diskin2   "fox.wav", 1, 0, 1 ; the live input
ainR      =         ainL

          if kDelType==0 then          ; if 'simple' delay type is chosen...
abuf      delayr    5
atapL     deltap3   atime
atapL     tone      atapL, kdamp
          delayw    ainL+(atapL*kfback)

abuf      delayr    5
atapR     deltap3   atime
atapR     tone      atapR, kdamp
          delayw    ainR+(atapR*kfback)
          else                         ; otherwise 'ping-pong' delay type must have been chosen
; offset delay (no feedback)
abuf      delayr    5
afirst    deltap3   atime
afirst    tone      afirst, kdamp
          delayw    ainL

; left channel delay (note that 'atime' is doubled)
abuf      delayr    10                 ;
atapL     deltap3   atime*2
atapL     tone      atapL, kdamp
          delayw    afirst+(atapL*kfback)

; right channel delay (note that 'atime' is doubled)
abuf      delayr    10
atapR     deltap3   atime*2
atapR     tone      atapR, kdamp
          delayw    ainR+(atapR*kfback)

; create width control. note that if width is zero the result is the same as 'simple' mode
atapL     =         afirst+atapL+(atapR*(1-kwidth))
atapR     =         atapR+(atapL*(1-kwidth))

          endif

amixL     ntrpol    ainL, atapL, kmix  ; CREATE A DRY/WET MIX BETWEEN THE DRY AND THE EFFECT SIGNAL
amixR     ntrpol    ainR, atapR, kmix  ; CREATE A DRY/WET MIX BETWEEN THE DRY AND THE EFFECT SIGNAL
          outs      amixL * klevel, amixR * klevel
          endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
