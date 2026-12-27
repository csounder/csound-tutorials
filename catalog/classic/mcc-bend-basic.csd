<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-bend-basic.csd: Pitch Bend in Semitones
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; FLTK-COUNTERS        MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkBendRange init      2                               ; Bend Range (semitones), -48 to 48
; INITIALISE VALUATORS  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL                      WIDTH | HEIGHT | X | Y
; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
giwave    ftgen     0, 0, 4096, 10, 1, 1/4, 1/9, 1/16, 1/25, 1/36, 1/49, 1/64, 1/81 ; A RICH WAVEFORM
          instr     1                                 ; SIMPLE SYNTHESIZER WITH PITCH BEND
icps      =         cpsmidinn(p4)                     ; READ IN PITCH (IN CYCLES PER SECOND) FROM MIDI KEYBOARD
iamp      =         0.2*p5/127                        ; READ IN MIDI VELOCITY. WILL OUTPUT IN THE RANGE 0 - 0.2
; PITCH BEND INFORMATION IS READ
imin      =         0                                 ; VALUE THAT PITCH-BEND WILL OUTPUT AT ITS EQUILIBRIUM POSITION
imax      =         2                                 ; RANGE OF PITCH-BEND FROM PULLED MINIMUM TO PUSHED MAXIMUM
kbend     linseg    0, 1, 0, 1, 1, 1, 0, 1, -1, 1, 0  ; the wheel goes up, then down. With a MIDI keyboard: kbend pchbend imin, imax
kbend     =         kbend*gkBendRange                 ; kbend RESCALED TO COVER SEMITONE RANGE DEMANDED BY FLTK COUNTER
kbend     =         semitone(kbend)                   ; CONVERTED TO A RATIO OF TRANSPOSITION
kporttime linseg    0, 0.01, 0.01                     ; A FUNCTION THAT QUICKLY RAMPS UP FROM ZERO TO A HELD VALUE THAT WILL BE USED AS PORTAMENTO TIME
kbend     portk     kbend, kporttime                  ; APPLY PORTAMENTO SMOOTHING TO PITCH BEND VARIABLE
; SIMPLE ANTI-CLICK AMPLITUDE ENVELOPE WITH RELEASE SENSING
; INITIAL_LEVEL | ATTACK_TIME | ATTACK_LEVEL | DECAY_TIME | SUSTAIN_LEVEL |  RELEASE_TIME | RELEASE_LEVEL
aenv      linsegr   0, (.01), 1, (.1), .5, (.2), 0
; OUTPUT OPCODE AMPLITUDE |  FREQUENCY   | FUNCTION_TABLE
asig      poscil    iamp*aenv, icps*kbend, giwave     ; CREATE AUDIO OSCILLATOR
          outall    asig*3.7                          ; SEND AUDIO OUTPUT OF OSCILLATOR TO THE OUTPUT
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
