<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bks-zucco-gen-11.csd: Four Cosine Spectra
; Giorgio Zucco. From The Csound Catalog: Books: Zucco and Lazzarini. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.3.26_Gen11

          instr     1  ; gen11
iamp      =         .6
iwave     =         p4
kenv      adsr      .6, .3, 1, 0
a1        poscil    iamp*kenv, 220, iwave
          outall    a1

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 11 10 1
f 2 0 16384 11 10 5
f 3 0 16384 11 20 1
f 4 0 16384 11 40 10

i 1 0 5 1
s
i 1 0 5 2
s
i 1 0 5 3
s
i 1 0 5 4
s
</CsScore>
</CsoundSynthesizer>
