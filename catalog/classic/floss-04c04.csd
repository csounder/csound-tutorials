<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-04c04.csd: Amplitude Modulation with Three Partials
; Alex Hofmann. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; written by Alex Hofmann (Mar. 2011)

          instr     1            ; Amplitude-Modulation
aOffset   linseg    0, 1, 0, 5, 1, 3, 0
aSine1    poscil    0.3, 230, 2  ; -> [230, 460, 690] Hz
aSine2    poscil    0.3, 600, 1
          outall    ((aSine1+aOffset)*aSine2)*2.2
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1  ; sine
f 2 0 1024 10 1 1 1  ; 3 harmonics
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
