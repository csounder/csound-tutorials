<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-filter-test.csd: Compare Every Filter
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL                     | WIDTH | HEIGHT | X | Y

; SWITCHES                           ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | IDUR
gkOnOff   init      1                                       ; On/Off
gkBalance init      0                                       ; Balance On/Off

; VALUE DISPLAY BOXES   LABEL  | WIDTH | HEIGHT | X | Y

; COUNTERS       MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT |  X  | Y | OPCODE
gkscl     init      1                                       ; Scaling mode, 0 to 2
gkskip    init      0                                       ; Init. 0=On 1=Off, 0 to 1
gknumlayer init      3                                      ; Number of Layers, 1 to 500
gknpol    init      2                                       ; Number of poles, 2 to 80
gkkind    init      0                                       ; Filter design, 0 to 3
gkscl2    init      0                                       ; Scaling, 0 to 1
; TEXT BOXES      ITYPE, IFONT, ISIZE, IWIDTH, IHEIGHT, IX, IY

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; SLIDERS                    MIN | MAX | EXP | TYPE |  DISP   | WIDTH | HEIGHT | X   | Y
gkcf      init      1000                                    ; Filter center frequency, 20 to 20000
gkbw      init      1000                                    ; Bandwidth, 0.1 to 10000
gkres     init      0                                       ; Resonance, 0 to 1
gkdist    init      0                                       ; Distortion, 0 to 1
gkamp     init      1                                       ; Output amplitude scaling, 0 to 8
gkPinkAmp init      0.6                                     ; Input: Amplitude:, 0 to 1
gkSawAmp  init      0.4                                     ; Input: Amplitude: 2, 0 to 1
gkSawFrq  init      100                                     ; Input: Frequency:, 1 to 2000
gkSqAmp   init      0.4                                     ; Input: Amplitude: 3, 0 to 1
gkSqFrq   init      100                                     ; Input: Frequency: 2, 1 to 2000
gkLiveGain init      0.5                                    ; Input: Gain, 0 to 1
gkpbr     init      1                                       ; Pass band ripple, 0.1 to 50
gksba     init      -60                                     ; Stop band attenuation, -120 to -1
gkasym    init      0.5                                     ; Asymmetry, 0 to 0.5

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; BUTTON BANKS     TYPE | NUMX | NUMY | WIDTH | HEIGHT | X  |  Y | OPCODE | INS | STARTTIM | DUR
gkinput   init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE

; TEXT BOXES      TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE
; FLBUTBANK  TYPE | NUMX | NUMY | WIDTH | HEIGHT | X | Y | IOPCODE | P1 | P2 | P3
gktype    init      0
; GENERAL_TEXT_SETTINGS   SIZE | FONT |  ALIGN | RED | GREEN | BLUE
; TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT |  X  | Y

; SET INITIAL VALUES OF FLTK VALUATORS  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL
; TEXT BOXES          TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE

          instr     1
          if gkOnOff==0 then                                ; IF On/Off SWITCH IS SET TO 'OFF'...
          turnoff                                           ; TURN THIS INSTRUMENT OFF
          endif                                             ; END OF CONDITIONAL BRANCHING
kporttime linseg    0, 0.001, 0.005, 1, 0.005               ; CREATE A VARIABLE FUNCTION THAT RAPIDLY RAMPS UP TO A SET VALUE
kcf       portk     gkcf, kporttime                         ; SMOOTH MOVEMENT OF SLIDER VARIABLE
kbw       portk     gkbw, kporttime                         ; SMOOTH MOVEMENT OF SLIDER VARIABLE
; OUTPUTS OPCODE FILE           | SPEED | INSKIP | LOOPING (0=OFF 1=ON)
          if gkinput==0 then
asigL, asigR diskin2   "Seashore.wav", 1, 0, 1              ; GENERATE 2 AUDIO SIGNALS FROM A STEREO SOUND FILE
          elseif gkinput==1 then
kPinkAmp  portk     gkPinkAmp, kporttime
asigL     pinkish   kPinkAmp
asigR     =         asigL
          elseif gkinput==2 then
kVCOAmp   portk     gkSawAmp, kporttime
kVCOFrq   portk     gkSawFrq, kporttime
asigL     vco2      kVCOAmp, kVCOFrq
asigR     =         asigL
          elseif gkinput==3 then
kVCOAmp   portk     gkSqAmp, kporttime
kVCOFrq   portk     gkSqFrq, kporttime
asigL     vco2      kVCOAmp, kVCOFrq, 2, 0.5
asigR     =         asigL
          elseif gkinput==4 then
asigL     diskin2   "fox.wav", 1, 0, 1                      ; the live input
asigR     =         asigL
          else
asigL     diskin2   "loop.wav", 1, 0, 1
asigR     =         asigL
          endif
kSwitch   changed   gkscl, gkskip, gknumlayer, gknpol, gkpbr, gksba, gkkind, gkscl ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch==1 then                                ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    START                                   ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif
START:
          if gktype==0 then                                 ; butlp
aresL     butlp     asigL, kcf, i(gkskip)                   ; FILTER EACH CHANNEL SEPARATELY
aresR     butlp     asigR, kcf, i(gkskip)                   ; FILTER EACH CHANNEL SEPARATELY
          elseif gktype==1 then                             ; buthp
aresL     buthp     asigL, kcf, i(gkskip)
aresR     buthp     asigR, kcf, i(gkskip)
          elseif gktype==2 then                             ; butbp
aresL     butbp     asigL, kcf, kbw, i(gkskip)
aresR     butbp     asigR, kcf, kbw, i(gkskip)
          elseif gktype==3 then                             ; butbr
aresL     butbr     asigL, kcf, kbw, i(gkskip)
aresR     butbr     asigR, kcf, kbw, i(gkskip)
          elseif gktype==4 then                             ; tone
aresL     tone      asigL, kcf, i(gkskip)
aresR     tone      asigR, kcf, i(gkskip)
          elseif gktype==5 then                             ; tonex
aresL     tonex     asigL, kcf, i(gknumlayer), i(gkskip)
aresR     tonex     asigR, kcf, i(gknumlayer), i(gkskip)
          elseif gktype==6 then                             ; atone
aresL     atone     asigL, kcf, i(gkskip)
aresR     atone     asigR, kcf, i(gkskip)
          elseif gktype==7 then                             ; atonex
aresL     atonex    asigL, kcf, i(gknumlayer), i(gkskip)
aresR     atonex    asigR, kcf, i(gknumlayer), i(gkskip)
          elseif gktype==8 then                             ; reson
aresL     reson     asigL, kcf, kbw, i(gkscl), i(gkskip)
aresR     reson     asigR, kcf, kbw, i(gkscl), i(gkskip)
          elseif gktype==9 then                             ; resonr
aresL     resonr    asigL, kcf, kbw, i(gkscl), i(gkskip)
aresR     resonr    asigR, kcf, kbw, i(gkscl), i(gkskip)
          elseif gktype==10 then                            ; resonz
aresL     resonz    asigL, kcf, kbw, i(gkscl), i(gkskip)
aresR     resonz    asigR, kcf, kbw, i(gkscl), i(gkskip)
          elseif gktype==11 then                            ; areson
aresL     areson    asigL, kcf, kbw, i(gkscl), i(gkskip)
aresR     areson    asigR, kcf, kbw, i(gkscl), i(gkskip)
          elseif gktype==12 then                            ; moogvcf2
kres      =         gkres
aresL     moogvcf2  asigL, kcf, kres
aresR     moogvcf2  asigR, kcf, kres
          elseif gktype==13 then                            ; moogladder
kres      =         gkres
aresL     moogladder asigL, kcf, kres
aresR     moogladder asigR, kcf, kres
          elseif gktype==14 then                            ; lpf18
kdist     =         gkdist*11
kres      =         gkres
aresL     lpf18     asigL, kcf, gkres, kdist
aresR     lpf18     asigR, kcf, gkres, kdist
          elseif gktype==15 then                            ; bqrez(lp)
kres      =         (gkres*19)+1
aresL     bqrez     asigL, kcf, kres, 0, i(gkskip)
aresR     bqrez     asigR, kcf, kres, 0, i(gkskip)
          elseif gktype==16 then                            ; bqrez(hp)
kres      =         (gkres*19)+1
aresL     bqrez     asigL, kcf, kres, 1, i(gkskip)
aresR     bqrez     asigR, kcf, kres, 1, i(gkskip)
          elseif gktype==17 then                            ; bqrez(bp)
kres      =         (gkres*19)+1
aresL     bqrez     asigL, kcf, kres, 2, i(gkskip)
aresR     bqrez     asigR, kcf, kres, 2, i(gkskip)
          elseif gktype==18 then                            ; bqrez(br)
kres      =         (gkres*19)+1
aresL     bqrez     asigL, kcf, kres, 3, i(gkskip)
aresR     bqrez     asigR, kcf, kres, 3, i(gkskip)
          elseif gktype==19 then                            ; clfilt(lp)
aresL     clfilt    asigL, kcf, 0, i(gknpol), i(gkkind), i(gkpbr), i(gksba), i(gkskip)
aresR     clfilt    asigR, kcf, 0, i(gknpol), i(gkkind), i(gkpbr), i(gksba), i(gkskip)
          elseif gktype==20 then                            ; clfilt(hp)
aresL     clfilt    asigL, kcf, 1, i(gknpol), i(gkkind), i(gkpbr), i(gksba), i(gkskip)
aresR     clfilt    asigR, kcf, 1, i(gknpol), i(gkkind), i(gkpbr), i(gksba), i(gkskip)
          elseif gktype==21 then                            ; lowpass2
kres      =         ((gkres^2)*149)+1
aresL     lowpass2  asigL, kcf, kres, i(gkskip)
aresR     lowpass2  asigR, kcf, kres, i(gkskip)
          elseif gktype==22 then                            ; lowres
kres      =         ((gkres^2)*149)+1
aresL     lowres    asigL, (kcf/5)-4, kres, i(gkskip)
aresR     lowres    asigR, (kcf/5)-4, kres, i(gkskip)
          elseif gktype==23 then                            ; lowresx
kres      =         ((gkres^2)*149)+1
aresL     lowresx   asigL, (kcf/4)-4, kres, i(gknumlayer), i(gkskip) ; FILTER EACH CHANNEL SEPARATELY
aresR     lowresx   asigR, (kcf/4)-4, kres, i(gknumlayer), i(gkskip) ; FILTER EACH CHANNEL SEPARATELY
          elseif gktype==24 then                            ; rezzy(lp)
kres      =         (gkres*99)+1
kcf       limit     kcf, 20, 10000
aresL     rezzy     asigL, kcf, kres, 0, i(gkskip)
aresR     rezzy     asigR, kcf, kres, 0, i(gkskip)
          elseif gktype==25 then                            ; rezzy(hp)
kres      =         (gkres*99)+1
kcf       limit     kcf, 20, 10000
aresL     rezzy     asigL, kcf, kres, 1, i(gkskip)
aresR     rezzy     asigR, kcf, kres, 1, i(gkskip)
          elseif gktype==26 then                            ; statevar(lp)
kres      =         (gkres*19)+1
ahpL, aresL, abpL, abrL statevar  asigL, kcf, kres, i(gknumlayer), i(gkskip) ; APPLY STATEVAR FILTER TO AUDIO SIGNAL CREATED IN INSTRUMENT 1, DEAL WITH EACH CHANNEL OF THE STEREO SIGNAL SEPARATELY
ahpR, aresR, abpR, abrR statevar  asigR, kcf, kres, i(gknumlayer), i(gkskip) ; APPLY STATEVAR FILTER TO AUDIO SIGNAL CREATED IN INSTRUMENT 1, DEAL WITH EACH CHANNEL OF THE STEREO SIGNAL SEPARATELY
          elseif gktype==27 then                            ; statevar(hp)
kres      =         (gkres*19)+1
aresL, alpL, abpL, abrL statevar  asigL, kcf, kres, i(gknumlayer), i(gkskip) ; APPLY STATEVAR FILTER TO AUDIO SIGNAL CREATED IN INSTRUMENT 1, DEAL WITH EACH CHANNEL OF THE STEREO SIGNAL SEPARATELY
aresR, alpR, abpR, abrR statevar  asigR, kcf, kres, i(gknumlayer), i(gkskip) ; APPLY STATEVAR FILTER TO AUDIO SIGNAL CREATED IN INSTRUMENT 1, DEAL WITH EACH CHANNEL OF THE STEREO SIGNAL SEPARATELY
          elseif gktype==28 then                            ; statevar(bp)
kres      =         (gkres*19)+1
ahpL, alpL, aresL, abrL statevar  asigL, kcf, kres, i(gknumlayer), i(gkskip) ; APPLY STATEVAR FILTER TO AUDIO SIGNAL CREATED IN INSTRUMENT 1, DEAL WITH EACH CHANNEL OF THE STEREO SIGNAL SEPARATELY
ahpR, alpR, aresR, abrR statevar  asigR, kcf, kres, i(gknumlayer), i(gkskip) ; APPLY STATEVAR FILTER TO AUDIO SIGNAL CREATED IN INSTRUMENT 1, DEAL WITH EACH CHANNEL OF THE STEREO SIGNAL SEPARATELY
          elseif gktype==29 then                            ; statevar(br)
kres      =         (gkres*19)+1
ahpL, alpL, abpL, aresL statevar  asigL, kcf, kres, i(gknumlayer), i(gkskip) ; APPLY STATEVAR FILTER TO AUDIO SIGNAL CREATED IN INSTRUMENT 1, DEAL WITH EACH CHANNEL OF THE STEREO SIGNAL SEPARATELY
ahpR, alpR, abpR, aresR statevar  asigR, kcf, kres, i(gknumlayer), i(gkskip) ; APPLY STATEVAR FILTER TO AUDIO SIGNAL CREATED IN INSTRUMENT 1, DEAL WITH EACH CHANNEL OF THE STEREO SIGNAL SEPARATELY
          elseif gktype==30 then                            ; svfilter(lp)
kres      =         (gkres*40)
aresL, ahighL, abandL svfilter  asigL, kcf, kres, i(gkscl2) ; FILTER EACH CHANNEL SEPARATELY USING svfilter
aresR, ahighR, abandR svfilter  asigR, kcf, kres, i(gkscl2) ; FILTER EACH CHANNEL SEPARATELY USING svfilter
          elseif gktype==31 then                            ; svfilter(hp)
kres      =         (gkres*40)
kcf       limit     kcf, 20, 10000
alowL, aresL, abandL svfilter  asigL, kcf, kres, i(gkscl2)  ; FILTER EACH CHANNEL SEPARATELY USING svfilter
alowR, aresR, abandR svfilter  asigR, kcf, kres, i(gkscl2)  ; FILTER EACH CHANNEL SEPARATELY USING svfilter
          elseif gktype==32 then                            ; svfilter(bp)
kres      =         (gkres*40)
kcf       limit     kcf, 20, 10000
alowL, ahighL, aresL svfilter  asigL, kcf, kres, i(gkscl2)  ; FILTER EACH CHANNEL SEPARATELY USING svfilter
alowR, ahighR, aresR svfilter  asigR, kcf, kres, i(gkscl2)  ; FILTER EACH CHANNEL SEPARATELY USING svfilter
          elseif gktype==33 then                            ; tbvcf
kres      =         gkres*3
kdist     =         gkdist*2
aresL     tbvcf     asigL, kcf, kres, kdist, gkasym, i(gkskip)
aresR     tbvcf     asigR, kcf, kres, kdist, gkasym, i(gkskip)
          elseif gktype==34 then                            ; rbjeq(lp)
kres      =         (((gkres^2)*(0.05-0.0001))+0.0001)*kcf
aresL     rbjeq     asigL, kcf, 1, kres, 1, 0+i(gkskip)
aresR     rbjeq     asigR, kcf, 1, kres, 1, 0+i(gkskip)
          elseif gktype==35 then                            ; rbjeq(hp)
kres      =         (((gkres^2)*(0.05-0.0001))+0.0001)*kcf
aresL     rbjeq     asigL, kcf, 1, kres, 1, 2+i(gkskip)
aresR     rbjeq     asigR, kcf, 1, kres, 1, 2+i(gkskip)
          elseif gktype==36 then                            ; rbjeq(bp)
kres      =         (((gkres^2)*(0.05-0.0001))+0.0001)*kcf
aresL     rbjeq     asigL, kcf, 1, kres, 1, 4+i(gkskip)
aresR     rbjeq     asigR, kcf, 1, kres, 1, 4+i(gkskip)
          elseif gktype==37 then                            ; rbjeq(br)
kres      =         (((gkres^2)*(0.05-0.0001))+0.0001)*kcf
aresL     rbjeq     asigL, kcf, 1, kres, 1, 6+i(gkskip)
aresR     rbjeq     asigR, kcf, 1, kres, 1, 6+i(gkskip)
          endif
itime     init      0

itime     =         9999
          rireturn                                          ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
          if gkBalance==1 then
aresL     balance   aresL, asigL
aresR     balance   aresR, asigR
          endif
          outs      aresL * gkamp, aresR * gkamp            ; SEND FILTER OUTPUT TO THE AUDIO OUTPUTS AND SCALE USING THE FLTK SLIDER VARIABLE gkamp
          endin

          instr     2
kSwitch   changed   gkscl, gktype                           ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch==1 then                                ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    UPDATE                                  ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif
UPDATE:

          if i(gktype)==0 then                              ; butlp
          elseif i(gktype)==1 then                          ; buthp
          elseif i(gktype)==2 then                          ; butbp

          elseif i(gktype)==3 then                          ; butbr

          elseif i(gktype)==4 then                          ; tone
          elseif i(gktype)==5 then                          ; tonex

          elseif i(gktype)==6 then                          ; atone
          elseif i(gktype)==7 then                          ; atonex

          elseif i(gktype)==8 then                          ; reson

          if i(gkscl)==0 then
          endif
          if i(gkscl)==1 then
          endif
          if i(gkscl)==2 then
          endif
          elseif i(gktype)==9 then                          ; resonr

          if i(gkscl)==0 then
          endif
          if i(gkscl)==1 then
          endif
          if i(gkscl)==2 then
          endif
          elseif i(gktype)==10 then                         ; resonz

          if i(gkscl)==0 then
          endif
          if i(gkscl)==1 then
          endif
          if i(gkscl)==2 then
          endif
          elseif i(gktype)==11 then                         ; areson

          if i(gkscl)==0 then
          endif
          if i(gkscl)==1 then
          endif
          if i(gkscl)==2 then
          endif
          elseif i(gktype)==12 then                         ; moogvcf2

          elseif i(gktype)==13 then                         ; moogladder

          elseif i(gktype)==14 then                         ; lpf18

          elseif i(gktype)==15 then                         ; bqrez(lp)

          elseif i(gktype)==16 then                         ; bqrez(hp)

          elseif i(gktype)==17 then                         ; bqrez(bp)

          elseif i(gktype)==18 then                         ; bqrez(br)

          elseif i(gktype)==19 then                         ; clfilt(lp)

          elseif i(gktype)==20 then                         ; clfilt(hp)

          elseif i(gktype)==21 then                         ; lowpass2

          elseif i(gktype)==22 then                         ; lowres

          elseif i(gktype)==23 then                         ; lowresx

          elseif i(gktype)==24 then                         ; rezzy(lp)

          elseif i(gktype)==25 then                         ; rezzy(hp)

          elseif i(gktype)==26 then                         ; statevar(lp)

          elseif i(gktype)==27 then                         ; statevar(hp)

          elseif i(gktype)==28 then                         ; statevar(bp)

          elseif i(gktype)==29 then                         ; statevar(br)

          elseif i(gktype)==30 then                         ; svfilter(lp)

          elseif i(gktype)==31 then                         ; svfilter(hp)

          elseif i(gktype)==32 then                         ; svfilter(bp)

          elseif i(gktype)==33 then                         ; tbvcf

          elseif i(gktype)==34 then                         ; rbjeq(lp)

          elseif i(gktype)==35 then                         ; rbjeq(hp)

          elseif i(gktype)==36 then                         ; rbjeq(bp)

          elseif i(gktype)==37 then                         ; rbjeq(br)

          endif
          endin
</CsInstruments>
<CsScore>
i 2 0 36

i 1 0 14
</CsScore>
</CsoundSynthesizer>
