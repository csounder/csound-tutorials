<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-gen42-ranges.csd: GEN42: Ranges with Odds
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;/////////////////////////////////////////////////////// FLTK INTERFACE CODE ///////////////////////////////////////////////////////
; LABEL   | WIDTH | HEIGHT | X | Y

; ;////////////////////////////////////////////////////////// MAIN CONTROL ///////////////////////////////////////////////////////////
; SWITCHES                           ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                                    ; On/Off

; VALUE INPUT BOXES      MIN | MAX | STEP | TYPE | WIDTH | HEIGHT | X  | Y
gkmin1    init      59.8                                 ; Set 1: Minimum, 0 to 127
gkmax1    init      60.2                                 ; Set 1: Maximum, 0 to 127
gkmin2    init      63.8                                 ; Set 2: Minimum, 0 to 127
gkmax2    init      64.2                                 ; Set 2: Maximum, 0 to 127
gkmin3    init      69.8                                 ; Set 3: Minimum, 0 to 127
gkmax3    init      70.2                                 ; Set 3: Maximum, 0 to 127
; COUNTERS           MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkprob1   init      95                                   ; Set 1: Probability, 0 to 200
gkprob2   init      25                                   ; Set 2: Probability, 0 to 200
gkprob3   init      80                                   ; Set 3: Probability, 0 to 200
; NUMBER DISPLAY BOXES   WIDTH | HEIGHT | X | Y

; SLIDERS             MIN  | MAX | EXP | TYPE |  DISP  | WIDTH | HEIGHT | X  | Y
gkrate    init      4                                    ; Note rate, 0.2 to 10
; INITIALISATION OF VALUATORS VALUE | HANDLE

; ;////////////////////////////////////////////// INSTRUCTIONS AND INFO PANEL ///////////////////////////////////////////////////////

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; ;//////////////////////////////////////////// END OF FLTK INTERFACE CODE ///////////////////////////////////////////////////////////
          instr     1
ktrig     changed   gkmin1, gkmax1, gkprob1, gkmin2, gkmax2, gkprob2, gkmin3, gkmax3, gkprob3 ; IF ANY OF THE INPUT VARIABLES ARE CHANGED GENERATE A MOMENTARY '1' AT THE OUTPUT
          if ktrig=1 then                                ; IF A TRIGGER HAS BEEN GENERATED. I.E. IF A GUI WIDGET PERTAINING TO THE CREATION OF THE FUNCTION TABLE HAS BEEN CHANGED...
          reinit    UPDATE                               ; ...REINITIALISE TABLE CREATION FROM LABEL 'UPDATE'
UPDATE:                                                  ; LABEL CALLED UPDATE. REINITIALISATION BEGINS FROM HERE.
; USE OF MINUS SIGN BEFORE GEN ROUTINE NUMBER PREVENTS POST NORMALISATION
; NOTE THE USE OF A DUMMY FOURTH ZONE
gifunc    ftgen     1, 0, 4096, -42, i(gkmin1), i(gkmax1), i(gkprob1), i(gkmin2), i(gkmax2), i(gkprob2), i(gkmin3), i(gkmax3), i(gkprob3), 0, 0, 0 ; CREATE PROBABILITY FUNCTION FROM DATA USING GEN 42
          rireturn                                       ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE PASS HERE
          endif                                          ; END OF THIS CONDITIONAL BRANCH
kNoteTrig metro     gkrate                               ; A METRONOME TO GENERATE NOTE TRIGGERS
          schedkwhen kNoteTrig*gkOnOff, 0, 0, 2, 0, 0.5  ; TRIGGER A NOTE IN INSTRUMENT 2 ACCORDING TO THE METRONOME ABOVE AND WHETHER THE ON/OFF BUTTON IS ON
          endin

          instr     2
inote     =         urd(gifunc)                          ; RANDOMLY READ A VALUE FROM THE HISTOGRAM gifunc
aenv      expseg    0.001, 0.01, 1, p3-0.01, 0.001       ; CREATE A PERCUSSIVE TYPE AMPLITUDE ENVELOPE
asig      vco2      0.5, cpsmidinn(inote), 4, 0.5        ; CREATE AN AUDIO CHIME USING THE PITCH CHOSEN FROM THE HISTOGRAM
          outall    asig*aenv                            ; SEND AUDIO TO OUTPUT AND APPLY THE AMPLITUDE ENVELOPE
          endin
</CsInstruments>
<CsScore>
i 1 0 36  ; INSTR 1 PLAYS A NOTE FOR 1 HOUR (AND KEEPS PERFORMANCE GOING)
</CsScore>
</CsoundSynthesizer>
