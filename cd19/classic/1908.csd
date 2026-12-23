<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1908.csd: Comb Filters
; Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 19. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

; COMB FILTERS

          instr     1                 ; NOISY WAVE TO TEST THE FILTERS
kamp      linen     1, .001, p3, .01
gkfreq    linseg    100, p3/2, 2000, p3/2, 100
anoise    rand      1
gasig     =         kamp*anoise
          endin

          instr     2                 ; INVERSE FIR COMB FILTER
; NOTCHES AT KFREQ, 2*KFREQ
iminfreq  =         20
kfeed     line      0, p3, 1
adel      delayr    1/iminfreq
acomb0    deltapi   1/gkfreq
          delayw    gasig
aout      =         gasig - kfeed*acomb0
          outall    aout*.15
          endin

          instr     3                 ; FIR COMB FILTER
; PEAKS AT KFREQ, 2*KFREQ
iminfreq  =         20
kfeed     line      0, p3, 1
adel      delayr    1/iminfreq
acomb0    deltapi   1/gkfreq
          delayw    gasig
aout      =         gasig + kfeed*acomb0
          outall    aout*.15
          endin

          instr     4                 ; IIR COMB FILTER
; PEAKS AT KFREQ, 2*KFREQ
iminfreq  =         20
kfeed     line      0, p3, .85        ; CAREFUL!
adel      delayr    1/iminfreq
acomb0    deltapi   1/gkfreq
afeed     =         gasig + kfeed*acomb0
aout      atone     afeed, 10
          delayw    afeed
          outall    aout*.1
          endin

          instr     5                 ; INVERSE IIR COMB FILTER
; PEAKS AT KFREQ, 3*KFREQ
iminfreq  =         20
kfeed     line      0, p3, .85        ; CAREFUL!
adel      delayr    1/iminfreq
acomb0    deltapi   1/(2*gkfreq)
afeed     =         gasig - kfeed*acomb0
          delayw    afeed
          outall    afeed*.1
          endin

          instr     6                 ; DRY SIGNAL TO COMPARE
          outall    gasig*.2
          endin
</CsInstruments>
<CsScore>
f1   0  8193  10 1

; ins  strt  dur
i 1    0     6

; DRY NOISE
; ins  strt  dur
i 6    0     6
; ins  strt  dur
i 1    6.5   6

; INVERSE FIR
; ins  strt  dur
i 2    6.5   6
; ins  strt  dur
i 1    13    6

; FIR
; ins  strt  dur
i 3    13    6
; ins  strt  dur
i 1    19.5  6

; IIR
; ins  strt  dur
i 4    19.5  6
; ins  strt  dur
i 1    26    6

; INVERSE IIR
; ins  strt  dur
i 5    26    6
</CsScore>
</CsoundSynthesizer>
