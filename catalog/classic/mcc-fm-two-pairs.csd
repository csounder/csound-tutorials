<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-fm-two-pairs.csd: FM: Two Pairs, Slightly Out of Tune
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

gkFTune1  init      0                                       ; Fine: Tune 1, -100 to 100
gkFTune2  init      0                                       ; Fine: Tune 2, -100 to 100
gkindex1  init      3                                       ; Modulation: Index 1, 0 to 50
gkindex2  init      3                                       ; Modulation: Index 2, 0 to 50
gkCar1Amp init      0.5                                     ; Carrier: Amplitude 1, 0 to 1
gkCar2Amp init      0.5                                     ; Carrier: Amplitude 2, 0 to 1
gkGain    init      0.8                                     ; Master gain, 0 to 1
gkCar1Ratio init      0.125                                 ; Carrier 1 frequency, 0.125 to 20
gkMod1Ratio init      0.125                                 ; Modulator 1 frequency, 0.125 to 20
gkCar2Ratio init      0.125                                 ; Carrier 2 frequency, 0.125 to 20
gkMod2Ratio init      0.125                                 ; Modulator 2 frequency, 0.125 to 20
          endif
          endin

          instr     1                                       ; FM INSTRUMENT
          if p4!=0 then                                     ; MIDI
ioct      =         p4                                      ; READ OCT VALUE FROM MIDI INPUT
iamp      =         p5                                      ; READ midi-velocity-amp FROM MIDI INPUT
kCar1Amp  =         iamp * gkCar1Amp                        ; SET AMPLITUDE TO RECEIVED p5 RECEIVED FROM INSTR 1 (I.E. MIDI VELOCITY) MULTIPLIED BY SLIDER gkCar1Amp.
kCar2Amp  =         iamp * gkCar2Amp                        ; SET AMPLITUDE TO RECEIVED p5 RECEIVED FROM INSTR 1 (I.E. MIDI VELOCITY) MULTIPLIED BY SLIDER gkCar2Amp.
kindex1   =         iamp * gkindex1
kindex2   =         iamp * gkindex2
; PITCH BEND
iSemitoneBendRange =         4                              ; PITCH BEND RANGE IN SEMITONES
imin      =         0                                       ; EQUILIBRIUM POSITION
imax      =         iSemitoneBendRange * .0833333           ; MAX PITCH DISPLACEMENT (IN oct FORMAT)
kbend     pchbend   imin, imax                              ; PITCH BEND VARIABLE (IN oct FORMAT)
kbasefreq =         cpsoct(ioct + kbend)                    ; SET FUNDEMENTAL FROM MIDI
          else                                              ; GUI
kbasefreq =         gkbasefreq
kCar1Amp  =         gkCar1Amp                               ; SET kCar1Amp TO SLIDER VALUE gkCar1Amp
kCar2Amp  =         gkCar2Amp                               ; SET kCar2Amp TO SLIDER VALUE gkCar2Amp
kindex1   =         gkindex1
kindex2   =         gkindex2
          endif

iporttime =         .02                                     ; PORTAMENTO TIME (TO BE APPLIED TO K-RATE VARIABLES IN ORDER TO IMPLEMENT DAMPING)
kporttime linseg    0, .001, iporttime, 1, iporttime        ; FINAL VARIABLE WILL RAMP UP

kbasefreq portk     kbasefreq, kporttime                    ; PORTAMENTO APPLIED
kindex1   portk     kindex1, kporttime                      ; PORTAMENTO APPLIED
kindex2   portk     kindex2, kporttime                      ; PORTAMENTO APPLIED
kCar1Amp  portk     kCar1Amp, kporttime                     ; PORTAMENTO APPLIED
kCar2Amp  portk     kCar2Amp, kporttime                     ; PORTAMENTO APPLIED
kFTune1   portk     gkFTune1, kporttime                     ; PORTAMENTO APPLIED
kFTune2   portk     gkFTune2, kporttime                     ; PORTAMENTO APPLIED
kGain     portk     gkGain, kporttime                       ; PORTAMENTO APPLIED

kMltplier1 =         cpsoct(8+(kFTune1*.001*(5/6)))/cpsoct(8)
kMltplier2 =         cpsoct(8+(kFTune2*.001*(5/6)))/cpsoct(8)

kpeakdeviation1 =         kbasefreq * kindex1               ; CALCUALATE THE PEAK DEVIATION OF THE MODULATOR FROM THE VALUES GIVEN FOR BASE FREQUENCY AND THE INDEX OF MODULATION
kpeakdeviation2 =         kbasefreq * kindex2               ; CALCUALATE THE PEAK DEVIATION OF THE MODULATOR FROM THE VALUES GIVEN FOR BASE FREQUENCY AND THE INDEX OF MODULATION

aAntiClick linsegr   0, 0.001, 1, 0.01, 0                   ; ANTI CLICK ENVELOPE

; OUTPUT  OPCODE AMPLITUDE            |     FREQUENCY                               | FUNCTION_TABLE
aModulator1 oscili    kpeakdeviation1, kbasefreq * gkMod1Ratio * kMltplier1, gisine ; DEFINE THE MODULATOR WAVEFORM
aCarrier1 oscili    kCar1Amp*aAntiClick, ((kbasefreq * gkCar1Ratio) + aModulator1) * kMltplier1, gisine ; DEFINE THE CARRIER WAVEFORM (NOTE HOW ITS FREQUENCY IS MODULATED (THROUGH ADDITION) BY THE AUDIO OUTPUT OF THE MODULATOR WAVEFORM)
aModulator2 oscili    kpeakdeviation2, (kbasefreq * gkMod2Ratio) * kMltplier2, gisine ; DEFINE THE MODULATOR WAVEFORM
aCarrier2 oscili    kCar2Amp*aAntiClick, ((kbasefreq * gkCar2Ratio) + aModulator2) * kMltplier2, gisine ; DEFINE THE CARRIER WAVEFORM (NOTE HOW ITS FREQUENCY IS MODULATED (THROUGH ADDITION) BY THE AUDIO OUTPUT OF THE MODULATOR WAVEFORM)
aMix      sum       aCarrier1, aCarrier2
          outs      aMix*.5*kGain, aMix*.5*kGain            ; SEND THE AUDIO OUTPUT OF THE CARRIERS TO THE OUTPUTS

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
