<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3202.csd: Fast Panning, with a Filter
; Robert L. Cooper. From The Csound Book, CD-ROM chapter 32. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
; PANNING
k1        expseg    .5, p3*.1, 1, p3*.2, .1, p3*.2, .5, p3*.1, 1, p3*.1, .1, p3*.1, 1, p3*.1, .2, p3*.1, .7
a1        soundin   "buzz.flac", 0
a2        reson     a1, 400, 20, 1    ; FILTER THE SAMPLE
a3        balance   a2, a1            ; BALANCE THE OUTPUT
          outch     1, p4*a3*k1
          outch     2, p4*a3*(1-k1)
          endin
</CsInstruments>
<CsScore>
; ins  strt  dur  amp
i 1    0     1    1.3

; AND THE SAME IN THREE SECONDS
; ins  strt  dur  amp
i 1    2     1    1.3
i 1    4     3    1.3
</CsScore>
</CsoundSynthesizer>
