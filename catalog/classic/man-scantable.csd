<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-scantable.csd: A Table That Moves
; Menno Knevel. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; by Menno Knevel 2021

          instr     1

initial   ftgen     1, 0, p5, 10, 1                           ; initial position = sine wave
imass     ftgen     2, 0, p5, -7, .1, p5, 1                   ; masses
istiff    ftgen     3, 0, p5, -7, 0, p5*.3, 0.8*p5, p5*.7, 0  ; stiffness
idamp     ftgen     4, 0, p5, -7, 1, p5, 1                    ; damping
ivelo     ftgen     5, 0, p5, -7, 0, p5, 0.5                  ; initial velocity

iamp      =         .15
ipch      =         cpsmidinn(p4)
asig      scantable iamp, ipch, 1, 2, 3, 4, 5
asig      dcblock   asig
asig      butlp     asig, 5000                                ; lowpass filter
          outs      asig, asig                                ;

          endin
</CsInstruments>
<CsScore>
s
i 1 0  20 50 128
i 1 10 10 70 .
i 1 15 3  40 .
s
i 1 0 10 50 4096  ; f-tables now bigger tables
s
s
e
</CsScore>
</CsoundSynthesizer>
