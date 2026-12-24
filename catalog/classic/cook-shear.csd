<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-shear.csd: Delay for the Negative Half
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1        ; Delays negative half of signal

ilevl     =         p4*2     ; Output level
idelay    =         p5/1000  ; Delay in ms
imix      =         p6       ; Mix: 0=Neg 1=Pos

ain       soundin   "dl_break1.aif"

apos      limit     ain, 0, .65
aneg      limit     ain, -.65, 0
adel      delay     aneg, idelay
amix      =         apos*imix + adel*(1 - imix)
          outall    amix*ilevl

          endin
</CsInstruments>
<CsScore>
; Delay in ms

;   Strt Leng Levl Delay Balance+/
i 1 0.00 1.50 1.00 5.00  0.50
i 1 2.00 .    .    .     0.75
i 1 4.00 .    .    .     0.25
i 1 6.00 .    .    50.0  0.50
e
</CsScore>
</CsoundSynthesizer>
