<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-pvs-vocoder.csd: A Spectral Vocoder
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL     | WIDTH | HEIGHT | X | Y

; BORDERS    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; SWITCHES                                              ON | OFF | TYPE | WIDTH | HEIGHT | X  | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                                   ; On/Off
gkswap    init      0                                   ; Swap sources

; COUNTERS           MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X  | Y | OPCODE
gkcoefs   init      80                                  ; Number of coefficients, 1 to 200
gkoctave  init      0                                   ; Pitch rescaling: Octave, -3 to 3
gksemitone init      0                                  ; Pitch rescaling: Semitones, -12 to 12
gkcents   init      0                                   ; Pitch rescaling: Cents, -100 to 200
; VALUE DISPLAY BOXES  LABEL | WIDTH | HEIGHT | X | Y

; SLIDERS                   MIN   | MAX | EXP | TYPE |  DISP   | WIDTH | HEIGHT | X  | Y
gkdepth   init      1                                   ; Depth of Cross Synthesis, 0 to 1
gkgain    init      2                                   ; Gain, 0 to 50
gkspeed1  init      0.75                                ; Speed 1, -2 to 2
gkspeed2  init      -1                                  ; Speed 2, -2 to 2
gkrvb     init      0.15                                ; Reverb mix, 0 to 1
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS    TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkinput1  init      0
gkinput2  init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES          TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; SET INITIAL VALUES FOR SLIDERS  |VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL                 WIDTH | HEIGHT | X | Y
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gasendL   init      0                                   ; GLOBAL AUDIO VARIABLE FOR REVERB SEND LEFT CHANNEL
gasendR   init      0                                   ; GLOBAL AUDIO VARIABLE FOR REVERB SEND RIGHT CHANNEL
          instr     1
          if gkOnOff=0 then                             ; IF ON/OFF SWITCH IS OFF...
          turnoff                                       ; TURN THIS INSTRUMENT OFF IMMEDIATELY
          endif                                         ; END OF THIS CONDITIONAL BRANCH
kporttime linseg    0, 0.001, 0.05                      ; A FUNCTION THAT RAMPS UP QUICK FROM ZERO TO A HELD VALUE IS CREATED THAT WILL BE USED AS POTAMENTO TIME
kspeed1   portk     gkspeed1, kporttime                 ; APPLY PORTAMENTO SMOOTHING TO THE FLTK SLIDER VARIABLE
kspeed2   portk     gkspeed2, kporttime                 ; APPLY PORTAMENTO SMOOTHING TO THE FLTK SLIDER VARIABLE
          if gkinput1=0 then                            ; IF FIRST INPUT OPTION IS CHOSEN FOR 'AMPLITUDES' SOURCE FROM THE FLTK BUTTON BANK...
a1L       diskin    "loop.wav", kspeed1, 0, 1           ; ...READ MONO SOUND FILE-
a1R       =         a1L                                 ; -AND COPY THE SINGLE AUDIO CHANNEL FROM THE MONO SOUND FILE INTO THE RIGHT HAND CHANNEL FOR STEREO COMPATIBILITY
          elseif gkinput1=1 then                        ; OR IF 2ND INPUT OPTION HAS BEEN CHOSEN...
a1L       diskin    "AndItsAll.wav", kspeed1, 0, 1      ; ...READ MONO SOUND FILE-
a1R       =         a1L                                 ; -AND COPY THE SINGLE AUDIO CHANNEL FROM THE MONO SOUND FILE INTO THE RIGHT HAND CHANNEL FOR STEREO COMPATIBILITY
          else                                          ; OTHERWISE...
a1L       diskin2   "fox.wav", 1, 0, 1                  ; the live input
a1R       =         a1L                                 ; -AND COPY INTO THE RIGHT CHANNEL FOR STEREO COMPATIBILITY
          endif                                         ; END OF THIS CONDITIONAL BRANCH
f1L       pvsanal   a1L, 1024, 256, 1024, 1             ; CREATE AN FSIG STREAMING FFT ANALYSIS OF THE LEFT AUDIO CHANNEL
f1R       pvsanal   a1R, 1024, 256, 1024, 1             ; CREATE AN FSIG STREAMING FFT ANALYSIS OF THE RIGHT AUDIO CHANNEL
          if gkinput2=0 then                            ; IF FIRST INPUT OPTION IS CHOSEN FOR 'FREQUENCIES' SOURCE FROM THE FLTK BUTTON BANK...
a2L, a2R  diskin    "SynthPad.wav", kspeed2, 0, 1       ; READ STEREO SOUND FILE
          elseif gkinput2=1 then                        ; OR IF 2ND INPUT OPTION HAS BEEN CHOSEN...
a2L, a2R  diskin    "ClassicalGuitar.wav", kspeed2, 0, 1 ; READ STEREO SOUND FILE
          else                                          ; OTHERWISE
a2L       diskin2   "fox.wav", 1, 0, 1                  ; the live input
a2R       =         a2L                                 ; -AND COPY INTO THE RIGHT CHANNEL FOR STEREO COMPATIBILITY
          endif                                         ; END OF THIS CONDITIONAL BRANCH
f2L       pvsanal   a2L, 1024, 256, 1024, 1             ; CREATE AN FSIG STREAMING FFT ANALYSIS OF THE LEFT AUDIO CHANNEL
f2R       pvsanal   a2R, 1024, 256, 1024, 1             ; CREATE AN FSIG STREAMING FFT ANALYSIS OF THE RIGHT AUDIO CHANNEL
          if gkswap=0 then                              ; IF 'SWAP INPUTS' SWITCH IS DEACTIVATED...
f3L       pvsvoc    f1L, f2L, gkdepth, gkgain, gkcoefs  ; PERFORM VOCODING BETWEEN THE TWO LEFT CHANNELS WITH THE SOURCES THE NORMAL WAY AROUND
f3R       pvsvoc    f1R, f2R, gkdepth, gkgain, gkcoefs  ; PERFORM VOCODING BETWEEN THE TWO RIGHT CHANNELS WITH THE SOURCES THE NORMAL WAY AROUND
          elseif gkswap=1 then                          ; OTHERWISE IF THE 'SWAP INPUTS' SWITCH IS ACTIVATED...
f3L       pvsvoc    f2L, f1L, gkdepth, gkgain, gkcoefs  ; PERFORM VOCODING BETWEEN THE TWO LEFT CHANNELS WITH THE SOURCES SWAPPED
f3R       pvsvoc    f2R, f1R, gkdepth, gkgain, gkcoefs  ; PERFORM VOCODING BETWEEN THE TWO RIGHT CHANNELS WITH THE SOURCES SWAPPED
          endif                                         ; END OF THIS CONDITIONAL BRANCH
kscal     =         octave(gkoctave)*semitone(gksemitone)*cent(gkcents) ; DERIVE PITCH SCALING RATIO FROM OCTAVE, SEMITONES AND CENTS TRANSPOSE SETTINGS
f4L       pvscale   f3L, kscal                          ; PITCH RESCALE THE LEFT CHANNEL
f4R       pvscale   f3R, kscal                          ; PITCH RESCALE THE RIGHT CHANNEL
; OUTPUT  OPCODE  INPUT
aresynL   pvsynth   f4L                                 ; RESYNTHESIZE THE f-SIGNAL AS AN AUDIO SIGNAL
aresynR   pvsynth   f4R                                 ; RESYNTHESIZE THE f-SIGNAL AS AN AUDIO SIGNAL
          outs      aresynL*(1-gkrvb), aresynR*(1-gkrvb) ; SEND THE RESYNTHESIZED SIGNAL TO THE AUDIO OUTPUTS
gasendL   =         gasendL + aresynL*gkrvb             ; SEND SOME AUDIO INTO THE REVERB LEFT CHANNEL
gasendR   =         gasendR + aresynR*gkrvb             ; SEND SOME AUDIO INTO THE REVERB RIGHT CHANNEL
          endin

          instr     4
aRvbL, aRvbR reverbsc  gasendL, gasendR, 0.82, 8000     ; CREATE A STEREO REVERB SIGNAL
          outs      aRvbL, aRvbR                        ; SEND REVERB TO THE OUTPUTS
          clear     gasendL, gasendR                    ; CLEAR THE REVERB SEND CHANNELS
          endin
</CsInstruments>
<CsScore>
i 4 0 36  ; REVERB EFFECT IS ON FOR 1 HOUR
i 1 0 14
</CsScore>
</CsoundSynthesizer>
