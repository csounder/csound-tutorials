<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2602.csd: Ring Modulation
; Eduardo Reck Miranda. From The Csound Book, CD-ROM chapter 26. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; RING MODULATION
kenv      linen     p4,0.1,p3,0.05
amod      oscili    kenv,p5,1
acar      oscili    amod,p6,1
          outall    acar
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1 ; SINE

; ins  strt  dur  am     fm     fc
i 1    0     1.9  0.305  32.7   392
i 1    2     1.9  0.305  82.4   392
i 1    4     1.9  0.305  97.9   392
i 1    6     1.9  0.305  277.1  392
i 1    8     2    0.305  24.5   392
</CsScore>
</CsoundSynthesizer>
