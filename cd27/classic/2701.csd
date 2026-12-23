<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2701.csd: Frequency Response Curve
; Erez Webman. From The Csound Book, CD-ROM chapter 27. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; FREQUENCY RESPONSE CURVE
; A SWEEP FROM 0 TO 22 KHZ
ksweep    line      0, p3, 22000
ain       poscil    p4, ksweep
; PASS THE SWEEP THROUGH THE FILTER, OR FILTER NETWORK
aflt      butterlp  ain, p5
; THE LEVEL OF THE LAST 20 MS, IN DB
kpeak     maxk      aflt, metro(50), 1
kdb       =         dbamp(kpeak/p4+.00001)
          printks   "%6.0f HZ  %7.1f DB\n", p3/22, ksweep, kdb
          outall    aflt
          endin
</CsInstruments>
<CsScore>
; ins  strt  dur  amp  cutoff
i 1    0     11   .2   6000
</CsScore>
</CsoundSynthesizer>
