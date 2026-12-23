<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2606.csd: Grains from a Cellular Automaton
; Eduardo Reck Miranda. From The Csound Book, CD-ROM chapter 26. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; READ THE OUTPUT OF CHAOSYNTH
igrain    =         .035              ; EVERY GRAIN LASTS 35 MS
indx      =         0
next:
ifreq     table     indx, 2           ; 25 FREQUENCIES FOR EVERY GRAIN
ivoice    =         indx%25
iamp      table     ivoice, 3         ; EVERY OSCILLATOR HAS ITS OWN AMPLITUDE
          eventi    "i", 2, int(indx/25)*igrain*p4, igrain*p4, iamp*p5, ifreq*p6, ivoice%2+1
          looplt    indx, 1, 2500, next
          endin

          instr     2                 ; ONE GRAIN OF ONE OSCILLATOR
k1        linseg    0, p3*.15, 1, p3*.7, 1, p3*.15, 0
a1        oscili    p4, p5, 1
          outch     p6, a1*k1
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1                                                                       ; SINE
f2   0  2500  -23 "chaosynth.txt"                                                        ; 2500 FREQUENCIES
f3   0  25    -2 0.0067 0.0107 0.0174 0.0284 0.0305 0.0189 0.0116 0.0073 0.0043 0.0027 0.0046 0.0073 0.0119 0.0195 0.0305 0.0195 0.0119 0.0073 0.0046 0.0119 0.0305 0.0034 0.0089 0.0229 0.0305 ; 25 AMPLITUDES

; THE ORIGINAL
; ins  strt  dur  stretch  amp  transp
i 1    0     3.5  1        2    1

; FOUR TIMES SLOWER, AN OCTAVE LOWER
; ins  strt  dur  stretch  amp  transp
i 1    4     14   4        2    .5

; TWO OCTAVES LOWER
; ins  strt  dur  stretch  amp  transp
i 1    18.5  3.5  1        2    .25
</CsScore>
</CsoundSynthesizer>
