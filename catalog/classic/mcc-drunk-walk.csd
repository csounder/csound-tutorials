<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-drunk-walk.csd: The Drunk Walk
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         8
nchnls    =         2
0dbfs     =         1

          seed      0
; FLTK INTERFACE CODE

; ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | I | STARTTIM | IDUR
gkOnOff   init      1                               ; On/Off

; TEXT BOXES      ITYPE, IFONT, ISIZE, IWIDTH, IHEIGHT, IX, IY

; GENERAL_TEXT_SETTINGS   SIZE | FONT | ALIGN | RED | GREEN | BLUE

; FLBUTBANK  TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | IOPCODE | P1 | P2 | P3
gkBoundary init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT | ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; MIN   | MAX | STEP | TYPE | WIDTH | HEIGHT | X  | Y
gkstep    init      p5                              ; Step, -1000 to 1000
gkindex   init      p4                              ; Index, -1000 to 1000
; MIN  | MAX | EXP | TYPE | DISP | WIDTH | HEIGHT | X | Y

; VALUE DISPLAY BOXES     WIDTH | HEIGHT | X |  Y

; MIN  |   MAX | EXP | TYPE |    DISP   | WIDTH | HEIGHT | X | Y
gkTrigFreq init      2                              ; Speed of Walk (Hz.), 0.1 to 20
gkoutgain init      0.5                             ; Output Gain, 0 to 1

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; INITIAL INDEX VALUE (FROM WHERE IN THE giscale TABLE WE WILL BEGIN READING FROM)
giindex   init      5
; TABLE STORING PCH VALUES USED IN THE DRUNK WALK
; 0    1    2    3    4    5    6    7    8    9    10   11   12   13   14   15
giscale   ftgen     0, 0, 16, -2, 6.00, 6.03, 6.05, 6.07, 6.10, 7.00, 7.03, 7.05, 7.07, 7.10, 8.00, 8.03, 8.05, 8.07, 8.10, 9.00

          instr     1                               ; NOTE TRIGGERING INSTRUMENT
          if gkOnOff=0 then                         ; IF FLTK ON/OFF BUTTON IS OFF...
          turnoff                                   ; TURNOFF THIS INSTRUMENT IMMEDIATELY
          endif                                     ; END OF CONDITIONAL BRANCHING
ktrigger  metro     gkTrigFreq                      ; CREATE A METRONOME OF MOMENTARY '1's
; TRIGGER | MINTIM | MAXNUM | INSNUM | WHEN | KDUR
          schedkwhen ktrigger, 0, 0, p1+1, 0, 0.01  ; TRIGGER NEXT INSTRUMENT METRONOMICALLY
          endin

          instr     2                               ; PROCESS DRUNK WALK
istep     random    0, 2                            ; STEP VALUE SET TO RANDOM FLOAT BETWEEN 0 AND 2
istep     =         (int(istep)*2)-1                ; istep WILL BE EITHER 1 OR -1
iindex    =         giindex + istep                 ; ADD RANDOM VALUE TO OLD INDEX VALUE
          if i(gkBoundary)==0 then
iindex    limit     iindex, 0, ftlen(giscale)-1     ; LIMIT INDEX VALUE WITHIN TABLE LIMITS
          elseif i(gkBoundary)==1 then              ; IF BOUNDARY MODE IS SET TO 'BOUNCE'
          if iindex<0 then                          ; IF INDEX PUSHES BELOW BOUNDARY...
iindex    =         1                               ; ...SET TO ONE ABOVE MINIMUM
          elseif iindex>ftlen(giscale)-1 then       ; IF INDEX PUSHES BEYOND BOUNDARY...
iindex    =         ftlen(giscale)-2                ; ...BOUNCE TO ONE BELOW BOUNDARY
          endif                                     ; END OF CONDITIONAL BRANCHING
          elseif i(gkBoundary)==2 then              ; IF 'NO REPEATS' CHOSEN
iindex    limit     iindex, 0, ftlen(giscale)-1     ; LIMIT INDEX VALUE WITHIN TABLE LIMITS
          if iindex==giindex then
          goto end
          endif
          endif
          turnoff2  3, 1, 1                         ; TURNOFF 'OLD' NOTE TO PREVENT POLYPHONY
; i   strt   dur p4      p5
          event_i   "i", p1+1, 0.001, 8, giindex, istep ; PLAY A NOTE USING NEXT INSTRUMENT
end:
giindex   =         iindex                          ; GLOBAL INDEX (USED AS THE 'OLD' INDEX VALUE FOR COMPARISON IN NEXT PERFORMANCE PASS)
          turnoff
          endin

          instr     3

ipch      table     p4, giscale                     ; READ PCH VALUE FROM TABLE USING INDEX
aenv      linsegr   0, 0.005, 1, p3-0.105, 1, 0.1, 0 ; AMPLITUDE ENVELOP WITH RELEASE STAGE
iplk      random    0.1, 0.3                        ; SLIGHTLY RANDOMIZE PLUCK POSITION
asig      wgpluck2  0.98, 1, cpspch(ipch), iplk, 0.6 ; PLUCKED STRING PHYSICAL MODEL
asig      =         asig  * aenv * gkoutgain        ; SCALE AUDIO SIGNAL USING AMPLITUDE ENVELOPE AND OUTPUT GAIN SLIDER
          outs      asig, asig                      ; SEND AUDIO TO OUTPUTS
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
