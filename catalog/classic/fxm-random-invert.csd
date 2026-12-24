<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-random-invert.csd: Some Waves Upside Down
; Steven Cook. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                     ; Random wavecycle invert
          setksmps  1

ilevl     =         p4                    ; Output level
inv       =         p5*2 - 1              ; % Inverted

ain       diskin2   "fox.wav", 1, 0, 1    ; the live input

kin       downsamp  ain                   ; Convert input to kr
krand     rand      1                     ; Generate random signal
kzero     trigger   kin, 0, 0             ; Detect zero crossings
          if kzero = 0 goto output        ; Do nothing if not zero
          if krand + inv < 0 goto invert  ; Goto invert if random < 0
ainvert   =         1                     ; Don't invert wavecycle
          goto output
invert:
ainvert   =         -1                    ; Invert wavecycle
output:
          outall    (ain*ainvert*ilevl)*.85 ; Output, invert and level

          endin
</CsInstruments>
<CsScore>
; Invert: 0=0% 1=100% (50% is maximum effect)

;   Strt Leng  Levl Invert
i 1 0.00 11.47 1.00 0.50
</CsScore>
</CsoundSynthesizer>
