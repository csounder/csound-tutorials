<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-rndinvert.csd: Cycles Turned Over by Chance
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                  ; Random wavecycle invert
          setksmps  1

ilevl     =         p4                 ; Output level
inv       =         p5*2 - 1           ; % Inverted

ain       soundin   "perotin.aif"

kin       downsamp  ain                ; Convert input to kr
krand     rand      1                  ; Generate random signal
kzero     trigger   kin, 0, 0          ; Detect zero crossings
          if kzero = 0 goto output     ; Do nothing if not zero
          if krand + inv < 0 goto invert ; Goto invert if random < 0
ainvert   =         1                  ; Don't invert wavecycle
          goto output
invert:
ainvert   =         -1                 ; Invert wavecycle
output:
          outall    ain*ainvert*ilevl  ; Output, invert and level

          endin
</CsInstruments>
<CsScore>
; Invert: 0=0% 1=100% (50% is maximum effect)

;   Strt Leng Levl Invert
i 1 0.00 1.47 1.00 0.50
e
</CsScore>
</CsoundSynthesizer>
