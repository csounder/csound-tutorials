<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; glasgow-wind.csd: Wind from a Feedback Loop
; Mark Newton. From The Csound Catalog: University of Glasgow, students of Eduardo Miranda. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; Centre for Music Technology - Glasgow University
; Software Synthesis and Composition Systems
; Tutor: Dr Miranda
; Student Name: Mark Newton
; Instrument: wind.orc
garvb     init      0

          instr     1
anew      init      p4
kchaos    linseg    3.95, p3*0.5, 4, p3*0.5, 3.95  ; ENVELOPE FOR COEFFICIENT OF RECURSIVE EQUATION
kpan      randi     1, 0.5, p4                     ; RANDOM PANNING VALUE FOR SOUND
kamp      linseg    0, p3*0.3, 1, p3*0.15, 0.7, p3*0.25, 1, p3*0.3, 0 ; AMPLITUDE ENVELOPE
setup:
adel      delayr    p4                             ; CREATE DELAY LINE OF LENGTH P4 WITH OUTPUT=ADEL
          delayw    anew                           ; WRITE THE VALUE ANEW INTO THE DELAY LINE
          timout    0, p4, setup                   ; FILL DELAY LINE WITH THE VALUE OF p4
anew      =         kchaos*adel*(1-adel)           ; APPLY RECURSIVE EQUATION TO OUTPUT OF DELAY
; LINE AND PUT RESULT INTO DELAY LINE
a1        oscil     .229*kamp, anew*p5, 1          ; OSCILLATOR WITH FREQUENCY DEPENDENT ON RESULT ;OF RECURSIVE EQUATION
a2        tone      a1, 5000                       ; LOW-PASS FILTER OUTPUT OF OSCILLATOR TWICE TO
a3        tone      a2, 7000                       ; GET A GOOD CUT-OFF SLOPE
a4        balance   a3, a1                         ; NORMALIZE POWER OF LOW-PASS FILTERED SOUND
          outs1     a4*kpan                        ; OUTPUT A FRACTION OF A4 TO THE LEFT CHANNEL
          outs2     a4*(1-kpan)                    ; OUTPUT THE REST OF A4 TO THE RIGHT CHANNEL
garvb     =         garvb+a4*0.25                  ; SEND A QUARTER OF A4 TO THE REVERB UNIT
          endin

          instr     2                              ; REVERB UNIT
kpan      randi     1, 0.4                         ; RANDOM PANNING VALUE FOR REVERBERANT SOUND
ar        reverb    garvb, 1                       ; CREATE REVERB SOUND AR
          outs1     ar*kpan                        ; OUTPUT A FRACTION OF AR TO THE LEFT CHANNEL
          outs2     ar*(1-kpan)                    ; OUTPUT THE REST OF AR TO THE RIGHT CHANNEL
garvb     =         0                              ; CLEAR VARIABLE
          endin
</CsInstruments>
<CsScore>
; Centre for music technology - glasgow university
; Software synthesis and composition systems
; TUTOR: DR MIRANDA
; STUDENT NAME: MARK NEWTON
; SCORE FOR: WIND.ORC
f 1 0 4096 10 1
; pfields:
; p4 = iteration time in seconds
; p5 = frequency
i 1 0    2.8 0.003 1080
i 1 0.96 4.5 0.004 880
i 1 2.04 2.3 0.002 880
i 1 5.1  2.3 0.002 680
i 1 5.33 2.8 0.003 680
i 1 6.14 2.3 0.004 880
i 1 7.6  4.5 0.002 1080
i 2 0    13
e
</CsScore>
</CsoundSynthesizer>
