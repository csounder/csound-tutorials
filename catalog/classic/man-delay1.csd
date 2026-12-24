<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-delay1.csd: One Sample of Delay Is a Filter
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; by Menno Knevel 2021, after Russel Pinkston

          instr     1                     ; original sounds

ichoice   =         p4
          if ichoice == 0 then
aout      diskin2   "beats.wav"
          else
aout      rand      .2
          endif
          outs      aout*.85, aout*.85

          endin

          instr     2                     ; Finite Impulse Response (FIR) Filter

ichoice   =         p4
          if ichoice == 0 then
aout      diskin2   "beats.wav"
          else
aout      rand      .2
          endif

adel1     delay1    aout                  ; delay 1 sample
asig      =         (.5* aout)+(.5* adel1) ; average 2 succesive inputs
          outs      asig*.85, asig*.85

          endin

          instr     3                     ; Finite Impulse Response (FIR) Filter

ichoice   =         p4
          if ichoice == 0 then
aout      diskin2   "beats.wav"
          else
aout      rand      .2
          endif

adel1     delay1    aout                  ; delay 1 sample
asig      =         (.5*aout)-(.5*adel1)  ; difference of 2 inputs
          outs      asig*.85, asig*.85

          endin

          instr     4                     ; Finite Impulse Response (FIR) Filter

ichoice   =         p4
          if ichoice == 0 then
aout      diskin2   "beats.wav"
          else
aout      rand      .2
          endif

adel1     delay1    aout                  ; x(n - 1)
adel2     delay1    adel1                 ; x(n - 2)
asig      =         (.5*aout)+(.5*adel2)  ; y(n) = .5x(n) + .5x(n - 2)
          outs      asig*.85, asig*.85

          endin

          instr     5                     ; Finite Impulse Response (FIR) Filter

ichoice   =         p4
          if ichoice == 0 then
aout      diskin2   "beats.wav"
          else
aout      rand      .2
          endif

adel1     delay1    aout                  ; x(n - 1)
adel2     delay1    adel1                 ; x(n - 2)
asig      =         (.5*aout)-(.5*adel2)  ; y(n) = .5x(n) - .5x(n - 2)
          outs      asig*.85, asig*.85

          endin
</CsInstruments>
<CsScore>
i 1 0 2 0
i 1 3 2 1
s
i 2 1 2 0
i 2 4 2 1
s
i 3 1 2 0
i 3 4 2 1
s
i 4 1 2 0
i 4 4 2 1
s
i 5 1 2 0
i 5 4 2 1
e
</CsScore>
</CsoundSynthesizer>
