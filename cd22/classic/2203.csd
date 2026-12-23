<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2203.csd: Pulsations with a Filter Bank
; Rajmil Fischman. From The Csound Book, CD-ROM chapter 22. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     3                 ; FILTERS THE OUTPUT OF BUZZ
; INITIALIZATION BLOCK
idur      =         p3                ; DURATION
iampf     =         p4                ; SCALING AMPLITUDE FACTOR
iatt      =         p5                ; OVERALL ATTACK
idec      =         p6                ; OVERALL DECAY
itpamp    =         .6                ; PULSE AMPLITUDE
itpfreq   =         p7                ; PULSE FUNDAMENTAL
itpharm   =         p8                ; PULSE NUMBER OF HARMONICS
itpfunc   =         p9                ; PULSE FUNCTION TABLE
ipeamp    =         1.00              ; PULSATION NORMALIZED AMPLITUDE
ipefreq   =         p10               ; PULSATION FREQUENCY
ipefunc   =         p11               ; PULSATION ENVELOPE FUNCTION TABLE
icfreq    =         p12               ; FILTER CENTER FREQUENCY
ibw       =         p13               ; FILTER BANDWIDTH
iampbal   =         1                 ; FILTER POWER BALANCING
kpenv     oscil     ipeamp,ipefreq,ipefunc ; PULSATION ENVELOPE
kenv      linen     iampf,iatt,idur,idec ; OVERALL ENVELOPE
kenv      =         kenv*kpenv        ; MULTIPLY ENVELOPES
ain       buzz      itpamp,itpfreq,itpharm,itpfunc ; TRAIN OF PULSES
afilt     reson     ain,icfreq,ibw,iampbal ; FILTER
          outall    kenv*afilt
          endin
</CsInstruments>
<CsScore>
f3   0  8192  10 1                                                                       ; sine wave
f4   0  2048  9 0 1 90 1 2 90 2 2 90 3 2 90 4 2 90 5 2 90 6 2 90 7 2 90 8 2 90 9 2 90 10 2 90 11 2 90 12 2 90 13 2 90 14 2 90 15 2 90 ; pulsation envelope, a sum of 15 cosines

; ins  strt  dur  amp  att  dec  fund  harm  func  pfreq  pfunc  center  band
i 3    0     25   25   0.1  3.5  10    250   3     0.03   4      100     1
i 3    0     25   25   0.1  3.5  10    250   3     0.06   4      200     1
i 3    0     25   25   0.1  3.5  10    250   3     0.09   4      300     1
i 3    0     25   25   0.1  3.5  10    250   3     0.12   4      400     1
i 3    0     25   25   0.1  3.5  10    250   3     0.15   4      500     1
i 3    0     25   25   0.1  3.5  10    250   3     0.18   4      600     1
i 3    0     25   25   0.1  3.5  10    250   3     0.21   4      700     1
i 3    0     25   25   0.1  3.5  10    250   3     0.24   4      800     1
i 3    0     25   25   0.1  3.5  10    250   3     0.27   4      900     1
i 3    0     25   25   0.1  3.5  10    250   3     0.30   4      1000    1
i 3    0     25   25   0.1  3.5  10    250   3     0.33   4      1100    1
i 3    0     25   25   0.1  3.5  10    250   3     0.36   4      1200    1
i 3    0     25   25   0.1  3.5  10    250   3     0.39   4      1300    1
i 3    0     25   25   0.1  3.5  10    250   3     0.42   4      1400    1
i 3    0     25   25   0.1  3.5  10    250   3     0.45   4      1500    1
</CsScore>
</CsoundSynthesizer>
