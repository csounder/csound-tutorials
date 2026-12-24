<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; flx-ats-noise-resynthesis.csd: ATS: Resynthesis from Noise
; Oscar Pablo Di Liscia. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Some macros

          instr     1

iatsfile  =         p8
i_duration ATSinfo   iatsfile, 7

iamp      =         p4                   ; amplitude scaler

inb       =         (p5 < 1 ? 25 : p5)   ; inb can not be <=0
ibofst    =         (p6 < 0 ? 0 : p6)    ; band offset cannot be < 0
ibincr    =         (p7 < 1 ? 1 : p7)    ; band increment cannot be <= 0
imax      =         ibofst + inb*ibincr  ; max. bands allowed

          if imax <= 25 igoto OK
; if we are here, something is wrong!
; set nb to zero, so as the output will be zero and the user knows
inb       =         0
ibofst    =         0
ibincr    =         1
OK:                                      ; data is OK

ktime     linseg    0, p3, i_duration
asig      ATSaddnz  ktime, iatsfile, inb, ibofst, ibincr

          outall    asig*iamp
          endin
</CsInstruments>
<CsScore>
; change to put any ATS file you like

;    start dur  amp nbands bands_offset bands_incr atsfile
i 1 0 7.32 1 25 0  1 "female-speech.ats"  ; all bands
i 1 + .    . 15 10 1 "female-speech.ats"  ; from 10 to 25 step 1
i 1 + .    . 8  1  3 "female-speech.ats"  ; from 1 to 24 step 3
i 1 + .    . 5  15 1 "female-speech.ats"  ; from 15 to 20 step 1

e
</CsScore>
</CsoundSynthesizer>
