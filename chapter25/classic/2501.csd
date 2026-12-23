<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2501.csd: A Voice That Circles Your Head
; Elijah Breder and David McIntyre. From The Csound Book, chapter 25. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2501              ; HRTFER EXAMPLE ORCHESTRA
iazstart  =         p4
iazend    =         p5
ielstart  =         p6
ielend    =         p7
; MOVE THE SOUND HORIZONTALLY FROM IAZSTART TO IAZEND
kaz       line      iazstart, p3, iazend
; MOVE THE SOUND VERTICALLY FROM IELSTART TO IELEND
kel       line      ielstart, p3, ielend
asrc      soundin   "speech1.aiff"
aleft, aright hrtfer asrc, kaz, kel, "HRTFcompact"
aleftscale =        aleft*300         ; HRTFER IS VERY QUIET, SO SCALE IT UP
arightscale =       aright*300
          outch     1, aleftscale, 2, arightscale
          endin
</CsInstruments>
<CsScore>
; ins   strt  dur  az1  az2  el1  el2
i 2501  0     5    0    360  -45  45
</CsScore>
</CsoundSynthesizer>
