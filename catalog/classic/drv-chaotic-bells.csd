<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-chaotic-bells.csd: Bells from a Logistic Map
; Mark Newton. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         4
nchnls    =         2
0dbfs     =         1

; Centre for Music Technology - Glasgow University
; Software Synthesis and Composition Systems
; Tutor: Dr Miranda
; Student Name: Mark Newton
; Instrument: bell.orc
garvb     init      0
          instr     1

anew      init      0.001                   ; initialize anew
alambda   init      3.56                    ; initialize alambda
imult     =         (1/p5)*int(0.1/(1/p5))  ; set imult to be an 'integer factor' of 1/p5 where
; the integer factor must be related to frequency

kamp      expseg    p4, p3*0.7, 0.001, p3*0.3, 0.001 ; amplitude envelope

setup:
adel      delayr    1/p5                    ; create delay line of length 1/p5; output=adel
          delayw    anew                    ; write anew into the delay line

alam      delayr    imult                   ; create delay line of length imult with output=alam
          delayw    alambda                 ; write alamba into the delay line

          timout    0, 1, setup             ; fill delay lines with initial values of
; anew and alambda

anew      =         alambda*adel*(1-adel)   ; recursive equations for anew and alambda
alambda   =         alam-0.02

a1        oscil     kamp, anew*p5, 1        ; oscillator whose frequency is dependent on anew

          outs1     ((1-p7)*a1)/32768       ; output a fraction of a1 to the left channel
          outs2     (p7*a1)/32768           ; output the rest of a1 to the right channel

garvb     =         garvb+1*p6              ; send a fraction of a1 to the reverb unit

          endin

          instr     2                       ; reverb unit

ar        reverb    garvb, p4               ; create reverb sound ar

          outs1     (ar/2)/32768            ; output half of ar to the left channel
          outs2     (ar/2)/32768            ; output half of ar to the right channel

garvb     =         0                       ; clear variable

          endin
</CsInstruments>
<CsScore>
; Centre for Music Technology - Glasgow University
; Software Synthesis and Composition Systems
; Tutor: Dr Miranda
; Student Name: Mark Newton
; Score for: bell.orc
f 1 0 4096 10 1
; pfields:
; p4 = amplitude
; p5 = frequency
; p6 = reverb
; p7 = stereo placement (left<0.5<right)
i 1 0    5 19550 1150 0.47 0.31
i 1 0.38 5 22765 1110 0.37 0.18
i 1 0.71 5 19550 1050 0.45 0.44
i 1 1.04 5 20350 1000 0.39 0.6
i 1 1.3  5 22876 940  0.43 0.81
i 1 1.56 5 23550 890  0.41 0.75
i 1 1.9  5 19700 850  0.4  0.65
i 1 2.2  5 19700 810  0.39 0.5
i 1 2.38 5 19550 1150 0.47 0.71
i 1 2.76 5 22765 1110 0.37 0.88
i 1 3.09 5 19550 1050 0.45 0.64
i 1 3.42 5 20350 1000 0.39 0.4
i 1 3.68 5 22876 940  0.43 0.31
i 1 3.94 5 23550 890  0.41 0.4
i 1 4.28 5 19700 850  0.4  0.32
i 1 4.58 5 19700 810  0.39 0.4
; pfields:
; p4 = reverb time
i 2  0 13     2.6
e
</CsScore>
</CsoundSynthesizer>
