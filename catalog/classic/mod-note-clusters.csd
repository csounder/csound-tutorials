<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-note-clusters.csd: Clusters of Notes
; Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

gisine    ftgen     0, 0, 4096, 10, 1                ; A SINE WAVE

          instr     10                               ; GUI
ktrig     metro     10
          if (ktrig == 1) then
gkClusterFrq init      0.5                           ; Cluster frequency, 0.1 to 10
gkOctMin  init      9                                ; Octave minimum, 4 to 14
gkOctMax  init      12                               ; Octave maximum, 4 to 14
gkSpread  init      0.5                              ; Event spread, 0 to 10
gkDurMin  init      1                                ; Duration minimum, 0.01 to 10
gkDurMax  init      3                                ; Duration maximum, 0.01 to 10
gkPanSprd init      0.5                              ; Panning spread, 0 to 0.5
gkGainMin init      0.1                              ; Gain minimum, 0 to 1
gkGainMax init      0.9                              ; Gain maximum, 0 to 1
gkAttTim  init      0                                ; Attack time, 0 to 0.5
gkEvents  init      3                                ; Number of events, 1 to 100
          endif
          endin

          instr     1                                ; TRIGGER CLUSTER GENERATOR
kTrigger  metro     gkClusterFrq
          schedkwhen kTrigger, 0, 0, 2, 0, 0.001     ; TRIGGER INSTR 2 FOR A VERY SHORT TIME
          endin

          instr     2                                ; TRIGGER EVENTS WITHIN A CLUSTER
          seed      0                                ; RANDOM NUMBER GENERATORS SEEDED FROM SYSTEM CLOCK
kncr      =         1                                ; COUNTER INCREMENT
kndx      init      1                                ; COUNTER INITIAL VALUE
LABEL:                                               ; POINT OF CODE TO LEAP BACK TO
kamp      random    gkGainMin, gkGainMax             ; AMPLITUDE
kstart    init      0                                ; INITIAL START TIME
koct      random    gkOctMin, gkOctMax               ; PITCH RANDOM RANGE
kpan      random    0.5-gkPanSprd, 0.5+gkPanSprd     ; PANNING RANDOM RANGE
kdur      random    gkDurMin, gkDurMax               ; DURATION RANDOM RANGE
; p4    p5    p6
          event     "i", 3, kstart, kdur, kamp, koct, kpan ; TRIGGER NOTE EVENT IN INSTR 2
kstart    random    0, gkSpread                      ; RANDOM START TIME - RANGE DEFINED BY GUI 'Spread' SLIDER VALUE
kndx      =         kndx + kncr                      ; INCREASE THE COUNTER (kndx) BY THE DEFINED INCREMENT AMOUNT (kncr)
          if (kndx <= gkEvents) kgoto LABEL          ; CHECK IF WE HAVE REACHED OUR MAXIMUM NUMBER OF EVENTS IN THIS CLUSTER
          turnoff                                    ; TURNOFF THIS INSTRUMENT IMMEDIATELY
          endin

          instr     3                                ; SOUND PRODUCING INSTRUMENT
aenv      expseg    0.001, .005+(p3*i(gkAttTim)), 1, (p3*(1-i(gkAttTim)))-.005, 0.001 ; CREATE AMPLITUDE ENVELOPE
asig      oscili    0.2*aenv*p4, cpsoct(p5), gisine  ; AUDIO OSCILLATOR
          outs      (asig*p6)*3.2, (asig*(1-p6))*3.2 ; SEND AUDIO TO OUTPUTS
          endin

          instr     100                              ; INIT

          endin
</CsInstruments>
<CsScore>
i 10  0   36  ; GUI
i 100 0.1 0.01  ; INIT
i 1   0   12
</CsScore>
</CsoundSynthesizer>
