<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3206.csd: Random Cycles, Faster
; Robert L. Cooper. From The Csound Book, CD-ROM chapter 32. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
; PANNING FUNCTION
k1        linseg    .5, p3*.1, 1, p3*.7, .1, p3*.1, 1, p3*.1, .5
; HOW OFTEN THE FREQUENCY CHANGES
k2        expseg    4, p3*.5, 4.3, p3*.3, 4.8, p3*.2, 4.5
; RANDOM FREQUENCIES
k3        randh     1.5, k2, p4
a1        oscil     p5, (k3*1.3)*1.1, 1
          outch     1, a1*k1          ; PANNING
          outch     2, a1*(1-k1)
          endin
</CsInstruments>
<CsScore>
f1   0  262144 1 "cym.flac" 0 0 1 ; ONE OF THE TWO CYMBALS

; ins  strt  dur  seed  amp
i 1    0     12   .2    .5
i 1    3     9    .7    .4
</CsScore>
</CsoundSynthesizer>
