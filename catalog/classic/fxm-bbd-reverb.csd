<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-bbd-reverb.csd: The Reverb of an Old Chip
; Steven Cook. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                   ; MN3011 BBD Reverb
ilevl     =         p4                  ; Output level
idelay    =         p5/4                ; Delay factor
ifdbk     =         p6                  ; Feedback
iecho     =         p7                  ; Reverb amount
afdbk     init      0
ain       diskin2   "fox.wav", 1, 0, 1  ; the live input
ain       =         ain + afdbk*ifdbk
atemp     delayr    1
atap1     deltapi   .0396*idelay
atap2     deltapi   .0662*idelay
atap3     deltapi   .1194*idelay
atap4     deltapi   .1726*idelay
atap5     deltapi   .2790*idelay
atap6     deltapi   .3328*idelay
          delayw    ain
afdbk     butterlp  atap6, 7000
abbd      sum       atap1, atap2, atap3, atap4, atap5, atap6
abbd      butterlp  abbd, 7000
          outall    ((ain + abbd*iecho)*ilevl)*.83
          endin
</CsInstruments>
<CsScore>
;   Strt Leng  Levl Delay Fdbk Reverb
i 1 0.00 24.00 1.00 3.00  0.35 0.25
</CsScore>
</CsoundSynthesizer>
