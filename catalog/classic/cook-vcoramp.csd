<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-vcoramp.csd: From Sawtooth to Triangle
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1           ; Variable ramp VCO

ilevl     =         p4*.7       ; Output level
ifreq     =         cpspch(p5)  ; Pitch
ishape    =         p6          ; Ramp shape

aramp     oscili    1, ifreq, 1
aramp1    limit     aramp, 0, ishape
aramp2    limit     aramp, ishape, 1

aramp3    =         aramp1*(1/ishape) - (aramp2 - ishape)*1/(1 - ishape)
aout      =         (aramp3 - .5)*2
          outall    aout*ilevl

          endin
</CsInstruments>
<CsScore>
f 1 0 8193 -7 0 8192 1  ; Ramp

;   Strt Leng Levl Pitch Shape
i 1 0.00 1.00 1.00 08.00 0.25
i 1 +    .    .    .     0.50
i 1 +    .    .    .     0.75
i 1 +    .    .    .     0.999
e
</CsScore>
</CsoundSynthesizer>
