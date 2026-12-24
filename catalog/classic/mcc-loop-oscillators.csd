<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-loop-oscillators.csd: Five Loop Oscillators
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL                                           | WIDTH | HEIGHT | X | Y

; BUTTONS     ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                                   ; On/Off

; VALUE DISPLAY BOXES   LABEL  | WIDTH | HEIGHT | X | Y

; SLIDERS                     MIN | MAX | EXP | TYPE |   DISP     | WIDTH | HEIGHT | X | Y
gkamp     init      0.3                                 ; Amplitude, 0 to 1
gkfreqratio init      1                                 ; Frequency Ratio, -2 to 2
gkloop    init      0                                   ; Loop Begin Point, 0 to 1
gkend     init      1                                   ; Loop End Point, 0 to 1
gkphs     init      0                                   ; Initial Phase (i-rate), 0 to 1
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS     TYPE | NUMX | NUMY | WIDTH | HEIGHT | X  |  Y | OPCODE | INS | STARTTIM | DUR
gkfn      init      0
gkopcode  init      3
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; SET INITIAL VALUES OF FLTK VALUATORS  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gift1     ftgen     0, 0, 0, 1, "Songpan.wav", 0, 0, 0  ; STORED STEREO SOUND FILE. TABLE SIZE IS DEFERRED - CSOUND CALCULATES THE SIZE OF TABLE NEEDED.
gift2     ftgen     0, 0, 0, 1, "AndItsAll.wav", 0, 0, 0 ; STORED MONO SOUND FILE. TABLE SIZE IS DEFERRED - CSOUND CALCULATES THE SIZE OF TABLE NEEDED.
          instr     1
          if gkOnOff=0 then                             ; IF On/Off SWITCH IS SET TO 'OFF'...
          turnoff                                       ; TURN THIS INSTRUMENT OFF
          endif                                         ; END OF CONDITIONAL BRANCHING
kSwitch   changed   gkphs, gkfn                         ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                             ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    UPDATE                              ; BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE'
          endif
UPDATE:
ift       =         gift1+i(gkfn)
aamp      interp    gkamp                               ; CREATE A-RATE VERSION OF AMPLITUDE SLIDER VALUE (THIS IS DEMANDED BY lposcilsa)
ifilelen  =         nsamp(ift)                          ; DERIVE SOUNDFILE LENGTH (IN SAMPLES)
; CREATE AUDIO SIGNALS FOR ALL 5 OPCODES
aM1       lposcil   gkamp, gkfreqratio, gkloop*ifilelen, gkend*ifilelen, ift, i(gkphs)*ifilelen
aM2       lposcil3  gkamp, gkfreqratio, gkloop*ifilelen, gkend*ifilelen, ift, i(gkphs)*ifilelen
aM3       lposcila  aamp, gkfreqratio, gkloop*ifilelen, gkend*ifilelen, ift, i(gkphs)*ifilelen
aL4, aR4  lposcilsa aamp, gkfreqratio, gkloop*ifilelen, gkend*ifilelen, ift, i(gkphs)*ifilelen
aL5, aR5  lposcilsa2 aamp, gkfreqratio, gkloop*ifilelen, gkend*ifilelen, ift, i(gkphs)*ifilelen
          rireturn                                      ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
; SEND THE APPROPRIATE AUDIO TO THE OUTPUTS ACCORDING TO THE 'Opcode' CHOICE MADE
          if gkopcode==0 then
          outs      aM1*2.8, aM1*2.8
          elseif gkopcode==1 then
          outs      aM2*2.8, aM2*2.8
          elseif gkopcode==2 then
          outs      aM3*2.8, aM3*2.8
          elseif gkopcode==3 then
          outs      aL4*2.8, aR4*2.8
          else
          outs      aL5*2.8, aR5*2.8
          endif
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
