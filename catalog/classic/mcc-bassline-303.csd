<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-bassline-303.csd: A Bassline Machine
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

giAmpScl  ftgen     0, 0, 128, -16, 1, 127, -2, 0.2 ; NOTE TO AMPLITUDE MAPPING. USED TO ATTENUATE AMPLITUDE OF HIGHER NOTES.

; Author: Iain McCurdy (2012)

          opcode    resonsr, a, akki
asig, kcf, kbw, iscal xin
          setksmps  1
acf       interp    kcf
kcf       downsamp  acf
abw       interp    kbw
kbw       downsamp  abw
asig      reson     asig, kcf, kbw, iscal
          xout      asig
          endop

          instr     1                         ; BASSLINE INSTRUMENT
kporttime linseg    0, 0.001, 0.01            ; PORTAMENTO TIME RAMPS UP QUICKLY FROM ZERO TO A HELD VALUE
; READ IN WIDGETS...
; gkOnOff  chnget "OnOff"
gkPlay    init      1                         ; Play
gkStop    init      0                         ; Stop
          if trigger(gkPlay,0.5,0)==1 then
kOnOff    =         1
          elseif trigger(gkStop,0.5,0)==1 then
kOnOff    =         0
          endif
gkOnOff   init      0

gkNote1   init      60                        ; Notes: 1, 12 to 96
gkNote2   init      60                        ; Notes: 2, 12 to 96
gkNote3   init      60                        ; Notes: 3, 12 to 96
gkNote4   init      60                        ; Notes: 4, 12 to 96
gkNote5   init      60                        ; Notes: 5, 12 to 96
gkNote6   init      60                        ; Notes: 6, 12 to 96
gkNote7   init      60                        ; Notes: 7, 12 to 96
gkNote8   init      60                        ; Notes: 8, 12 to 96
gkNote9   init      60                        ; Notes: 9, 12 to 96
gkNote10  init      60                        ; Notes: 10, 12 to 96
gkNote11  init      60                        ; Notes: 11, 12 to 96
gkNote12  init      60                        ; Notes: 12, 12 to 96
gkNote13  init      60                        ; Notes: 13, 12 to 96
gkNote14  init      60                        ; Notes: 14, 12 to 96
gkNote15  init      60                        ; Notes: 15, 12 to 96
gkNote16  init      60                        ; Notes: 16, 12 to 96
gkOn1     init      1                         ; Steps: 1
gkOn2     init      0                         ; Steps: 2
gkOn3     init      0                         ; Steps: 3
gkOn4     init      0                         ; Steps: 4
gkOn5     init      1                         ; Steps: 5
gkOn6     init      0                         ; Steps: 6
gkOn7     init      0                         ; Steps: 7
gkOn8     init      0                         ; Steps: 8
gkOn9     init      1                         ; Steps: 9
gkOn10    init      0                         ; Steps: 10
gkOn11    init      0                         ; Steps: 11
gkOn12    init      0                         ; Steps: 12
gkOn13    init      1                         ; Steps: 13
gkOn14    init      0                         ; Steps: 14
gkOn15    init      0                         ; Steps: 15
gkOn16    init      0                         ; Steps: 16
gkHold1   init      0                         ; Hold
gkHold2   init      0                         ; Holds: 2
gkHold3   init      0                         ; Holds: 3
gkHold4   init      0                         ; Holds: 4
gkHold5   init      0                         ; Holds: 5
gkHold6   init      0                         ; Holds: 6
gkHold7   init      0                         ; Holds: 7
gkHold8   init      0                         ; Holds: 8
gkHold9   init      0                         ; Holds: 9
gkHold10  init      0                         ; Holds: 10
gkHold11  init      0                         ; Holds: 11
gkHold12  init      0                         ; Holds: 12
gkHold13  init      0                         ; Holds: 13
gkHold14  init      0                         ; Holds: 14
gkHold15  init      0                         ; Holds: 15
gkHold16  init      0                         ; Holds: 16
gkAcc1    init      0                         ; Accents: 1
gkAcc2    init      0                         ; Accents: 2
gkAcc3    init      0                         ; Accents: 3
gkAcc4    init      0                         ; Accents: 4
gkAcc5    init      0                         ; Accents: 5
gkAcc6    init      0                         ; Accents: 6
gkAcc7    init      0                         ; Accents: 7
gkAcc8    init      0                         ; Accents: 8
gkAcc9    init      0                         ; Accents: 9
gkAcc10   init      0                         ; Accents: 10
gkAcc11   init      0                         ; Accents: 11
gkAcc12   init      0                         ; Accents: 12
gkAcc13   init      0                         ; Accents: 13
gkAcc14   init      0                         ; Accents: 14
gkAcc15   init      0                         ; Accents: 15
gkAcc16   init      0                         ; Accents: 16
gkVol     init      1                         ; Volume, 0 to 5
gkCfBase  =         0.3                       ; Filter: Cutoff, 0 to 1
gkCfBase  portk     gkCfBase, kporttime*5
gkCfEnv   =         0.38                      ; Envelope modulation, -1 to 1
gkCfEnv   portk     gkCfEnv, kporttime*5
gkCfFol   init      0                         ; Follow, 0 to 1
gkFiltType init      2                        ; Filter: Filter, 1 to 2: Moog | LPF18
gkRes     init      0.45                      ; Filter: Resonance, 0 to 0.98
gkDist    init      0                         ; Distortion: Distortion, 0 to 1
gkDecay   init      0.5                       ; Decay, 0.01 to 5
gkAccent  init      .5                        ; Accent, 0 to 1
gkNoteGliss init      0.01                    ; Glide, 0 to 0.03
gkDist_LPF init      4000                     ; Distortion: Lowpass, 50 to 20000
gkBPF_StaticCF init      100                  ; Bandpass cutoff frequency, 50 to 3000
gkBPF_StaticBW init      1                    ; Bandpass bandwidth, 0.1 to 99
gkBPF_StaticBal init      1                   ; Bandpass balance, 0 to 2
gkBPF_StaticMix init      0.3                 ; Bandpass mix, 0 to 1
gkAttack  init      0.01                      ; Attack, 0 to 1
gkPhrLen  init      16                        ; Phrase length, 1 to 16
gkWaveform init      1                        ; Waveform, 1 to 5: Saw | Square | Triangle | PWM | Noise
kpw       =         0.25                      ; Pulse width, 0.01 to 0.99
ksub      init      0                         ; Sub
gkReset   init      0                         ; Reset
gkRnd     init      0                         ; Random
kSemiDn   init      0                         ; Semitones down
kSemiUp   init      0                         ; Semitones up
kOctDn    init      0                         ; Octave down
kOctUp    init      0                         ; Octave up
kClockSource init      0                      ; Clock, internal

          if trigger(gkDist,0.0005,2)==1 then
kvis      =         gkDist>0?1 : 0
          chnset    sprintfk("visible(%d)", kvis), "Dist_LPF_ID"
          endif

          if changed(gkWaveform)==1 then
kvis      =         gkWaveform==4?1 : 0
          chnset    sprintfk("visible(%d)", kvis), "pwID"
          endif

          if kClockSource==0 then
gkTempo   =         110                       ; Tempo, 1 to 500
gkOnOff   =         kOnOff
          else
gkTempo   chnget    "HOST_BPM"
gkTempo   limit     gkTempo, 1, 2000
gkOnOff   chnget    "IS_PLAYING"
          endif

          if changed(kClockSource)==1||timeinstk()==1 then
          chnset    sprintfk("visible(%d)", 1-kClockSource), "TempoID"
          endif

kStop     trigger   gkOnOff, 0.5, 1           ; IS LOOP PLAYING TURNED OFF...
          if kStop==1 then
          chnset    k(0), "Act1"
          chnset    k(0), "Act2"
          chnset    k(0), "Act3"
          chnset    k(0), "Act4"
          chnset    k(0), "Act5"
          chnset    k(0), "Act6"
          chnset    k(0), "Act7"
          chnset    k(0), "Act8"
          chnset    k(0), "Act9"
          chnset    k(0), "Act10"
          chnset    k(0), "Act11"
          chnset    k(0), "Act12"
          chnset    k(0), "Act13"
          chnset    k(0), "Act14"
          chnset    k(0), "Act15"
          chnset    k(0), "Act16"
          reinit    RESET_LOOP
          endif
RESET_LOOP:

          if gkOnOff==0 kgoto SKIP
kPhFreq   =         gkTempo/240               ; FREQUENCY WITH WHICH TO REPEAT THE ENTIRE PHRASE
kBtFreq   =         gkTempo/15                ; FREQUENCY OF EACH 1/16TH NOTE
kNewNote  metro     kBtFreq                   ; GENERATES A TRIGGER FOR EACH BEAT

; FORCED RETRIGGERING OF SEQUENCE
kStep     init      1                         ; INITIAL STEP VALUE
          if kNewNote==1 then                 ; IF A NEW NOTE TRIGGER HAS BEEN GENERATED...
kStep     +=        1                         ; INCREMENT STEP VALUE
          endif

          if kStep==(gkPhrLen+1) then         ; IF END OF SEQUENCE (+1) HAS BEEN REACHED...
kReTrigPhr =         1                        ; ...GENERATE A 'RESTART SEQUENCE' TRIGGER
kStep     =         1                         ; AND RESET STEP VALUE TO THE BEGINNING OF THE SEQUENCE
          else
kReTrigPhr =         0                        ; ...OTHERWISE NO TRIGGER
          endif

          scoreline "i 100 0 0", kReTrigPhr   ; CALL INSTRUMENT TO CLEAR ALL INDICATOR WHENEVER A SEQUENCE IS RETRIGGERED (PREVENTS STUCK INDICATORS)

; ENVELOPES WITH HELD SEGMENTS
; freq     trig      ph  NOTE:1 (dur) 2            3            4            5            6            7            8            9            10            11            12            13            14            15            16             DUMMY
kNoteLoop lpshold   kPhFreq, kReTrigPhr, 0, gkNote1, 1, gkNote2, 1, gkNote3, 1, gkNote4, 1, gkNote5, 1, gkNote6, 1, \
                      gkNote7, 1, gkNote8, 1, gkNote9, 1, gkNote10, 1, gkNote11, 1, gkNote12, 1, gkNote13, 1, gkNote4, \
                      1, gkNote15, 1, gkNote16, 1 ; ,gkNote1 ;NEED AN EXTRA 'DUMMY' VALUE
kOn       lpshold   kPhFreq, kReTrigPhr, 0, gkOn1, 1, gkOn2, 1, gkOn3, 1, gkOn4, 1, gkOn5, 1, gkOn6, 1, gkOn7, 1, \
                      gkOn8, 1, gkOn9, 1, gkOn10, 1, gkOn11, 1, gkOn12, 1, gkOn13, 1, gkOn14, 1, gkOn15, 1, gkOn16, \
                      1 ; ,1 ;NEED AN EXTRA 'DUMMY' VALUE
kAcc      lpshold   kPhFreq, kReTrigPhr, 0, gkAcc1, 1, gkAcc2, 1, gkAcc3, 1, gkAcc4, 1, gkAcc5, 1, gkAcc6, 1, gkAcc7, \
                      1, gkAcc8, 1, gkAcc9, 1, gkAcc10, 1, gkAcc11, 1, gkAcc12, 1, gkAcc13, 1, gkAcc14, 1, gkAcc15, 1, \
                      gkAcc16, 1 ; ,1 ;NEED AN EXTRA 'DUMMY' VALUE
kHoldLoop lpshold   kPhFreq, kReTrigPhr, 0, gkHold1, 1, gkHold2, 1, gkHold3, 1, gkHold4, 1, gkHold5, 1, gkHold6, 1, \
                      gkHold7, 1, gkHold8, 1, gkHold9, 1, gkHold10, 1, gkHold11, 1, gkHold12, 1, gkHold13, 1, \
                      gkHold14, 1, gkHold15, 1, gkHold16, 1 ; ,0 ;NEED AN EXTRA 'DUMMY' VALUE

kNewOn    trigger   kOn, 0.5, 0               ; SENSE A NOTE ON FOLLOWING A NOTE OFF
kAcc      portk     kAcc*gkAccent, kporttime  ; SCALE ACCENT USING ON-SCREEN KNOB AND SMOOTH CHANGES IN ACCENT VALUE TO PREVENT CLICKS

; IGNORE PITCH VALUES AND HOLD VALUES FOR 'OFF' NOTES
kNote     init      i(gkNote1)
          if kOn==1 then                      ; IF THIS IS AN 'ON' NOTE...
kNote     =         kNoteLoop                 ; USE NOTE LOOP VALUE FOR PCH
kHold     =         kHoldLoop                 ; USE HOLD LOOP VALUE FOR HOLD
          endif

kHoldDel  vdel_k    kHold, 1/(kBtFreq*2), 1   ; OFFSET HOLD SO THAT ITS VALUE WILL OVERLAP THE NEXT NOTE
kNote     portk     kNote, gkNoteGliss*kHoldDel*kOn ; APPLY PORTAMENTO TO PITCH CHANGES - IF NOTE IS NOT HELD, NO PORTAMENTO WILL BE APPLIED

kFiltRetrig =         (1-kHoldDel) * kNewNote * kOn ; + kOnTrig
kFundOct  =         octmidinn(kNote)          ; FUNDEMENTAL NOTE IN OCT FORMAT

kCfBase1  scale     gkCfBase, 8, -2
kCfEnv1   scale     (gkCfEnv*0.5)+0.5, 8, -8
; freq    trig                ph value              time      value                               t        v                  t                      v                  t
kCfOct1   loopseg   1/3600, kFiltRetrig+kNewOn, 0, kFundOct+kCfBase1, gkAttack, kFundOct+kCfBase1+kCfEnv1+(kAcc*2), \
                      gkDecay, kFundOct+kCfBase1, 3600-gkDecay-gkAttack, kFundOct+kCfBase1, 0

; freq    trig                ph v                          t        v         t             v         t(?)
kCfBase2  scale     gkCfBase, 14, 4
kCfEnv2   scale     (gkCfEnv*0.5)+0.5, 8, -8
kCfOct2   loopseg   1/3600, kFiltRetrig+kNewOn, 0, kCfBase2, gkAttack, kCfBase2+kCfEnv2+(kAcc*2), gkDecay, kCfBase2, \
                      3600-gkAttack-gkDecay, kCfBase2, 0

kCfOct    ntrpol    kCfOct2, kCfOct1, gkCfFol
kCfOct    limit     kCfOct, 4, 14             ; LIMIT THE CUTOFF FREQUENCY TO BE WITHIN SENSIBLE LIMITS

katt      =         0.02 * (60/gkTempo)
kdec      =         0.02 * (60/gkTempo)
; freq     trig  ph   v   tim   v   t                      v   t    v  t(?)
kAmpEnv   loopseg   kBtFreq, 0, 0, 0, katt, 1, (1/kBtFreq)-katt-kdec, 1, kdec, 0, 0 ; SUSTAIN SEGMENT DURATION (AND THEREFORE ATTACK AND DECAY SEGMENT DURATIONS) ARE DEPENDENT UPON TEMPO
kAmp      =         (kHoldDel==1?1 : kAmpEnv)

kWavTrig  changed   gkWaveform                ; GENERATE A 'BANG' IF WAVEFORM SELECTOR CHANGES
          if kWavTrig=1 then                  ; IF A 'BANG' HAS BEEN GENERATED...
          reinit    REINIT_VCO                ; BEGIN A REINITIALISATION PASS FROM THE LABEL 'REINIT_VCO'
          endif
REINIT_VCO:                                   ; A LABEL
          if i(gkWaveform)==1 then            ; SAWTOOTH
imode     =         0
          elseif i(gkWaveform)==2 then        ; SQUARE
imode     =         10
          elseif i(gkWaveform)==3 then        ; TRIANGLE
imode     =         12
          elseif i(gkWaveform)==4 then        ; PWM
imode     =         2
          elseif i(gkWaveform)==5 then        ; NOISE
anoise    pinkish   1
aSig      resonsr   anoise, cpsmidinn(kNote), cpsmidinn(kNote)*0.005, 1
          if ksub==1 then                     ; CONDITIONALLY ADD IN SUB-OCTAVE OSCILLATOR
aSub      resonsr   anoise, cpsmidinn(kNote-12), cpsmidinn(kNote-12)*0.005, 1
aSig      +=        aSub                      ; MIX IN SUB-OSCILLATOR
          endif
aSig      =         aSig*20
          goto SKIP_VCO2
          endif
kpw       portk     kpw, kporttime
aSig      vco2      0.2, cpsmidinn(kNote), imode, kpw ; GENERATE AUDIO USING VCO OSCILLATOR
          if ksub==1 then                     ; CONDITIONALLY ADD IN SUB-OCTAVE OSCILLATOR
aSub      vco2      0.2, cpsmidinn(kNote-12), imode, kpw ; GENERATE AUDIO USING VCO OSCILLATOR (1 OCTAVE LOWER)
aSig      +=        aSub                      ; MIX IN SUB-OSCILLATOR
          endif
SKIP_VCO2:
          rireturn                            ; RETURN FROM INITIALIZATION PASS TO PERFORMANCE PASSES

kres      limit     gkRes+(kAcc*0.4), 0, 0.98 ; PREVENT EXCESSIVE RESONANCE THAT COULD RESULT FROM THE COMBINATION OF RESONANCE SETTING AND ACCENTING

          if gkFiltType==1 then               ; MOOGLADDER
aSig      moogladder aSig, cpsoct(kCfOct), kres
          else                                ; LPF18
aSig      lpf18     aSig, a(cpsoct(kCfOct)), kres, (gkDist^2)*20
iSclGain2 ftgentmp  0, 0, 1024, -16, 1, 1024, -8, 0.1 ; RESCALING CURVE FOR GAIN COMPENSATION
          if gkDist>0 then
kGain     table     gkDist, iSclGain2, 1      ; READ GAIN VALUE FROM RESCALING CURVE
aSig      *=        kGain
aSig      butlp     aSig, gkDist_LPF          ; TONE WHEN DISTORTION IS ACTIVE
          endif
          endif

          if changed(gkBPF_StaticBal)==1 then
          reinit    UPDATE_RESONZ
          endif
UPDATE_RESONZ:
af1       resonz    aSig, gkBPF_StaticCF, gkBPF_StaticCF*gkBPF_StaticBW, i(gkBPF_StaticBal)
          rireturn
aSig      ntrpol    aSig, af1*5, gkBPF_StaticMix

          if gkFiltType==1 then               ; (moogladder)
          if gkDist==0 kgoto SKIP_DISTORTION
iSclLimit ftgentmp  0, 0, 1024, -16, 1, 1024, -8, 0.01 ; RESCALING CURVE FOR CLIP 'LIMIT' PARAMETER
iSclGain  ftgentmp  0, 0, 1024, -16, 1, 1024, 2, 10 ; RESCALING CURVE FOR GAIN COMPENSATION
kLimit    table     gkDist, iSclLimit, 1      ; READ LIMIT VALUE FROM RESCALING CURVE
kGain     table     gkDist, iSclGain, 1       ; READ GAIN VALUE FROM RESCALING CURVE
kTrigDist changed   kLimit                    ; IF LIMIT VALUE CHANGES GENERATE A 'BANG'
          if kTrigDist=1 then                 ; IF A 'BANG' HAS BEEN GENERATED...
          reinit    REINIT_CLIP               ; BEGIN A REINITIALIZATION PASS FROM LABEL 'REINIT_CLIP'
          endif
REINIT_CLIP:
aSig      clip      aSig*(1+gkDist), 0, i(kLimit) ; CLIP DISTORT AUDIO SIGNAL

          rireturn                            ;
aSig      =         aSig * kGain              ; COMPENSATE FOR GAIN LOSS FROM 'CLIP' PROCESSING
aSig      butlp     aSig, gkDist_LPF          ; TONE WHEN DISTORTION IS ACTIVE
SKIP_DISTORTION:
          endif

kOn       port      kOn, 0.006                ; SMOOTH CHANGES IN ON OFF SWITCHING
kAmpScl   tablei    kNote, giAmpScl           ; NOTE TO AMPLITUDE MAPPING. USED TO ATTENUATE AMPLITUDE OF HIGHER NOTES.
aAmp      interp    ((kAmp*kOn)*((kAcc*0.7)+1)*gkVol*kAmpScl) ; COMBINE ALL FACTORS THAT CONTRIBUTE TO AMPLITUDE AND INTERPOLATE AND CREATE AN A-RATE VERSION OF THIS RESULT (TO PREVENT QUANTISATION NOISE)
aSig      =         aSig * aAmp * 3           ; SCALE AUDIO USING AMPLITUDE CONTROL FUNCTION
          outs      aSig*9.4, aSig*9.4        ; AUDIO SENT TO OUTPUT, APPLY AMP. ENVELOPE, VOLUME CONTROL AND NOTE ON/OFF STATUS
SKIP:

ktrig     trigger   gkReset, 0.5, 0
          if ktrig==1 then
          chnset    k(60), "Note1"
          chnset    k(60), "Note2"
          chnset    k(60), "Note3"
          chnset    k(60), "Note4"
          chnset    k(60), "Note5"
          chnset    k(60), "Note6"
          chnset    k(60), "Note7"
          chnset    k(60), "Note8"
          chnset    k(60), "Note9"
          chnset    k(60), "Note10"
          chnset    k(60), "Note11"
          chnset    k(60), "Note12"
          chnset    k(60), "Note13"
          chnset    k(60), "Note14"
          chnset    k(60), "Note15"
          chnset    k(60), "Note16"
          chnset    k(0), "On1"
          chnset    k(0), "On2"
          chnset    k(0), "On3"
          chnset    k(0), "On4"
          chnset    k(0), "On5"
          chnset    k(0), "On6"
          chnset    k(0), "On7"
          chnset    k(0), "On8"
          chnset    k(0), "On9"
          chnset    k(0), "On10"
          chnset    k(0), "On11"
          chnset    k(0), "On12"
          chnset    k(0), "On13"
          chnset    k(0), "On14"
          chnset    k(0), "On15"
          chnset    k(0), "On16"
          chnset    k(0), "Hold1"
          chnset    k(0), "Hold2"
          chnset    k(0), "Hold3"
          chnset    k(0), "Hold4"
          chnset    k(0), "Hold5"
          chnset    k(0), "Hold6"
          chnset    k(0), "Hold7"
          chnset    k(0), "Hold8"
          chnset    k(0), "Hold9"
          chnset    k(0), "Hold10"
          chnset    k(0), "Hold11"
          chnset    k(0), "Hold12"
          chnset    k(0), "Hold13"
          chnset    k(0), "Hold14"
          chnset    k(0), "Hold15"
          chnset    k(0), "Hold16"
          chnset    k(0), "Acc1"
          chnset    k(0), "Acc2"
          chnset    k(0), "Acc3"
          chnset    k(0), "Acc4"
          chnset    k(0), "Acc5"
          chnset    k(0), "Acc6"
          chnset    k(0), "Acc7"
          chnset    k(0), "Acc8"
          chnset    k(0), "Acc9"
          chnset    k(0), "Acc10"
          chnset    k(0), "Acc11"
          chnset    k(0), "Acc12"
          chnset    k(0), "Acc13"
          chnset    k(0), "Acc14"
          chnset    k(0), "Acc15"
          chnset    k(0), "Acc16"
          endif

ktrig     trigger   gkRnd, 0.5, 0
          if ktrig==1 then

kval      random    24, 72.999
          chnset    int(kval), "Note1"
kval      random    0, 1.999
          chnset    int(kval), "On1"
kval      random    0, 1.999
          chnset    int(kval), "Hold1"
kval      random    0, 1.999
          chnset    int(kval), "Acc1"
kval      random    24, 72.999
          chnset    int(kval), "Note2"
kval      random    0, 1.999
          chnset    int(kval), "On2"
kval      random    0, 1.999
          chnset    int(kval), "Hold2"
kval      random    0, 1.999
          chnset    int(kval), "Acc2"
kval      random    24, 72.999
          chnset    int(kval), "Note3"
kval      random    0, 1.999
          chnset    int(kval), "On3"
kval      random    0, 1.999
          chnset    int(kval), "Hold3"
kval      random    0, 1.999
          chnset    int(kval), "Acc3"
kval      random    24, 72.999
          chnset    int(kval), "Note4"
kval      random    0, 1.999
          chnset    int(kval), "On4"
kval      random    0, 1.999
          chnset    int(kval), "Hold4"
kval      random    0, 1.999
          chnset    int(kval), "Acc4"
kval      random    24, 72.999
          chnset    int(kval), "Note5"
kval      random    0, 1.999
          chnset    int(kval), "On5"
kval      random    0, 1.999
          chnset    int(kval), "Hold5"
kval      random    0, 1.999
          chnset    int(kval), "Acc5"
kval      random    24, 72.999
          chnset    int(kval), "Note6"
kval      random    0, 1.999
          chnset    int(kval), "On6"
kval      random    0, 1.999
          chnset    int(kval), "Hold6"
kval      random    0, 1.999
          chnset    int(kval), "Acc6"
kval      random    24, 72.999
          chnset    int(kval), "Note7"
kval      random    0, 1.999
          chnset    int(kval), "On7"
kval      random    0, 1.999
          chnset    int(kval), "Hold7"
kval      random    0, 1.999
          chnset    int(kval), "Acc7"
kval      random    24, 72.999
          chnset    int(kval), "Note8"
kval      random    0, 1.999
          chnset    int(kval), "On8"
kval      random    0, 1.999
          chnset    int(kval), "Hold8"
kval      random    0, 1.999
          chnset    int(kval), "Acc8"
kval      random    24, 72.999
          chnset    int(kval), "Note9"
kval      random    0, 1.999
          chnset    int(kval), "On9"
kval      random    0, 1.999
          chnset    int(kval), "Hold9"
kval      random    0, 1.999
          chnset    int(kval), "Acc9"
kval      random    24, 72.999
          chnset    int(kval), "Note10"
kval      random    0, 1.999
          chnset    int(kval), "On10"
kval      random    0, 1.999
          chnset    int(kval), "Hold10"
kval      random    0, 1.999
          chnset    int(kval), "Acc10"
kval      random    24, 72.999
          chnset    int(kval), "Note11"
kval      random    0, 1.999
          chnset    int(kval), "On11"
kval      random    0, 1.999
          chnset    int(kval), "Hold11"
kval      random    0, 1.999
          chnset    int(kval), "Acc11"
kval      random    24, 72.999
          chnset    int(kval), "Note12"
kval      random    0, 1.999
          chnset    int(kval), "On12"
kval      random    0, 1.999
          chnset    int(kval), "Hold12"
kval      random    0, 1.999
          chnset    int(kval), "Acc12"
kval      random    24, 72.999
          chnset    int(kval), "Note13"
kval      random    0, 1.999
          chnset    int(kval), "On13"
kval      random    0, 1.999
          chnset    int(kval), "Hold13"
kval      random    0, 1.999
          chnset    int(kval), "Acc13"
kval      random    24, 72.999
          chnset    int(kval), "Note14"
kval      random    0, 1.999
          chnset    int(kval), "On14"
kval      random    0, 1.999
          chnset    int(kval), "Hold14"
kval      random    0, 1.999
          chnset    int(kval), "Acc14"
kval      random    24, 72.999
          chnset    int(kval), "Note15"
kval      random    0, 1.999
          chnset    int(kval), "On15"
kval      random    0, 1.999
          chnset    int(kval), "Hold15"
kval      random    0, 1.999
          chnset    int(kval), "Acc15"
kval      random    24, 72.999
          chnset    int(kval), "Note16"
kval      random    0, 1.999
          chnset    int(kval), "On16"
kval      random    0, 1.999
          chnset    int(kval), "Hold16"
kval      random    0, 1.999
          chnset    int(kval), "Acc16"

          endif

kStepChange changed   kStep
          if kStepChange==1 then
          if kStep==1 then
          chnset    k(1), "Act1"
          chnset    k(0), "Act16"
          elseif kStep==2 then
          chnset    k(1), "Act2"
          chnset    k(0), "Act1"
          elseif kStep==3 then
          chnset    k(1), "Act3"
          chnset    k(0), "Act2"
          elseif kStep==4 then
          chnset    k(1), "Act4"
          chnset    k(0), "Act3"
          elseif kStep==5 then
          chnset    k(1), "Act5"
          chnset    k(0), "Act4"
          elseif kStep==6 then
          chnset    k(1), "Act6"
          chnset    k(0), "Act5"
          elseif kStep==7 then
          chnset    k(1), "Act7"
          chnset    k(0), "Act6"
          elseif kStep==8 then
          chnset    k(1), "Act8"
          chnset    k(0), "Act7"
          elseif kStep==9 then
          chnset    k(1), "Act9"
          chnset    k(0), "Act8"
          elseif kStep==10 then
          chnset    k(1), "Act10"
          chnset    k(0), "Act9"
          elseif kStep==11 then
          chnset    k(1), "Act11"
          chnset    k(0), "Act10"
          elseif kStep==12 then
          chnset    k(1), "Act12"
          chnset    k(0), "Act11"
          elseif kStep==13 then
          chnset    k(1), "Act13"
          chnset    k(0), "Act12"
          elseif kStep==14 then
          chnset    k(1), "Act14"
          chnset    k(0), "Act13"
          elseif kStep==15 then
          chnset    k(1), "Act15"
          chnset    k(0), "Act14"
          elseif kStep==16 then
          chnset    k(1), "Act16"
          chnset    k(0), "Act15"
          endif
          endif

ktrig1    trigger   kSemiDn, 0.5, 0
ktrig2    trigger   kSemiUp, 0.5, 0
ktrig3    trigger   kOctDn, 0.5, 0
ktrig4    trigger   kOctUp, 0.5, 0
          if ktrig1+ktrig2+ktrig3+ktrig4==1 then

          if ktrig1==1 then
kInt      =         -1
          elseif ktrig2==1 then
kInt      =         1
          elseif ktrig3==1 then
kInt      =         -12
          elseif ktrig4==1 then
kInt      =         12
          endif
kval      limit     gkNote1+kInt, 12, 96
          chnset    kval, "Note1"
kval      limit     gkNote2+kInt, 12, 96
          chnset    kval, "Note2"
kval      limit     gkNote3+kInt, 12, 96
          chnset    kval, "Note3"
kval      limit     gkNote4+kInt, 12, 96
          chnset    kval, "Note4"
kval      limit     gkNote5+kInt, 12, 96
          chnset    kval, "Note5"
kval      limit     gkNote6+kInt, 12, 96
          chnset    kval, "Note6"
kval      limit     gkNote7+kInt, 12, 96
          chnset    kval, "Note7"
kval      limit     gkNote8+kInt, 12, 96
          chnset    kval, "Note8"
kval      limit     gkNote9+kInt, 12, 96
          chnset    kval, "Note9"
kval      limit     gkNote10+kInt, 12, 96
          chnset    kval, "Note10"
kval      limit     gkNote11+kInt, 12, 96
          chnset    kval, "Note11"
kval      limit     gkNote12+kInt, 12, 96
          chnset    kval, "Note12"
kval      limit     gkNote13+kInt, 12, 96
          chnset    kval, "Note13"
kval      limit     gkNote14+kInt, 12, 96
          chnset    kval, "Note14"
kval      limit     gkNote15+kInt, 12, 96
          chnset    kval, "Note15"
kval      limit     gkNote16+kInt, 12, 96
          chnset    kval, "Note16"
          endif
          endin

          instr     99                        ; trigger a random sequence at start up

kval      random    24, 72.999
          chnset    int(kval), "Note1"
kval      random    0, 1.999
          chnset    int(kval), "On1"
kval      random    0, 1.999
          chnset    int(kval), "Hold1"
kval      random    0, 1.999
          chnset    int(kval), "Acc1"
kval      random    24, 72.999
          chnset    int(kval), "Note2"
kval      random    0, 1.999
          chnset    int(kval), "On2"
kval      random    0, 1.999
          chnset    int(kval), "Hold2"
kval      random    0, 1.999
          chnset    int(kval), "Acc2"
kval      random    24, 72.999
          chnset    int(kval), "Note3"
kval      random    0, 1.999
          chnset    int(kval), "On3"
kval      random    0, 1.999
          chnset    int(kval), "Hold3"
kval      random    0, 1.999
          chnset    int(kval), "Acc3"
kval      random    24, 72.999
          chnset    int(kval), "Note4"
kval      random    0, 1.999
          chnset    int(kval), "On4"
kval      random    0, 1.999
          chnset    int(kval), "Hold4"
kval      random    0, 1.999
          chnset    int(kval), "Acc4"
kval      random    24, 72.999
          chnset    int(kval), "Note5"
kval      random    0, 1.999
          chnset    int(kval), "On5"
kval      random    0, 1.999
          chnset    int(kval), "Hold5"
kval      random    0, 1.999
          chnset    int(kval), "Acc5"
kval      random    24, 72.999
          chnset    int(kval), "Note6"
kval      random    0, 1.999
          chnset    int(kval), "On6"
kval      random    0, 1.999
          chnset    int(kval), "Hold6"
kval      random    0, 1.999
          chnset    int(kval), "Acc6"
kval      random    24, 72.999
          chnset    int(kval), "Note7"
kval      random    0, 1.999
          chnset    int(kval), "On7"
kval      random    0, 1.999
          chnset    int(kval), "Hold7"
kval      random    0, 1.999
          chnset    int(kval), "Acc7"
kval      random    24, 72.999
          chnset    int(kval), "Note8"
kval      random    0, 1.999
          chnset    int(kval), "On8"
kval      random    0, 1.999
          chnset    int(kval), "Hold8"
kval      random    0, 1.999
          chnset    int(kval), "Acc8"
kval      random    24, 72.999
          chnset    int(kval), "Note9"
kval      random    0, 1.999
          chnset    int(kval), "On9"
kval      random    0, 1.999
          chnset    int(kval), "Hold9"
kval      random    0, 1.999
          chnset    int(kval), "Acc9"
kval      random    24, 72.999
          chnset    int(kval), "Note10"
kval      random    0, 1.999
          chnset    int(kval), "On10"
kval      random    0, 1.999
          chnset    int(kval), "Hold10"
kval      random    0, 1.999
          chnset    int(kval), "Acc10"
kval      random    24, 72.999
          chnset    int(kval), "Note11"
kval      random    0, 1.999
          chnset    int(kval), "On11"
kval      random    0, 1.999
          chnset    int(kval), "Hold11"
kval      random    0, 1.999
          chnset    int(kval), "Acc11"
kval      random    24, 72.999
          chnset    int(kval), "Note12"
kval      random    0, 1.999
          chnset    int(kval), "On12"
kval      random    0, 1.999
          chnset    int(kval), "Hold12"
kval      random    0, 1.999
          chnset    int(kval), "Acc12"
kval      random    24, 72.999
          chnset    int(kval), "Note13"
kval      random    0, 1.999
          chnset    int(kval), "On13"
kval      random    0, 1.999
          chnset    int(kval), "Hold13"
kval      random    0, 1.999
          chnset    int(kval), "Acc13"
kval      random    24, 72.999
          chnset    int(kval), "Note14"
kval      random    0, 1.999
          chnset    int(kval), "On14"
kval      random    0, 1.999
          chnset    int(kval), "Hold14"
kval      random    0, 1.999
          chnset    int(kval), "Acc14"
kval      random    24, 72.999
          chnset    int(kval), "Note15"
kval      random    0, 1.999
          chnset    int(kval), "On15"
kval      random    0, 1.999
          chnset    int(kval), "Hold15"
kval      random    0, 1.999
          chnset    int(kval), "Acc15"
kval      random    24, 72.999
          chnset    int(kval), "Note16"
kval      random    0, 1.999
          chnset    int(kval), "On16"
kval      random    0, 1.999
          chnset    int(kval), "Hold16"
kval      random    0, 1.999
          chnset    int(kval), "Acc16"
; turnoff
          endin

          instr     100                       ; CLEAR ALL INDICATORS EXCEPT THE FIRST
          chnset    0, "Act2"
          chnset    0, "Act3"
          chnset    0, "Act4"
          chnset    0, "Act5"
          chnset    0, "Act6"
          chnset    0, "Act7"
          chnset    0, "Act8"
          chnset    0, "Act9"
          chnset    0, "Act10"
          chnset    0, "Act11"
          chnset    0, "Act12"
          chnset    0, "Act13"
          chnset    0, "Act14"
          chnset    0, "Act15"
          chnset    0, "Act16"
          endin
</CsInstruments>
<CsScore>
i 1  0 40
i 99 0 0.1  ; trigger a random sequence
</CsScore>
</CsoundSynthesizer>
