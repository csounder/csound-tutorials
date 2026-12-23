<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-2waysplicer.csd: Two-Way Splicer
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; 2-Way Splicer: Switches between inputs when at similar level
          setksmps  1

ilevl     =         p4                ; Output level
irange    =         (2^p5)/2          ; Similarity needed to splice: 1 to 16 bits
kcount    init      0
kgate1    init      1
kgate2    init      0

ain1      soundin   "marimba.aif"
ain2      soundin   "oboe.aif"

kin1      downsamp  ain1              ; Convert to kr
kin2      downsamp  ain2              ; Convert to kr
kin1      =         int(kin1*irange)  ; Quantise
kin2      =         int(kin2*irange)  ; Quantise
          if kcount = 1 goto look2    ; Flip count
          if kcount = 2 goto look1    ; Flip count
look1:
          if kin1 != kin2 goto out    ; If unequal, skip to output
kgate1    =         0
kgate2    =         1
kcount    =         1
          goto out
look2:
          if kin2 != kin1 goto out    ; If unequal, skip to output
kgate1    =         1
kgate2    =         0
kcount    =         2
out:                                  ; Output section
aout1     =         ain1*kgate1 + ain2*kgate2 ; Gate input signals to splice
          outall    aout1*ilevl       ; Output and level

          endin
</CsInstruments>
<CsScore>
;    Strt  Leng  Levl  Range: 1 to 16 bits
i 1 0.00 1.47 1.00 08
e
</CsScore>
</CsoundSynthesizer>
