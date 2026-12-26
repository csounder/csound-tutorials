<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-vco2-waves.csd: Every Wave of vco2
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gisine    ftgen     0, 0, 4096, 10, 1        ; TABLE THAT STORES A SINGLE CYCLE OF A SINE WAVE
giExp1    ftgen     0, 0, 129, -25, 0, 2.0, 128, 10000.0 ; TABLE FOR EXP SLIDER

; user defined waveform -1: trapezoid wave with default parameters
itmp      ftgen     1, 0, 16384, 7, 0, 2048, 1, 4096, 1, 4096, -1, 4096, -1, 2048, 0
ift       vco2init  -1, 10000, 0, 0, 0, 1

          instr     10                       ; GUI
ktrig     metro     10
          if (ktrig == 1) then
; SWITCHES
gkKPhs    init      0                        ; Phase
kmode     init      1                        ; Waveform, 0 to 7: Sawtooth | Square / PWM | Sawtooth / Triangle / Ramp | Pulse | 4 * x * (1 - x) (i.e. integrated sawtooth) | Square Wave (no PWM - faster) | Triangle (no ramp - faster) | User Defined Waveform
; SLIDERS
gkamp     init      0.1                      ; Amplitude, 0 to 1
kcps      init      0.45927                  ; Frequency hertz, 0 to 1
gkcps     tablei    kcps, giExp1, 1

gknyx     init      0.25                     ; Number of harmonics, 0 to 0.5
gkpw      =         0.5                      ; Pulse width, 0 to 1
gkphs     init      0                        ; Initial phase, 0 to 1
gkphsDep  init      0                        ; Phase modulation depth, 0 to 1
gkphsRte  init      0.001                    ; Phase modulation rate, 0.001 to 50

gkmode    =         (kmode*2)+ gkKPhs
          endif
          endin

          instr     11                       ; INIT

          endin

          instr     1                        ; MIDI INPUT INSTRUMENT
icps      =         cpsmidinn(p4)            ; READ CYCLES PER SECOND VALUE FROM MIDI INPUT
iamp      =         1*p5/127                 ; READ IN A NOTE VELOCITY VALUE FROM THE MIDI INPUT

; PITCH BEND
iSemitoneBendRange =         2               ; PITCH BEND RANGE IN SEMITONES
imin      =         0                        ; EQUILIBRIUM POSITION
imax      =         iSemitoneBendRange / 12  ; MAX PITCH DISPLACEMENT (IN oct FORMAT)
kbend     init      0                        ; PITCH BEND VARIABLE (IN oct FORMAT)
ioct      =         octcps(icps)
kcps      =         cpsoct(ioct + kbend)

iporttime =         0.05                     ; PORTAMENTO TIME VARIABLE
kporttime linseg    0, 0.001, iporttime      ; CREATE A RAMPING UP FUNCTION TO REPRESENT PORTAMENTO TIME
kpw       portk     gkpw, kporttime          ; APPLY PORTAMENTO SMOOTHING
kenv      linsegr   0, 0.01, 1, 0.01, 0      ; ANTI-CLICK ENVELOPE
          if gkmode=2 then                   ; IF 'SAWTOOTH/TRIANGLE/RAMP' HAS BEEN SELECTED...
gkpw      limit     gkpw, 0.01, 0.99         ; LIMIT PULSE WIDTH TO BE BETWEEN 0.01 AND 0.99
          endif                              ; END OF CONDITIONAL BRANCH
kSwitch   changed   gknyx, gkmode
          if kSwitch=1 then                  ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    UPDATE                   ; BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE'
          endif
UPDATE:
          if i(gkKPhs)=0 then
kphs      =         gkphs                    ; INITIAL PHASE SLIDER USED
          else
kphs      poscil    gkphsDep*0.5, gkphsRte, gisine ; PHASE MODULATION
kphs      =         kphs + 0.5               ; PHASE DEPTH
          endif
asig      vco2      kenv*iamp*gkamp, kcps, i(gkmode), kpw, kphs, i(gknyx) ; CREATE vco2 OSCILLATOR
          rireturn                           ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
          outs      asig*3.9, asig*3.9       ; SEND AUDIO TO OUTPUTS
          endin

          instr     2                        ; VCO2 INSTRUMENT
iporttime =         0.05                     ; PORTAMENTO TIME VARIABLE
kporttime linseg    0, 0.001, iporttime      ; CREATE A RAMPING UP FUNCTION TO REPRESENT PORTAMENTO TIME

kcps      portk     gkcps, kporttime         ; SET FUNDEMENTAL TO GUI SLIDER gkcps and APPLY PORTAMENTO SMOOTHING
kpw       portk     gkpw, kporttime          ; APPLY PORTAMENTO SMOOTHING
kenv      linsegr   0, 0.01, 1, 0.01, 0      ; ANTI-CLICK ENVELOPE
          if gkmode=2 then                   ; IF 'SAWTOOTH/TRIANGLE/RAMP' HAS BEEN SELECTED...
gkpw      limit     gkpw, 0.01, 0.99         ; LIMIT PULSE WIDTH TO BE BETWEEN 0.01 AND 0.99
          endif                              ; END OF CONDITIONAL BRANCH
kSwitch   changed   gknyx, gkmode
          if kSwitch=1 then                  ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    UPDATE                   ; BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE'
          endif
UPDATE:
          if i(gkKPhs)=0 then
kphs      =         gkphs                    ; INITIAL PHASE SLIDER USED
          else
kphs      poscil    gkphsDep*0.5, gkphsRte, gisine ; PHASE MODULATION
kphs      =         kphs + 0.5               ; PHASE DEPTH
          endif
asig      vco2      kenv*gkamp, kcps, i(gkmode), kpw, kphs, i(gknyx) ; CREATE vco2 OSCILLATOR
          rireturn                           ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
          outs      asig*3.9, asig*3.9       ; SEND AUDIO TO OUTPUTS
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 10 0.0 14  ; GUI
i 11 0.0 0.01  ; INIT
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
