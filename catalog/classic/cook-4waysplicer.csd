<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-4waysplicer.csd: Four-Way Splicer
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; 4-Way Splicer: Switches between inputs when at similar level
          setksmps  1

ilevl     =         p4                ; Output level
irange    =         (2^p5)/65536      ; Similarity needed to splice: 1 to 16 bits
kcount    init      0                 ; Initialize counter
kgate1    init      1                 ; Initialize gate 1
kgate2    init      0                 ; Initialize gate 1
kgate3    init      0                 ; Initialize gate 1
kgate4    init      0                 ; Initialize gate 1

ain1      diskin    "dl_break1.aif", 1, 0, 1
ain1      =         ain1*32768
ain2      diskin    "hamlet.aif", 1, 0, 1
ain2      =         ain2*32768
ain3      diskin    "dl_break1.aif", 1, 0, 1
ain3      =         ain3*32768
ain4      diskin    "hamlet.aif", 1, 0, 1
ain4      =         ain4*32768

kin1      downsamp  ain1              ; Convert to kr
kin2      downsamp  ain2              ; Convert to kr
kin3      downsamp  ain3              ; Convert to kr
kin4      downsamp  ain4              ; Convert to kr
kin1      =         int(kin1*irange)  ; Quantise
kin2      =         int(kin2*irange)  ; Quantise
kin3      =         int(kin3*irange)  ; Quantise
kin4      =         int(kin4*irange)  ; Quantise
          if kcount = 1 goto step2    ; Select input pair to compare
          if kcount = 2 goto step3
          if kcount = 3 goto step4
          if kcount = 4 goto step1
step1:
          if kin1 != kin2 goto out    ; If unequal go to output
kgate1    =         0                 ; Set gates
kgate2    =         1
kgate3    =         0
kgate4    =         0
kcount    =         1                 ; Set count
          goto out
step2:
          if kin2 != kin3 goto out    ; If unequal go to output
kgate1    =         0                 ; Set gates
kgate2    =         0
kgate3    =         1
kgate4    =         0
kcount    =         2                 ; Set count
          goto out
step3:
          if kin3 != kin4 goto out    ; If unequal go to output
kgate1    =         0                 ; Set gates
kgate2    =         0
kgate3    =         0
kgate4    =         1
kcount    =         3                 ; Set count
          goto out
step4:
          if kin4 != kin1 goto out    ; If unequal go to output
kgate1    =         1                 ; Set gates 2
kgate2    =         0
kgate3    =         0
kgate4    =         0
kcount    =         4                 ; Set count
out:                                  ; Output section
aout1     =         ain1*kgate1 + ain2*kgate2 ; Gate input signals to splice
aout2     =         ain3*kgate3 + ain4*kgate4 ; Gate input signals to splice
          outall    ((aout1 + aout2)*ilevl)/32768 ; Output and level

          endin
</CsInstruments>
<CsScore>
;      Strt  Leng  Levl  Range: 1 to 16 bits
i 1 0.00 4.00 1.00 02
i 1 4.00 .    .    15
e
</CsScore>
</CsoundSynthesizer>
