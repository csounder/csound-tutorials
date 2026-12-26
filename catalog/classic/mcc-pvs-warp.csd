<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-pvs-warp.csd: Warp the Formants
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL     | WIDTH | HEIGHT | X | Y

; BORDERS    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; SWITCHES                              ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                         ; On/Off

; VALUE DISPLAY BOXES  LABEL | WIDTH | HEIGHT | X | Y

; SLIDERS        MIN | MAX | EXP | TYPE |     DISP   | WIDTH | HEIGHT | X  | Y
gkscal    init      0.75                      ; Scale, 0.01 to 10
gkshift   init      0                         ; Shift, 0 to 5000
gklowest  init      1                         ; Lowest frequency, 1 to 20000
gkgain    init      0.5                       ; Gain, 0 to 2
; COUNTERS           MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkcoefs   init      80                        ; Number of coefficients, 1 to 200
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; FLBUTBANK  TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE
gkinput   init      1
gkmeth    init      0
gkFFTattributes init      3
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES       TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; TEXT BOXES          TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; SET INITIAL VALUES FOR VALUATORS VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL                 WIDTH | HEIGHT | X | Y
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
giFFTattributes0 ftgen     1, 0, 4, -2, 256, 128, 256, 1
giFFTattributes1 ftgen     2, 0, 4, -2, 256, 128, 256, 1
giFFTattributes2 ftgen     3, 0, 4, -2, 512, 128, 512, 1
giFFTattributes3 ftgen     4, 0, 4, -2, 1024, 128, 1024, 1
giFFTattributes4 ftgen     5, 0, 4, -2, 2048, 256, 2048, 1
giFFTattributes5 ftgen     6, 0, 4, -2, 4096, 512, 4096, 1
          instr     1
          if gkOnOff=0 then                   ; IF On/Off SWITCH IS SET TO 'Off'
          turnoff                             ; TURN THIS INSTRUMENT
          endif                               ; END OF CONDITIONAL BRANCHING
          if gkinput==0 then                  ; IF 'INPUT' SWITCH IS SET TO 'Live Input' THEN IMPLEMENT THE NEXT LINE OF CODE
aL        diskin2   "fox.wav", 1, 0, 1        ; the live input
aR        =         aL                        ; SET RIGHT CHANNEL TO BE THE SAME AS THE LEFT CHANNEL AS WE ARE USING A MONO INPUT
          elseif gkinput==1 then              ; IF 'INPUT' SWITCH IS SET TO 'Voice' THEN IMPLEMENT THE NEXT LINE OF CODE
; OUTPUT  OPCODE  FILE_PATH       | SPEED | INSKIP | WRAPAROUND (1=ON)
aL        diskin2   "AndItsAll.wav", 1, 0, 1  ; READ A STORED AUDIO FILE FROM THE HARD DRIVE
aR        =         aL                        ; SET RIGHT CHANNEL TO BE THE SAME AS THE LEFT CHANNEL AS WE ARE USING A MONO INPUT
          elseif gkinput==2 then              ; IF 'INPUT' SWITCH IS SET TO 'Voice' THEN IMPLEMENT THE NEXT LINE OF CODE
; OUTPUT  OPCODE  FILE_PATH       | SPEED | INSKIP | WRAPAROUND (1=ON)
aL, aR    diskin2   "808loop.wav", 1, 0, 1    ; READ A STORED AUDIO FILE FROM THE HARD DRIVE
          else                                ; OTHERWISE...
; OUTPUT  OPCODE  FILE_PATH       | SPEED | INSKIP | WRAPAROUND (1=ON)
aL, aR    diskin2   "SynthPad.wav", 1, 0, 1   ; READ A STORED AUDIO FILE FROM THE HARD DRIVE
          endif                               ; END OF 'IF'...'THEN' BRANCHING
kSwitch   changed   gkFFTattributes           ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                   ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    START                     ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif                               ; END OF CONDITIONAL BRANCHING
START:                                        ; LABEL
iFFTsize  table     0, i(gkFFTattributes)+1   ; READ FFT ATTRIBUTE FROM THE APPROPRIATE FUNCTION TABLE
ioverlap  table     1, i(gkFFTattributes)+1   ; READ FFT ATTRIBUTE FROM THE APPROPRIATE FUNCTION TABLE
iwinsize  table     2, i(gkFFTattributes)+1   ; READ FFT ATTRIBUTE FROM THE APPROPRIATE FUNCTION TABLE
iwintype  table     3, i(gkFFTattributes)+1   ; READ FFT ATTRIBUTE FROM THE APPROPRIATE FUNCTION TABLE
fsig1L    pvsanal   aL, iFFTsize, ioverlap, iwinsize, iwintype ; ANALYSE THE AUDIO SIGNAL
fsig1R    pvsanal   aR, iFFTsize, ioverlap, iwinsize, iwintype ; ANALYSE THE AUDIO SIGNAL
imaxdel   =         4                         ; VARIBALE THAT WILL BE USED TO DEFINE MAXIMUM DELAY TIME FOR pvsblur PROCESSING. THIS INFORMATION IS NEEDED FOR MEMORY ALLOCATION.
kporttime linseg    0, 0.01, 0.05             ; CREATE A FUNCTION THAT RAMPS UP QUICKLY FROM ZERO TO A HELD VALUE OF 0.05 THAT WILL BE USED TO DEFINE PORTAMENTO TIME
kscal     portk     gkscal, kporttime         ; APPLY PORTAMENTO SMOOTHING TO THE SLIDER VARIABLE
kshift    portk     gkshift, kporttime        ; APPLY PORTAMENTO SMOOTHING TO THE SLIDER VARIABLE
klowest   portk     gklowest, kporttime       ; APPLY PORTAMENTO SMOOTHING TO THE SLIDER VARIABLE
kgain     portk     gkgain, kporttime         ; APPLY PORTAMENTO SMOOTHING TO THE SLIDER VARIABLE
fsig2L    pvswarp   fsig1L, kscal, kshift, klowest-1, gkmeth+1, kgain, gkcoefs ; PERFORM SPECTRAL ENVELOPE WARPING ON THE FSIG
fsig2R    pvswarp   fsig1R, kscal, kshift, klowest-1, gkmeth+1, kgain, gkcoefs ; PERFORM SPECTRAL ENVELOPE WARPING ON THE FSIG
; OUTPUT  OPCODE  INPUT
aresynL   pvsynth   fsig2L                    ; RESYNTHESIZE THE f-SIGNAL AS AN AUDIO SIGNAL
aresynR   pvsynth   fsig2R                    ; RESYNTHESIZE THE f-SIGNAL AS AN AUDIO SIGNAL
          outs      aresynL*2, aresynR*2      ; SEND THE RESYNTHESIZED SIGNAL TO THE AUDIO OUTPUTS
          rireturn                            ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
          endin
</CsInstruments>
<CsScore>
i 1 0 14
</CsScore>
</CsoundSynthesizer>
