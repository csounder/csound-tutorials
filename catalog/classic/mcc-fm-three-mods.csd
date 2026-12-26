<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-fm-three-mods.csd: FM: Three Modulators, One Carrier
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gisine    ftgen     0, 0, 4096, 10, 1                       ; FUNCTION TABLE THAT STORES A SINGLE CYCLE OF A SINE WAVE
giExp20000 ftgen     0, 0, 129, -25, 0, 20.0, 128, 20000.0  ; TABLES FOR EXP SLIDER

          instr     10                                      ; GUI
ktrig     metro     10
          if (ktrig == 1) then
kbasefreq =         0.232959                                ; Base frequency, 0 to 1
gkbasefreq tablei    kbasefreq, giExp20000, 1

gkindex1  init      3                                       ; Modulation index 1, 0 to 50
gkindex2  init      3                                       ; Modulation index 2, 0 to 50
gkindex3  init      3                                       ; Modulation index 3, 0 to 50
gkCarRatio init      0.125                                  ; Carrier frequency, 0.125 to 20
gkMod1Ratio init      0.125                                 ; Modulator 1 frequency, 0.125 to 20
gkMod2Ratio init      0.125                                 ; Modulator 2 frequency, 0.125 to 20
gkMod3Ratio init      0.125                                 ; Modulator 3 frequency, 0.125 to 20
gkCarAmp  init      0.6                                     ; Carrier amplitude, 0 to 1
          endif
          endin

          instr     1                                       ; FM INSTRUMENT
          if p4!=0 then                                     ; MIDI
ioct      =         p4                                      ; READ OCT VALUE FROM MIDI INPUT
iamp      =         p5                                      ; READ midi-velocity-amp FROM MIDI INPUT
kCarAmp   =         iamp * gkCarAmp                         ; SET AMPLITUDE TO RECEIVED p5 (I.E. MIDI VELOCITY) MULTIPLIED BY SLIDER "Carrier_Amplitude"
kindex1   =         iamp * gkindex1
kindex2   =         iamp * gkindex2
; PITCH BEND
iSemitoneBendRange =         4                              ; PITCH BEND RANGE IN SEMITONES
imin      =         0                                       ; EQUILIBRIUM POSITION
imax      =         iSemitoneBendRange * .0833333           ; MAX PITCH DISPLACEMENT (IN oct FORMAT)
kbend     pchbend   imin, imax                              ; PITCH BEND VARIABLE (IN oct FORMAT)
kbasefreq =         cpsoct(ioct + kbend)                    ; SET FUNDEMENTAL FROM MIDI
          else                                              ; GUI
kbasefreq =         gkbasefreq                              ; SET FUNDEMENTAL FROM GUI SLIDER "Base_Frequency"
kCarAmp   =         gkCarAmp                                ; SET kamp TO SLIDER VALUE "Carrier_Amplitude"
kindex1   =         gkindex1
kindex2   =         gkindex2
          endif

iporttime =         .02                                     ; PORTAMENTO TIME (TO BE APPLIED TO K-RATE VARIABLES IN ORDER TO IMPLEMENT DAMPING)
kporttime linseg    0, .001, iporttime, 1, iporttime        ; FINAL VARIABLE WILL RAMP UP

kbasefreq portk     kbasefreq, kporttime                    ; PORTAMENTO APPLIED
kindex1   portk     kindex1, kporttime                      ; PORTAMENTO APPLIED
kindex2   portk     kindex2, kporttime                      ; PORTAMENTO APPLIED
kindex3   portk     gkindex3, kporttime                     ; PORTAMENTO APPLIED
kCarAmp   portk     kCarAmp, kporttime                      ; PORTAMENTO APPLIED

kpeakdeviation1 =         kbasefreq * kindex1               ; CALCUALATE THE PEAK DEVIATION OF THE MODULATOR FROM THE VALUES GIVEN FOR BASE FREQUENCY AND THE INDEX OF MODULATION
kpeakdeviation2 =         kbasefreq * kindex2               ; CALCUALATE THE PEAK DEVIATION OF THE MODULATOR FROM THE VALUES GIVEN FOR BASE FREQUENCY AND THE INDEX OF MODULATION
kpeakdeviation3 =         kbasefreq * kindex3               ; CALCUALATE THE PEAK DEVIATION OF THE MODULATOR FROM THE VALUES GIVEN FOR BASE FREQUENCY AND THE INDEX OF MODULATION

aAntiClick linsegr   0, 0.001, 1, 0.01, 0                   ; ANTI CLICK ENVELOPE

; OUTPUT  OPCODE AMPLITUDE         |     FREQUENCY                               | FUNCTION_TABLE
aModulator1 oscili    kpeakdeviation1, kbasefreq * gkMod1Ratio, gisine ; DEFINE THE MODULATOR WAVEFORM
aModulator2 oscili    kpeakdeviation2, kbasefreq * gkMod2Ratio, gisine ; DEFINE THE MODULATOR WAVEFORM
aModulator3 oscili    kpeakdeviation3, kbasefreq * gkMod3Ratio, gisine ; DEFINE THE MODULATOR WAVEFORM
aCarrier  oscili    kCarAmp*aAntiClick, (kbasefreq * gkCarRatio) + aModulator1 + aModulator2 + aModulator3, gisine ; DEFINE THE CARRIER WAVEFORM (NOTE HOW ITS FREQUENCY IS MODULATED (THROUGH ADDITION) BY THE AUDIO OUTPUT OF THE MODULATOR WAVEFORM)
          outs      aCarrier, aCarrier                      ; SEND THE AUDIO OUTPUT OF THE CARRIER WAVEFORM *ONLY* TO THE OUTPUTS

ktrig     metro     10                                      ; CREATE A REPEATING TRIGGER SIGNAL
          if ktrig == 1 then

          endif
          endin

          instr     2                                       ; INIT

          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 10 0   36  ; GUI
i 2  0.1 0  ; INIT
i 1  0   12
</CsScore>
</CsoundSynthesizer>
