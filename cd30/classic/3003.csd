<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3003.csd: Metal Birds in FM
; Kim Cascone. From The Csound Book, CD-ROM chapter 30. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvbsig  init      0                 ; TO THE REVERB

          instr     5                 ; FM WITH A REVERSE ENVELOPE
kcps      =         p4
kcar      =         p5
kmod      =         p6
kndx      =         p8
kamp      =         p9
krvb      =         p10
afm       foscili   kamp,kcps,kcar,kmod,kndx,11 ; F11 = HIRES SINE WAVE
afm1      oscil     afm,1/p3,18
afm2      =         afm1*400/6554    ; THIS INCREASES THE GAIN OF THE FOSCILI OUTX400
itheta    =         (p7-.5)*1.5708    ; FROM -45 TO 45 DEGREES
krtl      =         sqrt(2)/2*(cos(itheta)+sin(itheta)) ; CONSTANT POWER PANNING
krtr      =         sqrt(2)/2*(cos(itheta)-sin(itheta)) ; FROM C. ROADS, CM TUTORIAL, P. 460
al        =         afm2*krtl
ar        =         afm2*krtr
          outch     1, al, 2, ar
garvbsig  =         garvbsig+(afm2*krvb) ; SEND AMOUNT WAS .2
          endin

          instr     99                ; GLOBAL REVERB
a1        reverb2   garvbsig, p4, p5
          outch     1, a1, 2, a1
garvbsig  =         0
          endin
</CsInstruments>
<CsScore>
f11  0  2048  10 1        ; SINE
f18  0  512   5 1 512 256 ; REVERSE ENVELOPE

; ins  strt  dur  freq  car   mod   pan  index  amp   rvb
i 5    0     0.8  4500  3.25  1.1   0    9.7    4     0.09
i 5    0.85  0.8  5040  2.3   2.25  1    8.3    4     0.09
i 5    1     1    6340  3.3   1.35  0    8.2    4     0.09
i 5    1.75  1    2600  3.6   1.26  1    3.2    3.5   0.09
i 5    2.25  1    2750  2.74  1.33  0    2.33   3.25  0.09
i 5    5     1    5000  4     2.23  1    7.5    3     0.5
i 5    6     1.5  6000  5.25  2.76  0    8.9    3     0.5
; ins  strt  dur   time  hfdiff
i 99   0     11.5  6     .2
</CsScore>
</CsoundSynthesizer>
