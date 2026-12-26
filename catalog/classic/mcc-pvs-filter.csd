<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-pvs-filter.csd: One Spectrum Filters Another
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL       | WIDTH | HEIGHT | X | Y

; BORDERS    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; BUTTONS      ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                                 ; On/Off

; VALUE DISPLAY BOXES LABEL  | WIDTH | HEIGHT | X |  Y

; COUNTERS       MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X |  Y  | OPCODE P1 P2  P3
gkpartials init      8                                ; No of partials, 1 to 60
gkoffset  init      0                                 ; Offset, 0 to 59
gkmode    init      1                                 ; Mode, 1 to 2
; SLIDERS                     MIN | MAX   | EXP | TYPE |   DISP     | WIDTH | HEIGHT | X   | Y
gkpow     init      1                                 ; Power, 0.01 to 2
gkfreq    init      250                               ; Frequency, 20 to 10000
gkmltfreq init      1                                 ; Mult frequency, 0.1 to 2
gkDrySigGain init      0                              ; Mixer: Dry signal, 0 to 1
gkFiltSigGain init      0                             ; Mixer: Filter signal, 0 to 1
gkResSigGain init      1                              ; Mixer: Resultant signal, 0 to 10
; MODIFY VALUATOR LABEL SIZES

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS         TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE
gkinput   init      1
gkFFTattributes init      1
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES          TYPE | FONT | SIZE | WIDTH | HEIGHT | X  |  Y

; SET INITIAL VALUES FOR SLIDERS  |VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL                 WIDTH | HEIGHT | X | Y
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
; TABLES THAT STORE FFT ANALYSIS ATTRIBUTES DATA
giFFTattributes0 ftgen     1, 0, 4, -2, 512, 256, 1024, 1
giFFTattributes1 ftgen     2, 0, 4, -2, 1024, 256, 1024, 1
giFFTattributes2 ftgen     3, 0, 4, -2, 2048, 128, 2048, 1
giFFTattributes3 ftgen     4, 0, 4, -2, 4096, 128, 4096, 1
gisine    ftgen     0, 0, 4096, 10, 1                 ; SINE WAVE
          zakinit   1, 1
          instr     1999                              ; the end
          event_i   "e", 0, 30
          endin

          instr     5                                 ; GENERATES PARTIAL INSTANCES FOR FILTER SIGNAL
          turnon    3                                 ; TURN ON INSTR 3 (FILTERING INSTRUMENT) WITH A HELD NOTE
          turnoff2  2, 0, 1                           ; CLEAR ALL INSTANCES OF INSTR 2 (FILTER SIGNAL PARTIALS) BEFORE STARTING AGAIN
kcount    init      i(gkoffset)+1                     ; SET INITIAL VALUE OF COUNTER
begin:                                                ; LABEL
; P1 | P2 | P3 |    P4
          event     "i", 2, 0, 3600, kcount           ; TRIGGER INSTR 2 - I.E. A PARTIAL
kcount    =         kcount + 1                        ; INCREMENT COUNTER
          if (kcount <= i(gkpartials)) kgoto begin    ; IF MAX NUMBER OF PARTIALS NOT YET REACHED GO BACK TO LABEL 'BEGIN'
          turnoff                                     ; TUNOFF THIS INSTRUMENT - ITS JOB OS DONE
          endin

          instr     2                                 ; PARTIAL FOR FILTER SIGNAL (MAY BE CALLED MULTIPLES TIME BY INSTR 1)
          if gkOnOff=0 then                           ; IF ON/OFF BUTTON IS OFF...
          turnoff2  2, 0, 0
          endif                                       ; END OF CONDITIONAL BRANCHING
iporttime =         0.1                               ; GENERATE A RAMPING-UP VARIABLE FOR PORTAMENTO TIME
kporttime linseg    0, 0.001, iporttime, 1, iporttime ; GENERATE A RAMPING-UP VARIABLE FOR PORTAMENTO TIME
kfreq     portk     gkfreq, kporttime                 ; APPLY PORTAMENTO TO SMOOTH SLIDER MOVEMENT
kpow      portk     gkpow, kporttime                  ; APPLY PORTAMENTO TO SMOOTH SLIDER MOVEMENT
kmltfreq  portk     gkmltfreq, kporttime              ; APPLY PORTAMENTO TO SMOOTH SLIDER MOVEMENT
          if gkmode=1 then
kfrq      limit     p4*kfreq*(kmltfreq^p4), 20, sr/2  ; LIMIT FREQUENCY OF PARTIAL TO BELOW NYQUIST FREQ.
          elseif gkmode=2 then
kfrq      limit     gkfreq*(1+gkmltfreq^(p4-1)), 20, sr/2 ; LIMIT FREQUENCY OF PARTIAL TO BELOW NYQUIST FREQ.
          endif
a1        oscili    (1/gkpartials)*(kpow^p4), kfrq, gisine ; GENERATE A PARTIAL
          zawm      a1, 1                             ; ADD IT TO ZAK VARIABLE
          endin

          instr     3                                 ; FILTERING INSTRUMENT
kSwitch   changed   gkFFTattributes                   ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                           ; IF I-RATE VARIABLE IS CHANGED...
          reinit    UPDATE                            ; BEGIN A REINITIALISATION PASS IN ORDER TO EFFECT THIS CHANGE. BEGIN THIS PASS AT LABEL ENTITLED 'UPDATE' AND CONTINUE UNTIL rireturn OPCODE
          endif                                       ; END OF CONDITIONAL BRANCHING
UPDATE:                                               ; LABEL
          if gkinput=0 then                           ; IF 'INPUT' SWITCH IS SET TO 'Live Input' THEN IMPLEMENT THE NEXT LINE OF CODE
asig      diskin2   "fox.wav", 1, 0, 1                ; the live input
          elseif gkinput=1 then                       ; IF 'INPUT' SWITCH IS SET TO 'Voice' THEN IMPLEMENT THE NEXT LINE OF CODE
; OUTPUT  OPCODE  FILE_PATH    | SPEED | INSKIP | WRAPAROUND (1=ON)
asig, aR  diskin2   "Songpan.wav", 1, 0, 1            ; READ A STORED AUDIO FILE FROM THE HARD DRIVE
          else                                        ; IF 'INPUT' SWITCH IS NOT SET TO 'STORED FILE' THEN IMPLEMENT THE NEXT LINE OF CODE
; OUTPUT  OPCODE  FILE_PATH       | SPEED | INSKIP | WRAPAROUND (1=ON)
asig      diskin2   "loop.wav", 1, 0, 1               ; READ A STORED AUDIO FILE FROM THE HARD DRIVE
          endif                                       ; END OF 'IF'...'THEN' BRANCHING
          if gkOnOff!=0 kgoto CONTINUE                ; SENSE FLTK ON/OFF SWITCH. IF ON, SKIP THE NEXT LINE
          turnoff                                     ; TURN THIS INSTRUMENT OFF IMMEDIATELY
CONTINUE:                                             ; LABEL
iFFTsize  table     0, i(gkFFTattributes)+1           ; READ FFT SIZE FROM APPROPRIATE TABLE
ioverlap  table     1, i(gkFFTattributes)+1           ; READ OVERLAP SIZE FROM APPROPRIATE TABLE
iwinsize  table     2, i(gkFFTattributes)+1           ; READ WINDOW SIZE FROM APPROPRIATE TABLE
iwintype  table     3, i(gkFFTattributes)+1           ; READ WINDOW TYPE FROM APPROPRIATE TABLE
fsigIn    pvsanal   asig, iFFTsize, ioverlap, iwinsize, iwintype ; ANALYSE THE AUDIO SIGNAL. OUTPUT AN F-SIGNAL.
aFiltSig  zar       1                                 ; READ IN FILTER SIGNAL FROM ZAK VARIABLE
aBalSig   oscili    1, 1000, gisine                   ; SPECIFY A BALANCING SIGNAL REFERENCE
aFiltSig  balance   aFiltSig, aBalSig                 ; BALANCE FILTER SIGNAL
kenv      linseg    0, 0.1, 1, 1, 1                   ; AMP ENVELOPE
fsigFilt  pvsanal   aFiltSig*kenv, iFFTsize, ioverlap, iwinsize, iwintype ; ANALYSE THE FILTER AUDIO SIGNAL. OUTPUT AN F-SIGNAL.
fsigOut   pvsfilter fsigIn, fsigFilt, 1               ; PERFORM fsig FILTERING
aresyn    pvsynth   fsigOut                           ; RESYNTHESIZE THE f-SIGNAL AS AN AUDIO SIGNAL
aout      sum       asig*gkDrySigGain, aFiltSig*gkFiltSigGain, aresyn*gkResSigGain ; MIXER
          outs      aout*3.6, aout*3.6                ; SEND THE RESYNTHESIZED SIGNAL TO THE AUDIO OUTPUTS
          zacl      0, 1
          rireturn
          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
i 5    0 14
</CsScore>
</CsoundSynthesizer>
