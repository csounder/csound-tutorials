<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-stretched-string.csd: Stretched Like a Piano String
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL                          | WIDTH | HEIGHT | X | Y

; SWITCHES                                     ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      0                              ; FLTK/MIDI
gkStrTun  init      0                              ; Stretched Octave Tuning On/Off

; COUNTERS       MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gknparts  init      20                             ; Number of partials, 1 to 100
gkpartsOS init      0                              ; Partials offset, 0 to 30
; VALUE INPUT BOXES       MIN |  MAX  |  STEP   | TYPE | WIDTH | HEIGHT | X  | Y
gkstretch init      1.003                          ; Stretch, -9999 to 9999
; VALUE DISPLAY BOXES   LABEL  | WIDTH | HEIGHT | X | Y

; SLIDERS        MIN | MAX | EXP | TYPE |  DISP    | WIDTH | HEIGHT | X | Y
gkbrite   init      0.2                            ; Attenuate higher partials, 0 to 100
gkdamp    init      5                              ; Damping, 0 to 50
gkattstr  init      0                              ; Attack stretch, 0 to 0.2
gkdur     init      12                             ; Decay time, 1 to 30
gkrel     init      0.5                            ; Release time, 0.01 to 10
gkfundfrq init      150                            ; Fundemental Frequency (FLTK), 20 to 8000
gkvelsens init      1                              ; Velocity Sensitivity (MIDI), 0 to 1
gkgain    init      1                              ; Gain, 0.001 to 10

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

gisine    ftgen     0, 0, 4096, 10, 1
giTTable  ftgen     1, 0, 128, -2, 12, 2, cpsmidinn(60), 60
; USER DEFINED OPCODE USED TO FORM PARTIAL - THIS IS DONE TO ALLOW RECURSION AND A DYNAMIC NUMBER OF PARTIALS
          opcode    partial, a, iiiiiikkkk
idur, icount, inparts, idamp, irel, iattstr, kfund, kpartsOS, kstretch, kbrite xin ; INPUT ARGS
idecay    =         idur/(1+(((icount-1)^2)*idamp)) ; DECAY TIME FOR THIS PARTIAL
aenv      transeg   1, idur, 0-(idamp*icount), 0   ; AMPLITUDE DECAY ENVELOPE FOR THIS PARTIAL
aatt      expseg    0.001, (iattstr*(inparts-icount)) + 0.0001, 1, 1, 1
arel      expsegr   1, irel/icount, 0.001          ; AMPLITUDE RELEASE ENVELOPE FOR THIS PARTIAL
kcps      =         kfund*(icount+kpartsOS)*(kstretch^(icount-1)) ; DERIVE FUNDEMENTAL FREQUENCY
          if abs(kcps)<=sr/2 then                  ; IF FREQUENCY FOR THIS PARTIAL IS BELOW NYQUIST... (PROTECTION AGAINST ALIASING)
asig      oscil     (0.1*aenv*arel*aatt)/(1+((icount-1)*kbrite)), kcps, gisine ; ...CREATE AUDIO FOR PARTIAL
          else                                     ; OTHERWISE...
asig      =         0                              ; ...MUTE THIS PARTIAL
          endif                                    ; END OF CONDITIONAL
          if icount<inparts then                   ; IF FULL COMPLEMENT OF PARTIALS IS NOT YET REACHED...
amix      partial   idur, icount+1, inparts, idamp, irel, iattstr, kfund, kpartsOS, kstretch, kbrite ; CALL UDO AGAIN FOR THE NEXT PARTIAL
          endif                                    ; END OF CONDITIONAL
          xout      asig+amix                      ; SEND MIX OF ALL AUDIO BACK TO THE CALLER INSTRUMENT
          endop
          instr     99                             ; SENSE FLTK ON/OFF BUTTON (ALWAYS ON)
ktrig     changed   gkOnOff                        ; IF BUTTON STATUS HAS CHANGED GENERATE A MOMENTARY '1'
          if ktrig==1 then                         ; IF TRIGGER IS '1'
          if gkOnOff==1 then                       ; IF BUTTON IS ON...
          event     "i", 1, 0, -1                  ; TRIGGER A HELD NOTE IN INSTR 1
          else                                     ; OTHERWISE...
          turnoff2  1, 0, 1                        ; TURN OFF ALL INSTANCES OF INSTR 1, ALLOWING RELEASE SEGMENTS TO COMPLETE
          endif                                    ; END OF CONDITIONAL
          endif                                    ; END OF CONDITIONAL
          endin

          instr     100                            ; UPDATE TUNING TABLE
ktrig     changed   gkstretch
          if ktrig==1 then
          reinit    update
          endif
update:
giTTable  ftgen     1, 0, 128, -2, 12, 1+i(gkstretch), cpsmidinn(60), 60
icount    =         0                              ; LOOP COUNTER / TABLE LOCATION
iratio    =         1                              ; FIRST RATIO
          tableiw   iratio, 4, giTTable            ; WRITE FIRST RATIO TO TABLE
icount    =         1                              ; LOOP COUNTER / TABLE LOCATION
loop:                                              ; LOOP BEGINNING
iratio    =         iratio*((1+i(gkstretch))^(1/12)) ; DERIVE RATIO FOR THIS TABLE LOCATION
          tableiw   iratio, icount+4, giTTable     ; WRITE RATIO VALUE TO TABLE
          loop_le   icount, 1, 12, loop            ; CONDITIONALLY LOOP BACK TO LABEL 'loop' UNTIL ALL RATIOS (AS DEFINED BY 'Num.Grades') ARE COMPLETED
          endin

          instr     1
iMIDIActiveValue =         1                       ; IF MIDI ACTIVATED
iMIDIflag =         0                              ; IF FLTK ACTIVATED
          mididefault iMIDIActiveValue, iMIDIflag  ; IF NOTE IS MIDI ACTIVATED REPLACE iMIDIflag WITH iMIDIActiveValue
          if iMIDIflag=1 then                      ; IF THIS IS A MIDI NOTE
          if i(gkStrTun)==1 then                   ; IF STRETCHED TUNING HAS BEEN CHOSEN...
icps      cpstuni   p4, 1                          ; ...READ CPS VALUE TRANSFERRED BY THE GIVEN FUNCTION TABLE
          else
icps      =         cpsmidinn(p4)
          endif
kcps      init      icps                           ; READ PITCH (CYCLES PER SECOND FORM MIDI KEYBOARD)
iampmidi  =         i(gkbrite)*p5/127              ; READ MIDI VELOCITY
kbrite    =         gkbrite-(iampmidi*gkvelsens)   ; CREATE MIDI VELOCITY DEPENDENT 'BRIGHTNESS' VALUE. DEPENDENT ALSO UPON VELOCITY SENSITIVITY.
          elseif iMIDIflag=0 then                  ; OTHERWISE (FLTK)...
kcps      =         gkfundfrq                      ; TAKE FUNDEMENTAL FREQUENCY FROM FLTK SLIDER
kbrite    =         gkbrite                        ; 'BRIGHTNESS' TAKEN FROM SOLELY FLTK SLIDER
          endif                                    ; END OF CONDITIONAL BRANCH
idur      =         i(gkdur)                       ; NOTE DURATION (DECAY TIME) TAKEN FROM FLTK SLIDER
icount    =         1                              ; INITIALISE PARTIAL COUNTER
inparts   =         i(gknparts)                    ; NUMBER OF PARTIALS TAKEN FROM FLTK COUNTER
asig      partial   idur, icount, inparts, i(gkdamp), i(gkrel), i(gkattstr), kcps, gkpartsOS, gkstretch, kbrite
          outall    (asig*gkgain)*.32
          endin
</CsInstruments>
<CsScore>
i 99  0 14
i 100 0 14

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
