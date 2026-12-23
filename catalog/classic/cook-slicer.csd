<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-slicer.csd: Slice and Repeat Time Stretch
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                         ; Advances through Sample by repeating slices
          setksmps  1

ilevl     =         p4*.93                    ; Output level
irate     =         p5                        ; Slicing rate
ishift    =         p6                        ; Distance traversed through Sample1
istep     =         irate*p3                  ; Number of steps
ileng     =         ftsr(1)/ftlen(1)          ; Sample1 length

kstep     oscili    istep, 1/p3, 2            ; Generate ramp at 1/p3
kstep     =         (int(kstep))/(istep - 1)  ; Quantise ramp
kramp     oscili    1/irate, irate, 2         ; Generate ramp at irate
kenv      oscili    1, irate, 3               ; Generate envelope
kind      =         (kstep*ishift + kramp)*ileng ; Calculate and scale index
asamp     table3    kind, 1, 1, 0, 1          ; drumloop2 indexing
aout      =         asamp*kenv*ilevl          ; Calculate and scale output
          outall    aout                      ; Output

          endin
</CsInstruments>
<CsScore>
f 1 0 32768 1 "dl_break3.aif" 0 4 0  ; drumloop2.aif
f 2 0 8193 -7 0 8192 1  ; Index ramp
f 3 0 8193 -7 0 96 1 8000 1 96 0  ; Envelope trapezoid

; Strt Leng Levl Rate Traversed: 1=100%
i 1    0.00 4.00 1.00 12.0       1.00
e
</CsScore>
</CsoundSynthesizer>
