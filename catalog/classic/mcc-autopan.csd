<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-autopan.csd: Autopan and Tremolo
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Author: Iain McCurdy (2012)

gihanning ftgen     0, 0, 8192, 20, 2, 1

          opcode    PanTrem, aa, aakkkKkK
ainL, ainR, krate, kdepth, kmode, kwave, kbias, kduty xin ; READ IN INPUT ARGUMENTS
ktrig     changed   kwave               ; IF LFO WAVEFORM TYPE IS CHANGED GENERATE A MOMENTARY '1' (BANG)
          if ktrig=1 then               ; IF A 'BANG' HAS BEEN GENERATED IN THE ABOVE LINE
          reinit    UPDATE              ; BEGIN A REINITIALIZATION PASS FROM LABEL 'UPDATE' SO THAT LFO WAVEFORM TYPE CAN BE UPDATED
          endif                         ; END OF THIS CONDITIONAL BRANCH
UPDATE:                                 ; LABEL CALLED UPDATE
iwave     init      i(kwave)
iwave     limit     iwave, 0, 6         ;
          if iwave==3 then              ; if 'randomi' is chosen...
klfo      randomi   -kdepth, kdepth, krate, 1
          elseif iwave==4 then          ; or if 'randomh' is chosen...
klfo      randomh   -kdepth, kdepth, krate, 1
          elseif iwave==5 then          ; or if 'rspline' is chosen...
klfo      rspline   -kdepth, kdepth, krate, krate*2
          elseif iwave==6 then          ; or if 'user' has been chosen...
aphs      phasor    krate               ; create a linear pointer from 0 to 1
aphs      pdhalf    aphs, kbias         ; distort the linearity using pdhalf
kphs      downsamp  aphs                ; downsample to krate
klfo      tablei    kphs, gihanning, 1  ; read
klfo      pow       klfo, kduty
klfo      =         ((klfo*2)-1)*kdepth
          else                          ; otherwise (use lfo opcode)
klfo      lfo       kdepth, krate, iwave ; CREATE AN LFO
          endif
          rireturn                      ; RETURN FROM REINITIALIZATION PASS
klfo      =         (klfo*0.5)+0.5      ; RESCALE AND OFFSET LFO SO IT STAYS WITHIN THE RANGE 0 - 1 ABOUT THE VALUE 0.5
          if iwave=2||iwave==4 then     ; IF SQUARE WAVE MODULATION HAS BEEN CHOSEN...
klfo      portk     klfo, 0.001         ; SMOOTH THE SQUARE WAVE A TINY BIT TO PREVENT CLICKS
          endif                         ; END OF THIS CONDITIONAL BRANCH
          if kmode=0 then               ; PAN ;IF PANNING MODE IS CHOSEN FROM BUTTON BANK...
alfo      interp    klfo                ; INTERPOLATE K-RATE LFO AND CREATE A-RATE VARIABLE
aoutL     =         ainL*sqrt(alfo)     ; REDEFINE GLOBAL AUDIO LEFT CHANNEL SIGNAL WITH AUTO-PANNING
aoutR     =         ainR*(1-sqrt(alfo)) ; REDEFINE GLOBAL AUDIO RIGHT CHANNEL SIGNAL WITH AUTO-PANNING
kindicator =         (klfo>0.5?1 : 0)
          chnset    kindicator, "indicator"
          elseif kmode=1 then           ; TREM ;IF TREMOLO MODE IS CHOSEN FROM BUTTON BANK...
kindicator =         (klfo>0.5?1 : 0)
          if changed:k(kindicator)==1 then
          chnset    kindicator, "indicator"
          endif
klfo      =         klfo+(0.5-(kdepth*0.5)) ; MODIFY LFO AT ZERO DEPTH VALUE IS 1 AND AT MAX DEPTH CENTRE OF MODULATION IS 0.5
alfo      interp    klfo                ; INTERPOLATE K-RATE LFO AND CREATE A-RATE VARIABLE
aoutL     =         ainL*(alfo^2)       ; REDEFINE GLOBAL AUDIO LEFT CHANNEL SIGNAL WITH TREMELO
aoutR     =         ainR*(alfo^2)       ; REDEFINE GLOBAL AUDIO RIGHT CHANNEL SIGNAL WITH TREMELO
          endif                         ; END OF THIS CONDITIONAL BRANCH
          xout      aoutL, aoutR        ; SEND AUDIO BACK TO CALLER INSTRUMENT
          endop

          instr     1
krate     init      0.5                 ; Frequency Hz, 0.1 to 50
ktempo    init      30                  ; Tempo BPM, 6 to 3000
kdepth    init      1                   ; Depth, 0 to 1
kmode     init      1                   ; Mode, 1 to 2: Autopan | Tremolo
kwave     init      1                   ; Wave, 1 to 7: Sine | Triangle | Square | Randomi | Randomh | Rspline | User
kbias     init      0                   ; Bias, -1 to 1
kduty     init      1                   ; Duty, 0.01 to 2000
klevel    init      1                   ; Level, 0 to 1
ktest     init      0                   ; Test tone

ktrig     changed   krate
ktrig2    changed   ktempo
          if ktrig=1 then
          chnset    krate*60, "tempo"
          elseif ktrig2=1 then
          chnset    ktempo/60, "rate"
          endif

          if ktest=1 then
a1        vco2      0.2, 300, 4, 0.5
a2        =         a1
          else
a1        diskin2   "fox.wav", 1, 0, 1  ; the live input
a2        =         a1
          endif

a1, a2    PanTrem   a1, a2, krate, kdepth, kmode-1, kwave-1, kbias, kduty
a1        =         a1 * klevel
a2        =         a2 * klevel
          outs      a1*.85, a2*.85
          endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
