<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-pvoc-file.csd: Pvoc: Pitch and Time from a File
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giExp2    ftgen     1000, 0, 129, -25, 0, 0.5, 128, 2.0 ; TABLE FOR EXP SLIDER

          instr     1                                 ; GUI AND CREATE A CONTINUOUS MOVING PHASE VALUE WITH A GLOBAL VARIABLE OUTPUT

Sfile_new strcpy    ""                                ; INIT TO EMPTY STRING

ktrig     metro     10
          if (ktrig == 1) then
gkporttime init      0.518                            ; Portamento amount, 0 to 1
kpch      init      0.646                             ; Pitch, 0 to 1
gkpch     tablei    kpch, giExp2, 1

gkptr     init      0.5                               ; Pointer
gkspeed   init      0.98                              ; Speed
gkoutgain init      0.716                             ; Amplitude

gkptrswitch init      1                               ; Pointer switch
gkextractmode init      0                             ; Extract mode
gkfreqlim init      0                                 ; Frequency limit, 0 to 20
gkgatefn  init      1                                 ; Gating function
gkspec    init      0                                 ; Spec envelope

gSfile    =         "loop.pvx"                        ; _Browse
Sfile_old strcpyk   Sfile_new
Sfile_new strcpyk   gSfile
kfile     strcmpk   Sfile_new, Sfile_old
gkfile    =         abs(kfile)
          endif

          if gkfile = 1 then
          reinit    NEW_FILE                          ; gkfile = 1 if the file have changed
          endif
NEW_FILE:
gifilelen filelen   gSfile
gkphs     phasor    gkspeed/gifilelen
          rireturn
          endin

          instr     2                                 ; pvoc INSTRUMENT
iporttime =         .1                                ; DEFINE A VALUE FOR PORTAMENTO TIME (THIS WILL BE USED TO SMOOTH FLTK SLIDER MOVEMENTS)
kporttime linseg    0, .001, iporttime, 1, iporttime  ; DEFINE A RAMPING UP, K-RATE FUNCTION THAT WILL BE USED FOR PORTAMENTO TIME (BASED ON THE I-RATE VALUE DEFINED IN THE PREVIOUS LINE). RAMPING UP THIS VALUE FROM ZERO PREVENTS VARIABLE FROM SLIDING UP TO THEIR REQUIRED INITIAL VALUES EACH TIME THE INSTRUMENT IS RESTARTED.
kporttime =         kporttime * gkporttime            ; SLIDER FOR PORTAMENTO TIME MULTIPLIED TO kporttime FUNCTION
kptr      portk     gkptr, kporttime                  ; APPLY PORTAMENTO TO THE SLIDER DERIVED VAIABLE 'gkptr'. A NEW VARIABLE CALLED 'kptr' IS OUTPUTTED.
kpch      portk     gkpch, kporttime                  ; APPLY PORTAMENTO TO THE SLIDER DERIVED VAIABLE 'gkpch'. A NEW VARIABLE CALLED 'kpch' IS OUTPUTTED.
kSwitch   changed   gkspec, gkptrswitch, gkextractmode, gkfreqlim, gkgatefn, gkfile ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                           ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    START                             ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif

START:
ifilelen1 filelen   gSfile                            ; DERIVE THE TOTAL DURATION OF THE ORIGINAL SOUND FILE FROM THE ANALYSIS FILE
kptr      =         kptr * ifilelen1                  ; REDEFINE THE VARIABLE 'kptr' TAKING INTO ACCOUNT THE ACTUAL DURATION OF THE ORIGINAL SOUND FILE (ifilelen)
kphs      phasor    gkspeed/ifilelen1                 ; DEFINE A MOVING PHASE VALUE THE FREQUENCY OF WHICH IS DIRECTLY PROPORTIONAL TO THE SPEED DEFINED BY THE FLTK SLIDER AND INVERSELY PROPORTIONAL TO THE DURATION OF THE ORIGINAL SOUND FILE
kphs      =         kphs * ifilelen1                  ; RESCALE THE AMPLITUDE OF THE MOVING PHASE VALUE ACCORDING TO THE DURATION OF THE ORIGINAL SOUND FILE
kptr      =         (gkptrswitch == 0 ? kptr : kphs)  ; CHECK TO SEE WHICH POINTER MODE HAS BEEN SELECTED AND DEFINE THE FINAL VALUE OF 'kptr' ACCORDINGLY

; OUTPUT OPCODE REQUIRED INPUT ARGS         |OPTIONAL INPUT ARGS...
ares      pvoc      kptr, kpch, gSfile, i(gkspec), i(gkextractmode), i(gkfreqlim), i(gkgatefn)

          rireturn                                    ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
          outs      ares * gkoutgain, ares * gkoutgain ; SEND pvoc OUTPUT TO THE OUTPUTS, SCALE USING GLOBAL AMPLITUDE VARIABLE
          endin
</CsInstruments>
<CsScore>
; Gating functions used by pvoc (optional)
f 1 0 512 7 0 256 1 256 1  ; 50% THRESHOLD SHARP GATING
f 2 0 512 5 1 512 .001  ; INVERT AMPLITUDES

; INSTR | START | DURATION
i 1 0 36  ; INSTRUMENT 1 PLAYS FOR 1 HOUR
i 2 0 12
</CsScore>
</CsoundSynthesizer>
