<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-one-slider-three.csd: One Slider, Three Paths
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; OPCODE |             "LABEL"          | WIDTH | HEIGHT | X | Y

; VALUE DISPLAY BOX TO DISPLAY THE OUTPUT OF THE SLIDER
; HANDLE        | OPCODE | "LABEL"          | WIDTH | HEIGHT | POS_X | POS_Y

; CREATE A SLIDER, RANGE 0 TO 1
; OUTPUT | O.P.HANDLE |    OPCODE       |    "LABEL"   | MIN | MAX | EXP | TYPE | DISPLAY_HANDLE | WIDTH | HEIGHT | POS_X | POS_Y
gkval     init      0                               ; Range: 0-1, 0 to 1

; CREATE 3 VALUATORS THAT WILL ALLOW US TO DISPLAY THE 3 NOTE NUMBER VALUES CALCULATED IN INSTRUMENT 1
; MIN | MAX | STEP | TYPE | WIDTH | HEIGHT | X | Y

; INITIALISE THE SLIDER POSITION
; OPCODE     | INITIAL_VALUE | DESTINATION_HANDLE

; SOME TEXT BOXES ARE CREATED TO DESCRIBE WHAT WILL HAPPEN
; TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; THE THREE NOTE NUMBER MAPPINGS
; GEN 8 IS USED WHICH CREATES A SMOOTH SPLINE THROUGH THE BREAK POINTS PRESCRIBED
giNoteMap0 ftgen     0, 0, 4096, -8, 60, 2048, 52, 2048, 61
giNoteMap1 ftgen     0, 0, 4096, -8, 54, 2048, 54, 2048, 37
giNoteMap2 ftgen     0, 0, 4096, -8, 57, 2048, 53, 2048, 49

giwave    ftgen     0, 0, 4096, 10, 1, 1/2, 1/4, 1/8, 1/16, 1/32, 1/64, 1/128, 1/256, 1/512, 1/1024 ; A RICH HARMONIC WAVEFORM

          instr     1
; TRANSLATE SLIDER VALUE INTO A NOTE NUMBER USING THE APPROPRIATE MAPPING TABLE
knum      table     gkval, giNoteMap0+p4, 1

kfreq     =         cpsmidinn(knum)

; THE FOLLOWING 6 LINES OF CODE ARE USED TO DISPLAY THE VARIABLES kfreq1, kfreq2 & kfreq3  IN FLTK VALUATOR BOXES
kmetro    metro     20                              ; CREATE A METRONOME OF PULSES THAT WILL BE USED TO LIMIT THE MAXIMUM RATE OF WIDGET UPDATE
          if kmetro==1 then                         ; IF A METRONOME CLICK IS RECEIVED...
ktrig     changed   gkval                           ; ...IF kfreq1 GENERATE A TRIGGER IMPULSE

          endif

; CREATE THE OSCILLATOR
asig      vco2      0.04, kfreq                     ; GENERATE A SAWTOOTH TONE
asig      tone      asig, 1000                      ; SOFTEN IT A LITTLE WITH A LOWPASS FILTER
asig      pareq     asig, 100, 6, 0.5               ; FATTEN THE BASS END
adelL     rspline   0.01, 0.05, 0.05, 0.1           ; DELAY TIMES RANDOM SPLINE FUNCTION
adelR     rspline   0.01, 0.05, 0.05, 0.1           ;
aL        vdelay3   asig, (adelL+0.001)*1000, 1000  ; DELAY THE SIGNAL IN TWO WAYS TO GENERATE A STEREO SIGNAL
aR        vdelay3   asig, (adelR+0.001)*1000, 1000
          outs      aL+asig, aR+asig                ; SEND AUDIO TO OUTPUTS MIX THE DRY,UNDELAYED AUDIO WITH THE DELAYED AUDIO FOR EACH CHANNEL
          endin
</CsInstruments>
<CsScore>
; p4
i 1 0 36 0
i 1 0 36 1
i 1 0 36 2
; P4 defines the mapping table to be used in translating slider value to note number value
</CsScore>
</CsoundSynthesizer>
