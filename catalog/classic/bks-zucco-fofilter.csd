<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-zucco-fofilter.csd: Formant Filter on a Buzz
; Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.6.11_fofilter(nogui).csd

          instr     1
; additiva di parziali cosinusoidali

kcps      =         110           ; frequenza
knh       =         80            ; numero di armoniche
klh       =         1             ; armonica piË bassa
kmul      randomi   0, 1, 10      ; incrementa l'ampiezza delle parziali

kvib      lfo       2, 5

asig      gbuzz     .6, kcps+kvib, knh, klh, kmul, 1

; fofilter
kfreq     randomi   60, 2000, 1
kris      =         0.007
kdec      =         0.04
afilt     fofilter  asig, kfreq, kris, kdec

aout      clip      afilt, 0, .9  ; limiter

          outall    aout

          endin
</CsInstruments>
<CsScore>
; a cosine wave
f 1 0 16384 11 1

i 1 0 10
</CsScore>
</CsoundSynthesizer>
