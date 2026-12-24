<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-wierd1.csd: Quantisation Hell
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1           ; Reads and writes same table - quantisation hell!

ilevl     =         p4*.55      ; Output level
ipitch    =         cpspch(p5)  ; Pitch
iofset    =         p6          ; ?

a1        oscil     1, ipitch + iofset, 1
a2        phasor    ipitch
          tablew    a1, a2, 1, 1, 0, 2
a3        table     a1, 1, 1, 0, 1
          outall    a3*ilevl

          endin
</CsInstruments>
<CsScore>
f 1 0 1025 10 1  ; Sine

;   Strt Leng Levl Pitch Offset
i 1 0.00 8.00 1.00 06.00 0.125
e
</CsScore>
</CsoundSynthesizer>
