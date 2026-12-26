<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-wavelet-grains.csd: Grains from Whole Waves
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL      | WIDTH | HEIGHT | X | Y

; SWITCHES                                  ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkOnOff   init      1                     ; On/Off

; NUMBER DISPLAY BOXES  WIDTH | HEIGHT | X  | Y

; SLIDERS        MIN | MAX | EXP | TYPE |   DISP      | WIDTH | HEIGHT | X   | Y
gkOutGain init      0.2                   ; Output gain, 0 to 0.2
gkFundMin init      0.5                   ; , 0.1 to 5000
gkFundMax init      60                    ; Fundamental random range, 0.1 to 5000
gkFundRateMin init      0.07              ; , 0.01 to 2
gkFundRateMax init      0.2               ; Fundamental random rate, 0.01 to 2
gkFundDeReg init      0.001               ; Fundamental de-regulate, 0.001 to 0.101
gkFormMin init      5                     ; , 4 to 14
gkFormMax init      12                    ; Form random range, 4 to 14
gkFormRateMin init      0.07              ; , 0.01 to 2
gkFormRateMax init      0.2               ; Form random rate, 0.01 to 2
gkFormDeReg init      0.001               ; Form de-regulate, 0 to 5
gkRvbSnd  init      0.4                   ; Reverb send, 0 to 1
gkRvbTim  init      0.85                  ; Reverb time, 0 to 1
gkAmpModDep init      0.2                 ; Amplitude modulation depth, 0 to 1
gkPanModDep init      0.4                 ; Pan modulation depth, 0 to 0.5
gkamp1    init      0                     ; 1, 0 to 1
gkamp2    init      1                     ; 2, 0 to 1
gkamp3    init      1                     ; 3, 0 to 1
gkamp4    init      1                     ; 4, 0 to 1
gkamp5    init      1                     ; 5, 0 to 1
gkamp6    init      1                     ; 6, 0 to 1
gkamp7    init      1                     ; 7, 0 to 1
gkamp8    init      1                     ; 8, 0 to 1
gkamp9    init      1                     ; 9, 0 to 1
gkamp10   init      1                     ; 10, 0 to 1
gkamp11   init      1                     ; 11, 0 to 1
gkamp12   init      1                     ; 12, 0 to 1
gkamp13   init      1                     ; 13, 0 to 1
gkamp14   init      1                     ; 14, 0 to 1
gkamp15   init      1                     ; 15, 0 to 1
gkamp16   init      1                     ; 16, 0 to 1
gkamp17   init      1                     ; 17, 0 to 1
gkamp18   init      1                     ; 18, 0 to 1
gkamp19   init      1                     ; 19, 0 to 1
gkamp20   init      1                     ; 20, 0 to 1
; TEXT BOXES     TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; COUNTERS           MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gknum     init      1                     ; Number of wavelets, 1 to 64
; INITIAL VALUES OF SLIDERS
; OPCODE  VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
giwave    ftgen     1, 0, 4096, 10, 1
gaL       init      0
gaR       init      0
          instr     1                     ; WAVELET GENERATING INSTRUMENT
          if gkOnOff=0 then
          turnoff
          endif
; GENERATE A TRIGGER IMPULSE (MOMENTARY '1' VALUE) IN kupdate IF ANY OF THE INPUT ARGUMENTS CHANGE
kupdate   changed   gkamp1, gkamp2, gkamp3, gkamp6, gkamp5, gkamp6, gkamp7, gkamp8, gkamp9, gkamp10, gkamp11, gkamp12, \
                      gkamp13, gkamp14, gkamp15, gkamp16, gkamp17, gkamp18, gkamp19, gkamp20
          if kupdate=1 then               ; IF A TRIGGER IMPULSE HAS BEEN GENERATED...
          reinit    UPDATE                ; ...BEGIN AN INTIALISATION PASS FROM LABEL 'UPDATE'
UPDATE:                                   ; LABEL 'UPDATE'
; CREATE A NEW FUNCTION TABLE TO BE USED BY THE AUDIO OSCILLLATOR IN INSTR 2
giwave    ftgen     1, 0, 4096, 10, 1-i(gkamp1), 1-i(gkamp2), 1-i(gkamp3), 1-i(gkamp6), 1-i(gkamp5), 1-i(gkamp6), \
                      1-i(gkamp7), 1-i(gkamp8), 1-i(gkamp9), 1-i(gkamp10), 1-i(gkamp11), 1-i(gkamp12), 1-i(gkamp13), \
                      1-i(gkamp14), 1-i(gkamp15), 1-i(gkamp16), 1-i(gkamp17), 1-i(gkamp18), 1-i(gkamp19), 1-i(gkamp20)
          rireturn                        ; RETURN FROM REINITIALISATION PASS
          endif
krate     rspline   gkFundMin, gkFundMax, gkFundRateMin, gkFundRateMax ; RATE OF WAVELET GENERATION
ktrigger  metro     krate                 ; GENERATE A STREAM OF TRIGGER IMPULSES '1' VALUES OVER A BED OF ZEROES
koct      rspline   gkFormMin, gkFormMax, gkFormRateMin, gkFormRateMax ; PITCH OF THE WAVEFORM CONTAINED WITHIN THE WAVELET (IN oct FORMAT)
kFormOS   gauss     gkFormDeReg
kcps      =         cpsoct(koct+kFormOS)  ; CONVERT oct FORMAT VARIABLE TO A cps FORMAT VARIABLE
kamp      rspline   1-gkAmpModDep, 1, 0.05, 0.1 ; AMPLITUDE OF WAVELET TRAIN DEFINED BY A RANDOM SPLINE
kpan      rspline   0.5-gkPanModDep, 0.5+gkPanModDep, 0.1, 0.2 ; PANNING OF WAVELET TRAIN DEFINED BY A RANDOM SPLINE
kDelay    exprand   gkFundDeReg-0.001
; GENERATE A WAVELET:
; p4    p5    p6
          schedkwhen ktrigger, 0, 0, 2, kDelay, 0.001, kcps, kamp, kpan ; p3 IS IRRELEVANT AS IT WILL BE DEFINED IN INSTR 2
          endin

          instr     2                     ; WAVELET SOUNDING INSTRUMENT
icps      =         p4
p3        =         i(gknum)/icps         ; NOTE DURATION WILL BE DESCRIBED AS A PRECISE NUMBER OF COMPLETE CYCLES OF THE OSCILLATOR WAVEFORM
a1        poscil    gkOutGain*p5, icps, giwave
aL, aR    pan2      a1, p6
          outs      aL*4.5, aR*4.5
gaL       =         gaL+aL*gkRvbSnd
gaR       =         gaR+aL*gkRvbSnd
          endin

          instr     4                     ; REVERB
aRvbL, aRvbR reverbsc  gaL, gaR, gkRvbTim, 5000
          outs      aRvbL*4.5, aRvbR*4.5
          clear     gaL, gaR
          endin

          instr     5                     ; UPDATE DE-REGULATE DISPLAY BOX
          endin
</CsInstruments>
<CsScore>
i 4 0 36  ; REVERB
i 5 0 36  ; UPDATE DE-REGULATE DISPLAY BOX
i 1 0 14
</CsScore>
</CsoundSynthesizer>
