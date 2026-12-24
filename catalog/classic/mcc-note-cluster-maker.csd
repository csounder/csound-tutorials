<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-note-cluster-maker.csd: Clusters of Notes
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         8
nchnls    =         2
0dbfs     =         1

          seed      0                                ; RANDOM NUMBER GENERATORS SEEDED FROM SYSTEM CLOCK
; FLTK INTERFACE CODE
; LABEL            | WIDTH | HEIGHT | X | Y

; ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                                ; On/Off

; VALUE DISPLAY BOXES     WIDTH | HEIGHT | X |  Y

; MIN  | MAX | EXP | TYPE |   DISP      | WIDTH | HEIGHT | X | Y
gkClusterFrq init      0.5                           ; Cluster Frequency, .1 to 10
gkOctMin  init      9                                ; , 4 to 14
gkOctMax  init      12                               ; Pitch Range (oct), 4 to 14
gkSpread  init      0.5                              ; Event Spread, 0 to 10
gkDurMin  init      1                                ; , 0.01 to 10
gkDurMax  init      3                                ; Duration Range, 0.01 to 10
gkPanSprd init      0.5                              ; Panning Spread, 0 to 0.5
gkGainMin init      0                                ; , 0 to 1
gkGainMax init      1                                ; Gain Range, 0 to 1
gkAttTim  init      0                                ; Attack Time, 0 to 0.5
; COUNTERS        MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X  | Y | OPCODE
gkEvents  init      3                                ; Number of Events, 1 to 100

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gisine    ftgen     0, 0, 65536, 10, 1               ; A SINE WAVE
          instr     1                                ; TRIGGER CLUSTER GENERATOR
          if gkOnOff=0 then                          ; IF FLTK ON/OFF BUTTON IS OFF...
          turnoff                                    ; TURNOFF THIS INSTRUMENT IMMEDIATELY
          endif                                      ; END OF CONDITIONAL BRANCHING
kTrigger  metro     gkClusterFrq
          schedkwhen kTrigger, 0, 0, 2, 0, 0.001     ; TRIGGER INSTR 2 FOR A VERY SHORT TIME
          endin

          instr     2                                ; TRIGGER EVENTS WITHIN A CLUSTER
kndx      init      0                                ; COUNTER INITIAL VALUE
loop:                                                ; POINT OF CODE TO LEAP BACK TO
kamp      random    gkGainMin, gkGainMax             ; AMPLITUDE
kstart    init      0                                ; INITIAL START TIME
koct      random    gkOctMin, gkOctMax               ; PITCH RANDOM RANGE
kpan      random    0.5-gkPanSprd, 0.5+gkPanSprd     ; PANNING RANDOM RANGE
kdur      random    gkDurMin, gkDurMax               ; DURATION RANDOM RANGE
; p4    p5    p6
          event     "i", 3, kstart, kdur, kamp, koct, kpan ; TRIGGER NOTE EVENT IN INSTR 2
kstart    random    0, gkSpread                      ; RANDOM START TIME - RANGE DEFINED BY FLTK 'Spread' SLIDER VALUE
          loop_lt   kndx, 1, gkEvents, loop          ; LOOP BACK TO LABEL UNTIL INCREMENTING COUNTER REACHES NUMBER OF EVENTS DEFINED
          turnoff                                    ; TURNOFF THIS INSTRUMENT IMMEDIATELY
          endin

          instr     3                                ; SOUND PRODUCING INSTRUMENT
aenv      expseg    0.001, .005+(p3*i(gkAttTim)), 1, (p3*(1-i(gkAttTim)))-.005, 0.001 ; CREATE AMPLITUDE ENVELOPE
asig      oscili    0.2*aenv*p4, cpsoct(p5), gisine  ; AUDIO OSCILLATOR
          outs      (asig*p6)*3.3, (asig*(1-p6))*3.3 ; SEND AUDIO TO OUTPUTS
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
