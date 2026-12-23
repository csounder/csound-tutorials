<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 408.csd: FM That Never Changes
; Paris Smaragdis. From The Csound Book, chapter 4. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     408                      ; REDUNDANT FM
a1        oscil     15000, 440, 1            ; GENERATE THE MODULATING SIGNAL
a2        oscil     .45, 440+a1, 1           ; GENERATE THE MODULATED CARRIER SIGNAL
          outall    a2                       ; AND PLAY THE OUTPUT
          endin
</CsInstruments>
<CsScore>
f1   0  4096  10 1 ; sine

; ins  strt  dur
i 408  0     2
</CsScore>
</CsoundSynthesizer>
