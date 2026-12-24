<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-04c03.csd: Ring Modulation with Three Partials
; Alex Hofmann. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; written by Alex Hofmann (Mar. 2011)

          instr     1            ; Ring-Modulation (no DC-Offset)
aSine1    poscil    0.3, 200, 2  ; -> [200, 400, 600] Hz
aSine2    poscil    0.3, 600, 1
          outall    (aSine1*aSine2)*9.8
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1  ; sine
f 2 0 1024 10 1 1 1  ; 3 harmonics
i 1 0 5
e
</CsScore>
</CsoundSynthesizer>
