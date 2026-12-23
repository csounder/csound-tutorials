<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-shuffler.csd: Loop Shuffler
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                     ; Divides Sample1 into equal slices then replays in random order
          setksmps  1

ilevl     =         p4*.95                ; Output level
irate     =         p5                    ; Rate
istep     =         p6/2                  ; Number of slices
ileng     =         ftsr(1)/ftlen(1)      ; Sample1 length
iseed     =         rnd(1)                ; Generate random seed value

krnd      randh     istep, irate, iseed   ; Generate random steps
krnd      =         int(krnd + istep)/istep*2 ; Quantise steps
kramp     oscili    1/irate, irate, 2     ; Generate index ramp
kenv      oscili    1, irate, 3           ; Generate envelope
kind      =         (krnd + kramp)*ileng  ; Calculate and scale index
asamp     table3    kind, 1, 1, 0, 1      ; Index drumloop2.aif
          outall    asamp*kenv*ilevl      ; Level, envelope and output

          endin
</CsInstruments>
<CsScore>
f 1 0 32768 1 "dl_break4.aif" 0 4 0  ; Sample
f 2 0 8193 -7 0 8192 1  ; Index ramp
f 3 0 8193 -7 0 296 1 7600 1 296 0  ; Envelope trapezoid

;   Strt Leng Levl Rate Steps
i 1 0.00 2.00 1.00 3.71 21.0
i 1 2.00 .    .    45.7 1000
e
</CsScore>
</CsoundSynthesizer>
