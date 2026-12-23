<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2604.csd: The Pluck Opcode
; Eduardo Reck Miranda. From The Csound Book, CD-ROM chapter 26. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; RECIRCULATING WAVETABLE
kenv      expseg    0.0001,p3*0.001,p4,p3*0.499,p4,p3*0.5,0.0001
a1        pluck     kenv,p5,p6,0,1
          outall    a1
          endin
</CsInstruments>
<CsScore>
; ins  strt  dur  amp   freq  size
i 1    0     2    0.61  440   440
i 1    2     2    0.61  220   220
i 1    4     2    0.61  110   110
</CsScore>
</CsoundSynthesizer>
