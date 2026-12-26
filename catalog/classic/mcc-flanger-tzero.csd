<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-flanger-tzero.csd: Flanger with Two Shapes
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Author: Iain McCurdy (2012)

          opcode    Flanger, a, akkkkk
ain, krate, kdepth, kdelay, kfback, klfoshape xin               ; read in input arguments
iparabola ftgentmp  0, 0, 131072, 19, 0.5, 1, 180, 1            ; u-shape parabola for lfo
isine     ftgentmp  0, 0, 131072, 19, 1, 0.5, 0, 0.5            ; sine-shape for lfo
itriangle ftgentmp  0, 0, 131072, 7, 0, 131072/2, 1, 131072/2, 0 ; triangle-shape for lfo
adlt      interp    kdelay                                      ; a new a-rate variable 'adlt' is created by interpolating the k-rate variable 'kdlt'
          if klfoshape==1 then
amod      oscili    kdepth, krate, iparabola                    ; oscillator that makes use of the positive domain only u-shape parabola
          elseif klfoshape==2 then
amod      oscili    kdepth, krate, isine                        ; oscillator that makes use of the positive domain only sine wave
          elseif klfoshape==3 then
amod      oscili    kdepth, krate, itriangle                    ; oscillator that makes use of the positive domain only triangle
          elseif klfoshape==4 then
amod      randomi   0, kdepth, krate, 1
          else
amod      randomh   0, kdepth, krate, 1
          endif
adlt      sum       adlt, amod                                  ; static delay time and modulating delay time are summed
adelsig   flanger   ain, adlt, kfback, 1.2                      ; flanger signal created
adelsig   dcblock   adelsig
aout      sum       ain*0.5, adelsig*0.5                        ; create dry/wet mix
          xout      aout                                        ; send audio back to caller instrument
          endop

          instr     1
krate     init      0.15                                        ; Rate, 0.001 to 40
kdepth    init      0.005                                       ; Depth, 0 to 0.01
kdelay    =         0.0001                                      ; Delay, 0.0001 to 0.1
kfback    init      0                                           ; Feedback, -1 to 1
klevel    init      1                                           ; Level, 0 to 1
klfoshape init      1                                           ; LFO shape, 1 to 5: parabola | sine | triangle | randomi | randomh
kThruZero init      1                                           ; Thru zero
kmix      init      0.5                                         ; Mix, 0 to 1

; a1,a2 ins     ;read live stereo audio input
a1        pinkish   0.2                                         ; for testing...
a2        pinkish   0.2

kporttime linseg    0, 0.001, 0.1
kdelay    portk     kdelay, kporttime

afla1     Flanger   a1, krate, kdepth, kdelay, kfback, klfoshape ; call udo (left channel)
afla2     Flanger   a2, krate, kdepth, kdelay, kfback, klfoshape ; call udo (right channel)

          if kThruZero==1 then                                  ; if 'Thru.Zero' mode is selected...
a1        delay     a1, 0.0001
a2        delay     a2, 0.0001
a1        ntrpol    -a1, afla1, kmix                            ; invert delayed dry signal and mix with flanger signal
a2        ntrpol    -a2, afla2, kmix
          else                                                  ; otherwise... (standard flanger)
a1        ntrpol    a1, afla1, kmix                             ; create mix between dry signal and flanger signal
a2        ntrpol    a2, afla2, kmix
          endif
          outs      (a1*klevel)*11, (a2*klevel)*11              ; send audio to outputs, scale amplitude according to GUI knob value
          endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
