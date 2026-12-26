<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-pink-noise.csd: Pink Noise in Three Recipes
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr set by host

          instr     1
konoff    init      1                   ; On
          if konoff==0 goto SKIP        ; if on/off switch is off jump to skip label
kmethod   =         1                   ; Method, 1 to 3: Gardner | Kellet | Kellet 2
kmethod   =         kmethod - 1
knumbands init      20                  ; Number of bands, 4 to 32
kamp      init      0.5                 ; Amplitude, 0 to 1
ktrig     changed   kmethod, knumbands  ; GENERATE BANG (A MOMENTARY '1') IF ANY OF THE INPUT VARIABLES CHANGE
          if ktrig==1 then              ; IF AN I-RATE VARIABLE HAS CHANGED
          reinit    UPDATE              ; BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE'
          endif                         ; END OF CONDITIONAL BRANCH
UPDATE:                                 ; LABEL CALLED 'UPDATE'
          if kmethod=0 then             ; IF GARDNER METHOD HAS BEEN CHOSEN...
asigL     pinkish   a(kamp), i(kmethod), i(knumbands) ; GENERATE PINK NOISE
asigR     pinkish   a(kamp), i(kmethod), i(knumbands) ; GENERATE PINK NOISE
          else                          ; OTHERWISE (I.E. 2ND OR 3RD METHOD HAS BEEN CHOSEN)
anoise    unirand   2                   ; WHITE NOISE BETWEEN ZERO AND 2
anoise    =         (anoise-1)          ; OFFSET TO RANGE BETWEEN -1 AND 1
asigL     pinkish   anoise, i(kmethod)  ; GENERATE PINK NOISE
asigR     pinkish   anoise, i(kmethod)  ; GENERATE PINK NOISE
asigL     =         asigL * kamp        ; RESCALE AMPLITUDE WITH gkpinkamp
asigR     =         asigR * kamp        ; RESCALE AMPLITUDE WITH gkpinkamp
          endif                         ; END OF CONDITIONAL
          rireturn                      ; RETURN FROM REINITIALISATION PASS
          outs      asigL, asigR        ; SEND AUDIO SIGNAL TO OUTPUT
SKIP:                                   ; A label. Skip to here is on/off switch is off
          endin
</CsInstruments>
<CsScore>
i 1 0 36  ; instrument that reads in widget data
</CsScore>
</CsoundSynthesizer>
