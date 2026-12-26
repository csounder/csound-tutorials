<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-buzz-count.csd: Buzz: Choose the Number of Harmonics
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gisine    ftgen     0, 0, 4096, 10, 1                 ; FUNCTION TABLE THAT STORES A SINGLE CYCLE OF A SINE WAVE
giExp1    ftgen     0, 0, 129, -25, 0, 1.0, 128, 5000.0 ; TABLE FOR EXP SLIDER

          instr     10                                ; GUI
gkamp     init      0.492                             ; Amplitude, 0 to 1
kfreq     init      0.568                             ; Oscillator frequency, 0 to 1
gkfreq    tablei    kfreq, giExp1, 1

gkharm    init      1                                 ; No of harmonics, 1 to 80
          endin

          instr     1                                 ; MIDI INPUT INSTRUMENT
icps      =         cpsmidinn(p4)                     ; READ CYCLES PER SECOND VALUE FROM MIDI INPUT
iamp      =         1*p5/127                          ; READ IN A NOTE VELOCITY VALUE FROM THE MIDI INPUT
kamp      =         iamp * gkamp

; PITCH BEND
iSemitoneBendRange =         2                        ; PITCH BEND RANGE IN SEMITONES
imin      =         0                                 ; EQUILIBRIUM POSITION
imax      =         iSemitoneBendRange * .0833333     ; MAX PITCH DISPLACEMENT (IN oct FORMAT)
kbend     init      0                                 ; PITCH BEND VARIABLE (IN oct FORMAT)
koct      =         octcps(icps)
kfreq     =         cpsoct(koct + kbend)

; OUTPUT OPCODE AMPLITUDE | FREQUENCY | NO.OF HARMONICS | FUNCTION_TABLE
asig      buzz      kamp, kfreq, int(gkharm), gisine
aenv      linsegr   0, 0.01, 1, 0.01, 0               ; ANTI-CLICK ENVELOPE
          outs      (asig*aenv)*.48, (asig*aenv)*.48  ; SEND AUDIO OUTPUT TO THE SPEAKERS
          endin

          instr     2                                 ; BUZZ INSTRUMENT
; OUTPUT OPCODE AMPLITUDE | FREQUENCY | NO.OF HARMONICS | FUNCTION_TABLE
asig      buzz      gkamp, gkfreq, int(gkharm), gisine
aenv      linsegr   0, 0.01, 1, 0.01, 0               ; ANTI-CLICK ENVELOPE
          outs      (asig*aenv)*.48, (asig*aenv)*.48  ; SEND AUDIO OUTPUT TO THE SPEAKERS
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 10 0.0 14  ; GUI
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85

i 2 0 12
</CsScore>
</CsoundSynthesizer>
