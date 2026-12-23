<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 505.csd: Names for Instrument Numbers
; John ffitch. From The Csound Book, chapter 5. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     505
kenv      linen     p4, .1, p3, .1
asig      oscil     kenv, p5, 1
          outall    asig
          endin

          instr     506
kenv      linen     p4, .4, p3, .1
asig      oscil     kenv, p5, 2
          outall    asig
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1                                   ; sine
f2   0  4096  10 16 0 14 0 12 0 10 0 8 0 6 0 4 0 2 0 ; odd harmonics

#define Flute    #i 505#
#define Clarinet #i 506#

;            strt  dur  amp   frq
$Flute.      0     5    0.3   440
$Clarinet.   2     3    0.33  220
</CsScore>
</CsoundSynthesizer>
