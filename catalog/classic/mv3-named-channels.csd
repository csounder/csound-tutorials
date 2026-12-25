<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-named-channels.csd: Send a Guitar to Another Instrument
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.12.10_chnset

          instr     1

a1        diskin2   "guitar.wav", 1, 0, 1
          chnset    a1, "guitar"  ; uscita del segnale a1

          endin

          instr     2

ainput    chnget    "guitar"      ; segnale a1 entra in ainput
k1        randomi   100, 2000, 1
a1        butterbp  ainput, k1, 1000
          outall    a1

          endin
</CsInstruments>
<CsScore>
i 1 0 8
i 2 0 8
</CsScore>
</CsoundSynthesizer>
