<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-pvs-buffer-delays.csd: A Delay for Every Bin
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL                   | WIDTH | HEIGHT | X | Y
; SWITCHES        ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                               ; On/Off
gkWriteEnable init      1                           ; Write To Buffer
gkFreeze  init      0                               ; Freeze
gkSyncToWrite init      0                           ; Sync to Write
gkPhaseOSzero init      0                           ; Set To Zero
gkZeroPch init      0                               ; Set To Zero

; NUMBER DISPLAY BOXES  WIDTH | HEIGHT | X | Y

; SLIDERS              MIN     | MAX | EXP | TYPE |     DISP    | WIDTH | HEIGHT | X   | Y
gkInGain  init      1                               ; Input Gain, 0 to 1
gkbuflen  init      1                               ; Buffer Length (i-rate), 0.02 to 20
gkphrange init      1                               ; Read Phasor Range, 0 to 1
gkspeed   init      0                               ; Read Phasor Speed, -5 to 5
gkPhOffset init      0                              ; Read Phasor Offset, -1 to 1
gkscal    init      0                               ; Pitch Rescale (octaves), -2 to 2
gkfbratio init      0                               ; Feedback Ratio, 0 to 1.5
gkdirect  init      0                               ; Direct, 0 to 1
gkOutGain init      1                               ; Output Gain, 0 to 1
gkwrite   init      0                               ; Write Pointer, 0 to 20
gkread    init      0                               ; Read Pointer, 0 to 20

; INITIALISATION OF SLIDERS

; BORDERS    ITYPE, IFONT, ISIZE, IWIDTH, IHEIGHT, IX, IY

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS         TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE
gkFFTattributes init      1
gkDelayA  init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; TEXT BOXES          TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; SET INITIAL VALUES FOR SLIDERS  |VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

giFFTattributes0 ftgen     1, 0, 4, -2, 512, 256, 1024, 1
giFFTattributes1 ftgen     2, 0, 4, -2, 1024, 256, 1024, 1
giFFTattributes2 ftgen     3, 0, 4, -2, 2048, 256, 2048, 1
giFFTattributes3 ftgen     4, 0, 4, -2, 2048, 128, 2048, 1
giFFTattributes4 ftgen     5, 0, 4, -2, 4096, 128, 4096, 1
; fsig1  pvsanal ain,     2048,      256,      2048,      1 ;CREATE fsig FROM AUDIO INPUT
giphasor  ftgen     0, 0, 65536, 7, 0, 65536, 1     ; WAVE SHAPE FOR A MOVING PHASE POINTER
gifta     ftgen     0, 0, 4097, -7, 5, 4096, 0
giftf     ftgen     0, 0, 4097, -7, 0, 4096, 5
; gifta ftgen 0,0,4097,-21,1,1
; giftf ftgen 0,0,4097,-21,1,1
          instr     1
          if gkOnOff=0 then                         ; IF ON/OFF SWITCH IS SET TO 'OFF'...
          turnoff                                   ; TURN THIS INSTRUMENT OFF
          endif                                     ; END OF CONDITIONAL BRANCHING
kSwitch   changed   gkFFTattributes, gkbuflen       ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then
          reinit    UPDATE
          endif
UPDATE:
afeedback init      0                               ; INITIALISE FEEDBACK SIGNAL (FOR FIRST PASS)
; ain  inch 1  ;READ AUDIO FROM 1ST INPUT CHANNEL (LEFT)
ain, aR   diskin    "ClassicalGuitar.wav", 1, 0, 1
ain       =         ain*gkInGain                    ; SCALE INPUT WITH 'Input Gain' SLIDER
ain       =         ain + afeedback                 ; ADD FEEDBACK SIGNAL TO INPUT SIGNAL
ibuflen   =         i(gkbuflen)                     ; CREATE I-RATE VERSION OF BUFFER LENGTH

iFFTsize  table     0, i(gkFFTattributes)+1
ioverlap  table     1, i(gkFFTattributes)+1
iwinsize  table     2, i(gkFFTattributes)+1
iwintype  table     3, i(gkFFTattributes)+1
fsig1     pvsanal   ain, iFFTsize, ioverlap, iwinsize, iwintype ; ANALYSE THE AUDIO SIGNAL THAT WAS CREATED IN INSTRUMENT 1. OUTPUT AN F-SIGNAL.
          if gkWriteEnable=1 then
ibuffer, ktime pvsbuffer fsig1, ibuflen             ; BUFFER FSIG
          endif
khandle   init      ibuffer                         ; INITIALISE HANDLE TO BUFFER
          if gkSyncToWrite=0 then
aread     osciliktp gkspeed/ibuflen, giphasor, gkPhOffset ; CREATE MOVING POINTER TO READ FROM BUFFER
kread     downsamp  aread                           ; DOWNSAMPLE BUFFER TO K-RATE, pvsbufread ONLY ACCEPTS A K-RATE POINTER
kread     =         kread * gkphrange * ibuflen     ; RESCALE READ POINTER WITH PHASOR RANGE SLIDER
          elseif gkSyncToWrite=1 then
kread     =         ktime                           ; SYNC TO WRITE POINTER
kread     =         kread + (gkPhOffset * ibuflen)  ; ADD PHASE OFFSET AND SCALE ACCORDING TO BUFFER LENGTH
kread     wrap      kread, 0, ibuflen               ; WRAP-AROUND READ POINTER VALUE TO PREVENT OUT OF RANGE VALUES
          endif
fsig2     pvsbufread2 kread, khandle, gifta, giftf  ; READ BUFFER
kscal     =         cpsoct(gkscal+8)/cpsoct(8)      ; CREATE PITCH RESCALING VARIABLE
; OUTPUT  OPCODE  INPUT | RESCALE_VALUE | FORMANT_MODE |   GAIN
fsig3     pvscale   fsig2, kscal                    ; RESCALE THE FREQUENCY VALUES ACCORDING TO THE INPUT ARGUMENT gkscal.
aresyn    pvsynth   fsig3                           ; RESYNTHESIZE THE f-SIGNAL AS AN AUDIO SIGNAL
afeedback dcblock2  aresyn * gkfbratio              ; CREATE FEEDBACK SIGNAL FOR NEXT PASS THROUGH THE CODE (AND BLOCK DC OFFSET)
aout      =         (aresyn*gkOutGain*2)+(ain*gkdirect) ; CREATE OUTPUT SIGNAL
          outs      aout, aout
ktrigger  metro     20

          rireturn
          endin

          instr     2                               ; FREEZE POINTER
; THIS INSTRUMENT FREEZES POINTER MOVEMENT BY SIMPLY SETTING READ POINTER FREQUENCY TO ZERO
          endin

          instr     3                               ; SET READ POINTER PHASE OFFSET TO ZERO
          endin

          instr     4                               ; SET PITCH RESCALE TO ZERO
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
