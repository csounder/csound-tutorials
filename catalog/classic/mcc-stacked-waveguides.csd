<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-stacked-waveguides.csd: Up to a Hundred Waveguides
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; LABEL          | WIDTH | HEIGHT | X | Y

; SWITCHES                           ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                               ; On/Off(MIDI)
gkdual    init      0                               ; Dual

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS     TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkinput   init      0
gktype    init      1

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; VALUE DISPLAY BOXES   LABEL  | WIDTH | HEIGHT | X | Y

; SLIDERS                    MIN   | MAX | EXP | TYPE |  DISP     | WIDTH | HEIGHT | X   | Y
gkfreq    init      150                             ; Frequency, 20 to 10000
gkcutoff  init      8000                            ; LPF Cutoff Frequency, 20 to 20000
gkfeedback init      .99                            ; Feedback, -0.999 to 0.999
gkinterval init      0.25                           ; Interval, -12 to 12
gkHPF     init      20                              ; Highpass Filter, 20 to sr/2
gkLPF     init      sr/2                            ; Lowpass Filter, 20 to sr/2
gkAtt     init      0.05                            ; Attack Time, 0.05 to 10
gkRel     init      2                               ; Release Time, 0.05 to 10
gkamp     init      0.05                            ; Output Amplitude Scaling, 0.0001 to 1
gkingain  init      0                               ; Live Input Gain, 0 to 1

; COUNTERS             MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT |  X | Y  | OPCODE
gkmax     init      14                              ; Num. wguide1s, 1 to 100
gkmin     init      1                               ; Lowest, 1 to 100
gkinterval init      0.25                           ; Interval, -24 to 24

; SET INITIAL VALUES OF FLTK VALUATORS
; VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE

; A RECURSIVE UDO IS USED TO CREATE THE STACK OF WGUIDE1S
          opcode    wguide1stack, a, akkkkkii       ; OPCODE DEFINITION
ain, kfreq, kcutoff, kfeedback, kint, ktype, icount, imax xin ; INPUT ARG NAMES
amix      =         0
          if ktype==0 then                          ; IF GEOMETRIC MODE HAS BEEN CHOSEN...
kfreq2    =         kfreq*semitone(kint*(icount-1)) ; DEFINE FREQUENCY FOR THIS WGUIDE1 ACCORDING TO THE BASE FREQUENCY, INTERVAL AND THE COUNTER (LOCATION IN SERIES)
          else                                      ; OTHERWISE MUST BE ARITHMETIC MODE
kfreq2    =         kfreq+(kfreq*(icount-1)*kint)   ; DEFINE FREQUENCY FOR THIS WGUIDE1 ACCORDING TO THE BASE FREQUENCY, INTERVAL AND THE COUNTER (LOCATION IN SERIES)
          endif                                     ; END OF CONDITIONAL
          if abs(kfreq2)>sr/3||abs(kfreq2)<20 then  ; IF FREQUENCY IS OUTSIDE OF A SENSIBLE RANGE JUMP THE CREATION OF THE WGUIDE1 ALTOGETHER
asig      =         0
          else
asig      wguide1   ain, kfreq2, kcutoff, kfeedback ; CREATE THE WGUIDE1 SIGNAL
          endif
          if icount<imax then                       ; IF THERE ARE STILL MORE WGUIDES TO CREATE IN THE STACK...
icount    =         icount + 1                      ; INCREMENT COUNTER THEN....
amix      wguide1stack ain, kfreq, kcutoff, kfeedback, kint, ktype, icount, imax ; CALL THE UDO AGAIN
          endif                                     ; END OF CONDITIONAL
skip:                                               ; LABEL - SKIP TO HERE IF THE FREQUENCY WAS OUT OF RANGE
          xout      asig + amix                     ; SEND MIX OF ALL AUDIO BACK TO CALLER INSTRUMENT
          endop                                     ; END OF UDO

          instr     2
          if gkinput==0 then                        ; IF INPUT 'Seashore' IS SELECTED...
gasigL, gasigR diskin2   "Seashore.wav", 1, 0, 1    ; GENERATE 2 AUDIO SIGNALS FROM A STEREO SOUND FILE (NOTE THE USE OF GLOBAL VARIABLES)
          elseif gkinput==1 then                    ; IF INPUT 'Live' IS SELECTED...
asigL     diskin2   "fox.wav", 1, 0, 1              ; the live input
asigR     =         asigL
gasigL    =         asigL * gkingain                ; SCALE USING 'Input Gain' SLIDER
gasigR    =         asigR * gkingain                ; SCALE USING 'Input Gain' SLIDER ;END OF CONDITIONAL BRANCHING
          else                                      ; OTHERWISE...
kint      random    0.02, 0.4                       ; INTERVAL BETWEEN IMPULSES IS RANDOMISED
a1        mpulse    4, kint                         ; GENERATE IMPULSES
kcfoct    randomi   6, 12, 2                        ; GENERATE RANDOM VALUES FOR FILTER CUTOFF FREQUENCY (OCT FORMAT)
a1        butlp     a1, cpsoct(kcfoct)              ; LOWPASS FILTER STREAM OF CLICKS
kdlyL     randomh   1, 10, 4                        ; RANDOM DELAY TIMES FOR LEFT AND RIGHT CHANNELS
kdlyR     randomh   1, 10, 4                        ;
gasigL    vdelay    a1, kdlyL, 10                   ; DELAY IMPULSE TO CREATE LEFT CHANNEL AUDIO
gasigR    vdelay    a1, kdlyR, 10                   ; DELAY IMPULSE TO CREATE RIGHT CHANNEL AUDIO
          endif

kporttime linseg    0, 0.01, 0.1                    ; RAMPING UP FROM ZERO VERSION OF PORTAMENTO TIME VARIABLE

kHPF      portk     gkHPF, kporttime
gasigL    buthp     gasigL, kHPF
gasigR    buthp     gasigR, kHPF

kLPF      portk     gkLPF, kporttime
gasigL    butlp     gasigL, kLPF
gasigR    butlp     gasigR, kLPF
          endin

          instr     1
kporttime linseg    0, 0.01, 0.1                    ; RAMPING UP FROM ZERO VERSION OF PORTAMENTO TIME VARIABLE

iMIDIActiveValue =         1                        ; IF MIDI ACTIVATED
iMIDIflag =         (p4 > 0 ? 1 : 0)                ; IF FLTK ACTIVATED

icps      =         (p4 > 0 ? cpsmidinn(p4) : 220)  ; READ MIDI PITCH VALUES - THIS VALUE CAN BE MAPPED TO GRAIN DENSITY AND/OR PITCH DEPENDING ON THE SETTING OF THE MIDI MAPPING SWITCHES

kMIDIflag init      iMIDIflag

          if gkOnOff=0&&kMIDIflag=0 then            ; SENSE FLTK ON/OFF SWITCH & WHETHER THIS IS A MIDI NOTE ITS STATUS WILL BE IGNORED
          turnoff                                   ; TURNOFF THIS INSTRUMENT IMMEDIATELY
          endif                                     ; ENDI OF THIS CONDITIONAL BRANCH

          if kMIDIflag=1 then                       ; IF THIS IS A MIDI ACTIVATED NOTE...
kfreq     =         icps                            ; MAP MIDI NOTE VALUE TO WGUIDE1 FREQUENCY
          else                                      ; OTHERWISE...
kfreq     portk     gkfreq, kporttime               ; SMOOTH VARIABLE CHANGES WITH PORTK
          endif                                     ; END OF THIS CONDITIONAL BRANCH

aAttack   expsega   0.001, i(gkAtt), 1, 1, 1
krelease  release                                   ; SENSE IF WE ARE IN A RELEASE STAGE - THIS WILL BE USED TO MUTE THE INPUT TO ALLOW THE SOUND TO DIE AWAY NATURALLY
krelease  portk     krelease, kporttime
aRelease  interp    (1-krelease)
aInputEnv =         aAttack*aRelease

kinterval portk     gkinterval, kporttime
kchange   changed   gkmax, gkmin                    ; IF VALUATORS THAT DEFINE THE NUMBER OF WGUIDE1S NEEDED OR THE START POINT IN THE SERIES CHANGE GENERATE A MOMENTARY IMPULSE
          if kchange==1 then                        ; IF NUMBER OF WGUIDE1S NEEDED OR THE START POINT IN THE SERIES HAS CHANGED...
          reinit    update                          ; REINITIALISE THE STACK CREATION
          endif
update:                                             ; REINIT FROM HERE
; CALL THE UDO. (ONCE FOR EACH CHANNEL.)
aresL     wguide1stack gasigL*aInputEnv, kfreq, gkcutoff, gkfeedback, kinterval, gktype, i(gkmin), i(gkmax)+i(gkmin)-1
aresR     wguide1stack gasigR*aInputEnv, kfreq, gkcutoff, gkfeedback, kinterval, gktype, i(gkmin), i(gkmax)+i(gkmin)-1
          if gkdual==1 then                         ; DUAL DIRECTION WGUIDE1S SELECTED (NOTE NEGATIVE 'kinterval'
          if i(gkmin)==1 then                       ; DON'T DOUBLE UP FUNDEMENTAL IF 'Lowest' IS '1'
imin      =         i(gkmin)+1
imax      =         i(gkmax)+i(gkmin)-2
          else
imin      =         i(gkmin)
imax      =         i(gkmax)+i(gkmin)-1
          endif
          if gkmin==1&&gkmax==1 kgoto skip          ; IF 'Num.wguides' AND 'Lowest' ARE BOTH '1', DON'T CREATE ANY REFLECTED WGUIDE1S AT ALL
aresL     wguide1stack gasigL*aInputEnv, kfreq, gkcutoff, gkfeedback, -kinterval, gktype, imin, imax
aresR     wguide1stack gasigR*aInputEnv, kfreq, gkcutoff, gkfeedback, -kinterval, gktype, imin, imax
skip:
          endif
          rireturn                                  ; RETURN FROM REINIT

aenv      expsegr   1, i(gkRel), 0.0001             ; CREATE AMPLITUDE ENVELOPE
          outs      aresL * gkamp*aenv, aresR * gkamp*aenv ; SEND wguide OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE FLTK SLIDER VARIABLE gkamp
          endin
</CsInstruments>
<CsScore>
i 2 0 36  ; INPUT SOUND (ALWAYS ON)
; a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
