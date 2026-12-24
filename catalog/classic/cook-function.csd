<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-function.csd: Four Curves from Arithmetic
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                    ; Log function distortion

ain       soundin   "hamlet.aif"
ain       =         ain*32768

a2        =         (ain + 32767)/16384  ; Scale and DC shift
alog      =         log(a2)              ; Log function
          outall    (alog*16384)/32768   ; Scale output

          endin

          instr     2                    ; Polynominal function distortion

ain       soundin   "dl_break1.aif"
ain       =         ain*32768

ain       =         ain/32767            ; Scale input to +/-1
apoly     =         ain - (ain*ain*ain)  ; Polynominal function
          outall    (apoly*85196)/32768  ; Scale output

          endin

          instr     3                    ; x*2 - x^2 function (Even harmonic distortion)

ain       soundin   "hamlet.aif"
ain       =         ain*32768

ain       =         ain/32767            ; Scale input to +/-1
apoly     =         ain*2 - ain*ain      ; x*2 - x^2 function
          outall    (apoly*32767/3)/32768 ; Scale output

          endin

          instr     4                    ; x*3 - x^3 distortion (Compresses Signal)

ain       soundin   "dl_break1.aif"
ain       =         ain*32768

ain       =         ain/32767            ; Scale input to +/-1
apoly     =         ain*3 - ain*ain*ain  ; x*3 - x^3 function
          outall    (apoly*16384)/32768  ; Scale output

          endin
</CsInstruments>
<CsScore>
;      Strt  Leng
i 1 0.00 1.50

;      Strt  Leng
i 2 2.00 1.50

;      Strt  Leng
i 3 4.00 1.50

;      Strt  Leng
i 4 6.00 1.50
e
</CsScore>
</CsoundSynthesizer>
