<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-gbuzz-count.csd: Gbuzz: Where the Stack Starts
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gicos     ftgen     0, 0, 65536, 9, 1, 1, 90           ; FUNCTION TABLE THAT STORES A SINGLE CYCLE OF A COSINE WAVE
giExp1    ftgen     0, 0, 129, -25, 0, 1.0, 128, 2000.0 ; TABLE FOR EXP SLIDER

          instr     10                                 ; GUI
gkamp     init      0.284                              ; Amplitude, 0 to 1
kfreq     init      0.51                               ; Oscillator frequency, 0 to 1
gkfreq    tablei    kfreq, giExp1, 1

gkmul     init      0                                  ; Amplitude multiplier, 0 to 2
gklh      init      5                                  ; Lowest harmonic, 1 to 100
gkharm    init      9                                  ; No of harmonics, 1 to 100
          endin

          instr     1                                  ; MIDI INPUT INSTRUMENT
icps      =         cpsmidinn(p4)                      ; READ CYCLES PER SECOND VALUE FROM MIDI INPUT
iamp      =         1*p5/127                           ; READ IN A NOTE VELOCITY VALUE FROM THE MIDI INPUT
kamp      =         iamp * gkamp

; PITCH BEND
iSemitoneBendRange =         2                         ; PITCH BEND RANGE IN SEMITONES
imin      =         0                                  ; EQUILIBRIUM POSITION
imax      =         iSemitoneBendRange * .0833333      ; MAX PITCH DISPLACEMENT (IN oct FORMAT)
kbend     init      0                                  ; PITCH BEND VARIABLE (IN oct FORMAT)
koct      =         octcps(icps)
kfreq     =         cpsoct(koct + kbend)

iporttime =         0.05                               ; PORTAMENTO TIME VARIABLE
kporttime linseg    0, 0.001, iporttime, 1, iporttime  ; CREATE A RAMPING UP FUNCTION TO REPRESENT PORTAMENTO TIME
kmulp     portk     gkmul, kporttime                   ; APPLY PORTAMENTO SMOOTHING

; OUTPUT OPCODE AMPLITUDE | FREQUENCY | NO.OF_HARMONICS | LOWEST_HARMONIC | POWER | FUNCTION_TABLE
asig      gbuzz     kamp, kfreq, gkharm, gklh, kmulp, gicos
aenv      linsegr   0, 0.01, 1, 0.01, 0                ; ANTI-CLICK ENVELOPE
          outs      asig * aenv, asig * aenv           ; SEND AUDIO OUTPUT TO THE SPEAKERS
          endin

          instr     2                                  ; GUZZ INSTRUMENT
iporttime =         0.05                               ; PORTAMENTO TIME VARIABLE
kporttime linseg    0, 0.001, iporttime, 1, iporttime  ; CREATE A RAMPING UP FUNCTION TO REPRESENT PORTAMENTO TIME
kmul      portk     gkmul, kporttime                   ; APPLY PORTAMENTO SMOOTHING

; OUTPUT OPCODE AMPLITUDE | FREQUENCY | NO.OF_HARMONICS | LOWEST_HARMONIC | POWER | FUNCTION_TABLE
asig      gbuzz     gkamp, gkfreq, gkharm, gklh, kmul, gicos
aenv      linsegr   0, 0.01, 1, 0.01, 0                ; ANTI-CLICK ENVELOPE
          outs      asig * aenv, asig * aenv           ; SEND AUDIO OUTPUT TO THE SPEAKERS
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 10 0.0 14  ; GUI
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80

i 2 0 12
</CsScore>
</CsoundSynthesizer>
