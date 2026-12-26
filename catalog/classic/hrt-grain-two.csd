<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-grain-two.csd: grain2 with Every Option
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gisine    ftgen     0, 0, 4096, 10, 1                  ; SINE WAVE
gibuzz    ftgen     0, 0, 2048, 11, 30, 1, 0.8         ; BUZZ WAVEFORM

; GRAIN ENVELOPE WINDOW FUNCTION TABLES:
giwfn1    ftgen     0, 0, 512, 20, 2                   ; HANNING WINDOW
giwfn2    ftgen     0, 0, 512, 7, 0, 12, 1, 500, 0     ; PERCUSSIVE - STRAIGHT SEGMENTS
giwfn3    ftgen     0, 0, 512, 5, 0.001, 12, 1, 500, 0.001 ; PERCUSSIVE - EXPONENTIAL SEGMENTS
giwfn4    ftgen     0, 0, 512, 7, 0, 6, 1, 500, 1, 6, 0 ; GATE - WITH ANTI-CLICK RAMP UP AND RAMP DOWN SEGMENTS
giwfn5    ftgen     0, 0, 512, 7, 0, 500, 1, 12, 0     ; REVERSE PERCUSSIVE - STRAIGHT SEGMENTS
giwfn6    ftgen     0, 0, 512, 5, 0.001, 500, 1, 12, 0.001 ; REVERSE PERCUSSIVE - EXPONENTIAL SEGMENTS

          instr     10                                 ; GUI
ktrig     metro     10
          if (ktrig == 1) then
; BUTTONS
koptions1 init      0                                  ; Interpolate grain window
koptions2 init      0                                  ; NoInterp
koptions3 init      0                                  ; FreqCont
koptions4 init      0                                  ; SkipInit
gkMIDIToPch init      0                                ; MIDItoPch
gkMIDIToDens init      0                               ; MIDItoDens
gkoptions =         koptions1 + koptions2 + koptions3 + koptions4

; SLIDERS
gkamp     init      0.25                               ; Amplitude, 0 to 1
gkdur     init      0.25                               ; Grain duration ms, 0.001 to 1
gkratio   init      1                                  ; Pitch ratio sound file input, 0.125 to 4
gkcps     init      300                                ; Pitch CPS waveform input, 1 to 5000
gkfmd     init      0                                  ; Pitch offset, 0 to 0.3
gkovrlp   init      10                                 ; Number of overlaps, 1 to 200
gkfrpow   init      2                                  ; Distribution of random pitch variation, -2 to 2
gkseedL   init      0                                  ; Seed L, 0 to 2.14748e+09
gkseedR   init      0                                  ; Seed R, 0 to 2.14748e+09
gkAtt     init      0.05                               ; Attack time, 0.05 to 10
gkRel     init      0.05                               ; Release time, 0.05 to 10
; MENUS
gkwfn     init      0                                  ; GrainEnvelope, 0 to 5: Hanning | Percussive (straight segments) | Percussive (exponential segments) | Gate (with anti click ramp up and ramp down) | Reverse Percussive (straight segments) | Reverse Percussive (exponential segments)
gksfn     init      0                                  ; Input, 0 to 2: Sound File | Sine | Buzz

; AUDIO FILE CHANGE / LOAD IN POWER OF 2 TABLES
Sfile_new strcpy    ""                                 ; INIT TO EMPTY STRING

Sfile     =         "AndItsAll.wav"                    ; _Browse
Sfile_old strcpyk   Sfile_new
Sfile_new strcpyk   Sfile
kfile     strcmpk   Sfile_new, Sfile_old

gkfile_new init      0
          if kfile != 0 then                           ; IF A BANG HAD BEEN GENERATED IN THE LINE ABOVE
gkfile_new =         1                                 ; Flag to inform instr 1 that a new file is loaded
          reinit    NEW_FILE                           ; REINITIALIZE FROM LABEL 'NEW_FILE'
          endif
NEW_FILE:
; grain2 accept only power of 2 table size
ifnTemp   ftgentmp  0, 0, 0, 1, Sfile, 0, 0, 1         ; Temporary table to get the audio file size
iftlen    =         ftlen(ifnTemp)                     ; file size
giftlen2  pow       2, ceil(log(iftlen)/log(2))        ; high nearest power of two table size

; FUNCTION TABLES NUMBERS OF THE SOUND FILE THAT WILL BE GRANULATED
ichn      filenchnls Sfile
          if ichn == 1 then
giFileL   ftgentmp  0, 0, giftlen2, 1, Sfile, 0, 0, 1  ; READ MONO AUDIO FILE CHANNEL 1
giFileR   =         giFileL
          else
giFileL   ftgentmp  0, 0, giftlen2, 1, Sfile, 0, 0, 1  ; READ STEREO AUDIO FILE CHANNEL 1
giFileR   ftgentmp  0, 0, giftlen2, 1, Sfile, 0, 0, 2  ; READ STEREO AUDIO FILE CHANNEL 2
          endif
          endif
          endin

          instr     1                                  ; GRAIN2 INSTRUMENT
          if p4!=0 then                                ; MIDI
ioct      =         p4                                 ; READ OCT VALUE FROM MIDI INPUT
; PITCH BEND
iSemitoneBendRange =         12                        ; PITCH BEND RANGE IN SEMITONES
imin      =         0                                  ; EQUILIBRIUM POSITION
imax      =         iSemitoneBendRange * .0833333      ; MAX PITCH DISPLACEMENT (IN oct FORMAT)
kbend     pchbend   imin, imax                         ; PITCH BEND VARIABLE (IN oct FORMAT)
kcps      =         cpsoct(ioct + kbend)               ; SET FUNDAMENTAL
          endif

kporttime linseg    0, 0.001, 0.1                      ; CREATE A VARIABLE FUNCTION THAT RAPIDLY RAMPS UP TO A SET VALUE

          if p4!=0 && gkMIDIToPch=1 then               ; IF THIS IS A MIDI ACTIVATED NOTE AND MIDI-TO-PITCH SWITCH IS ON...
kratio    =         kcps/cpsoct(8)                     ; MAP TO MIDI NOTE VALUE TO PITCH (CONVERT TO RATIO: MIDDLE C IS POINT OF UNISON)
          else                                         ; OTHERWISE...
kratio    portk     gkratio, kporttime                 ; USE THE GUI SLIDER VALUE
kcps      portk     gkcps, kporttime                   ; USE THE GUI SLIDER VALUE
          endif                                        ; END OF THIS CONDITIONAL BRANCH

          if p4!=0 && gkMIDIToDens=1 then              ; IF THIS IS A MIDI ACTIVATED NOTE AND MIDI-TO-PITCH SWITCH IS ON...
gkovrlp   =         kcps                               ; MAP TO MIDI NOTE VALUE TO GRAIN DENSITY
          endif                                        ; END OF THIS CONDITIONAL BRANCH

          if gkfile_new = 1 then                       ; test if a new file is loaded by instr 10
gkfile_new =         0                                 ; flag to zero for next file change
          reinit    START                              ; REINITIALIZE FROM LABEL 'NEW_FILE1'
          endif

kSwitch   changed   gkoptions, gkwfn, gksfn, gkfrpow, gkseedL, gkseedR, gkovrlp

          if kSwitch=1 then                            ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    START                              ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif

START:
isfnL     =         giFileL                            ; SOURCE SOUND/WAVEFORM FUNCTION TABLE
isfnR     =         giFileR                            ; SOURCE SOUND/WAVEFORM FUNCTION TABLE

          if i(gksfn)=1 then
isfnL     =         gisine
isfnR     =         isfnL
          elseif i(gksfn)=2 then
isfnL     =         gibuzz
isfnR     =         isfnL
          endif

          if gksfn = 0 then                            ; IF INPUT TABLE FOR GRAINS IS A SOUND FILE...
kpitch    =         (sr*kratio)/giftlen2
          else                                         ; OTHERWISE (WAVEFORM)...
kpitch    =         kcps
          endif

iwfn      =         giwfn1 + i(gkwfn)

aSigL     grain2    kpitch, gkfmd, gkdur, i(gkovrlp), isfnL, iwfn, i(gkfrpow), i(gkseedL), i(gkoptions)
aSigR     grain2    kpitch, gkfmd, gkdur, i(gkovrlp), isfnR, iwfn, i(gkfrpow), i(gkseedR), i(gkoptions)

          rireturn                                     ; RETURN TO PERFORMANCE TIME PASSES

aenv      expsegr   0.0001, i(gkAtt), 1, i(gkRel), 0.0001 ; CLOUD AMPLITUDE ENVELOPE
          outs      aSigL  * gkamp * aenv, aSigR  * gkamp * aenv ; SEND AUDIO TO OUTPUTS
          endin

          instr     2                                  ; INIT

          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 10 0 36  ; GUI

i 2 0.1 0.01  ; INIT
i 1 0   12
</CsScore>
</CsoundSynthesizer>
