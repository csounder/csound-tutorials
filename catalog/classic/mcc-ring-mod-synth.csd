<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-ring-mod-synth.csd: Two Sines and a Ring Modulator
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          zakinit   2, 2

; waveforms
gisine    ftgen     1, 0, 4096, 10, 1
giwave2   ftgen     2, 0, 4096, 10, 1, 0.5
giwave3   ftgen     3, 0, 4096, 10, 1, 1

girnd     ftgen     4, 0, 512, 21, 6, 1                         ; gaussian distribution

          opcode    FreqShifterSimple, a, aki                   ; SIMPLE FREQUENCY SHIFTER
asig, kfshift, ifn xin                                          ; READ IN INPUT ARGUMENTS
areal, aimag hilbert   asig                                     ; HILBERT OPCODE OUTPUTS TWO PHASE SHIFTED SIGNALS, EACH 90 OUT OF PHASE WITH EACH OTHER
asin      oscili    1, kfshift, ifn, 0
acos      oscili    1, kfshift, ifn, 0.25
; RING MODULATE EACH SIGNAL USING THE QUADRATURE OSCILLATORS AS MODULATORS
amod1     =         areal * acos
amod2     =         aimag * asin
; UPSHIFTING OUTPUT
ares      =         (amod1 - amod2)                             ; MIX OUTPUTS (INVERTED WITH RESPECT TO EACH OTHER)
          xout      ares                                        ; SEND AUDIO BACK TO CALLER INSTRUMENT
          endop

          instr     2
inote     =         p4

iKybdNote =         64                                          ; Scale: Note, 0 to 127
iKybdAmt  =         3.5                                         ; Scale: Amount, 0 to 5
iKybdScal limit     1 + ( ((iKybdNote-inote)/127) *  iKybdAmt), 0, 5 ; scaling value

iDurScal  limit     1 + ( ((64-inote)/127) * 3), 0.01, 5        ; duration scaling (higher notes shorter, lower notes longer). No user control.

iNoteOS   table     inote, girnd                                ; random fundemental offset value from table
iRndTune  =         0.1                                         ; Random: Fundamental, 0 to 10
inote     +=        iNoteOS * iRndTune                          ; add random offset

iSpecOS   table     inote+128, girnd                            ; spectral offset value from table
iRndSpec  =         0.1                                         ; Random: Spectrum, 0 to 10
iSpec     =         iSpecOS * iRndSpec                          ; scale random value from table by GUI control

iVelAmt   =         0.4                                         ; Velocity: Amount, 0 to 1
iVelOS    =         0                                           ; Velocity: Offset, 0 to 1

ivel      =         (p5/127)^4                                  ; velocity response shaped by being raised to the power of 4
iDec      =         2                                           ; Osc 1: Decay, 0.01 to 12
iPDec     =         0.2                                         ; Osc 2: Decay, 0.001 to 1
iRDec     =         0.1                                         ; Modulation: Decay, 0.001 to 1
iRel      =         0.2                                         ; Osc 1: Release, 0.01 to 12

; FREQUENCY RATIOS
if0       =         1                                           ; 1st partial (fundemental)
if1       =         3.37                                        ; Osc 2: Ratio, 0.1 to 30
imod      =         2.77                                        ; Modulation: Ratio, 0.1 to 30

; AMPLITUDE ENVELOPES
iSusLev   =         0                                           ; Global: Sustain level, 0 to 1
iSusLev   +=        0.0001
aenv1     expsegr   1, iDec*iDurScal, iSusLev, iRel, 0.0001     ; f0
aenv2     expsegr   1, iPDec*iDec*iDurScal, iSusLev, iRel, 0.0001 ; f1
aenv3     expsegr   1, iRDec*iDec*iDurScal, iSusLev, iRel, 0.0001 ; mod

; ENVELOPE SMOOTHING (SPECIFICALLY ATTACK)
iAttTim   =         0                                           ; Attack: Time, 0 to 0.5
iAttSmooth =         0.5                                        ; Attack: Smoothing, 0 to 1
          if iAttTim>0 then
aenv1     delay     aenv1, rnd(iAttTim*0.5)+(iAttTim*0.5)
aenv2     delay     aenv2, rnd(iAttTim*0.5)+(iAttTim*0.5)
aenv3     delay     aenv3, rnd(iAttTim*0.5)+(iAttTim*0.5)
iAttSmooth =         cpsoct(8 - (iAttSmooth*7))
aenv1     tone      aenv1, iAttSmooth
aenv2     tone      aenv2, iAttSmooth
aenv3     tone      aenv3, iAttSmooth
          xtratim   iAttTim + iRel
          endif

; PARTIAL OSCILLATORS
apart1    oscili    (aenv1-0.0001) * 1, cpsmidinn(inote) * if0, gisine ; fundemental oscillato
apart2    oscili    (aenv2-0.0001) * ((ivel*iVelAmt)+iVelOS) * iKybdScal, cpsmidinn(inote+iSpec) * if1, gisine ; partial 2 will be doubly affected by velocity (see further down) thereby creating a velocity-timbre mapping

; MIXER
amix      sum       (apart1 + apart2) * ivel * 0.3              ; mix the two main oscillators

; RING MODULATION
amod      poscil    aenv3, cpsmidinn(inote+iSpec) * imod, gisine ; ring modulation oscillators
iLevel    =         0.7                                         ; Global: Level, 0 to 1
amix      =         amix * iLevel * (1 - (amod*((ivel*iVelAmt)+iVelOS)*iKybdScal)) ; amount of ring modulation dependent upon velocity

; DETUNING
iDtnRnd   =         0                                           ; Detune: Random, 0 to 100
iDtnMan   =         0                                           ; Detune: Manual, -50 to 50
iDtnVel   =         0                                           ; Detune: Velocity, 0 to 1
          if (iDtnRnd>0) || (iDtnMan!=0) then
iFSfrq    table     inote+256, girnd
iFSfrq    ntrpol    iDtnMan + (iFSfrq*iDtnRnd), (iDtnMan + (iFSfrq*iDtnRnd))*ivel, iDtnVel
aFS       FreqShifterSimple amix, iFSfrq, gisine
amix      =         (amix + aFS) * 0.8
          endif

iSpatMix  =         1                                           ; Space: Mix, 0 to 1
iSpatWidth =         0.03                                       ; Space: Width, 0.001 to 0.05
iDelL     =         0.0001 + ((1-(inote/127)) * iSpatWidth)     ; derive delay times according to note played
iDelR     =         0.0001 + ((inote/127) * iSpatWidth)
aCL       comb      amix, 0.01, iDelL
aCR       comb      amix, 0.01, iDelR
aL        ntrpol    amix, aCL, iSpatMix                         ; mix
aR        ntrpol    amix, aCR, iSpatMix
          zawm      aL, 1                                       ; send to zak channels
          zawm      aR, 2
          endin

          instr     3                                           ; output instrument (always on)
aL        zar       1
aR        zar       2
kLPF      init      12000                                       ; Global: High cut, 100 to 12000
          if kLPF<12000 then                                    ; low pass filter if control is below maximum
aL        butlp     aL, kLPF
aR        butlp     aR, kLPF
          endif
          outs      aL*5.7, aR*5.7
          zacl      1, 2                                        ; clear zak channels
          endin

          instr     99

kpreset   init      1                                           ; Global: Preset, 1 to 10: 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10
          if changed(kpreset)==1 then
          reinit    UPDATE
          endif
UPDATE:
          if i(kpreset)==1 then

          chnset    2, "Dec"
          chnset    0.2, "Rel"
          chnset    3.37, "PRat"
          chnset    0.2, "PDec"
          chnset    2.77, "MRat"
          chnset    0.2, "MDec"
          chnset    1, "SpatMix"
          chnset    0.03, "SpatWidth"
          chnset    0.4, "VelAmt"
          chnset    0, "VelOS"
          chnset    0.1, "RndTune"
          chnset    0.1, "RndSpec"
          chnset    64, "KybdNote"
          chnset    3.5, "KybdScal"
          chnset    0, "AttTim"
          chnset    0.5, "AttSmooth"
          chnset    0, "DtnRnd"
          chnset    0, "DtnMan"
          chnset    0, "DtnVel"
          chnset    12000, "LPF"
          chnset    0, "SusLev"
          elseif i(kpreset)==2 then
          chnset    6.4, "Dec"
          chnset    0.2, "Rel"
          chnset    5.31, "PRat"
          chnset    0.2, "PDec"
          chnset    2.77, "MRat"
          chnset    0.2, "MDec"
          chnset    1, "SpatMix"
          chnset    0.03, "SpatWidth"
          chnset    0.4, "VelAmt"
          chnset    0, "VelOS"
          chnset    0.1, "RndTune"
          chnset    0.1, "RndSpec"
          chnset    64, "KybdNote"
          chnset    3.5, "KybdScal"
          chnset    1.5, "AttTim"
          chnset    0.82, "AttSmooth"
          chnset    14, "DtnRnd"
          chnset    0, "DtnMan"
          chnset    0, "DtnVel"
          chnset    12000, "LPF"
          chnset    0, "SusLev"
          elseif i(kpreset)==3 then
          chnset    6.4, "Dec"
          chnset    0.2, "Rel"
          chnset    5.31, "PRat"
          chnset    0.2, "PDec"
          chnset    2.77, "MRat"
          chnset    0.2, "MDec"
          chnset    1, "SpatMix"
          chnset    0.03, "SpatWidth"
          chnset    0.4, "VelAmt"
          chnset    0, "VelOS"
          chnset    0.1, "RndTune"
          chnset    0.1, "RndSpec"
          chnset    64, "KybdNote"
          chnset    3.5, "KybdScal"
          chnset    0.001, "AttTim"
          chnset    0.15, "AttSmooth"
          chnset    25, "DtnRnd"
          chnset    0, "DtnMan"
          chnset    1, "DtnVel"
          chnset    12000, "LPF"
          chnset    0, "SusLev"
          elseif i(kpreset)==4 then
          chnset    6.4, "Dec"
          chnset    2.3, "Rel"
          chnset    3.71, "PRat"
          chnset    0.09, "PDec"
          chnset    5.43, "MRat"
          chnset    0.09, "MDec"
          chnset    1, "SpatMix"
          chnset    0.03, "SpatWidth"
          chnset    1, "VelAmt"
          chnset    0, "VelOS"
          chnset    0.1, "RndTune"
          chnset    10, "RndSpec"
          chnset    64, "KybdNote"
          chnset    3.5, "KybdScal"
          chnset    0.5, "AttTim"
          chnset    1, "AttSmooth"
          chnset    25, "DtnRnd"
          chnset    -5.6, "DtnMan"
          chnset    0.25, "DtnVel"
          chnset    3000, "LPF"
          chnset    0.12, "SusLev"
          elseif i(kpreset)==5 then
          chnset    6.4, "Dec"
          chnset    0.5, "Rel"
          chnset    2.07, "PRat"
          chnset    0.2, "PDec"
          chnset    1.01, "MRat"
          chnset    0.34, "MDec"
          chnset    1, "SpatMix"
          chnset    0.03, "SpatWidth"
          chnset    1, "VelAmt"
          chnset    0, "VelOS"
          chnset    0.1, "RndTune"
          chnset    0.1, "RndSpec"
          chnset    64, "KybdNote"
          chnset    3.5, "KybdScal"
          chnset    0.005, "AttTim"
          chnset    0.38, "AttSmooth"
          chnset    25, "DtnRnd"
          chnset    0, "DtnMan"
          chnset    1, "DtnVel"
          chnset    12000, "LPF"
          chnset    0.13, "SusLev"
          elseif i(kpreset)==6 then
          chnset    9.5, "Dec"
          chnset    0.2, "Rel"
          chnset    8, "PRat"
          chnset    0.2, "PDec"
          chnset    30, "MRat"
          chnset    0.2, "MDec"
          chnset    1, "SpatMix"
          chnset    0.03, "SpatWidth"
          chnset    0.9, "VelAmt"
          chnset    0, "VelOS"
          chnset    0.1, "RndTune"
          chnset    0.1, "RndSpec"
          chnset    64, "KybdNote"
          chnset    3.5, "KybdScal"
          chnset    0, "AttTim"
          chnset    0.5, "AttSmooth"
          chnset    8, "DtnRnd"
          chnset    0, "DtnMan"
          chnset    0.5, "DtnVel"
          chnset    1200, "LPF"
          chnset    0, "SusLev"
          elseif i(kpreset)==7 then
          chnset    8, "Dec"
          chnset    0.2, "Rel"
          chnset    2, "PRat"
          chnset    0.18, "PDec"
          chnset    14, "MRat"
          chnset    0.15, "MDec"
          chnset    1, "SpatMix"
          chnset    0.03, "SpatWidth"
          chnset    0.9, "VelAmt"
          chnset    0, "VelOS"
          chnset    0.1, "RndTune"
          chnset    0.1, "RndSpec"
          chnset    64, "KybdNote"
          chnset    3.5, "KybdScal"
          chnset    0, "AttTim"
          chnset    0.5, "AttSmooth"
          chnset    8, "DtnRnd"
          chnset    0, "DtnMan"
          chnset    0.5, "DtnVel"
          chnset    1200, "LPF"
          chnset    0, "SusLev"
          elseif i(kpreset)==8 then
          chnset    0.18, "Dec"
          chnset    0.2, "Rel"
          chnset    5.22, "PRat"
          chnset    1, "PDec"
          chnset    5.33, "MRat"
          chnset    1, "MDec"
          chnset    1, "SpatMix"
          chnset    0.03, "SpatWidth"
          chnset    0.9, "VelAmt"
          chnset    0, "VelOS"
          chnset    10, "RndTune"
          chnset    10, "RndSpec"
          chnset    60, "KybdNote"
          chnset    5, "KybdScal"
          chnset    0.08, "AttTim"
          chnset    0.24, "AttSmooth"
          chnset    100, "DtnRnd"
          chnset    3.6, "DtnMan"
          chnset    1, "DtnVel"
          chnset    12000, "LPF"
          chnset    0.18, "SusLev"
          elseif i(kpreset)==9 then
          chnset    8, "Dec"
          chnset    0.2, "Rel"
          chnset    2, "PRat"
          chnset    0.4, "PDec"
          chnset    7.5, "MRat"
          chnset    0.009, "MDec"
          chnset    1, "SpatMix"
          chnset    0.05, "SpatWidth"
          chnset    1, "VelAmt"
          chnset    0, "VelOS"
          chnset    0.1, "RndTune"
          chnset    0.1, "RndSpec"
          chnset    64, "KybdNote"
          chnset    3.5, "KybdScal"
          chnset    0, "AttTim"
          chnset    0.5, "AttSmooth"
          chnset    8, "DtnRnd"
          chnset    0, "DtnMan"
          chnset    0.5, "DtnVel"
          chnset    1200, "LPF"
          chnset    0, "SusLev"
          elseif i(kpreset)==10 then
          chnset    0.18, "Dec"
          chnset    0.2, "Rel"
          chnset    5.22, "PRat"
          chnset    1, "PDec"
          chnset    5.33, "MRat"
          chnset    1, "MDec"
          chnset    1, "SpatMix"
          chnset    0.03, "SpatWidth"
          chnset    0.9, "VelAmt"
          chnset    0, "VelOS"
          chnset    10, "RndTune"
          chnset    10, "RndSpec"
          chnset    60, "KybdNote"
          chnset    5, "KybdScal"
          chnset    0.322, "AttTim"
          chnset    0.24, "AttSmooth"
          chnset    100, "DtnRnd"
          chnset    3.6, "DtnMan"
          chnset    1, "DtnVel"
          chnset    12000, "LPF"
          chnset    0, "SusLev"
          endif
          rireturn
          endin
</CsInstruments>
<CsScore>
i 3  0 40
i 99 0 40
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.66 48 100
i 2 0.6 0.66 55 80
i 2 1.2 0.66 60 90
i 2 1.8 0.66 63 85
i 2 2.4 0.66 67 95
i 2 3   0.66 72 110
i 2 3.6 0.66 70 90
i 2 4.2 1.32 67 80
i 2 5.4 3    48 85
i 2 5.4 3    60 85
i 2 5.4 3    63 85
i 2 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
