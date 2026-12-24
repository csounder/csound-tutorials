<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-powershape.csd: Powershape: Bending a Voice
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr is set by the host

gisine    ftgen     0, 0, 4096, 10, 1            ; ,0,1/2,0,1/4,0,1/8,0,1/16,0,1/32,0,1/64
i_        ftgen     1000, 0, 256, 10, 1

          instr     1
kporttime linseg    0, 0.001, 0.05               ; portamento time ramps up from zero
gkshape   =         1                            ; amount, 0.1 to 100
gkshape   portk     gkshape, kporttime
gklevel   =         0.5                          ; level, 0 to 50
gklevel   portk     gklevel, kporttime
gklevel   portk     gklevel, kporttime
gkTestTone init      0                           ; TestTone
          if gkTestTone==1 then                  ; if test tone selected...
koct      rspline   4, 8, 0.2, 0.5
asigL     poscil    1, cpsoct(koct), gisine      ; ...generate a tone
asigR     =         asigL                        ; right channel equal to left channel
          else                                   ; otherwise...
asigL     diskin2   "fox.wav", 1, 0, 1           ; the live input
asigR     =         asigL
          endif
ifullscale =         0dbfs                       ; DEFINE FULLSCALE AMPLITUDE VALUE
aL        powershape asigL, gkshape, ifullscale  ; CREATE POWERSHAPED SIGNAL
aR        powershape asigR, gkshape, ifullscale  ; CREATE POWERSHAPED SIGNAL
alevel    interp    gklevel
          outs      aL * alevel, aR * alevel

; display transfer function
          if changed:k(gkshape)==1 then
          reinit    REBUILD_TF
          endif
REBUILD_TF:
kPtr      init      0
          while kPtr<ftlen(1000) do
kVal      init      -1
aVal      powershape a(kVal), gkshape, ifullscale ; CREATE POWERSHAPED SIGNAL
          tablew    k(aVal), kPtr, 1000
kPtr      +=        1
kVal      +=        2/ftlen(1000)
          od

          rireturn
          endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
