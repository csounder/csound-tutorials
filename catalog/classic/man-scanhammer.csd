<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-scanhammer.csd: A Hammer for Scanned Synthesis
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

iamp      =         .20
ipch      =         cpsmidinn(p4)
          scanhammer 1, 1, 0, p6                              ; scale initial position wave
asig3     scantable iamp, ipch, 1, 2, 3, 4, 5                 ; set ftables in motion
asig      foscili   iamp, ipch, 1.414, .03, 1, 1              ; but use FM sound, with slow vibrato
asig      butlp     asig, 2000                                ; lowpass filter
asig      dcblock   asig
          outs      asig, asig

          endin
</CsInstruments>
<CsScore>
s  ; note size hit
i 1 0  10 50 128 2  ; hit very hard
i 1 11 10 50 .   1  ; hit normally
i 1 22 10 50 .   .3  ; hit soft
</CsScore>
</CsoundSynthesizer>
