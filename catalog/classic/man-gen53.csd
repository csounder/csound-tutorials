<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-gen53.csd: An Impulse Response with Minimum Phase
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

a1        diskin    "fox.wav"
a2        ftconv    a1, p5, 256
          outall    a2*p4

          endin
</CsInstruments>
<CsScore>
; impulse response
f 1 0 131072 1 "ir.wav" 0 0 1
; minimum-phase version
f 2 0 131072 53 1 3

; Hann window
f 3 0 1024 20 1 1
; low-pass frequency response
f 4 0 1024 7 0 100 0 24 1 900 1
; low-pass linear-phase IR
f 5 0 2048 53 4 4 3

;         scale  IR
i 1 0 3 0.25 2
i 1 + 3 1    5
</CsScore>
</CsoundSynthesizer>
