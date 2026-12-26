<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-pvs-adsyn.csd: Resynthesis with Oscillators
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL      | WIDTH | HEIGHT | X | Y

; BORDERS    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; SWITCHES                             ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                                           ; On/Off

; VALUE DISPLAY BOXES  LABEL | WIDTH | HEIGHT | X | Y

; SLIDERS                  MIN   | MAX | EXP | TYPE |  DISP   | WIDTH | HEIGHT | X  | Y
gkfmod    init      1                                           ; Rescale frequencies, 0.25 to 2
; COUNTERS       MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X |  Y  | OPCODE
gknoscs   init      256                                         ; No oscillators, 1 to 2048
gkbinoffset init      1                                         ; Bin offset, 0 to 2048
gkbinincr init      4                                           ; Bin increment, 1 to 2048
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE
; BUTTON BANKS         TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE
gkFFTattributes init      1
gkinput   init      1
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; TEXT BOXES          TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; SET INITIAL VALUES FOR SLIDERS  |VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL               WIDTH | HEIGHT | X | Y

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
; TABLES THAT STORE FFT ANALYSIS ATTRIBUTES DATA
giFFTattributes0 ftgen     1, 0, 4, -2, 512, 256, 1024, 1
giFFTattributes1 ftgen     2, 0, 4, -2, 1024, 256, 1024, 1
giFFTattributes2 ftgen     3, 0, 4, -2, 2048, 256, 2048, 1
giFFTattributes3 ftgen     4, 0, 4, -2, 4096, 256, 4096, 1
          instr     1                                           ;
          if gkOnOff!=0 kgoto CONTINUE                          ; SENSE FLTK ON/OFF SWITCH. IF ON, SKIP THE NEXT LINE
          turnoff                                               ; TURN THIS INSTRUMENT OFF IMMEDIATELY
CONTINUE:                                                       ; LABEL
          if gkinput=0 then                                     ; IF 'INPUT' SWITCH IS SET TO 'Live Input' THEN IMPLEMENT THE NEXT LINE OF CODE
asig      diskin2   "fox.wav", 1, 0, 1                          ; the live input
          elseif gkinput=1 then                                 ; IF 'INPUT' SWITCH IS SET TO 'Songpan' THEN IMPLEMENT THE NEXT LINE OF CODE
; OUTPUT  OPCODE  FILE_PATH       | SPEED | INSKIP | WRAPAROUND (1=ON)
asig, aR  diskin2   "Songpan.wav", 1, 0, 1                      ; READ A STORED AUDIO FILE FROM THE HARD DRIVE
          else                                                  ; IF 'INPUT' SWITCH IS NOT SET TO 'STORED FILE' THEN IMPLEMENT THE NEXT LINE OF CODE
; OUTPUT  OPCODE  FILE_PATH       | SPEED | INSKIP | WRAPAROUND (1=ON)
asig      diskin2   "loop.wav", 1, 0, 1                         ; READ A STORED AUDIO FILE FROM THE HARD DRIVE
          endif                                                 ; END OF 'IF'...'THEN' BRANCHING
iFFTsize  table     0, i(gkFFTattributes)+1                     ; READ FFT SIZE FROM APPROPRIATE TABLE
kSwitch   changed   gkFFTattributes, gknoscs, gkbinoffset, gkbinincr ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                                     ; IF I-RATE VARIABLE IS CHANGED...
          reinit    UPDATE                                      ; BEGIN A REINITIALISATION PASS IN ORDER TO EFFECT THIS CHANGE. BEGIN THIS PASS AT LABEL ENTITLED 'UPDATE' AND CONTINUE UNTIL rireturn OPCODE
          endif                                                 ; END OF CONDITIONAL BRANCHING
UPDATE:                                                         ; LABEL - BEGIN RE-INITIALIZATION PASS FROM HERE
iFFTsize  table     0, i(gkFFTattributes)+1                     ; READ FFT SIZE FROM APPROPRIATE TABLE
ioverlap  table     1, i(gkFFTattributes)+1                     ; READ OVERLAP SIZE FROM APPROPRIATE TABLE
iwinsize  table     2, i(gkFFTattributes)+1                     ; READ WINDOW SIZE FROM APPROPRIATE TABLE
iwintype  table     3, i(gkFFTattributes)+1                     ; READ WINDOW TYPE FROM APPROPRIATE TABLE
fsig1     pvsanal   asig, iFFTsize, ioverlap, iwinsize, iwintype ; ANALYSE THE AUDIO SIGNAL. OUTPUT AN F-SIGNAL.
; THE limit OPCODE IS USED TO LIMIT THE VALUE USED FOR NUMBER OF OSCILLATORS (inoscs) AS IF THIS EXCEEDS THE NUMBER OF BINS USED IN THE ORIGINAL ANALYSIS CSOUND WILL CRASH
; THE NUMBER OF BINS IS FFTsize DIVIDED BY 2, + 1
; BIN OFFSET (binoffset) AND BIN INCREMENT (binincr) MUST ALSO BE TAKEN INTO ACCOUNT AS THEY WILL INFLUENCE TO WHAT HIGHEST FFT BIN pvsadsyn ATTEMPTS TO READ FROM
inoscs    limit     i(gknoscs), 0, (((iFFTsize*0.5)+1)-i(gkbinoffset))/i(gkbinincr)
aresyn    pvsadsyn  fsig1, inoscs, gkfmod, i(gkbinoffset), i(gkbinincr) ; RESYNTHESIZE FROM THE fsig USING pvsadsyn
; OUTPUT  OPCODE  INPUT
          outs      aresyn, aresyn                              ; SEND THE RESYNTHESIZED SIGNAL TO THE AUDIO OUTPUTS
          rireturn                                              ; RETURN TO NORMAL PERFORMANCE TIME AFTER A RE-INITIALIZATION PASS
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
