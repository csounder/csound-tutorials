<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3008.csd: Cascade of Harmonics
; Kim Cascone. From The Csound Book, CD-ROM chapter 30. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvbsig  init      0                 ; TO THE REVERB

          instr     8                 ; CASCADE OF HARMONICS
i1        =         p6                ; INIT VALUES CORRESPOND TO FREQ.
i2        =         2*p6              ; OFFSETS FOR OSCILLATORS BASED ON ORIGINAL P6
i3        =         3*p6
i4        =         4*p6
ampenv    linen     p5,30,p3,30       ; ENVELOPE
a1        oscili    ampenv,p4,20
a2        oscili    ampenv,p4+i1,20   ; NINE OSCILLATORS WITH THE SAME AMPENV
a3        oscili    ampenv,p4+i2,20   ; AND WAVEFORM, BUT SLIGHTLY DIFFERENT
a4        oscili    ampenv,p4+i3,20   ; FREQUENCIES TO CREATE THE BEATING EFFECT
a5        oscili    ampenv,p4+i4,20
a6        oscili    ampenv,p4-i1,20   ; P4 = FREQ OF FUNDAMENTAL (HZ)
a7        oscili    ampenv,p4-i2,20   ; P5 = AMP
a8        oscili    ampenv,p4-i3,20   ; P6 = INITIAL OFFSET OF FREQ - .03 HZ
a9        oscili    ampenv,p4-i4,20
asnd      =         (a1+a2+a3+a4+a5+a6+a7+a8+a9)/9
          outch     1, a1+a3+a5+a7+a9, 2, a2+a4+a6+a8
garvbsig  =         garvbsig+(asnd*.85)
          endin

          instr     99                ; GLOBAL REVERB
a1        reverb2   garvbsig, p4, p5
          outch     1, a1, 2, a1
garvbsig  =         0
          endin
</CsInstruments>
<CsScore>
f20  0  1024  10 1 0 0 0 .7 .7 .7 .7 .7 .7 ; ALMOST SQUARE

; ins  strt  dur  freq  amp      offset
i 8    0     60   93    0.13733  0.03
; ins  strt  dur  time  hfdiff
i 99   0     64   6     .2
</CsScore>
</CsoundSynthesizer>
