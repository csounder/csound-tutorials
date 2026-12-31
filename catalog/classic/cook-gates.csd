<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-gates.csd: Four Gates
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1      ; Gate - passes signal over threshold
          setksmps  1

ilevl     =         p4     ; Level
ithresh   =         p5     ; Threshold

ain       soundin   "dl_break1.aif"

kin       downsamp  ain
kpos      limit     kin, 0, 1
kneg      limit     kin, -1, 0
kgate1    =         (kpos > ithresh ? kpos : 0)
kgate2    =         (kneg <-ithresh ? kneg : 0)
kgate     =         kgate1 + kgate2
agate     upsamp    kgate
          outall    (agate*ilevl)*0.513

          endin

          instr     2      ; Gate - passes signal under threshold
          setksmps  1

ilevl     =         p4/p5  ; Level scaled to compensate for clipping
ithresh   =         p5     ; Threshold

ain       soundin   "hamlet.aif"

kin       downsamp  ain
kpos      limit     kin, 0, 1
kneg      limit     kin, -1, 0
kgate1    =         (kpos < ithresh ? kpos : 0)
kgate2    =         (kneg >-ithresh ? kneg : 0)
kgate     =         kgate1 + kgate2
agate     upsamp    kgate
          outall    (agate*ilevl)*0.513

          endin

          instr     3      ; Gate - passes loudest input
          setksmps  1

ilevl     =         p4     ; Output level

ain1      soundin   "dl_break1.aif"
ain2      soundin   "hamlet.aif"

kin1      downsamp  ain1
kin2      downsamp  ain2
kpos1     limit     kin1, 0, 1
kneg1     limit     kin1, -1, 0
kpos2     limit     kin2, 0, 1
kneg2     limit     kin2, -1, 0
kgate1    =         (kpos1 > kpos2 ? kpos1 : kpos2)
kgate2    =         (kneg1 < kneg2 ? kneg1 : kneg2)
kgate     =         kgate1 + kgate2
agate     upsamp    kgate
          outall    (agate*ilevl)*0.513

          endin

          instr     4      ; Gate - passes quietest input
          setksmps  1

ilevl     =         p4     ; Output level

ain1      soundin   "dl_break1.aif"
ain2      soundin   "hamlet.aif"

kin1      downsamp  ain1
kin2      downsamp  ain2
kpos1     limit     kin1, 0, 1
kneg1     limit     kin1, -1, 0
kpos2     limit     kin2, 0, 1
kneg2     limit     kin2, -1, 0
kgate1    =         (kpos1 < kpos2 ? kpos1 : kpos2)
kgate2    =         (kneg1 > kneg2 ? kneg1 : kneg2)
kgate     =         kgate1 + kgate2
agate     upsamp    kgate
          outall    (agate*ilevl)*0.513

          endin
</CsInstruments>
<CsScore>
; Passes signal over threshold
;   Strt Leng Levl Thresh
i 1 0.00 1.50 1.00 0.50

; Passes signal under threshold
;   Strt Leng Levl Thresh
i 2 2.00 1.50 1.00 0.25

; Passes loudest input
;   Strt Leng Levl
i 3 4.00 1.50 1.00

; Passes quietest input
;   Strt Leng Levl
i 4 6.00 1.50 1.00
e
</CsScore>
</CsoundSynthesizer>
