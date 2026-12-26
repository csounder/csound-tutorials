<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-granule-cloud.csd: granule: Many Voices
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL    | WIDTH | HEIGHT | X | Y
; BORDERS    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; SWITCHES        ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                                   ; On/Off(MIDI)

; NUMBER DISPLAY BOXES  WIDTH | HEIGHT | X | Y

; SLIDERS              MIN   | MAX  | EXP | TYPE |  DISP   | WIDTH | HEIGHT | X   | Y
gkamp     init      0.3                                 ; Amplitude, 0 to 1
gkratio   init      1                                   ; Playback ratio, 0.0001 to 2
gkgap     init      .01
gkgapos   init      50                                  ; Grain: Gap offset, 0 to 100
gksize    init      .02
gksizeos  init      30                                  ; Grain: Size offset, 0 to 100
gkatt     init      30                                  ; Envelope: Attack, 0 to 100
gkdec     init      30                                  ; Envelope: Decay, 0 to 100
gkpch1    init      1                                   ; Pitch: 1, .5 to 2
gkpch2    init      1                                   ; Pitch: 2, .5 to 2
gkpch3    init      1                                   ; Pitch: 3, .5 to 2
gkpch4    init      1                                   ; Pitch: 4, .5 to 2
gkseedL   init      .4                                  ; Seed Value (left), 0 to 1
gkseedR   init      .5                                  ; Seed Value (right), 0 to 1
gkskip    init      0                                   ; Start in the file, 0 to 1
gkskipos  init      0                                   ; Start in the file offset, 0 to 1
gkAtt     init      0.05                                ; Envelope: Attack time, 0.05 to 10
gkRel     init      0.05                                ; Envelope: Release, 0.05 to 10
; COUNTERS            MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkvoices  init      16                                  ; Number of Voices, 1 to 128
gkptrmode init      1                                   ; Pointer mode, -1 to 1
gknumpchs init      1                                   ; No of pitches, 0 to 4
gkinput   init      1                                   ; Sound file input, 1 to 3
; TEXT BOXES                     TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; INITIALISATION OF SLIDERS

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; RECORD OUTPUT PANEL
; BUTTONS                         LABEL       | ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkfileopen init      0                                  ; File open
gkrecord  init      0                                   ; Record

; END OF FLTK INTERFACE CODE
; THE SOUND FILES USED IN THE GRANULATION
; NUM | INIT_TIME | SIZE | GEN_ROUTINE | FILE_PATH          | IN_SKIP | FORMAT | CHANNEL
gifile1L  ftgen     0, 0, 524288, 1, "AndItsAll.wav", 0, 4, 1
gifile2L  ftgen     0, 0, 524288, 1, "loop.wav", 0, 4, 1
gifile3L  ftgen     0, 0, 1048576, 1, "ClassicalGuitar.wav", 0, 4, 1
gifile1R  ftgen     0, 0, 524288, 1, "AndItsAll.wav", 0, 4, 1 ; MONO FILE SO USE LEFT CHANNEL AGAIN
gifile2R  ftgen     0, 0, 524288, 1, "loop.wav", 0, 4, 1 ; MONO FILE SO USE LEFT CHANNEL AGAIN
gifile3R  ftgen     0, 0, 1048576, 1, "ClassicalGuitar.wav", 0, 4, 2 ; STEREO FILE SO USE RIGHT CHANNEL
; INITIALIZE MIDI CONTROLLERS

          instr     1
kporttime linseg    0, 0.001, 0.1                       ; A RAMPING UP FUNCTION IS CREATED THAT WILL BE USED AS PORTAMENTO TIME
iMIDIActiveValue =         1                            ; IF MIDI ACTIVATED
iMIDIflag =         (p4 > 0 ? 1 : 0)                    ; IF FLTK ACTIVATED

icps      =         (p4 > 0 ? cpsmidinn(p4) : 220)      ; READ MIDI PITCH VALUES - THIS VALUE CAN BE MAPPED TO GRAIN DENSITY AND/OR PITCH DEPENDING ON THE SETTING OF THE MIDI MAPPING SWITCHES
          if gkOnOff=0&&iMIDIflag=0 then                ; SENSE FLTK ON/OFF SWITCH & WHETHER THIS IS A MIDI NOTE ITS STATUS WILL BE IGNORED
          turnoff                                       ; TURNOFF THIS INSTRUMENT IMMEDIATELY
          endif                                         ; END OF THIS CONDITIONAL BRANCH
          if iMIDIflag=1 then                           ; IF THIS IS A MIDI ACTIVATED NOTE...
iPitchRatio =         icps/cpsoct(8)                    ; MAP TO MIDI NOTE VALUE TO PITCH (CONVERT TO RATIO: MIDDLE C IS POINT OF UNISON)
          else                                          ; OTHERWISE...
iPitchRatio =         1                                 ; PITCH RATIO IS JUST 1
          endif                                         ; END OF THIS CONDITIONAL BRANCH
ksize     portk     gksize, kporttime                   ; PORTAMENTO SMOOTHING IS APPLIED TO ksize PARAMETER
kgap      portk     gkgap, kporttime                    ; PORTAMENTO SMOOTHING IS APPLIED TO kgap PARAMETER
kSwitch   changed   gkvoices, gkptrmode, gknumpchs, gkskip, gkskipos, gkpch1, gkpch2, gkpch3, gkpch4, gkatt, gkdec, \
                      gkratio, gkgapos, gksizeos, gkseedL, gkseedR, \
                      gkinput ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                             ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    START                               ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif                                         ; END OF CONDITIONAL BRANCHING
START:                                                  ; LABEL
ivoices   =         i(gkvoices)
iratio    =         i(gkratio)
iptrmode  =         i(gkptrmode)
ithd      =         0
ifnL      =         gifile1L + i(gkinput) - 1
ifnR      =         gifile1R + i(gkinput) - 1
inumpchs  =         i(gknumpchs)
ilen      =         nsamp(ifnL)/sr
iskip     =         i(gkskip)*ilen
kskipos   =         gkskipos*ilen
iskipos   =         i(kskipos)
igapos    =         i(gkgapos)
isizeos   =         i(gksizeos)
iatt      =         i(gkatt)
idec      =         i(gkdec)
iseedL    =         i(gkseedL)
iseedR    =         i(gkseedR)
ipch1     =         i(gkpch1) * iPitchRatio             ; DERIVE THE PITCH RATIOS OF THE 4 POSSIBLE VOICES FROM THE FLTK SLIDER VALUES MULIPLIED BY MIDI RATIO VALUE (IN THE CASE OF AN FLTK TRIGGERED NOTE THIS WILL BE JUST 1
ipch2     =         i(gkpch2) * iPitchRatio             ; DERIVE THE PITCH RATIOS OF THE 4 POSSIBLE VOICES FROM THE FLTK SLIDER VALUES MULIPLIED BY MIDI RATIO VALUE (IN THE CASE OF AN FLTK TRIGGERED NOTE THIS WILL BE JUST 1
ipch3     =         i(gkpch3) * iPitchRatio             ; DERIVE THE PITCH RATIOS OF THE 4 POSSIBLE VOICES FROM THE FLTK SLIDER VALUES MULIPLIED BY MIDI RATIO VALUE (IN THE CASE OF AN FLTK TRIGGERED NOTE THIS WILL BE JUST 1
ipch4     =         i(gkpch4) * iPitchRatio             ; DERIVE THE PITCH RATIOS OF THE 4 POSSIBLE VOICES FROM THE FLTK SLIDER VALUES MULIPLIED BY MIDI RATIO VALUE (IN THE CASE OF AN FLTK TRIGGERED NOTE THIS WILL BE JUST 1
aSigL     granule   gkamp, ivoices, iratio, iptrmode, ithd, ifnL, inumpchs, iskip, iskipos, ilen, kgap, igapos, ksize, \
                      isizeos, iatt, idec, iseedL, ipch1, ipch2, ipch3, ipch4
aSigR     granule   gkamp, ivoices, iratio, iptrmode, ithd, ifnR, inumpchs, iskip, iskipos, ilen, kgap, igapos, ksize, \
                      isizeos, iatt, idec, iseedR, ipch1, ipch2, ipch3, ipch4
          rireturn                                      ; RETURN FROM REINITIALIZATION PASS
aenv      expsegr   0.0001, i(gkAtt), 1, i(gkRel), 0.0001 ; CLOUD AMPLITUDE ENVELOPE
          outs      aSigL*gkamp*aenv, aSigR*gkamp*aenv  ; SEND AUDIO TO OUTPUTS
          endin

          instr     2                                   ; UPDATE FLTK SLIDERS FROM MIDI CONTROLLER VALUES
; MIDI CONTROLLER SYNCHRONISATION

; NAME    NUM    MIN MAX
kgap      ctrl7     1, 1, 0, 1
ktriggap  changed   kgap
kgap      scale     kgap, 5, 0
ksize     ctrl7     1, 2, 0, 1
ktrigsize changed   ksize
ksize     scale     ksize, 1, 0.0001
          endin

          instr     99                                  ; RECORDING INSTRUMENT
          if gkrecord=1 then                            ; IF 'Record' switch is on...
aL, aR    monitor
; OPCODE FILENAME               | FORMAT | OUT1  | OUT2 etc...
          endif
          endin
</CsInstruments>
<CsScore>
i 2 0 36  ; UPDATE FLTK SLIDERS FROM MIDI CONTROLLER VALUES
; a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
