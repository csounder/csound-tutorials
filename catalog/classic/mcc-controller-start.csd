<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-controller-start.csd: Give a Controller a First Value
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; The opcode 'initc7' initialises a continuous controller to a specified location between its minimum and maximum value.

; This initialisation value is expressed as a propotion of how far along its path from minimum to maximum it should begin and is therefore always a number in the range 0-1.
; A value of 0 would imply that the slider begins at its lowest setting.
; A value of 1 would imply that the slider begins at its highest setting.
; A value of .5 would imply that the slider begins halfway along its track.

; If you require a midi controlled variable to begin at a specific value the required initialisation value can be calculated using the formula shown below.
; Initialisation defaults to 0 so if you require a controller to begin at minimum it is not necessary to initialise it.

; NOTE THAT ONCE A SLIDER IS PHYSICALLY MOVED ITS CORRESPONDING CSOUND VARIABLE IMMEDIATELY JUMPS TO THAT NEW VALUE

; NOTE ALSO THAT THIS INITIALISATION STATEMENT IS PLACED BETWEEN THE HEADER STATEMENTS AND THE FIRST INSTRUMENT DEFINITION (known as the instr 0 definition)
; THIS MEANS THAT THE CONTROLLER WILL BE INITIALISED UPON BEGINNING THE CSOUND SESSION *ONLY
; IF THE INITIALISATION STATEMENT IS PLACED WITHIN THE INSTRUMENT CODE ITSELF IT WILL REINITIALISE EACH TIME A NEW NOTE IS PLAYED

; MIDICHANNEL | CTRLNUMBER | VALUE(0-1)

; Desired_Controller_Value    -    Controller_Minimum
; Initial__Value    =    _____________________________________________________
; Controller_Maximum          -    Controller_Minimum

          instr     1                     ; SIMPLE BEEP INSTRUMENT - CAN BE ACTIVATED VIA A CONNECTED MIDI KEYBOARD
icps      =         cpsmidinn(p4)
iamp      =         0.2*p5/127

; OUTPUT OPCODE CHANNEL | CTRLNUMBER | MINIMUM | MAXIMUM
kvolume   init      1                     ; Volume, 0 to 1
; with a real fader: initc7 1, 1, 1 above the instruments, and here kvolume ctrl7 1, 1, 0, 1

kporttime linseg    0, .001, .01, 1, .01  ; CREATE A RAMPING UP FUNCTION THAT WILL BE USED FOR PORTAMENTO TIME - THIS WILL PREVENT PORTAMENTO-ED VARIABLES FROM GLIDING UP TO THEIR DESIRED VALUES AT NOTE ONSETS
kvolume   portk     kvolume, kporttime    ; APPLY PORTAMENTO TO kvolume TO SMOOTH ITS MOVEMENT

; INITIAL_LEVEL | ATTACK_TIME | ATTACK_LEVEL | DECAY_TIME | SUSTAIN_LEVEL |  RELEASE_TIME | RELEASE_LEVEL
aenv      linsegr   0, (.01), 1, (.1), .7, (.05), 0

asig      oscili    iamp, icps, 1
          outs      (asig * aenv * kvolume)*4.7, (asig * aenv * kvolume)*4.7
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1  ; SINE WAVE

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
