<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-limited-choice.csd: Chance with a Limited Choice
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         16
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL | WIDTH | HEIGHT | X | Y

; ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                             ; On/Off

; VALUE DISPLAY BOXES     WIDTH | HEIGHT | X |  Y

; MIN  |   MAX | EXP | TYPE |     DISP      | WIDTH | HEIGHT | X | Y
gkTrigFreqMin init      5                         ; , .01 to 20
gkTrigFreqMax init      5                         ; Trigger Frequency: min/max, .01 to 20
; GENERAL_TEXT_SETTINGS   SIZE |  FONT | ALIGN | RED | GREEN | BLUE

; FLcolor2 255, 255, 50  ;SET SECONDARY COLOUR TO YELLOW
; FLBUTBANK  TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | IOPCODE | P1 | P2 | P3
gkscale   init      0
; GENERAL_TEXT_SETTINGS   SIZE |  FONT | ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; INSTRUCTIONS AND INFO PANEL                 WIDTH | HEIGHT | X | Y
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE

; THIS INSTRUMENT TRIGGERS NOTES IN INSTRUMENT 2 WITH A MINIMUM TIME GAP BETWEEN NOTES OF kmintim SECONDS
          instr     1
          if gkOnOff=0 then                       ; IF FLTK ON/OFF BUTTON IS OFF...
          turnoff                                 ; TURNOFF THIS INSTRUMENT IMMEDIATELY
          endif                                   ; END OF CONDITIONAL BRANCHING
; TRIGGER FREQUENCY - DEFINED RANDOMLY WITHIN THE GIVEN RANGE - FREQUENCY OF NEW RANDOM NUMBER OUTPUT=5Hz
kTrigFreq randomi   gkTrigFreqMin, gkTrigFreqMax, 5
; CREATE A TRIGGER SIGNAL (MOMENTARY '1' IMPULSES) ACCORDING TO THE FLUCTUATING VARIABLE 'kTrigFreq'
ktrigger  metro     kTrigFreq
; NOTE DURATIONS WILL BE DEFINED RANDOMLY:
; MIN | MAX | FREQUENCY
kdur      randomh   .1, 2, 5                      ; SAMPLE-AND-HOLD RANDOM NUMBER GENERATOR
; TRIGGER | MINTIM | MAXNUM | INSNUM | WHEN | KDUR
          schedkwhen ktrigger, 0, 0, 2, 0, kdur
          endin

; THIS IS THE SOUND PRODUCING INSTRUMENT - A SIMPLE SINE WAVE 'PING'
          instr     2
iamp      random    0.03, 0.5                     ; AMPLITUDES WILL BE RANDOM VALUES BETWEEN 1000 (VERY QUIET) AND 10000 (LOUD)
ipan      random    0, 1                          ; PAN VALUES WILL BE RANDOM VALUES BETWEEN 0 (LEFT SPEAKER) AND 1 (RIGHT SPEAKER)
ipchndx   random    0, 13                         ; A RANDOM INDEX VALUE IS DEFINED FOR EACH NEW NOTE.
; THIS INDEX WILL BE USED TO SELECT VALUES FROM THE 'SCALE' FUNCTION TABLE.
; THE MAXIMUM POSSIBLE VALUE SHOULD NOT EXCEED THE NUMBER OF VALUES (NOTES) DEFINED IN THE CORRESPONDING FUNCTION TABLE (SCALE).
ipch      table     ipchndx, 2+i(gkscale)         ; THE VARIABLE ipch WILL BE SELECTED FROM THE ipchndx VALUE IN FUNCTION TABLE 2
aenv      expseg    1, (p3), .001                 ; PERCUSSIVE-TYPE AMPLITUDE ENVELOPE
asig      oscil     iamp * aenv, cpspch(ipch), 1  ; GENERATE AN AUDIO SIGNAL ACCORDING TO THE WAVEFORM IN FUNCTION TABLE 1 - USE THE SELECTED PCH VALUE AND APPLY THE AMPLITUDE ENVELOPE AND RANDOM AMPLITUDE VALUE
          outs      asig * ipan, asig * (1-ipan)  ; SEND AUDIO TO OUTPUTS AND APPLY SIMPLE PANNING
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1  ; SINE WAVE

; Table_no.|init_time|size|gen_number|values.1.. 2 3 4 5 6 7 8 9 10 11 12 13
f 2 0 64 -2 7 7.03 7.05 7.07 7.10 8 8.03 8.05 8.07 8.10 9  ; PENTATONIC SCALE - 2 OCTAVES
f 3 0 64 -2 7 7.02 7.04 7.06 7.08 7.10 8.00 8.02 8.04 8.06 8.08 8.10 9.00  ; WHOLE TONE SCALE - 2 OCTAVES
; Gen 2 offers us a means to store discrete values, defined value by value - in this case these values will be interpreted in the orchestra as pch format values
; If the gen routine number is given as a negative number then values won't be normalized (rescaled within the range -1 to 1)

i 1 0 14
</CsScore>
</CsoundSynthesizer>
