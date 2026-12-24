<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-comparator.csd: Comparator
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1  ; Comparator (Input > 0)
          setksmps  1

ilevl     =         p4
ibal      =         p5

ain       soundin   "marimba.aif"

kin       downsamp  ain
kcom      =         (kin > 0 ? .35 : -.35)
acom      upsamp    kcom
          outall    acom*ibal + ain*(1 - ibal)

          endin

          instr     2  ; Comparator (Input1 > Input2)
          setksmps  1

ilevl     =         p4

ain1      soundin   "marimba.aif"
ain2      soundin   "oboe.aif"

kin1      downsamp  ain1
kin2      downsamp  ain2
kcom      =         (kin1 > kin2 ? .35 : -.35)
acom      upsamp    kcom
          outall    acom*ilevl

          endin
</CsInstruments>
<CsScore>
; Input > 0
;    Strt  Leng  Levl  Mix(0=Input, 1=Output)
i 1 0.00 1.47 1.00 1.00

; Input1 > Input2
;   Strt Leng Levl
i 2 2.00 1.47 1.00
</CsScore>
</CsoundSynthesizer>
