<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3006.csd: Noise Band, Widening
; Kim Cascone. From The Csound Book, CD-ROM chapter 30. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvbsig  init      0                 ; TO THE REVERB

          instr     2                 ; NOISE BAND
kfreq     =         p5
kramp     linseg    0,p3*.8,p4/3277,p3*.2,0 ; THIS CONTROLS THE AMP OF RANDI
kenv1     linen     p4,0, p3,10       ; THIS CONTROLS THE FRQ OF RANDI
anoise    randi     kramp,kenv1
aosc      oscil     anoise,kfreq,11   ; ANOISE IS FED TO THE A INPUT OF AOSC
kpan      oscil     1,.09,1
aosc2     reson     aosc,kpan+100,100,2 ; KPAN+100 IS OFFSET FOR FILTER SWEEP INPUT
          outch     1, aosc2*kpan, 2, aosc2*(1-kpan)
garvbsig  =         garvbsig+(aosc2*.2)
          endin

          instr     99                ; GLOBAL REVERB
a1        reverb2   garvbsig, p4, p5
          outch     1, a1, 2, a1
garvbsig  =         0
          endin
</CsInstruments>
<CsScore>
f1   0  512   9 1 1 0 ; SINE
f11  0  2048  10 1    ; SINE

; ins  strt  dur  amp   freq
i 2    0     12   1500  1000
i 2    8     12   1000  3000
i 2    16    12   200   2600
; ins  strt  dur  time  hfdiff
i 99   0     32   6     .2
</CsScore>
</CsoundSynthesizer>
