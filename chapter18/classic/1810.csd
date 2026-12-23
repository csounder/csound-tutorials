<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1810.csd: One Instrument Listens to Another
; Martin Dupras. From The Csound Book, chapter 18. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkpwr     init      0

          instr     1821
igm       =         1.618
imp       =         p4
kln       line      3, p3, 0
afm1      foscil    imp, p5, 1, p5*igm, kln, 1
asig      linen     afm1, 0.01*p3, p3, 0.6*p3
          outall    asig
gkpwr     rms       asig
          endin

          instr     1822                        ; PULSED NOISE INSTRUMENT
klfo      oscil     0.5, 8, 1
klfo1     =         klfo+0.5                    ; RESCALE [0-1]
anoiz     rand      1
apulse    =         anoiz*klfo1
kpw       =         p4-gkpwr                    ; POWER CURVE
kmp       port      kpw, 0.2                    ; SMOOTH CURVE
asig      =         apulse*kmp
          outall    asig
          endin
</CsInstruments>
<CsScore>
f1   0  8193  10 1 ; sine

; ins   strt  dur  amp  freq
i 1821  0     3    0.6  125
; ins   strt  dur  amp
i 1822  0     1    0.6
i 1822  +     .    0.6
i 1822  +     .    0.6
</CsScore>
</CsoundSynthesizer>
