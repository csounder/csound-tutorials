<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1811.csd: Two Instruments that Pass a Signal Back and Forth
; Martin Dupras. From The Csound Book, chapter 18. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garing    init      0
gasine    init      0

          instr     1823
aosc      oscil     1, p5, 1
gasine    =         aosc                        ; SEND
aring     =         garing                      ; RETURN
asig      linen     aring, 0.1, p3, 0.2
          outall    asig*p4
          endin

          instr     1824
aosc      oscil     1, p5, 1
aring     =         aosc*gasine
garing    =         aring
          endin
</CsInstruments>
<CsScore>
f1   0  8193  10 1 ; sine

; ins   strt  dur  amp  freq
i 1823  0     4    0.6  200
i 1823  +     4    0.6  300
; ins   strt  dur  unused  freq
i 1824  0     2    0       50
i 1824  +     .    .       75
i 1824  +     .    .       150
i 1824  +     .    .       800
</CsScore>
</CsoundSynthesizer>
