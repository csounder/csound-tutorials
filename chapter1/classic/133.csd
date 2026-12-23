<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 133.csd - Lowpass with Resonance
; from Introduction to Sound Design in Csound by Dr. Richard Boulanger
; The Csound Book, Chapter 1 - CLASSIC STYLE

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     133                  ; LOWPASS WITH RESONANCE
idur      =         p3
iamp      =         ampdbfs(p4)
ifrq      =         p5
icut1     =         p6
icut2     =         p7
iresgn    =         p8
kcut      expon     icut1, idur, icut2
aplk      pluck     iamp, ifrq, ifrq, 0, 1
abpf      butterbp  aplk, kcut, kcut*.2
alpf      butterlp  aplk, kcut
amix      =         alpf+(abpf*iresgn)
          outall    amix
;         dispfft   amix, idur, 1024
          endin

</CsInstruments>
<CsScore>
; ins  strt  dur  dBFS  frq  fc1   fc2  resgn
i 133  0     .1   -5    440  1000  20   1
i .    +     .    <     <    <     .    <
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    -35   55   60    20   30
i .    .     .    <     <    <     <    <
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     .    .     .    .     .    .
i .    .     5    -15   880  2000  200  5

</CsScore>
</CsoundSynthesizer>
