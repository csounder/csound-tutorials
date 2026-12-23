<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3005.csd: Snapshots of Reson
; Kim Cascone. From The Csound Book, CD-ROM chapter 30. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
anoise    rand      2000/32768        ; WHITE NOISE
kline     line      2000, p3, 0       ; SWEEP FOR THE FILTER
afilt     reson     anoise, kline, p4 ; BANDWIDTH
abal      balance2  afilt, anoise     ; THIS CONTROLS PEAKING
          dispfft   abal, .5, 4096    ; PICTURES, IN CSOUND ON YOUR COMPUTER
          outall    abal*3
          endin
</CsInstruments>
<CsScore>
; ins  strt  dur  bandw
i 1    0     5    75
i 1    5.5   5    10
i 1    11    5    400
</CsScore>
</CsoundSynthesizer>
