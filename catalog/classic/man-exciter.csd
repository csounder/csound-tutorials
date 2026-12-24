<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-exciter.csd: Exciter
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                        ; excited sound + original sound

a1        diskin2   "fox.wav", 1
a2        exciter   a1, 3000, 20000, 10, 10  ; generate uneven harmonics at maximum setting
          outs      (a2+a1)*.85, (a2+a1)*.85
          endin

          instr     2                        ; original sound for comparison

a1        diskin2   "fox.wav", 1
          outs      a1*.85, a1*.85
          endin

          instr     3                        ; the effect of the excited sound only

a1        diskin2   "fox.wav", 1
a2        exciter   a1, 3000, 20000, 10, 10  ; generate uneven harmonics at maximum setting
          outs      a2*.85, a2*.85
          endin
</CsInstruments>
<CsScore>
i 1 0 3
i 2 3 3
i 3 6 3
e
</CsScore>
</CsoundSynthesizer>
