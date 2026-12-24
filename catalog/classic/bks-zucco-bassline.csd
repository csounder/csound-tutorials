<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-zucco-bassline.csd: Bass Line
; Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.3.5_Bassline

          instr     1

kfreq     =         p4                                 ; velocitâ¡ loop
ktrig     =         0
kamp      =         .7
ksig      loopseg   kfreq, ktrig, 0, 0, 1, kamp, 1, 0  ; inviluppo ampiezza
knote     lpshold   kfreq, ktrig, 1, cpspch(6.01), 1, cpspch(7.00), 1, cpspch(6.02), 1, cpspch(9.00), 1, cpspch(6.01), \
                      1, cpspch(7.02), 1, cpspch(9.00), 1, cpspch(6.01), 1, cpspch(6.02), 1
a1        vco2      ksig, knote                        ; vco sawtooth
kmoog     linseg    100, p3/2, 9000, p3/2, 100         ; frequenza controllo filtro moog
afilt     moogladder a1, kmoog, .6                     ; emulazione filtro moog
          outall    afilt*2.3                          ; uscita vco filtrato

          endin
</CsInstruments>
<CsScore>
i 1 0 20 .8
</CsScore>
</CsoundSynthesizer>
