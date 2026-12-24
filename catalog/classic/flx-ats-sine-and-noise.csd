<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; flx-ats-sine-and-noise.csd: ATS: Balance of Tone and Noise
; Oscar Pablo Di Liscia. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Some macros

          instr     1
iatsfile  =         p11

i_number_of_partials ATSinfo   iatsfile, 3
i_duration ATSinfo   iatsfile, 7

iamp      =         p4                                    ; amplitude scaler
ifreqdev  =         2^(p5/12)                             ; frequency deviation (p5=semitones up or down)
isinlev   =         p6                                    ; deterministic part gain
inoislev  =         p7                                    ; residual part gain

inpars    =         (p8 < 1 ? i_number_of_partials : p8)  ; inpars can not be <=0
ipofst    =         (p9 < 0 ? 0 : p9)                     ; partial offset can not be < 0
ipincr    =         (p10 < 1 ? 1 : p10)                   ; partial increment can not be <= 0
imax      =         ipofst + inpars*ipincr                ; max. partials allowed

          if imax <= i_number_of_partials igoto OK
; if we are here, something is wrong!
; set npars to zero, so as the output will be zero and the user knows
inpars    =         0
ipofst    =         0
ipincr    =         1
OK:                                                       ; data is OK

ktime     linseg    0, p3, i_duration
asig      ATSsinnoi ktime, isinlev, inoislev, ifreqdev, iatsfile, inpars, ipofst, ipincr

          outall    (asig*iamp)*.3
          endin
</CsInstruments>
<CsScore>
; change to put any ATS file you like

;   start dur  amp freqdev sinlev noislev npars offset pincr atsfile
i 1 0     3.66 .79 0       1      0       0     0      1     "female-speech.ats"
; deterministic only
i 1 + 3.66 .79 0 0 1 0 0 1 "female-speech.ats"
; residual only
i 1 + 3.66 .79 0 1 1 0 0 1 "female-speech.ats"
; deterministic and residual
;   start dur  amp freqdev sinlev noislev npars offset pincr atsfile
i 1 +     3.66 2.5 0       1      0       80    60     1     "female-speech.ats"
; from partial 60 to partial 140, deterministic only
i 1 + 3.66 2.5 0 0 1 80 60 1 "female-speech.ats"
; from partial 60 to partial 140, residual only
i 1 + 3.66 2.5 0 1 1 80 60 1 "female-speech.ats"
; from partial 60 to partial 140, deterministic and residual
e
</CsScore>
</CsoundSynthesizer>
