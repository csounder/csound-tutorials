<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-shear.csd: Shear
; Steven Cook. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                   ; Delays negative half of signal

ilevl     =         p4*2                ; Output level
idelay    =         p5/1000             ; Delay in ms
imix      =         p6                  ; Mix: 0=Neg 1=Pos

ain       diskin2   "fox.wav", 1, 0, 1  ; the live input

apos      limit     ain, 0, 32768
aneg      limit     ain, -32768, 0
adel      delay     aneg, idelay
amix      =         apos*imix + adel*(1 - imix)
          outall    (amix*ilevl)*.6

          endin
</CsInstruments>
<CsScore>
; Delay in ms

;   Strt  Leng Levl Delay Balance+/
i 1 0.00  4    1.00 5.00  0.50
i 1 4.00  .    .    .     0.75
i 1 8.00  .    .    .     0.25
i 1 12.00 .    .    50.0  0.50
</CsScore>
</CsoundSynthesizer>
