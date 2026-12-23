<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2601.csd: Amplitude Modulation
; Eduardo Reck Miranda. From The Csound Book, CD-ROM chapter 26. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; CLASSIC AMPLITUDE MODULATION
am        =         p4*p6             ; MODULATOR AMPLITUDE (AM)
kenv      linen     1,0.1,p3,0.05
amod      oscili    am,p5,1
acar      oscili    amod+p6,p7,1
          outall    acar*kenv
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1 ; SINE

; INDEX 0: ONLY THE CARRIER
; ins  strt  dur  index  fm      ac     fc
i 1    0     1.9  0      0       0.305  196

; TREMOLO
; ins  strt  dur  index  fm      ac     fc
i 1    2     1.9  0.5    16.32   0.305  196
i 1    4     1.9  1      21.87   0.305  196

; SIDEBANDS
; ins  strt  dur  index  fm      ac     fc
i 1    6     1.9  1.5    130.81  0.305  196
i 1    8     2    2      97.9    0.305  196
</CsScore>
</CsoundSynthesizer>
