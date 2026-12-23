<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1704a.csd: Popcorn that Can Overlap
; Russell Pinkston. From The Csound Book, chapter 17. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1704                      ; ONE POP, WHICH ALSO SCHEDULES THE NEXT ONE
itime     =         p5                        ; TIME SINCE THE FIRST POP
itotal    =         p6
; THE LONGEST POSSIBLE GAP: 5 SECONDS AT THE ENDS, .035 IN THE MIDDLE
ifar      =         abs(2*itime/itotal-1)
ilong     =         .035*(5/.035)^ifar
irnd      random    0, 1
igap      =         .035+irnd*ilong
if itime+igap > itotal igoto pop
          schedule  p1, igap, p3, p4, itime+igap, itotal
pop:
aenv      expseg    .0001, .005, 1, p3-.005, .0001
anoise    rand      p4, 2
asig      reson     anoise, 300+200*irnd, 50+100*irnd, 2
ipan      random    .2, .8
          outch     1, asig*aenv*sqrt(1-ipan), 2, asig*aenv*sqrt(ipan)
          endin
</CsInstruments>
<CsScore>
i 1704  0  .2  .54  0  30
f0 31 ; KEEP GOING UNTIL THE LAST POP
</CsScore>
</CsoundSynthesizer>
