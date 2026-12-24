<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-nervous-birthday.csd: Nervous Happy Birthday
; Stefano Cucchi. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1

; MAX - MIN - JUMP
gicount   cntCreate p4, p5, p6
kreadcount cntRead   gicount
kvalcycles cntCycles gicount
          endin

          instr     10
kTrigFreq randomi   0.57, 12, p4
ktrigger  metro     kTrigFreq
idur      =         0.65
ifunction =         p5
          schedkwhen ktrigger, 0, 20, 20, 0, idur, ifunction
          endin

          instr     20
ipchndx   count_i   gicount
ipch      table     ipchndx, p4
aenv      expseg    1, p3, .001
asig      oscil     0.2 * aenv, cpspch(ipch), 1
          outs      asig, asig
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1 0 1 0 1 0 1 0 1 0 1 0 1 0 1
f 2 0 64 -2 7 7.00 7.00 7.02 7.00 7.05 7.04 7.00 7.00 7.02 7.00 7.07 7.05
f 3 0 64 -2 7 7.00 8.00 8.00 7.09 7.05 7.02 7.00 8.00 8.00 7.09 7.05 7.02
f 4 0 64 -2 7 7.10 7.10 7.09 7.05 7.07 7.05 7.10 7.10 7.09 7.05 7.07 7.05

i 1  0  10 12 0 1  ; play every note
i 1  5  5  12 0 2  ; one note YES and one note NO - JUMP = 2
i 1  10 5  12 7 1  ; every note from position 7 to 12
i 1  15 10 12 0 1  ; play every note
i 10 0  20 24 2
i 10 12 12 21 3
i 10 13 20 11 4
e
</CsScore>
</CsoundSynthesizer>
